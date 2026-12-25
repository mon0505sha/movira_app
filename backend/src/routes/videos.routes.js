const express = require('express');
const { z } = require('zod');
const Video = require('../models/Video');
const LearningProgress = require('../models/LearningProgress');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const progressSchema = z.object({
  seconds: z.number().int().min(0).max(36000),
});

router.get('/', async (req, res, next) => {
  try {
    const { category, q } = req.query;
    const filter = {};
    if (category && category !== 'All') {
      filter.category = category;
    }
    if (q) {
      const rx = new RegExp(String(q).replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'i');
      filter.$or = [{ title: rx }, { channel: rx }, { licenseNote: rx }];
    }
    const videos = await Video.find(filter).populate(
      'dance',
      'slug name country countryFlag region level gradientColors artworkKey'
    );
    return res.json({ success: true, count: videos.length, data: videos });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/progress', authenticate, validate(progressSchema), async (req, res, next) => {
  try {
    const video = await Video.findById(req.params.id);
    if (!video) return next(new AppError('Video not found', 404));

    const progress = await LearningProgress.findOneAndUpdate(
      { user: req.user._id },
      {
        $set: {
          [`videoProgressSeconds.${video._id.toString()}`]: req.body.seconds,
          lastActiveDate: new Date(),
        },
      },
      { upsert: true, new: true }
    );

    return res.json({
      success: true,
      data: {
        videoId: video._id.toString(),
        seconds: req.body.seconds,
        videoProgressSeconds: Object.fromEntries(progress.videoProgressSeconds),
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/bookmark', authenticate, async (req, res, next) => {
  try {
    const video = await Video.findById(req.params.id);
    if (!video) return next(new AppError('Video not found', 404));

    let progress = await LearningProgress.findOne({ user: req.user._id });
    if (!progress) progress = await LearningProgress.create({ user: req.user._id });

    const exists = progress.bookmarkedVideos.some((id) => id.equals(video._id));
    if (exists) {
      progress.bookmarkedVideos.pull(video._id);
    } else {
      progress.bookmarkedVideos.push(video._id);
    }
    await progress.save();

    return res.json({
      success: true,
      data: {
        bookmarked: !exists,
        bookmarkedVideos: progress.bookmarkedVideos,
      },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
