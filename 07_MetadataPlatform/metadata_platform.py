"""
Mill ``mill.metadata`` walkthrough — catalog entities (schema / table / column),
facet reads, facet-type registration, facet assignment.

Uses the HTTP origin (Spring port), not Jet ``/services/jet``.
See README.md for environment variables.

Each ``example_*`` function is self-contained so you can copy one flow into your app.
"""

from __future__ import annotations

import os
import sys
import uuid
from typing import Any

from mill.auth import BasicAuth
from mill.metadata import connect as metadata_connect
from mill.metadata.client import MetadataClient
from mill.metadata.dto import MetadataEntityDto

# ---------------------------------------------------------------------------
# Shared configuration
# ---------------------------------------------------------------------------

ORIGIN = os.environ.get("MILL_HTTP_ORIGIN", "http://localhost:8080")
SCOPE_FOR_FACETS = os.environ.get("MILL_METADATA_SCOPE", "global")
MILL_URN_PREFIX = "urn:mill/"
FACET_TYPE_URN_PREFIX = "urn:mill/metadata/facet-type:"


def entity_path_ref(entity_urn: str) -> str:
    """Encode a full Mill URN as the server's URL-safe ``UrnSlug`` path key.

    ``qpointz-mill-py==0.8.0`` percent-encodes ``/`` as ``%2F``. Tomcat rejects
    encoded slashes before the metadata controller can decode them, so pass the
    equivalent slash-free ``UrnSlug`` to entity path methods instead.
    """
    value = entity_urn.strip()
    if not value.lower().startswith(MILL_URN_PREFIX):
        raise ValueError(f"Expected a full Mill entity URN, got: {entity_urn!r}")
    return value[4:].replace("-", "--").replace("/", "-")


def facet_type_path_ref(type_key: str) -> str:
    """Return the local facet-type key accepted in metadata URL paths."""
    value = type_key.strip()
    if value.lower().startswith(FACET_TYPE_URN_PREFIX):
        return value[len(FACET_TYPE_URN_PREFIX):]
    if value.lower().startswith("urn:"):
        raise ValueError(f"Expected a Mill facet-type URN or local key, got: {type_key!r}")
    if not value:
        raise ValueError("Facet-type key must not be blank")
    return value


def _credential() -> BasicAuth | None:
    user = os.environ.get("MILL_HTTP_USER", "").strip()
    if not user:
        return None
    password = os.environ.get("MILL_HTTP_PASSWORD", "")
    return BasicAuth(user, password)


def connect_client(timeout: float = 120.0) -> MetadataClient:
    """Build a synchronous :class:`~mill.metadata.client.MetadataClient`."""
    return metadata_connect(ORIGIN, auth=_credential(), timeout=timeout)


def _hline(title: str) -> None:
    print()
    print(f"—— {title} ——")


def _summarize_entities(entities: list[MetadataEntityDto], *, label: str, limit: int = 60) -> None:
    print(f"{label}: {len(entities)} entity/entities")
    for e in entities[:limit]:
        urn = e.entity_urn or "?"
        k = e.kind or "?"
        print(f"  · [{k}] {urn}")
    if len(entities) > limit:
        print(f"  … ({len(entities) - limit} more)")


def pick_target_table_entity(entities_tables: list[MetadataEntityDto]) -> str | None:
    explicit = os.environ.get("MILL_TABLE_ENTITY_URN", "").strip()
    if explicit:
        return explicit
    if entities_tables:
        return entities_tables[0].entity_urn
    return None


# ---------------------------------------------------------------------------
# Step 1 — list relational model entities (schemas, tables, columns)
# ---------------------------------------------------------------------------

def example_list_entities_and_catalog(client: MetadataClient) -> tuple[list[MetadataEntityDto], ...]:
    """List entities per ``kind`` — schema-, table-, and attribute-level catalog URNs."""
    schemas = client.list_entities(kind="schema")
    tables = client.list_entities(kind="table")
    columns = client.list_entities(kind="attribute")
    _hline("Example: entities (schemas, tables, attributes/columns)")
    _summarize_entities(schemas, label="Schemas")
    _summarize_entities(tables, label="Tables")
    _summarize_entities(columns, label="Columns (attributes)")
    return schemas, tables, columns


