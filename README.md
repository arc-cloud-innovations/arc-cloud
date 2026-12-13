# Weather CLI

A tiny command‑line interface (CLI) written in Python that fetches the current weather for a given city using the **OpenWeatherMap** API.

## Features

- Simple, zero‑configuration CLI.
- Uses `argparse` for a clean interface.
- Handles missing API keys and network errors gracefully.
- Fully unit‑tested (see `tests/`).

## Prerequisites

- Python 3.8+.
- An OpenWeatherMap API key. Sign up for a free key at https://openweathermap.org/api.

## Installation

```bash
# Clone the repository (replace with your own URL if needed)
git clone https://github.com/your‑org/arc-cloud.git
cd arc-cloud

# (Optional) Create a virtual environment
python -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt  # you may need to create this file; the only runtime dep is `requests`
```

If you don't have a `requirements.txt`, you can install the single dependency directly:

```bash
pip install requests
```

## Usage

You can provide the API key either via the `--api-key` flag or by setting the `OWM_API_KEY` environment variable.

```bash
# Using an environment variable
export OWM_API_KEY=your_api_key_here
python -m src.weather London

# Or passing the key on the command line
python -m src.weather Paris --api-key your_api_key_here
```

Typical output looks like:

```
Weather for London:
  Temperature: 12.3 °C
  Condition: Clouds (overcast clouds)
```

## Running the Tests

The project uses the standard library `unittest` framework.

```bash
python -m unittest discover -s tests
```

All tests should pass, confirming that the CLI parses arguments correctly and that the weather‑fetching logic behaves as expected (the network calls are mocked in the test suite).

## License

This project is licensed under the MIT License – see the `LICENSE` file for details.
