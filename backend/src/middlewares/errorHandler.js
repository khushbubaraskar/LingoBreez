/**
 * Centralized error handler. Any `next(err)` call or thrown error inside
 * an async route eventually lands here, so error response shape stays
 * consistent across the whole API.
 */
// eslint-disable-next-line no-unused-vars
function errorHandler(err, req, res, next) {
  console.error(err);
  const statusCode = err.statusCode || 500;
  res.status(statusCode).json({
    error: err.name || 'InternalServerError',
    message: err.message || 'Something went wrong.',
  });
}

module.exports = { errorHandler };
