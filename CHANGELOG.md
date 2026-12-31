# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.16.0] - 2026-12-31

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.17.0` (`~> 7.17`) and Flatpack `v0.5.42` (`~> 0.5`). Accessible is `v0.70.0`, API is `v1.33.0`, Trashable is `v1.3.4`, Users is `v0.59.0`, Admin is `v2.34.1`, Attachable is `v0.49.2`, Root Switchable is `v0.22.1`, Cache is `v0.10.0`, Icons is `v0.5.0`, Logs is `v0.9.0`, Metrics is `v0.11.1`, and Moveable is `v6.1.1`. Dummy also pins Orderable `v0.12.4` because Admin `2.34.1` requires it. The gemspec still requires Recording Studio `>= 7.0`, `< 8.0`. Runtime gemspec dependencies are unchanged. These pins are development and dummy dependencies.
- Security: lockfile-only dependency updates (action_text-trix 2.1.21, bootsnap 1.27.1, crass 1.0.10, image_processing 2.3.4, jwt 3.6.0, kamal 2.13.0, nokogiri 1.20.0, omniauth 2.4.3, puma 8.2.1, rack 3.2.9, rdoc 8.2.0, simplecov 1.3.3, websocket-driver 0.9.2, websocket-extensions 0.3.0). Dummy `image_processing` pin loosened from `~> 1.2` to `~> 2.0` because the patched release is 2.0.3.

### Upgrade notes

- Bump to `0.16.0`. No search migration. Hosts stay on Recording Studio 7. Dummy and development pins move to the tags above. The gemspec floor is unchanged.

## [0.15.1] - 2026-11-23

### Added

- Named public MCP tool `search_workspace` on the existing `search.query` endpoint. Copy lives in `McpCopy`. Hosts that load Recording Studio MCP get the tool from this engine's `to_prepare` registration. There is no new endpoint and no second query path. Search has no recordable type, so this gem does not call `register_type`.

### Fixed

- Dummy Puma is `8.1.2` so `bin/bundler-audit` is clean of GHSA-4v6q-hvv7-49h9 and GHSA-rhww-p99c-hgj9. Dummy net-ssh is `7.3.10` and rack-protection is `4.2.2`. Dummy Brakeman is `8.1.1`. `.ruby-version` is `3.3.14` so `bin/brakeman --ensure-latest` is clean of CVE-2026-132825.

### Upgrade notes

- Bump to `0.15.1`. No search migration. Recording Studio MCP 0.45.2 named tools are opt-in. Hosts that splat `RecordingStudioSearch::McpCopy.tool_names` into the public MCP `include_tools` list pick up `search_workspace`. Hosts that hardcode `include_tools` must add `search_workspace` on the public server only. The REST name stays `search.query`. The old MCP tool name `search.query` is no longer advertised.
- Dummy and development `.ruby-version` is `3.3.14`. Gemspec still requires `>= 3.3.0`.

## [0.15.0] - 2026-11-19

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.8.0` (`~> 7.8`) and Flatpack `v0.2.0` (`~> 0.2`). Accessible is `v0.55.0`, API is `v1.19.0`, Trashable is `v1.2.3`, Users is `v0.38.0`, Admin is `v2.19.1`, Attachable is `v0.33.2`, Root Switchable is `v0.16.1`, and Cache is `v0.7.1`. Icons, Logs, Metrics, and Moveable move to their latest tags. The gemspec still requires Recording Studio `>= 7.0`, `< 8.0`.
- The dummy importmap drops the manual `flat_pack/heroicons` pin. `test/dummy/install_page.html` drops that pin and the `flat-pack--icon` controller registration.
- The dummy copies the Users sign-in lockout and sign-in link migrations so password sign-in can read those tables. It does not copy Recording Studio core migrations.

### Upgrade notes

