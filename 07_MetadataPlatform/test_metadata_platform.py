"""Focused tests for metadata path references used by the runnable example."""

from __future__ import annotations

import unittest

from metadata_platform import entity_path_ref, facet_type_path_ref


class MetadataPathRefTest(unittest.TestCase):
    def test_entity_urn_uses_slash_free_urn_slug(self) -> None:
        self.assertEqual(
            entity_path_ref("urn:mill/model/table:skymill.cities"),
            "mill-model-table:skymill.cities",
        )

    def test_entity_urn_escapes_literal_hyphens(self) -> None:
        self.assertEqual(
            entity_path_ref("urn:mill/model/table:flight-data.cities"),
            "mill-model-table:flight--data.cities",
        )

    def test_entity_path_requires_full_mill_urn(self) -> None:
        with self.assertRaises(ValueError):
            entity_path_ref("skymill.cities")

    def test_facet_type_urn_uses_namespace_local_key(self) -> None:
        self.assertEqual(
            facet_type_path_ref("urn:mill/metadata/facet-type:examples-demo"),
            "examples-demo",
        )

    def test_facet_type_local_key_is_unchanged(self) -> None:
        self.assertEqual(facet_type_path_ref("descriptive"), "descriptive")

    def test_facet_type_rejects_wrong_urn_namespace(self) -> None:
        with self.assertRaises(ValueError):
            facet_type_path_ref("urn:mill/model/table:skymill.cities")


if __name__ == "__main__":
    unittest.main()
