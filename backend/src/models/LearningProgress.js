const mongoose = require('mongoose');

const learningProgressSchema = new mongoose.Schema(
  {
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      unique: true,
      index: true,
    },
    exploredDances: [
      { type: mongoose.Schema.Types.ObjectId, ref: 'FolkDance' },
    ],
    favouriteDances: [
      { type: mongoose.Schema.Types.ObjectId, ref: 'FolkDance' },
    ],
    bookmarkedVideos: [
      { type: mongoose.Schema.Types.ObjectId, ref: 'Video' },
    ],
    videoProgressSeconds: {
      type: Map,
      of: Number,
      default: {},
    },
    completedTutorialSteps: {
      type: Map,
      of: [Number],
      default: {},
    },
    offlineDownloadedDances: [
      { type: mongoose.Schema.Types.ObjectId, ref: 'FolkDance' },
    ],
    unlockedBadges: {
      type: [String],
      default: ['first_spin'],
    },
    streakDays: { type: Number, default: 1, min: 0 },
    totalMinutes: { type: Number, default: 0, min: 0 },
    weeklyMinutes: {
      type: [Number],
      default: [0, 0, 0, 0, 0, 0, 0],
    },
    lastActiveDate: { type: Date, default: Date.now },
  },
  { timestamps: true }
);

module.exports = mongoose.model('LearningProgress', learningProgressSchema);