- Bump to `0.15.0`. No search migration. Hosts MUST run the Recording Studio 7.4, 7.5 and 7.7 migrations if they have not.
- flat_pack 0.2.0 is supported; hosts moving to 0.2 must remove the manual `flat_pack/heroicons` importmap pin and any `flat-pack--icon` controller registration.

## [0.14.4] - 2026-11-18

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.7.1` and Flatpack `v0.1.378`. Accessible is `v0.54.0`, API is `v1.15.0`, Trashable is `v1.2.0`, Users is `v0.36.0`, Admin is `v2.19.0`, and Attachable is `v0.32.1`. Icons, Logs, Metrics, and Moveable move to their latest patch tags. The gemspec still requires Recording Studio `>= 7.0`, `< 8.0`.

### Upgrade notes

- Bump to `0.14.4`. No search migration. Hosts stay on Recording Studio 7. API 1.15 needs Accessible `>= 0.50` and Recording Studio `>= 7.7`. A host that loads the API engine needs `config/recording_studio_api.yml` (API 1.12+). API 1.3+ still omits `meta.total_count` unless the request passes `include_total=true`.
- The dummy does not copy the Recording Studio 7.4, 7.5, or 7.7 root-index migrations.

## [0.14.3] - 2026-11-17

### Changed

- `search.query` registers OpenAPI `title` and `summary` as `Search workspace`. The endpoint name stays `search.query`. MCP 0.36.3 shows that title as written. The description, parameters, and hit fields stay as they were in 0.14.2.

### Upgrade notes

- Bump to `0.14.3`. No migration. Match the display title `Search workspace`. The tool name stays `search.query`.

## [0.14.2] - 2026-11-17

### Changed

- `search.query` docs say what the call searches, when to use it instead of the general list tool, where `models` names come from, and the hit fields. Each hit has `type` (the Ruby class name), `id`, and `recording_id`. There is no title and no snippet. `limit` is a top-N cap per type. The default stays 20 and values outside 1..20 are still clamped.
- `models` accepts a short class name when exactly one allowlisted type has that name. The full class name still selects that type. A short name shared by two allowlisted types is ignored. A full name that is not allowlisted does not fall through to another type.

### Upgrade notes

- Bump to `0.14.2`. No migration. Hit fields stay `type`, `id`, and `recording_id`. `type` stays the Ruby class name. MCP 0.36 names types by the short class name (or a recordable `public_name` when one is set). This param accepts the short class name and the full class name. It does not read `public_name`. Pass the full class name when the MCP name is not the short class name.

## [0.14.1] - 2026-11-16

### Changed

- Dummy and development Gemfiles pin the latest Recording Studio and Flatpack release tags. Recording Studio is `v7.4.0`. Accessible is `v0.45.1`, Trashable is `v1.0.1`, API is `v1.3.0`, and Moveable is `v6.0.0`. Flatpack is `v0.1.377`. The gemspec still requires Recording Studio `>= 7.0`, `< 8.0`. Search still scopes with `authorized_recording_ids`.
- Users now applies Devise confirmable. The dummy does not register `RecordingStudioApi::AdminApi` (this host has no admin root, so that recordable stays undeclared). Demo seeds confirm the sample accounts. Integration `sign_in` confirms the user before the session reload.

### Upgrade notes

- Bump to `0.14.1`. No search migration. Hosts stay on Recording Studio 7. The dummy app installs Trashable `v1.0.1` and API `v1.3.0` alongside the other latest addon tags. Recording Studio 7.4.0 adds `index_rs_recordings_on_root_type_created_at_id`; hosts run that core migration. API 1.3.0 omits `meta.total_count` unless the request passes `include_total=true`.

## [0.14.0] - 2026-11-15

### Changed

- Requires Recording Studio `>= 7.0, < 8.0`. Development and dummy pins are `v7.0.0`. Accessible is `v0.43.1`, Trashable is `v0.16.1`, and API is `v0.23.4` (0.23.1 still calls the removed Trashable SQL helper). Dummy Admin is `v2.16.0` and Root Switchable is `v0.15.1`. Search still scopes with `authorized_recording_ids`.
- Dummy seeds and workspace bootstrap create roots with `DummyAccess.record_root!`, which calls `create_root_recording!`. `root_recording_for` stays a lookup. Seeds find an existing child with `Recording.kept`. Trashable 0.16 removed `recording_studio_trashable_kept_sql`.
- Dummy `authorize_write` stays closed when `recording`, `parent_recording`, and `root_recording` are all nil. A persisted user cannot create a root. Only `record_root!` opens that write, and only for a declared root.

### Upgrade notes

- Bump to `0.14.0`. No migration. Hosts need Recording Studio 7.
- Seeds and setup that created a root with `root_recording_for` call `create_root_recording!` with an actor. That write reaches `authorize_write` with `recording`, `root_recording`, and `parent_recording` all nil, so the host decides who may create a root. This dummy allows it only from `DummyAccess.record_root!`. A lookup stays on `root_recording_for` and handles `nil`.

## [0.13.0] - 2026-11-14

### Added

- `RecordingStudioSearch.register_result_filter(Model) { |relation| relation.where(...) }` narrows one model's hits inside the search statement, before `LIMIT`. Trigram search, the vector nearest-neighbour query, `Model.search`, `RecordingStudioSearch.search`, and instant search all apply it. The filter is ANDed with the relation search already built, including the Accessible scope, so it cannot widen access. Register from `to_prepare`. The same source line replaces itself on reload.

### Changed

- `instant_search_field` and `instant_search_results` are view helpers included from `ApplicationHelper`. `RecordingStudioSearch::RoutesProxy` and its prepends are gone.

### Upgrade notes

- Bump to `0.13.0`. No migration.
- Call `instant_search_field` and `instant_search_results` in the view. `recording_studio_search.instant_search_path` is unchanged.
- A gem that drops rows after the instant-search limit should register a result filter. The block adds a `where`. `reset_result_filters!` clears the registry in tests.

## [0.12.0] - 2026-11-14

### Changed

- Search scopes to recordings the actor can view. `Model.search` and `RecordingStudioSearch.search` require `actor:` and `root:`, or `unscoped: true`. The access filter is `RecordingStudioAccessible.authorized_recording_ids` (Accessible 0.41.0), kept as a SQL subquery. `LIMIT` stays on that statement for trigram search and for the vector nearest-neighbour query. Trashed recordings are left out. Recordables are loaded for the limited rows only.
- When `authorized_recording_ids_supported?` is false, search returns no rows. It does not call the method (that call raises) and it does not return every row.
- Development and dummy pins: Recording Studio `v6.13.0` (Accessible 0.41 requires `>= 6.13.0`), Accessible `v0.41.0`. FlatPack stays `v0.1.366`.

### Upgrade notes

- Bump to `0.12.0`. No migration. Hosts need Recording Studio Accessible `>= 0.41.0` and Recording Studio `>= 6.13.0` for scoped search. There is no walk of `recordings_for` and no compatibility shim that searches every row when the id query is missing.
- Pass `actor:` and `root:` (a root recording) on every `Model.search` / `RecordingStudioSearch.search` / `InstantSearch.hits_for` call. `root_recording_id:` still limits the vector index to one tenant. The engine instant-search action uses the signed-in actor and `current_root_recording`. `search.query` uses the request actor and root.
- A model that is not a recording (dummy `User` on `/people` and `/groups`) passes `unscoped: true`. That opt-out is the only way to search without an access scope.
- Blank `q` on a scoped search returns the viewable relation, not every row. A lookup page should still use `Model.none` when the box is empty.

## [0.11.0] - 2026-11-14

### Fixed

- Vector search no longer takes a global top-N and then drops other tenants. Each document stores `root_recording_id` (the root of its recording tree) and `searchable_type`. The nearest-neighbour query filters on both before `ORDER BY` distance `LIMIT`.
- `search.query` passes the request root into that filter, so a caller who can view two workspaces still gets this root's nearest rows when the other root is closer.

### Changed

- pgvector 0.8 and newer uses an iterative HNSW scan (`SET LOCAL hnsw.iterative_scan = strict_order`, `hnsw.max_scan_tuples = 100000`, `hnsw.scan_mem_multiplier = 2`) so a filtered cosine index still fills the limit. Older pgvector sorts the filtered rows exactly. The cosine HNSW index stays.
- CI Postgres image is `pgvector/pgvector:0.8.1-pg16`.
- New `searchable_pgvector` document migrations include `root_recording_id` and `index_rss_documents_on_root_and_type`.

### Upgrade notes

- Bump to `0.11.0`. No new gem dependency. There is no compatibility path that ranks globally and filters tenants afterwards.
- Hosts that already created `recording_studio_search_documents` add the column, backfill it, and add the index. New installs get both from `searchable_pgvector`. The cosine HNSW index stays.

```sql
ALTER TABLE recording_studio_search_documents
  ADD COLUMN root_recording_id uuid;

