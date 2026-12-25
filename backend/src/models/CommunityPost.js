const mongoose = require('mongoose');

const commentSchema = new mongoose.Schema(
  {
    author: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
    authorName: { type: String, required: true, trim: true },
    text: { type: String, required: true, trim: true, maxlength: 600 },
  },
  { timestamps: true }
);

const communityPostSchema = new mongoose.Schema(
  {
    author: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    authorName: { type: String, required: true, trim: true },
    category: {
      type: String,
      enum: ['Discovery', 'Cultural Knowledge', 'Learning Experience'],
      required: true,
    },
    danceTag: { type: String, required: true, trim: true, maxlength: 80 },
    content: { type: String, required: true, trim: true, maxlength: 1200 },
    visibility: {
      type: String,
      enum: ['Public', 'Followers', 'Private'],
      default: 'Public',
    },
    likes: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    bookmarkedBy: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    reportedBy: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    isHiddenByModeration: { type: Boolean, default: false },
    comments: { type: [commentSchema], default: [] },
  },
  { timestamps: true }
);

module.exports = mongoose.model('CommunityPost', communityPostSchema);
