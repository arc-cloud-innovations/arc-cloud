import os
import sys
import io
import unittest
from unittest.mock import patch, MagicMock

# Ensure the src directory is on the import path
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), "..")))

import requests
from src import weather


class FetchWeatherTest(unittest.TestCase):
    @patch("src.weather.requests.get")
    def test_fetch_weather_success(self, mock_get):
        mock_resp = MagicMock()
        mock_resp.raise_for_status.return_value = None
        mock_resp.json.return_value = {
            "cod": 200,
            "name": "London",
            "weather": [{"main": "Clouds", "description": "overcast clouds"}],
            "main": {"temp": 15.0},
        }
        mock_get.return_value = mock_resp

        result = weather.fetch_weather("London", "dummy_key")
        self.assertEqual(result["name"], "London")
        self.assertEqual(result["main"]["temp"], 15.0)

    @patch("src.weather.requests.get")
    def test_fetch_weather_api_error(self, mock_get):
        mock_resp = MagicMock()
        mock_resp.raise_for_status.side_effect = requests.HTTPError("404")
        mock_get.return_value = mock_resp

        with self.assertRaises(RuntimeError) as ctx:
            weather.fetch_weather("Nowhere", "dummy_key")
        self.assertIn("Failed to fetch weather data", str(ctx.exception))


class CLITest(unittest.TestCase):
    @patch("src.weather.fetch_weather")
    def test_cli_output(self, mock_fetch):
        mock_fetch.return_value = {
            "name": "Paris",
            "weather": [{"main": "Clear", "description": "clear sky"}],
            "main": {"temp": 22.5},
        }

        test_args = ["prog", "Paris"]
        with patch.object(sys, "argv", test_args):
            captured_out = io.StringIO()
            sys_stdout = sys.stdout
            sys.stdout = captured_out
            try:
                weather.main()
            finally:
                sys.stdout = sys_stdout

        output = captured_out.getvalue()
        self.assertIn("Weather for Paris", output)
        self.assertIn("Temperature: 22.5", output)


if __name__ == "__main__":
    unittest.main()
