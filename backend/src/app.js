const express = require('express');
const cors = require('cors');

const wordsRoutes = require('./routes/words.routes');
const { notFound } = require('./middlewares/notFound');
const { errorHandler } = require('./middlewares/errorHandler');

/**
 * Builds the Express app. Separated from `server.js` so the app object
 * itself can be imported and exercised in tests without binding a port.
 */
function createApp() {
  const app = express();

  app.use(
    cors({
      origin: process.env.CORS_ORIGIN ? process.env.CORS_ORIGIN.split(',') : '*',
    }),
  );
  app.use(express.json());

  app.get('/health', (req, res) => res.status(200).json({ status: 'ok' }));

  app.use('/words', wordsRoutes);

  app.use(notFound);
  app.use(errorHandler);

  return app;
}

module.exports = { createApp };