# ---------------------------------------------------------------------------
# Step 2 — merged facets on one table entity
# ---------------------------------------------------------------------------

def example_fetch_facets_for_table(client: MetadataClient, table_entity_urn: str) -> None:
    """``GET …/entities/{id}/facets`` — merged facet rows for one table."""
    _hline("Example: facets on target table entity")
    print(f"Table URN: {table_entity_urn}")
    facets = client.get_entity_facets(
        entity_path_ref(table_entity_urn),
        scope=SCOPE_FOR_FACETS if SCOPE_FOR_FACETS else None,
    )
    if not facets:
        print("(no facets in this scope; model seeding may omit facet rows)")
        return
    for row in facets:
        print(f"  · type={row.facet_type_urn}")
        print(f"      uid={row.uid}")
        print(f"      payload keys={list(row.payload.keys())}")


# ---------------------------------------------------------------------------
# Step 3 — register a facet type (facet catalog POST)
# ---------------------------------------------------------------------------

def _demo_facet_type_manifest(slug: str) -> dict[str, Any]:
    """Minimal valid manifest; ``applicableTo`` limits facet assignment targets to tables."""
    return {
        "facetTypeUrn": f"urn:mill/metadata/facet-type:{slug}",
        "title": "Examples demo note",
        "description": "Demo facet type created by 07_MetadataPlatform (mill-py examples).",
        "category": "general",
        "enabled": True,
        "mandatory": False,
        "targetCardinality": "SINGLE",
        "applicableTo": ["urn:mill/metadata/entity-type:table"],
        "schemaVersion": "1.0",
        "contentSchema": {
            "type": "OBJECT",
            "title": "Demo note payload",
            "description": "Single STRING field for scripted demos.",
            "fields": [
                {
                    "name": "note",
                    "schema": {
                        "type": "STRING",
                        "title": "Note",
                        "description": "Free text annotation.",
                    },
                    "required": True,
                }
            ],
            "required": ["note"],
        },
    }


def example_register_demo_facet_type(client: MetadataClient, slug: str) -> str | None:
    """``POST …/facets`` — registers a facet type; returns the facet type path key/failure."""
    manifest = _demo_facet_type_manifest(slug)
    facet_type_urn = manifest["facetTypeUrn"]
    try:
        created = client.register_facet_type(manifest)
        _hline("Example: registered facet type")
        print(f"facetTypeUrn: {created.type_key}")
        print(f"title: {created.title}")
        print(f"applicable_to: {created.applicable_to}")
        print("(this URN should appear in GET .../api/v1/metadata/facets)")
        return created.type_key
    except Exception as exc:  # noqa: BLE001
        print(f"register_facet_type failed (possibly already registered): {exc}", file=sys.stderr)
        try:
            got = client.get_facet_type(facet_type_path_ref(facet_type_urn))
            print(f"(re-using existing facet type: {got.type_key})")
            return got.type_key
        except Exception as exc2:  # noqa: BLE001
            print(f"Could not reload facet type {facet_type_urn!r}: {exc2}", file=sys.stderr)
            return None


# ---------------------------------------------------------------------------
# Step 4 — assign facet to table (POST facets on entity)
# ---------------------------------------------------------------------------

def example_assign_demo_facet(
    client: MetadataClient,
    table_entity_urn: str,
    facet_type_ref: str,
) -> None:
    """``POST …/entities/{id}/facets/{typeKey}`` — attaches a facet instance."""
    _hline("Example: assign facet to table")
    payload = {"note": "assigned from mill-py metadata_platform.py example"}
    row = client.assign_facet(
        entity_path_ref(table_entity_urn),
        facet_type_path_ref(facet_type_ref),
        payload,
        scope=SCOPE_FOR_FACETS if SCOPE_FOR_FACETS else None,
    )
    print(f"assignment uid: {row.uid}")
    print(f"facet type: {row.facet_type_urn}")
    print(f"payload: {row.payload}")


