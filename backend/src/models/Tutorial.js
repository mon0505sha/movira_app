const mongoose = require('mongoose');

const tutorialSchema = new mongoose.Schema(
  {
    dance: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'FolkDance',
      required: true,
      index: true,
    },
    level: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      required: true,
      index: true,
    },
    stepIndex: { type: Number, required: true, min: 0 },
    title: { type: String, required: true, trim: true },
    description: { type: String, required: true, trim: true },
    practiceInstruction: { type: String, required: true, trim: true },
    bpm: { type: Number, required: true, min: 40, max: 240 },
    video: { type: mongoose.Schema.Types.ObjectId, ref: 'Video' },
  },
  { timestamps: true }
);

tutorialSchema.index({ dance: 1, stepIndex: 1 }, { unique: true });

module.exports = mongoose.model('Tutorial', tutorialSchema);
