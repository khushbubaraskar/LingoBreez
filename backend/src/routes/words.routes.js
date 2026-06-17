const express = require('express');
const { getWords } = require('../controllers/words.controller');

const router = express.Router();

// GET /words — returns the shared word catalog.
router.get('/', getWords);

module.exports = router;