# ---------------------------------------------------------------------------
# Step 5 — catalog facet types + entity facets (after changes)
# ---------------------------------------------------------------------------

def example_list_facet_types(client: MetadataClient) -> None:
    """``GET …/facets`` — facet type catalog (includes platform + custom types)."""
    _hline("Example: facet type catalog (list)")
    types = client.list_facet_types(enabled_only=False)
    for t in types[:40]:
        print(f"  · {t.type_key} — {t.title!r} (enabled={t.enabled})")
    if len(types) > 40:
        print(f"  … ({len(types) - 40} more)")


def example_list_facets_on_table_again(client: MetadataClient, table_entity_urn: str) -> None:
    """``GET …/entities/{id}/facets`` — show merged facets after assignment."""
    _hline("Example: merged facets on table (after assign)")
    facets = client.get_entity_facets(
        entity_path_ref(table_entity_urn),
        scope=SCOPE_FOR_FACETS if SCOPE_FOR_FACETS else None,
    )
    for row in facets:
        print(f"  · {row.facet_type_urn} uid={row.uid}")


# ---------------------------------------------------------------------------
# Optional — export preview (same as earlier minimal demo)
# ---------------------------------------------------------------------------

def example_export_preview(client: MetadataClient) -> None:
    """Short canonical export preview (YAML/JSON) for one scope."""
    fmt = os.environ.get("MILL_METADATA_EXPORT_FORMAT", "yaml").lower()
    if fmt not in ("yaml", "json"):
        print(f"Skip export: bad MILL_METADATA_EXPORT_FORMAT={fmt!r}")
        return
    scope = os.environ.get("MILL_METADATA_SCOPE", "global")
    _hline("Optional: export preview (first ~600 chars)")
    body = client.export_metadata(scope=scope, format=fmt)
    print(body[:600] + ("…" if len(body) > 600 else ""))


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

def main() -> int:
    slug = os.environ.get("MILL_DEMO_FACET_SLUG", "").strip() or f"examples-demo-{uuid.uuid4().hex[:10]}"
    show_export = os.environ.get("MILL_METADATA_SHOW_EXPORT", "").lower() in ("1", "true", "yes")

    try:
        with connect_client() as client:
            print(f"Mill metadata @ {ORIGIN}  (facet scope: {SCOPE_FOR_FACETS!r})")
            _, tables, _ = example_list_entities_and_catalog(client)

            target = pick_target_table_entity(tables)

            # Facet catalog (POST /facets) is independent of entities. Register first so that
            # GET /api/v1/metadata/facets shows the demo type even when list_entities returns no tables.
            facet_type_ref = example_register_demo_facet_type(client, slug)

            if not target:
                print(
                    "\nNo table entity found and MILL_TABLE_ENTITY_URN not set — "
                    "skipping facet read/assign on an entity.",
                    file=sys.stderr,
                )
                example_list_facet_types(client)
                if show_export:
                    example_export_preview(client)
                return 0

            example_fetch_facets_for_table(client, target)

            if facet_type_ref:
                example_assign_demo_facet(client, target, facet_type_ref)
                example_list_facets_on_table_again(client, target)
            else:
                print("Skipping assign — facet type registration/load failed.", file=sys.stderr)

            example_list_facet_types(client)

            if show_export:
                example_export_preview(client)

    except Exception as exc:  # noqa: BLE001
        print(f"Error: {exc}", file=sys.stderr)
        print(
            "\nHints: Mill must expose ``/api/v1/metadata`` on the HTTP origin; "
            "set MILL_HTTP_USER/MILL_HTTP_PASSWORD for metadata writes and "
            "MILL_METADATA_SCOPE if ``global`` is wrong for your deployment.",
            file=sys.stderr,
        )
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
