"""
Core module for the Arc-Cloud project scaffold.

This module provides a simple example function that can be expanded
to implement the main business logic of the application.
"""

def greet(name: str) -> str:
    """
    Return a friendly greeting for the given name.

    Parameters
    ----------
    name : str
        The name of the person to greet.

    Returns
    -------
    str
        A greeting message.
    """
    if not isinstance(name, str):
        raise TypeError("name must be a string")
    return f"Hello, {name}!"