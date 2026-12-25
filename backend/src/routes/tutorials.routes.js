const express = require('express');
const { z } = require('zod');
const Tutorial = require('../models/Tutorial');
const FolkDance = require('../models/FolkDance');
const LearningProgress = require('../models/LearningProgress');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const completeSchema = z.object({
  danceSlug: z.string().trim().min(1),
  stepIndex: z.number().int().min(0).max(50),
});

router.get('/', async (req, res, next) => {
  try {
    const { level, danceSlug } = req.query;
    const filter = {};
    if (level && ['Beginner', 'Intermediate', 'Advanced'].includes(level)) {
      filter.level = level;
    }
    if (danceSlug) {
      const dance = await FolkDance.findOne({ slug: String(danceSlug).toLowerCase() });
      if (!dance) return res.json({ success: true, count: 0, data: [] });
      filter.dance = dance._id;
    }
    const tutorials = await Tutorial.find(filter)
      .populate('dance', 'slug name country countryFlag level bpm music')
      .populate('video', 'title duration youtubeSearchUrl')
      .sort({ level: 1, stepIndex: 1 });

    return res.json({ success: true, count: tutorials.length, data: tutorials });
  } catch (err) {
    return next(err);
  }
});

router.post('/complete', authenticate, validate(completeSchema), async (req, res, next) => {
  try {
    const { danceSlug, stepIndex } = req.body;
    const dance = await FolkDance.findOne({ slug: danceSlug.toLowerCase() });
    if (!dance) return next(new AppError('Folk dance not found', 404));

    let progress = await LearningProgress.findOne({ user: req.user._id });
    if (!progress) progress = await LearningProgress.create({ user: req.user._id });

    const current = progress.completedTutorialSteps.get(dance.slug) || [];
    const idx = current.indexOf(stepIndex);
    if (idx >= 0) {
      current.splice(idx, 1);
    } else {
      current.push(stepIndex);
    }
    progress.completedTutorialSteps.set(dance.slug, current);
    progress.lastActiveDate = new Date();
    await progress.save();

    return res.json({
      success: true,
      data: {
        danceSlug: dance.slug,
        completedSteps: current,
        completedTutorialSteps: Object.fromEntries(progress.completedTutorialSteps),
      },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
