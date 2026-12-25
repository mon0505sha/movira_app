const express = require('express');
const { z } = require('zod');
const QuizQuestion = require('../models/QuizQuestion');
const QuizAttempt = require('../models/QuizAttempt');
const LearningProgress = require('../models/LearningProgress');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');

const router = express.Router();

const attemptSchema = z.object({
  level: z.enum(['Beginner', 'Intermediate', 'Advanced']),
  score: z.number().int().min(0).max(50000),
  correctCount: z.number().int().min(0),
  totalCount: z.number().int().min(1),
  bestStreak: z.number().int().min(0).default(0),
  avgSecondsSaved: z.number().min(0).max(60).optional(),
});

router.get('/', async (req, res, next) => {
  try {
    const { level } = req.query;
    const filter = {};
    if (level && ['Beginner', 'Intermediate', 'Advanced'].includes(level)) {
      filter.level = level;
    }
    const questions = await QuizQuestion.find(filter).sort({ level: 1, topic: 1 });
    return res.json({ success: true, count: questions.length, data: questions });
  } catch (err) {
    return next(err);
  }
});

router.get('/scoreboard', authenticate, async (req, res, next) => {
  try {
    const attempts = await QuizAttempt.find({ user: req.user._id })
      .sort({ createdAt: -1 })
      .limit(20);
    const progress = await LearningProgress.findOne({ user: req.user._id });
    return res.json({
      success: true,
      data: {
        attempts,
        unlockedBadges: progress?.unlockedBadges ?? [],
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/attempts', authenticate, validate(attemptSchema), async (req, res, next) => {
  try {
    const { level, score, correctCount, totalCount, bestStreak, avgSecondsSaved } = req.body;
    const accuracy = correctCount / totalCount;
    const earned = ['first_quiz'];
    if (bestStreak >= 3) earned.push('rhythm_streak');
    if (accuracy >= 0.8) earned.push('heritage_master');
    if ((avgSecondsSaved || 0) >= 10) earned.push('speed_virtuoso');
    if (level === 'Advanced' && accuracy >= 0.8) earned.push('grand_sage');

    const attempt = await QuizAttempt.create({
      user: req.user._id,
      level,
      score,
      correctCount,
      totalCount,
      bestStreak,
      unlockedBadges: earned,
    });

    const progress = await LearningProgress.findOneAndUpdate(
      { user: req.user._id },
      {
        $addToSet: { unlockedBadges: { $each: earned } },
        $set: { lastActiveDate: new Date() },
      },
      { upsert: true, new: true }
    );

    return res.status(201).json({
      success: true,
      data: { attempt, unlockedBadges: progress.unlockedBadges },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
