import pytest
from src.core import greet

def test_greet_returns_correct_message():
    assert greet("Alice") == "Hello, Alice!"

def test_greet_raises_type_error_on_non_string():
    with pytest.raises(TypeError):
        greet(123)