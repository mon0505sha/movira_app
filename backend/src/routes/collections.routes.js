const express = require('express');
const { z } = require('zod');
const Collection = require('../models/Collection');
const FolkDance = require('../models/FolkDance');
const LearningProgress = require('../models/LearningProgress');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const createCollectionSchema = z.object({
  name: z.string().trim().min(1).max(80),
});

const renameCollectionSchema = z.object({
  name: z.string().trim().min(1).max(80),
});

const addItemSchema = z.object({
  itemType: z.enum(['Dance', 'Video', 'Tutorial', 'Article', 'Fact']),
  title: z.string().trim().min(1).max(140),
  subtitle: z.string().trim().max(300).optional(),
  danceSlug: z.string().trim().optional(),
  videoId: z.string().trim().optional(),
});

router.get('/', authenticate, async (req, res, next) => {
  try {
    const [collections, progress] = await Promise.all([
      Collection.find({ user: req.user._id })
        .populate('items.dance', 'slug name country countryFlag origin category')
        .sort({ createdAt: 1 }),
      LearningProgress.findOne({ user: req.user._id }).populate(
        'favouriteDances',
        'slug name country countryFlag origin category'
      ),
    ]);

    return res.json({
      success: true,
      data: {
        collections,
        favourites: progress?.favouriteDances ?? [],
        syncedAt: new Date(),
      },
    });
  } catch (err) {
    return next(err);
  }
});

router.post('/', authenticate, validate(createCollectionSchema), async (req, res, next) => {
  try {
    const col = await Collection.create({
      user: req.user._id,
      name: req.body.name,
      items: [],
      syncedAt: new Date(),
    });
    return res.status(201).json({ success: true, data: col });
  } catch (err) {
    return next(err);
  }
});

router.patch('/:id', authenticate, validate(renameCollectionSchema), async (req, res, next) => {
  try {
    const col = await Collection.findOneAndUpdate(
      { _id: req.params.id, user: req.user._id },
      { name: req.body.name, syncedAt: new Date() },
      { new: true }
    );
    if (!col) return next(new AppError('Collection not found', 404));
    return res.json({ success: true, data: col });
  } catch (err) {
    return next(err);
  }
});

router.post('/:id/items', authenticate, validate(addItemSchema), async (req, res, next) => {
  try {
    const col = await Collection.findOne({ _id: req.params.id, user: req.user._id });
    if (!col) return next(new AppError('Collection not found', 404));

    let danceId;
    if (req.body.danceSlug) {
      const dance = await FolkDance.findOne({ slug: req.body.danceSlug.toLowerCase() });
      if (dance) danceId = dance._id;
    }

    col.items.unshift({
      itemType: req.body.itemType,
      title: req.body.title,
      subtitle: req.body.subtitle || '',
      dance: danceId,
      video: req.body.videoId || undefined,
    });
    col.syncedAt = new Date();
    await col.save();

    return res.status(201).json({ success: true, data: col });
  } catch (err) {
    return next(err);
  }
});

router.delete('/:id/items/:itemId', authenticate, async (req, res, next) => {
  try {
    const col = await Collection.findOne({ _id: req.params.id, user: req.user._id });
    if (!col) return next(new AppError('Collection not found', 404));

    col.items.pull({ _id: req.params.itemId });
    col.syncedAt = new Date();
    await col.save();

    return res.json({ success: true, data: col });
  } catch (err) {
    return next(err);
  }
});

router.post('/favourites/:danceSlug', authenticate, async (req, res, next) => {
  try {
    const dance = await FolkDance.findOne({ slug: req.params.danceSlug.toLowerCase() });
    if (!dance) return next(new AppError('Folk dance not found', 404));

    let progress = await LearningProgress.findOne({ user: req.user._id });
    if (!progress) progress = await LearningProgress.create({ user: req.user._id });

    const exists = progress.favouriteDances.some((id) => id.equals(dance._id));
    if (exists) {
      progress.favouriteDances.pull(dance._id);
    } else {
      progress.favouriteDances.push(dance._id);
    }
    await progress.save();

    return res.json({
      success: true,
      data: { saved: !exists, favouriteDances: progress.favouriteDances },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
