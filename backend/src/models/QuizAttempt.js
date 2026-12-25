const mongoose = require('mongoose');

const quizAttemptSchema = new mongoose.Schema(
  {
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    level: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      required: true,
    },
    score: { type: Number, required: true, min: 0 },
    correctCount: { type: Number, required: true, min: 0 },
    totalCount: { type: Number, required: true, min: 1 },
    bestStreak: { type: Number, default: 0, min: 0 },
    unlockedBadges: { type: [String], default: [] },
  },
  { timestamps: true }
);

module.exports = mongoose.model('QuizAttempt', quizAttemptSchema);
