const mongoose = require('mongoose');

const quizQuestionSchema = new mongoose.Schema(
  {
    level: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      required: true,
      index: true,
    },
    topic: {
      type: String,
      enum: [
        'History',
        'States & Countries',
        'Costumes',
        'Instruments',
        'Cultural Traditions',
      ],
      required: true,
    },
    question: { type: String, required: true, trim: true, unique: true },
    options: {
      type: [String],
      validate: {
        validator: (arr) => Array.isArray(arr) && arr.length === 4,
        message: 'Each quiz question must have exactly 4 options.',
      },
      required: true,
    },
    correctIndex: { type: Number, required: true, min: 0, max: 3 },
    explanation: { type: String, required: true, trim: true },
  },
  { timestamps: true }
);

module.exports = mongoose.model('QuizQuestion', quizQuestionSchema);
