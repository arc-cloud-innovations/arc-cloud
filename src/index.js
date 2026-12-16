/**
 * Entry point for the arc-cloud application.
 * It imports the core module and demonstrates a simple usage.
 */

const { greet } = require('./core/core');

function main() {
  const message = greet('Arc Cloud');
  console.log(message);
}

if (require.main === module) {
  main();
}

module.exports = { main };