UPDATE recording_studio_search_documents AS documents
SET root_recording_id = COALESCE(recordings.root_recording_id, recordings.id)
FROM recording_studio_recordings AS recordings
WHERE documents.recording_id = recordings.id
  AND documents.root_recording_id IS NULL;

CREATE INDEX index_rss_documents_on_root_and_type
  ON recording_studio_search_documents (root_recording_id, searchable_type);
```

- Re-embedding is optional. The backfill fills rows that already have `recording_id`. Later embeds stamp `root_recording_id` from that recording's root, including when the text did not change.
- pgvector 0.8 or newer is required for iterative filtered HNSW scans. Older extensions still return the right tenant; they disable index scans for that one statement and sort the filtered rows. `strict_order` keeps distance order. `hnsw.max_scan_tuples` (100000 here) caps how far an iterative scan walks, so a very small tenant in a huge index can still come back short.
- Pass `root_recording_id:` to `RecordingStudioSearch.search` or `InstantSearch.hits_for` to rank inside one root. Instant search without that argument uses the roots of the Accessible relation. Accessible scoping still applies to the relation after the vector prefilter.

## [0.10.1] - 2026-11-14

### Changed

- Trigram search filters with `column % query` or `search_vector @@ plainto_tsquery`. `config.trigram_threshold` is applied as `pg_trgm.similarity_threshold` for that query, then restored. `similarity()` and `ts_rank` stay in the sort.
- `search.query` clamps `limit` to 1..20. The default stays 20.

### Upgrade notes

- Bump to `0.10.1`. No migration. No new dependency.
- The trigram filter uses the GIN `gin_trgm_ops` and `search_vector` indexes. Match rules stay full-text or whole-string similarity at `config.trigram_threshold`. Ranking is unchanged. The threshold is local to the query.
- `GET search/query` turns `limit` below 1 into 1 and `limit` above 20 into 20. Omitted or non-numeric `limit` stays 20.

## [0.10.0] - 2026-11-12

### Added

- Public API endpoint `search.query` (`GET search/query`) wrapping `InstantSearch.hits_for`. Hosts that load Recording Studio API get the action automatically. MCP picks it up as a registered endpoint. No MCP tool code in this gem. `limit` is top-N, not paginated. Hits are filtered to `context.root_recording` after InstantSearch so a caller with `:view` on two roots cannot see the other workspace.

### Fixed

- `search.query` no longer returns hits from every root the actor can view. The request root is the bound. A missing or nil root keeps no hits.

- Dummy mounts Recording Studio API and covers `search.query` over HTTP (200 / 401 / 403). `recording_studio_api` is a development Gemfile dependency so tests use the real module.

### Removed

- Leftover template mixin `RecordingStudio::Capabilities::Example` and its dummy/test references.

### Upgrade notes

- Bump to `0.10.0`. No migration. No new gemspec runtime dependency. `recording_studio_api` is a development dependency (hosts still supply it at runtime). When that gem is loaded, this engine registers `search.query` on the public API.
- Hits stay Accessible-scoped through the existing `AccessibleScope` path used by instant search, then kept to the request root. Callers without `:view` on the request root are denied. A caller who can view two workspaces still does not see the other root's pages.
- Hosts that copied `include RecordingStudio::Capabilities::Example.to(...)` should drop that line. Search never used the mixin.

## [0.9.0] - 2026-11-06

### Added

- Instant search asks Accessible for the actor's viewable recordings in bulk (`root_recordings_for` / `recordings_for`) before ranking or limit.
- Dummy recordings tree and title-first page search use the same Accessible scope.

### Changed

- `InstantSearch.hits_for` takes `actor:`. Blank actor, missing Accessible, or a model with no recording is empty, not everyone.
- Dummy `/instant` allowlists `Page` (a tree type with grants) instead of unscoped `User`.
- Dummy Core `v6.5.0` writes go through `config.authorize_write` and Accessible. Seeds bootstrap owner grants, then writes use Accessible `:edit`. Dummy Users `v0.27.1` signs people in through Default Layout plus the Users auth shell.
- Dummy and development pins: Recording Studio `v6.5.0`, Accessible `v0.24.2`, Users `v0.27.1`, Metrics `v0.7.3`, Logs `v0.7.4`, Trashable `v0.12.3`. Dummy Admin stays `v2.8.2` (this gem does not ship Admin; host policy is 2.5.1). Instant search calls Accessible when the host has it and returns nothing when it does not.

### Upgrade notes

- Bump to `0.9.0`. Hosts that mount instant search need Accessible (dummy pin `v0.24.2`). No new gemspec runtime dep: missing Accessible is empty hits, not everyone. No migration.
- Engine instant search bulk-scopes through Accessible, then ranks. People lookup that is not a recording (`User.search` on `/people`) is unchanged.
- Allowlist instant-search models that live on the tree and have grants. A model with no recording (typical `User`) now returns no instant hits.
- Pass the signed-in actor (dummy uses `Current.actor`). Unauthenticated instant search is empty.
- Dummy hosts should set `config.authorize_write` through Accessible and bootstrap owner grants with `bootstrap_owner_access!` / `grant_access`. Do not set `allow_unauthorized_writes`.
- **Behaviour change:** signed-in people no longer see every page or the full recordings tree from instant search, `/title-first`, or `/docs/recordings_tree`. They see what Accessible already grants.

## [0.8.1] - 2026-11-04

### Changed

- Rack is `>= 3.2.8` in both lockfiles (GHSA-2j8w-xcrc-x985, GHSA-5v64-555j-wjxm, GHSA-p8x9-v4hv-2w4g, GHSA-wvg4-6p58-3gh3).
- Dummy and development pins: FlatPack `v0.1.341`, Users `v0.26.6`, Root Switchable `v0.11.4`, Metrics `v0.7.2`, Logs `v0.7.3`, Trashable `v0.12.2`, Cache `v0.6.2`. Dummy Admin is `v2.8.2` (this gem does not ship Admin). Core stays `v6.3.0`, Accessible stays `v0.24.0`.

### Upgrade notes

- Bump to `0.8.1`. No public API change. No migration. Instant search and the vector index are still not Accessible-filtered.

## [0.8.0] - 2026-10-29

### Changed

- Runtime `recording_studio` is now `>= 6.1.0` so hosts match this gem's use of `RecordingStudio.t` and `RecordingStudio::Translation`.
- Dummy and development Gemfiles pin Recording Studio `v6.3.0` and FlatPack `v0.1.329`, plus sibling gems already on core 6.1+.
- Dummy sets `config.i18n.fallbacks = true` so French search screens can fall back through sibling FlatPack and Root Switchable keys.

### Upgrade notes

- Bump to `0.8.0`. Requires Recording Studio `>= 6.1.0`. No migration. Dummy PageNav uses `content_for :title` / `:subtitle` and `flat_pack_page_nav` (core 6 removed `recording_studio_page_nav`).

## [0.7.1] - 2026-10-28

### Changed

- Stop tracking SimpleCov output under `coverage/` and `test/dummy/coverage/`
- Bundler Audit lockfile bumps: `crass` `>= 1.0.8`, `net-ssh` 7.3.8
- CI pins Ruby 3.3
- FlatPack bumped to v0.1.311 to fix Bundler Audit (view_component >= 4.14)

### Upgrade notes

- No migration or host code change is required.

## [0.7.0] - 2026-10-14

### Added

- Instant-search chrome looks up `recording_studio.search.*` through
  `RecordingStudio.t` so a missing active locale falls back to English
- Engine registers this gem's `config/locales/en.yml` with
  `RecordingStudio::Translation.register_shipped_english` at boot so the
  final shipped-English table includes search keys when loaded `:en` is pruned

### Changed

- Requires `recording_studio ~> 4.7` (dummy / root pins `v4.7.0`)
- Removed hand-copied English `default:` on shipped search keys looked up
  through `RecordingStudio.t`; optional collection section titles stay on
  view `t` / `I18n.t` with main's `default:` the raw model-derived label
  (host-only keys, not shipped in this gem's `en.yml`)

### Upgrade notes

- Pin hosts to Recording Studio `~> 4.7`.
- Fallback comes from the loaded English, host overrides included.
- A plain default with no interpolation is returned as a plain
  (non-html_safe) String, so views will escape it.
- On a missing `_html` key (verified vs view `t` / `I18n.t` on recording_studio
  v4.7.0): a plain String caller `default:` matches view `t` / `I18n.t` and
  stays unsafe; an Array caller `default:` returns the same string as view `t`
  / `I18n.t` but `RecordingStudio.t` marks it html_safe while view `t` /
  `I18n.t` leave it unsafe.
- Use `RecordingStudio.t` only for this gem's shipped
  `recording_studio.search.*` keys. Host or other-namespace lookups stay on
  `I18n.t` / view `t` with main's `default:`.
- No migration or host code change is required for English output.
- `en.yml` is unchanged. Prefer `RecordingStudio.t` for shipped search keys
  when adding new instant-search copy.

## [0.6.0] - 2026-10-12

### Added

- English `default:` on every instant-search `t(...)` lookup so a host locale
  without a fallback never shows "translation missing"
- Render-time translation for multi-model collection section titles via
  `instant_search_translated_collection_label` (`recording_studio.search.results.collections.<label>`,
  `default:` the raw English from `instant_search_collection_label`)
- Always-loaded dummy host override
  `test/dummy/config/locales/recording_studio_search_host.en.yml` on the rarely
  shown `results.missing_detail` key
- Locale regression: every `lib/**/*.rb` file must not mention
  `i18n.load_path` / `I18n.load_path` (widened from `engine.rb` only)

### Changed

- Instant-search view and helper chrome resolve through `t(..., default: <main English>)`
  (English output unchanged)
- Stricter dummy render-level asserts for column titles `Name` / `Detail` on
  the instant search hits frame (existing `assert_match` kept)
- Dummy boot-order host override test hits a test-only probe page that renders
  `_results` with a no-email/no-body row and asserts `HOST missing mark` in a `td`

### Upgrade notes

- No migration or host code change is required for English.
- To translate or override the defaults, add keys under `recording_studio.search`
  in the host's locale files (including optional
  `results.collections.<demodulized_plural>` for multi-model section titles).
- `instant_search_collection_label` still returns raw English model-derived
  labels (public data). Translate at the render site (the gem partial already
  does via `instant_search_translated_collection_label`).
- There is no dependency on `recording_studio_internationalization`.

## [0.5.0] - 2026-10-09

### Added

- English Rails I18n keys for static interface copy in the gem's own instant-search
  views and helpers (`config/locales/en.yml` under `recording_studio.search`)

### Changed

- Instant-search empty states, table column titles, default search placeholder, and
  missing-detail placeholder resolve through `t(...)` (English output unchanged)
- Dummy / root GitHub pin for Recording Studio: `v4.2.1` → `v4.2.2`
- Dummy `brakeman` `8.0.6` → `8.1.0` so Security CI does not fail on the outdated-version check

### Upgrade notes

- No migration or host code change is required for English.
- To translate or override the defaults, add keys under `recording_studio.search`
  in the host's locale files.
- There is no dependency on `recording_studio_internationalization`.
- This gem had no older top-level `recording_studio_search.*` I18n namespace for
  interface copy; new keys use only `recording_studio.search.*`.

## [0.4.0] - 2026-09-14

### Added
- Opt-in instant search: Flatpack `Search` via `recording_studio_search.instant_search_field`
- `recording_studio_search.instant_search_results` Turbo Frame wrapper around `recording_studio_search/results`
- Engine `InstantSearchesController#show` for allowlisted `Model.search` / `RecordingStudioSearch.search`
- `config.instant_search_models` allowlist (empty by default; the endpoint ignores other models)
- Stimulus debounce controller that updates a Turbo Frame without a full page reload
- Blank `q` on the instant endpoint returns no rows (not everyone)
- Dummy `/instant` (“As you type”) proves typing updates `people_results` via `User.search` (trigram). Instant search is not limited to that backend: an allowlisted `:pgvector` model uses the same query cache and embedding path as `Model.search`

