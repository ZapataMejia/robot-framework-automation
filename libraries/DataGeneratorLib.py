"""Custom Robot Framework library for deterministic + random test-data generation.

Demonstrates two important Robot Framework patterns:

1. Exposing Python functions as Robot keywords via the `@keyword` decorator.
2. Using a `LIBRARY SCOPE` so the same instance is shared across the whole suite
   (allows deterministic seeding for reproducible runs).

Usage from a `.robot` file:

    *** Settings ***
    Library    libraries/DataGeneratorLib.py    seed=42

    *** Test Cases ***
    Register New User
        ${user}=    Generate User Profile
        Log    ${user}[email]
"""

from __future__ import annotations

import random
import string
from typing import Any

from faker import Faker
from robot.api.deco import keyword, library


@library(scope="SUITE", version="1.0.0")
class DataGeneratorLib:
    """Faker-backed data generator exposed as Robot Framework keywords."""

    ROBOT_LIBRARY_DOC_FORMAT = "ROBOT"

    def __init__(self, locale: str = "en_US", seed: int | None = None) -> None:
        self._faker = Faker(locale)
        if seed is not None:
            Faker.seed(int(seed))
            random.seed(int(seed))

    @keyword("Generate User Profile")
    def generate_user_profile(self) -> dict[str, Any]:
        """Returns a realistic user profile dictionary.

        Keys: `first_name`, `last_name`, `email`, `username`, `password`,
        `phone`, `address`, `city`, `zipcode`, `country`.
        """
        first_name = self._faker.first_name()
        last_name = self._faker.last_name()
        return {
            "first_name": first_name,
            "last_name": last_name,
            "email": self._faker.unique.email(),
            "username": f"{first_name.lower()}.{last_name.lower()}",
            "password": self.generate_strong_password(),
            "phone": self._faker.phone_number(),
            "address": self._faker.street_address(),
            "city": self._faker.city(),
            "zipcode": self._faker.postcode(),
            "country": self._faker.country(),
        }

    @keyword("Generate Strong Password")
    def generate_strong_password(self, length: int | str = 16) -> str:
        """Generates a password that mixes upper/lower/digit/symbol characters.

        Robot Framework passes all arguments as strings by default, so the `length`
        parameter is normalised to `int` before use.
        """
        size = int(length)
        if size < 8:
            raise ValueError("Password length must be >= 8 to satisfy common policies.")
        alphabet = string.ascii_letters + string.digits + "!@#$%^&*"
        while True:
            candidate = "".join(random.choice(alphabet) for _ in range(size))
            if (
                any(c.islower() for c in candidate)
                and any(c.isupper() for c in candidate)
                and any(c.isdigit() for c in candidate)
                and any(c in "!@#$%^&*" for c in candidate)
            ):
                return candidate

    @keyword("Generate Random Email")
    def generate_random_email(self, domain: str = "example.com") -> str:
        """Generates a random email on the provided domain (default: example.com)."""
        local = self._faker.user_name()
        suffix = "".join(random.choices(string.digits, k=4))
        return f"{local}.{suffix}@{domain}"

    @keyword("Generate Product Payload")
    def generate_product_payload(self) -> dict[str, Any]:
        """Returns a product dictionary suitable for POSTing to a CRUD API."""
        return {
            "title": self._faker.catch_phrase(),
            "body": self._faker.text(max_nb_chars=200),
            "userId": random.randint(1, 10),
        }

    @keyword("Mask Sensitive Value")
    def mask_sensitive_value(self, value: str, visible: int | str = 4) -> str:
        """Masks a secret for logs, leaving only the last N characters visible."""
        visible_count = int(visible)
        if len(value) <= visible_count:
            return "*" * len(value)
        return "*" * (len(value) - visible_count) + value[-visible_count:]
