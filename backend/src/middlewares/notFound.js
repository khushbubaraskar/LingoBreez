/**
 * Catches any request that didn't match a defined route and returns a
 * consistent JSON 404 instead of Express's default HTML error page.
 */
function notFound(req, res, next) {
  res.status(404).json({
    error: 'Not Found',
    message: `Route ${req.method} ${req.originalUrl} does not exist.`,
  });
}

module.exports = { notFound };
