const express = require('express');
const Notification = require('../models/Notification');
const { authenticate } = require('../middleware/auth');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

router.get('/', authenticate, async (req, res, next) => {
  try {
    const { category } = req.query;
    const filter = { user: req.user._id };
    if (category && category !== 'All') filter.category = category;

    const notifications = await Notification.find(filter).sort({ createdAt: -1 });
    return res.json({
      success: true,
      data: {
        masterEnabled: req.user.notificationPrefs.masterEnabled,
        preferences: req.user.notificationPrefs,
        notifications,
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.patch('/read-all', authenticate, async (req, res, next) => {
  try {
    await Notification.updateMany({ user: req.user._id, isRead: false }, { isRead: true });
    return res.json({ success: true, message: 'All notifications marked read' });
  } catch (err) {
    return next(err);
  }
});

router.patch('/:id/read', authenticate, async (req, res, next) => {
  try {
    const notif = await Notification.findOneAndUpdate(
      { _id: req.params.id, user: req.user._id },
      { isRead: true },
      { new: true }
    );
    if (!notif) return next(new AppError('Notification not found', 404));
    return res.json({ success: true, data: notif });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
