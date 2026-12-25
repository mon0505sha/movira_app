require('dotenv').config();
const { createApp } = require('./app');
const { connectDB, disconnectDB } = require('./config/db');

const PORT = Number(process.env.PORT) || 5000;
const MONGODB_URI =
  process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/movira_prod';

async function start() {
  await connectDB(MONGODB_URI);
  const app = createApp();
  const server = app.listen(PORT, () => {
    console.log(`[MOVIRA API] Listening on http://localhost:${PORT}/api/v1`);
  });

  const shutdown = async (signal) => {
    console.log(`[MOVIRA API] ${signal} received, shutting down gracefully...`);
    server.close(async () => {
      await disconnectDB();
      process.exit(0);
    });
  };

  process.on('SIGINT', () => shutdown('SIGINT'));
  process.on('SIGTERM', () => shutdown('SIGTERM'));
}

start().catch((err) => {
  console.error('[MOVIRA API] Failed to start:', err);
  process.exit(1);
});
