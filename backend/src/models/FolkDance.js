const mongoose = require('mongoose');

const danceStepSchema = new mongoose.Schema(
  {
    title: { type: String, required: true, trim: true },
    description: { type: String, required: true, trim: true },
  },
  { _id: false }
);

const folkDanceSchema = new mongoose.Schema(
  {
    slug: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
      trim: true,
      index: true,
    },
    name: { type: String, required: true, trim: true },
    country: { type: String, required: true, trim: true, index: true },
    countryFlag: { type: String, default: '🌍' },
    state: { type: String, required: true, trim: true, index: true },
    region: { type: String, required: true, trim: true, index: true },
    category: { type: String, required: true, trim: true, index: true },
    culture: { type: String, required: true, trim: true },
    costume: { type: String, required: true, trim: true },
    costumeDetails: { type: String, required: true, trim: true },
    music: { type: String, required: true, trim: true },
    instruments: { type: [String], default: [] },
    origin: { type: String, required: true, trim: true },
    geoLocation: { type: String, required: true, trim: true },
    shortDescription: { type: String, required: true, trim: true },
    level: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      required: true,
      index: true,
    },
    duration: { type: String, required: true },
    bpm: { type: Number, required: true, min: 40, max: 240 },
    rating: { type: Number, default: 4.8, min: 0, max: 5 },
    isFeatured: { type: Boolean, default: false },
    artworkKey: { type: String, default: 'lotus' },
    gradientColors: { type: [String], default: ['#4C1D95', '#7C3AED'] },
    story: { type: String, required: true },
    history: { type: String, required: true },
    culturalSignificance: { type: String, required: true },
    performanceStyle: { type: String, required: true },
    interestingFacts: { type: [String], default: [] },
    kathakComparison: { type: String },
    musicNote: { type: String, required: true },
    steps: { type: [danceStepSchema], default: [] },
    relatedDances: [{ type: mongoose.Schema.Types.ObjectId, ref: 'FolkDance' }],
  },
  { timestamps: true }
);

folkDanceSchema.index({
  name: 'text',
  country: 'text',
  state: 'text',
  region: 'text',
  category: 'text',
  culture: 'text',
  costume: 'text',
  music: 'text',
});

module.exports = mongoose.model('FolkDance', folkDanceSchema);
