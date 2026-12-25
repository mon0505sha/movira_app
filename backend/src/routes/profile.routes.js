const express = require('express');
const { z } = require('zod');
const LearningProgress = require('../models/LearningProgress');
const QuizAttempt = require('../models/QuizAttempt');
const Collection = require('../models/Collection');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');

const router = express.Router();

const updateProfileSchema = z.object({
  name: z.string().trim().min(2).max(80).optional(),
  avatar: z.string().trim().min(1).max(16).optional(),
  learningLevel: z.enum(['Beginner', 'Intermediate', 'Advanced']).optional(),
  favouriteStyles: z.array(z.string().trim().min(1).max(40)).max(15).optional(),
});

const updateSettingsSchema = z.object({
  notificationPrefs: z
    .object({
      masterEnabled: z.boolean().optional(),
      daily: z.boolean().optional(),
      tutorial: z.boolean().optional(),
      discovery: z.boolean().optional(),
      quiz: z.boolean().optional(),
      event: z.boolean().optional(),
      dailyReminderTime: z.string().trim().max(10).optional(),
    })
    .optional(),
  privacyPrefs: z
    .object({
      defaultPostVisibility: z.enum(['Public', 'Followers', 'Private']).optional(),
      allowComments: z.boolean().optional(),
      autoHideReported: z.boolean().optional(),
      wifiOnlyOffline: z.boolean().optional(),
      deviceOnlyOffline: z.boolean().optional(),
    })
    .optional(),
});

router.get('/', authenticate, async (req, res, next) => {
  try {
    const [progress, quizAttempts, collectionsCount] = await Promise.all([
      LearningProgress.findOne({ user: req.user._id }),
      QuizAttempt.find({ user: req.user._id }).sort({ createdAt: -1 }).limit(10),
      Collection.countDocuments({ user: req.user._id }),
    ]);

    const completedTutorialSteps = progress
      ? Array.from(progress.completedTutorialSteps.values()).reduce(
          (sum, arr) => sum + arr.length,
          0
        )
      : 0;

    const bestQuizScore = quizAttempts.length
      ? Math.max(...quizAttempts.map((q) => q.score))
      : 0;

    return res.json({
      success: true,
      data: {
        user: req.user.toSafeJSON(),
        stats: {
          completedTutorialSteps,
          bestQuizScore,
          quizzesAttempted: quizAttempts.length,
          collectionsCount,
          streakDays: progress?.streakDays ?? 1,
          totalMinutes: progress?.totalMinutes ?? 0,
          unlockedBadges: progress?.unlockedBadges ?? [],
        },
        recentQuizzes: quizAttempts,
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.patch('/', authenticate, validate(updateProfileSchema), async (req, res, next) => {
  try {
    const { name, avatar, learningLevel, favouriteStyles } = req.body;
    if (name !== undefined) req.user.name = name;
    if (avatar !== undefined) req.user.avatar = avatar;
    if (learningLevel !== undefined) req.user.learningLevel = learningLevel;
    if (favouriteStyles !== undefined) req.user.favouriteStyles = favouriteStyles;
    req.user.lastSyncedAt = new Date();
    await req.user.save();

    return res.json({ success: true, data: { user: req.user.toSafeJSON() } });
  } catch (err) {
    return next(err);
  }
});

router.patch('/settings', authenticate, validate(updateSettingsSchema), async (req, res, next) => {
  try {
    const { notificationPrefs, privacyPrefs } = req.body;
    if (notificationPrefs) {
      req.user.notificationPrefs = {
        ...req.user.notificationPrefs.toObject(),
        ...notificationPrefs,
      };
    }
    if (privacyPrefs) {
      req.user.privacyPrefs = {
        ...req.user.privacyPrefs.toObject(),
        ...privacyPrefs,
      };
    }
    req.user.lastSyncedAt = new Date();
    await req.user.save();

    return res.json({ success: true, data: { user: req.user.toSafeJSON() } });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