### Upgrade notes
- Instant search is off until you set `config.instant_search_models`, mount `RecordingStudioSearch::Engine`, and pin `controllers/recording_studio_search` in the host importmap (`eagerLoadControllersFrom`). Import Turbo.
- Re-run `bin/rails g recording_studio_search:install` or copy those lines by hand. Existing `Model.search` pages are unchanged.
- Copy the field + `instant_search_results` pair. The results URL is the engine show action (`recording_studio_search.instant_search_path`) unless you pass `url:`.
- Prefer class names in `instant_search_models` (`["User"]`) so the initializer does not load models at boot.
- Instant search on a `:pgvector` model still embeds each new query prefix (then caches it). Plan for first-type latency and embed cost; repeats stay in Postgres.

## [0.3.0] - 2026-09-10

First release of Recording Studio Search (renamed from the gem template).

### Added
- Per-model `searchable` DSL with `:pg_trgm` and `:pgvector` backends
- `Model.search` / `RecordingStudioSearch.search` with blank-query passthrough
- `RecordingStudioSearch.search([ModelA, ModelB], q)` returns a Hash of class => relation (no cross-type ranking)
- `searchable_pg_trgm` and `searchable_pgvector` generators (trigram columns on the model; embeddings in `recording_studio_search_documents`)
- `Model.search` / `RecordingStudioSearch.search` keep an existing ActiveRecord scope (class, `where`, or named scope)
- `against:` Hash of column => `A`–`D` weights (`setweight` on `search_vector`, weighted trigram sort; vector embed repeats `A` fields)
- Core query-cache migration without requiring the `vector` extension
- Injectable `embedding_client` and optional `RecordingStudioAI::Embeddings.create!` adapter
- `EmbedDocumentJob`, `embed_later`, digest-skip upserts, and `recording_id` identity for recordables
- Vector → trigram fallback with warnings; no merged result sets
- `recording_studio_search:backfill` and `recording_studio_search:reembed`
- Dummy `/people` searches only `User` (`User.search`) so a host can copy a one-model page
- Dummy `/groups` searches people inside a mailbox (`User.where(...).search`)
- Dummy `/title-first` ranks a title hit above a body hit on weighted `Page`
- Dummy host names Flatpack `rounded` (`FlatPack.configuration.default_theme`) and stamps `html data-theme="rounded"` without copying core `default_layout`
- Dummy home uses `FlatPack::Search::Component` (GET `q`) instead of a labeled text input plus Search button
- Dummy search control is full width (`max_width: :none`)
- Dummy Flatpack pin is `v0.1.177` so Search idle fill matches the live demo (`--surface-background-color`, not muted grey)
- Dummy GitHub pins: Recording Studio `v4.2.1`, Accessible `v0.9.1`, Root Switchable `v0.5.1`, Users `v0.11.0`, Admin `v2.0.2`, Attachable `v0.5.1`
- Dummy sign-in uses Recording Studio Users auth (`Welcome back`, email then password) instead of a host Devise Login card
- Gemspec requires `recording_studio ~> 4.2` (Accessible 0.7+ needs 4.2)
- Gemspec requires `json >= 2.21, < 3` so ActiveSupport’s `JSON.parse(string, options)` still works (json 3 only takes keyword options)

