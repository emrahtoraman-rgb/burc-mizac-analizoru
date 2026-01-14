import { test } from 'node:test';
import assert from 'node:assert/strict';
import { scoreBurc } from '../src/scoring_engine.js';

test('scoreBurc basic ranking', () => {
  const pool = [{ id: 'Q1', pos_tags: ['Koc'], weight: 1 }];
  const result = scoreBurc([{ id: 'Q1', answer: 'E' }], pool);
  assert.equal(result.top3[0].burc, 'Koc');
});
