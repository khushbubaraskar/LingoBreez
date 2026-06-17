const { words } = require('../data/words.data');

/**
 * GET /words
 * Returns the full word catalog used by the Flutter app's "Add Word"
 * suggestion chips, per the assignment's "retrieve all words from the
 * GET words API, then save it" flow.
 */
function getWords(req, res) {
  res.status(200).json(words);
}

module.exports = { getWords };
