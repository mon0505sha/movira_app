const mongoose = require('mongoose');

const collectionItemSchema = new mongoose.Schema(
  {
    itemType: {
      type: String,
      enum: ['Dance', 'Video', 'Tutorial', 'Article', 'Fact'],
      required: true,
    },
    title: { type: String, required: true, trim: true },
    subtitle: { type: String, default: '', trim: true },
    dance: { type: mongoose.Schema.Types.ObjectId, ref: 'FolkDance' },
    video: { type: mongoose.Schema.Types.ObjectId, ref: 'Video' },
    addedAt: { type: Date, default: Date.now },
  },
  { _id: true }
);

const collectionSchema = new mongoose.Schema(
  {
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    name: { type: String, required: true, trim: true, maxlength: 80 },
    items: { type: [collectionItemSchema], default: [] },
    syncedAt: { type: Date, default: Date.now },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Collection', collectionSchema);
