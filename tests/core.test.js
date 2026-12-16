/**
 * Simple test runner for the core module.
 * This file uses plain Node assertions to avoid extra dependencies.
 */

const assert = require('assert');
const { greet } = require('../src/core/core');

function runTests() {
  console.log('Running core module tests...');

  // Test greet function
  const result = greet('Test');
  const expected = 'Hello, Test! Welcome to arc-cloud.';
  assert.strictEqual(result, expected, `greet() should return "${expected}"`);

  console.log('All core tests passed.');
}

// Execute tests if this file is run directly
if (require.main === module) {
  runTests();
}