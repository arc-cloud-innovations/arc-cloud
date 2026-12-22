# Arc Cloud

This repository contains a minimal scaffold for the Arc-Cloud project, including a Node.js core module, a simple front‑end, and a Python package layout.

## Project Structure

- **src/** – JavaScript source files.
  - `core/core.js` – Core utilities (e.g., greeting function).
  - `index.js` – Entry point that demonstrates usage of the core module.
- **public/** – Static HTML entry point for the front‑end.
- **app/** – Python package scaffold.
  - `src/` – Python source code.
  - `tests/` – Python tests.
- **index.html** – Main landing page for the web UI.
- **package.json** – Node.js package configuration.
- **pyproject.toml** – Python package configuration.

## Getting Started

### Node.js

1. Install dependencies:
   ```bash
   npm install
   ```
2. Run the development server:
   ```bash
   npm start
   ```
   This will serve the project using `live-server`.

### Python

1. Install the package in editable mode:
   ```bash
   pip install -e .
   ```
2. Run tests:
   ```bash
   pytest
   ```

## Scripts

- `npm start` – Starts a live‑server serving the project root.

## License

MIT License.