### Upgrade notes
- This is the first search release. Copy the initializer, run `recording_studio_search:install`, then enable each model with the searchable generators. Do not add embedding columns to host tables.
- Set `config.embedding_client` or wait for `RecordingStudioAI::Embeddings.create!`. Missing embeddings make `:pgvector` models search as trigram until fixed.
- Freeze `embedding_dimensions` before the first pgvector migration. To change dimensions, migrate the documents column yourself and run `recording_studio_search:reembed`.
- Dummy stamps `html data-theme="rounded"` because Recording Studio 4.2 puts the theme on `body`. Hosts that still key FlatPack off `html` can do the same. Do not vendor `recording_studio/default_layout`.
- Dummy Flatpack is `v0.1.177`. Search’s default fill is `--surface-background-color` from Flatpack 0.1.164; hosts still on 0.1.133 will see the older muted grey.
- Hosts on Recording Studio 4.1 need 4.2 before this gem. Accessible 0.8+ adds `depends_on_recording_id` on `recording_studio_accesses`; copy that migration when bumping past 0.7.
- Keep `json` on 2.x until Rails’ JSON decoder accepts json 3. Bundler will otherwise pull json 3.0 and query-cache writes fail.
- To weight fields, change `against:` to `{ title: "A", body: "D" }` (or `--against=title:A,body:D`) and replace the generated `search_vector` expression. List-form `against: %i[title body]` stays equal-weight; no migration. Re-embed after changing weights on a `:pgvector` model.

[Unreleased]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.16.0...HEAD
[0.16.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.15.1...v0.16.0
[0.15.1]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.15.0...v0.15.1
[0.15.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.14.4...v0.15.0
[0.14.4]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.14.3...v0.14.4
[0.14.3]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.14.2...v0.14.3
[0.14.2]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.14.1...v0.14.2
[0.14.1]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.14.0...v0.14.1
[0.14.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.13.0...v0.14.0
[0.13.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.12.0...v0.13.0
[0.12.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.11.0...v0.12.0
[0.11.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.10.1...v0.11.0
[0.10.1]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.10.0...v0.10.1
[0.10.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.9.0...v0.10.0
[0.9.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.8.1...v0.9.0
[0.8.1]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.8.0...v0.8.1
[0.8.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.7.1...v0.8.0
[0.7.1]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.6.1...v0.7.0
[0.6.0]: https://github.com/bowerbird-app/RecordingStudio_search/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/bowerbird-app/RecordingStudio_search/releases/tag/v0.5.0
[0.4.0]: https://github.com/bowerbird-app/RecordingStudio_search/releases/tag/v0.4.0
[0.3.0]: https://github.com/bowerbird-app/RecordingStudio_search/releases/tag/v0.3.0
