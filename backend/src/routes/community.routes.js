const express = require('express');
const { z } = require('zod');
const CommunityPost = require('../models/CommunityPost');
const { authenticate, optionalAuth } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const postSchema = z.object({
  category: z.enum(['Discovery', 'Cultural Knowledge', 'Learning Experience']),
  danceTag: z.string().trim().min(2).max(80),
  content: z.string().trim().min(4).max(1200),
  visibility: z.enum(['Public', 'Followers', 'Private']).optional(),
});

const commentSchema = z.object({
  text: z.string().trim().min(1).max(600),
});

router.get('/', optionalAuth, async (req, res, next) => {
  try {
    const filter = { isHiddenByModeration: false };
    if (req.query.category && req.query.category !== 'All') {
      filter.category = req.query.category;
    }
    if (!req.user) {
      filter.visibility = 'Public';
    } else {
      filter.$or = [{ visibility: { $in: ['Public', 'Followers'] } }, { author: req.user._id }];
    }

    const posts = await CommunityPost.find(filter).sort({ createdAt: -1 }).limit(50);
    return res.json({ success: true, count: posts.length, data: posts });
  } catch (err) {
    return next(err);
  }
});

router.post('/', authenticate, validate(postSchema), async (req, res, next) => {
  try {
    const post = await CommunityPost.create({
      author: req.user._id,
      authorName: req.user.name,
      category: req.body.category,
      danceTag: req.body.danceTag,
      content: req.body.content,
      visibility: req.body.visibility || req.user.privacyPrefs.defaultPostVisibility,
    });
    return res.status(201).json({ success: true, data: post });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/like', authenticate, async (req, res, next) => {
  try {
    const post = await CommunityPost.findById(req.params.id);
    if (!post) return next(new AppError('Post not found', 404));

    const liked = post.likes.some((id) => id.equals(req.user._id));
    if (liked) post.likes.pull(req.user._id);
    else post.likes.push(req.user._id);
    await post.save();

    return res.json({ success: true, data: { liked: !liked, likesCount: post.likes.length } });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/comments', authenticate, validate(commentSchema), async (req, res, next) => {
  try {
    const post = await CommunityPost.findById(req.params.id);
    if (!post) return next(new AppError('Post not found', 404));

    post.comments.push({
      author: req.user._id,
      authorName: req.user.name,
      text: req.body.text,
    });
    await post.save();

    return res.status(201).json({ success: true, data: post.comments });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/report', authenticate, async (req, res, next) => {
  try {
    const post = await CommunityPost.findById(req.params.id);
    if (!post) return next(new AppError('Post not found', 404));

    if (!post.reportedBy.some((id) => id.equals(req.user._id))) {
      post.reportedBy.push(req.user._id);
      if (post.reportedBy.length >= 3) post.isHiddenByModeration = true;
      await post.save();
    }
    return res.json({ success: true, message: 'Post flagged for moderation review' });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
