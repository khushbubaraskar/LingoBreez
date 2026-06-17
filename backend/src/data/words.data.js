/**
 * In-memory word catalog backing GET /words.
 *
 * Kept in its own module (rather than inline in the controller) so the
 * data source is a one-line swap away from a real database later —
 * the controller and routes never need to change.
 */
const words = [
  { id: '1', word: 'Apple', meaning: 'A fruit', translation: 'Manzana' },
  { id: '2', word: 'Beautiful', meaning: 'Pleasing to look at', translation: 'Hermosa' },
  { id: '3', word: 'Journey', meaning: 'An act of traveling', translation: 'Viaje' },
  { id: '4', word: 'Brave', meaning: 'Ready to face danger', translation: 'Valiente' },
  { id: '5', word: 'Whisper', meaning: 'To speak very softly', translation: 'Susurro' },
];

module.exports = { words };
