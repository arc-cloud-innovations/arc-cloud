# """Weather CLI tool.

Fetches current weather for a given city using the OpenWeatherMap API.
"""

import argparse
import os
import sys
import requests


def fetch_weather(city: str, api_key: str) -> dict:
    """Fetch current weather data for *city*.

    Args:
        city: Name of the city.
        api_key: OpenWeatherMap API key.

    Returns:
        Parsed JSON response from the API.

    Raises:
        RuntimeError: If the request fails or the API returns an error.
    """
    url = "https://api.openweathermap.org/data/2.5/weather"
    params = {"q": city, "appid": api_key, "units": "metric"}
    try:
        resp = requests.get(url, params=params, timeout=10)
        resp.raise_for_status()
    except requests.RequestException as exc:
        raise RuntimeError(f"Failed to fetch weather data: {exc}") from exc

    data = resp.json()
    if data.get("cod") != 200:
        raise RuntimeError(f"API error: {data.get('message', 'unknown error')}")
    return data


def format_weather(data: dict) -> str:
    """Return a human‑readable string from the API response."""
    name = data.get("name", "Unknown location")
    main = data.get("weather", [{}])[0].get("main", "N/A")
    description = data.get("weather", [{}])[0].get("description", "N/A")
    temp = data.get("main", {}).get("temp", "N/A")
    return (
        f"Weather for {name}:\n"
        f"  Temperature: {temp} °C\n"
        f"  Condition: {main} ({description})"
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Simple weather CLI")
    parser.add_argument(
        "city", help="Name of the city to retrieve weather for"
    )
    parser.add_argument(
        "--api-key",
        help="OpenWeatherMap API key (defaults to OWM_API_KEY env var)",
    )
    return parser


def main(argv=None) -> None:
    parser = build_parser()
    args = parser.parse_args(argv)

    api_key = args.api_key or os.getenv("OWM_API_KEY")
    if not api_key:
        parser.error(
            "API key not provided. Use --api-key or set the OWM_API_KEY environment variable."
        )

    try:
        data = fetch_weather(args.city, api_key)
        print(format_weather(data))
    except RuntimeError as err:
        print(err, file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
