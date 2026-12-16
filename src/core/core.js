/**
 * Core module for the arc-cloud project.
 * Provides basic utilities that can be expanded with cloud‑specific logic.
 */

/**
 * Returns a greeting string.
 *
 * @param {string} name - Name to greet.
 * @returns {string} Greeting message.
 */
function greet(name) {
  return `Hello, ${name}! Welcome to arc-cloud.`;
}

module.exports = { greet };