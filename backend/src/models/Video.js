const mongoose = require('mongoose');

const videoSchema = new mongoose.Schema(
  {
    dance: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'FolkDance',
      required: true,
      index: true,
    },
    title: { type: String, required: true, trim: true },
    category: {
      type: String,
      enum: ['Performance', 'Tutorial', 'Demonstration'],
      required: true,
      index: true,
    },
    channel: { type: String, required: true, trim: true },
    licenseNote: {
      type: String,
      default: 'Official Cultural / Educational Archive',
    },
    youtubeVideoId: { type: String, trim: true },
    youtubeSearchUrl: { type: String, required: true, trim: true },
    duration: { type: String, required: true },
    durationSeconds: { type: Number, required: true, min: 10 },
    subtitles: { type: [String], default: [] },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Video', videoSchema);
