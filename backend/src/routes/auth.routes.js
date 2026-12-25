const express = require('express');
const bcrypt = require('bcryptjs');
const crypto = require('crypto');
const { z } = require('zod');
const User = require('../models/User');
const LearningProgress = require('../models/LearningProgress');
const Collection = require('../models/Collection');
const Notification = require('../models/Notification');
const { signToken, authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const signupSchema = z.object({
  name: z.string().trim().min(2).max(80),
  email: z.string().trim().email().toLowerCase(),
  password: z.string().min(8).max(128),
  learningLevel: z.enum(['Beginner', 'Intermediate', 'Advanced']).optional(),
});

const loginSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
  password: z.string().min(1),
});

const googleSchema = z.object({
  name: z.string().trim().min(2).max(80),
  email: z.string().trim().email().toLowerCase(),
});

const forgotSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
});

const verifyOtpSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
  otp: z.string().trim().length(6),
});

const resetPasswordSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
  otp: z.string().trim().length(6),
  newPassword: z.string().min(8).max(128),
});

async function ensureUserWorkspace(userId) {
  await LearningProgress.findOneAndUpdate(
    { user: userId },
    { $setOnInsert: { user: userId } },
    { upsert: true, new: true }
  );
  const colCount = await Collection.countDocuments({ user: userId });
  if (colCount === 0) {
    await Collection.create([
      { user: userId, name: 'Favourite Dances & Videos', items: [] },
      { user: userId, name: 'Articles & Cultural Facts', items: [] },
    ]);
  }
  const notifCount = await Notification.countDocuments({ user: userId });
  if (notifCount === 0) {
    await Notification.create([
      {
        user: userId,
        category: 'Daily',
        title: 'Daily Learning Reminder',
        message: 'Keep your cultural streak alive with 10 minutes of folk dance practice!',
        targetRoute: 'tutorials',
      },
      {
        user: userId,
        category: 'Discovery',
        title: 'Explore State-Wise Indian Heritage',
        message: 'Discover Bhangra, Garba, Lavani, Kalbelia, Theyyam & Kummi.',
        targetRoute: 'india',
      },
      {
        user: userId,
        category: 'Quiz',
        title: 'Quiz Challenge Ready',
        message: 'Test your knowledge in Beginner, Intermediate & Advanced levels.',
        targetRoute: 'quiz',
      },
    ]);
  }
}

router.post('/signup', validate(signupSchema), async (req, res, next) => {
  try {
    const { name, email, password, learningLevel } = req.body;
    const existing = await User.findOne({ email });
    if (existing) {
      return next(new AppError('An account with this email already exists', 409));
    }

    const passwordHash = await bcrypt.hash(password, 12);
    const user = await User.create({
      name,
      email,
      passwordHash,
      provider: 'email',
      learningLevel: learningLevel || 'Beginner',
    });

    await ensureUserWorkspace(user._id);
    const token = signToken(user);

    return res.status(201).json({
      success: true,
      data: { token, user: user.toSafeJSON() },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/login', validate(loginSchema), async (req, res, next) => {
  try {
    const { email, password } = req.body;
    const user = await User.findOne({ email }).select('+passwordHash');
    if (!user || !(await user.comparePassword(password))) {
      return next(new AppError('Invalid email or password', 401));
    }

    await ensureUserWorkspace(user._id);
    const token = signToken(user);

    return res.json({
      success: true,
      data: { token, user: user.toSafeJSON() },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/google', validate(googleSchema), async (req, res, next) => {
  try {
    const { name, email } = req.body;
    let user = await User.findOne({ email });
    if (!user) {
      user = await User.create({
        name,
        email,
        provider: 'google',
        isEmailVerified: true,
      });
    }
    await ensureUserWorkspace(user._id);
    const token = signToken(user);
    return res.json({
      success: true,
      data: { token, user: user.toSafeJSON() },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/forgot-password', validate(forgotSchema), async (req, res, next) => {
  try {
    const { email } = req.body;
    const user = await User.findOne({ email }).select('+otpCodeHash +otpExpiresAt');
    if (!user) {
      return res.json({
        success: true,
        message: 'If this email is registered, a 6-digit verification code has been issued.',
      });
    }

    const otp = String(crypto.randomInt(100000, 999999));
    user.otpCodeHash = await bcrypt.hash(otp, 10);
    user.otpExpiresAt = new Date(Date.now() + 10 * 60 * 1000);
    await user.save();

    return res.json({
      success: true,
      message: 'Verification OTP issued (valid for 10 minutes).',
      ...(process.env.NODE_ENV !== 'production' ? { devOtpPreview: otp } : {}),
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/verify-otp', validate(verifyOtpSchema), async (req, res, next) => {
  try {
    const { email, otp } = req.body;
    const user = await User.findOne({ email }).select('+otpCodeHash +otpExpiresAt');
    if (!user || !user.otpCodeHash || !user.otpExpiresAt || user.otpExpiresAt < new Date()) {
      return next(new AppError('OTP is invalid or has expired', 400));
    }
    const valid = await bcrypt.compare(otp, user.otpCodeHash);
    if (!valid) {
      return next(new AppError('Incorrect verification OTP', 400));
    }
    user.isEmailVerified = true;
    await user.save();
    return res.json({ success: true, message: 'OTP verified successfully' });
  } catch (err) {
    return next(err);
  }
});

router.post('/reset-password', validate(resetPasswordSchema), async (req, res, next) => {
  try {
    const { email, otp, newPassword } = req.body;
    const user = await User.findOne({ email }).select('+otpCodeHash +otpExpiresAt +passwordHash');
    if (!user || !user.otpCodeHash || !user.otpExpiresAt || user.otpExpiresAt < new Date()) {
      return next(new AppError('OTP is invalid or has expired', 400));
    }
    const valid = await bcrypt.compare(otp, user.otpCodeHash);
    if (!valid) {
      return next(new AppError('Incorrect verification OTP', 400));
    }
    user.passwordHash = await bcrypt.hash(newPassword, 12);
    user.otpCodeHash = undefined;
    user.otpExpiresAt = undefined;
    user.isEmailVerified = true;
    await user.save();
    return res.json({ success: true, message: 'Password updated successfully' });
  } catch (err) {
    return next(err);
  }
});

router.get('/me', authenticate, (req, res) => {
  res.json({ success: true, data: { user: req.user.toSafeJSON() } });
});

module.exports = router;
