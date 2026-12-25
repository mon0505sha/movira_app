const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const compression = require('compression');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');
const mongoose = require('mongoose');

const authRoutes = require('./routes/auth.routes');
const profileRoutes = require('./routes/profile.routes');
const dancesRoutes = require('./routes/dances.routes');
const videosRoutes = require('./routes/videos.routes');
const tutorialsRoutes = require('./routes/tutorials.routes');
const quizzesRoutes = require('./routes/quizzes.routes');
const collectionsRoutes = require('./routes/collections.routes');
const progressRoutes = require('./routes/progress.routes');
const notificationsRoutes = require('./routes/notifications.routes');
const communityRoutes = require('./routes/community.routes');
const assistantRoutes = require('./routes/assistant.routes');
const { notFoundHandler, errorHandler } = require('./middleware/errorHandler');

function createApp() {
  const app = express();

  app.use(helmet());
  app.use(compression());

  const allowedOrigins = (process.env.CORS_ORIGIN || '*')
    .split(',')
    .map((s) => s.trim())
    .filter(Boolean);

  app.use(
    cors({
      origin: allowedOrigins.includes('*') ? true : allowedOrigins,
      credentials: true,
    })
  );

  app.use(express.json({ limit: '1mb' }));
  app.use(express.urlencoded({ extended: true, limit: '1mb' }));

  if (process.env.NODE_ENV !== 'test') {
    app.use(morgan('combined'));
  }

  const apiLimiter = rateLimit({
    windowMs: 15 * 60 * 1000,
    max: 300,
    standardHeaders: true,
    legacyHeaders: false,
    message: {
      success: false,
      error: { message: 'Too many requests, please try again shortly.' },
    },
  });

  const authLimiter = rateLimit({
    windowMs: 15 * 60 * 1000,
    max: 30,
    standardHeaders: true,
    legacyHeaders: false,
    message: {
      success: false,
      error: { message: 'Too many authentication attempts, please wait 15 minutes.' },
    },
  });

  app.use('/api', apiLimiter);
  app.use('/api/v1/auth', authLimiter);

  app.get('/api/v1/health', (_req, res) => {
    const dbState = mongoose.connection.readyState === 1 ? 'connected' : 'disconnected';
    res.json({
      success: true,
      service: 'movira-backend',
      database: dbState,
      timestamp: new Date().toISOString(),
    });
  });

  app.use('/api/v1/auth', authRoutes);
  app.use('/api/v1/profile', profileRoutes);
  app.use('/api/v1/dances', dancesRoutes);
  app.use('/api/v1/videos', videosRoutes);
  app.use('/api/v1/tutorials', tutorialsRoutes);
  app.use('/api/v1/quizzes', quizzesRoutes);
  app.use('/api/v1/collections', collectionsRoutes);
  app.use('/api/v1/progress', progressRoutes);
  app.use('/api/v1/notifications', notificationsRoutes);
  app.use('/api/v1/community', communityRoutes);
  app.use('/api/v1/assistant', assistantRoutes);

  app.use(notFoundHandler);
  app.use(errorHandler);

  return app;
}

module.exports = { createApp };
