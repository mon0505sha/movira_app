const express = require('express');
const { z } = require('zod');
const FolkDance = require('../models/FolkDance');
const Video = require('../models/Video');
const { authenticate, authorize } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const { AppError } = require('../middleware/errorHandler');

const router = express.Router();

const querySchema = z.object({
  q: z.string().trim().max(120).optional(),
  country: z.string().trim().max(60).optional(),
  state: z.string().trim().max(60).optional(),
  region: z.string().trim().max(60).optional(),
  category: z.string().trim().max(60).optional(),
  level: z.enum(['Beginner', 'Intermediate', 'Advanced']).optional(),
  featured: z.enum(['true', 'false']).optional(),
});

router.get('/', validate(querySchema, 'query'), async (req, res, next) => {
  try {
    const { q, country, state, region, category, level, featured } = req.query;
    const filter = {};
    if (country && country !== 'All') filter.country = country;
    if (state && state !== 'All') filter.state = state;
    if (region && region !== 'All') filter.region = region;
    if (category && category !== 'All') filter.category = category;
    if (level) filter.level = level;
    if (featured === 'true') filter.isFeatured = true;

    if (q) {
      const rx = new RegExp(q.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'i');
      filter.$or = [
        { name: rx },
        { country: rx },
        { state: rx },
        { region: rx },
        { category: rx },
        { culture: rx },
        { costume: rx },
        { music: rx },
        { instruments: rx },
      ];
    }

    const dances = await FolkDance.find(filter)
      .populate('relatedDances', 'slug name country countryFlag region level')
      .sort({ isFeatured: -1, name: 1 });

    return res.json({ success: true, count: dances.length, data: dances });
  } catch (err) {
    return next(err);
  }
});

router.get('/india/state-wise', async (_req, res, next) => {
  try {
    const dances = await FolkDance.find({ country: 'India' }).sort({ state: 1, name: 1 });
    const grouped = {};
    for (const d of dances) {
      if (!grouped[d.state]) grouped[d.state] = [];
      grouped[d.state].push(d);
    }
    return res.json({ success: true, total: dances.length, data: grouped });
  } catch (err) {
    return next(err);
  }
});

router.get('/world', async (_req, res, next) => {
  try {
    const dances = await FolkDance.find({ country: { $ne: 'India' } }).sort({
      country: 1,
      name: 1,
    });
    return res.json({ success: true, count: dances.length, data: dances });
  } catch (err) {
    return next(err);
  }
});

router.get('/:slug', async (req, res, next) => {
  try {
    const dance = await FolkDance.findOne({ slug: req.params.slug.toLowerCase() }).populate(
      'relatedDances',
      'slug name country countryFlag region level gradientColors artworkKey'
    );
    if (!dance) {
      return next(new AppError('Folk dance not found', 404));
    }
    const videos = await Video.find({ dance: dance._id });
    return res.json({ success: true, data: { dance, videos } });
  } catch (err) {
    return next(err);
  }
});

router.post('/', authenticate, authorize('admin', 'moderator'), async (req, res, next) => {
  try {
    const created = await FolkDance.create(req.body);
    return res.status(201).json({ success: true, data: created });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
