const express = require('express');
const { z } = require('zod');
const LearningProgress = require('../models/LearningProgress');
const FolkDance = require('../models/FolkDance');
const QuizAttempt = require('../models/QuizAttempt');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const exploreSchema = z.object({
  danceSlug: z.string().trim().min(1),
  minutesPracticed: z.number().int().min(0).max(300).optional(),
});

router.get('/', authenticate, async (req, res, next) => {
  try {
    let progress = await LearningProgress.findOne({ user: req.user._id })
      .populate('exploredDances', 'slug name country countryFlag level')
      .populate('favouriteDances', 'slug name country countryFlag level')
      .populate('offlineDownloadedDances', 'slug name country countryFlag level');

    if (!progress) {
      progress = await LearningProgress.create({ user: req.user._id });
    }

    const [totalDances, quizAttempts, allDances] = await Promise.all([
      FolkDance.countDocuments(),
      QuizAttempt.find({ user: req.user._id }).sort({ createdAt: -1 }),
      FolkDance.find().select('slug name country countryFlag origin level duration bpm steps'),
    ]);

    const exploredSet = new Set(progress.exploredDances.map((d) => d.slug));
    const recommendations = allDances
      .filter((d) => !exploredSet.has(d.slug))
      .slice(0, 3);

    return res.json({
      success: true,
      data: {
        exploredCount: progress.exploredDances.length,
        totalDances,
        completedTutorialSteps: Object.fromEntries(progress.completedTutorialSteps),
        videosWatchedCount: Array.from(progress.videoProgressSeconds.values()).filter(
          (v) => v > 0
        ).length,
        quizzesAttempted: quizAttempts.length,
        streakDays: progress.streakDays,
        totalMinutes: progress.totalMinutes,
        weeklyMinutes: progress.weeklyMinutes,
        unlockedBadges: progress.unlockedBadges,
        offlineDownloadedDances: progress.offlineDownloadedDances,
        recommendations,
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/explore', authenticate, validate(exploreSchema), async (req, res, next) => {
  try {
    const dance = await FolkDance.findOne({ slug: req.body.danceSlug.toLowerCase() });
    if (!dance) return next(new AppError('Folk dance not found', 404));

    const mins = req.body.minutesPracticed || 0;
    const progress = await LearningProgress.findOneAndUpdate(
      { user: req.user._id },
      {
        $addToSet: { exploredDances: dance._id },
        $inc: { totalMinutes: mins },
        $set: { lastActiveDate: new Date() },
      },
      { upsert: true, new: true }
    );

    return res.json({
      success: true,
      data: {
        exploredCount: progress.exploredDances.length,
        totalMinutes: progress.totalMinutes,
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/offline/:danceSlug', authenticate, async (req, res, next) => {
  try {
    const dance = await FolkDance.findOne({ slug: req.params.danceSlug.toLowerCase() });
    if (!dance) return next(new AppError('Folk dance not found', 404));

    let progress = await LearningProgress.findOne({ user: req.user._id });
    if (!progress) progress = await LearningProgress.create({ user: req.user._id });

    const exists = progress.offlineDownloadedDances.some((id) => id.equals(dance._id));
    if (exists) {
      progress.offlineDownloadedDances.pull(dance._id);
    } else {
      progress.offlineDownloadedDances.push(dance._id);
    }
    await progress.save();

    return res.json({
      success: true,
      data: { downloaded: !exists, offlineDownloadedDances: progress.offlineDownloadedDances },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
