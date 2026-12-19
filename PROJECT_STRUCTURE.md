# Saweather Project Structure

This structure is ready for implementation and follows feature-first Clean Architecture.
It contains folders and planning documents only; feature code is intentionally not implemented.

## Application entry

```text
lib/
├── main.dart
├── bootstrap/
│   └── bootstrap.dart
├── app/
│   ├── app.dart
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── app_spacing.dart
│   │   └── theme_provider.dart
│   └── config/
│       ├── app_config.dart
│       └── environment.dart
```

## Cross-feature core

```text
lib/core/
├── constants/
├── errors/
│   ├── failures.dart
│   └── exceptions.dart
├── network/
│   ├── dio_client.dart
│   ├── api_endpoints.dart
│   ├── api_response.dart
│   └── interceptors/
├── location/
│   ├── location_service.dart
│   └── location_permission_service.dart
├── storage/
│   ├── secure_storage_service.dart
│   ├── local_cache_service.dart
│   └── preferences_service.dart
├── utils/
├── extensions/
├── services/
│   ├── logging_service.dart
│   ├── analytics_service.dart
│   └── crash_reporting_service.dart
└── widgets/
```

## Feature modules

Each feature must follow this layer boundary:

```text
feature/
├── data/
│   ├── models/
│   ├── datasources/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── providers/
    ├── screens/
    └── widgets/
```

### Home

Responsibilities:

- Current-location weather entry state
- Current weather card
- Hourly preview
- Seven-day preview
- Weather highlights
- Dashboard loading, refresh, cache, and error states

### Weather

Responsibilities:

- Shared weather entities and view models
- Current and forecast repositories
- Coordinate-based weather use cases
- Weather details screen and chart data
- Capability handling for fields unavailable in the provider plan

Keep provider-specific DTOs in `data/`.

### Explore

Responsibilities:

- Country map canvas
- Marker and pin interaction
- Country camera fitting
- Map controls and bottom sheet
- Map SDK adapter
- Point-in-polygon validation
- Reverse geocoding
- Stale-request and debounce protection

Separate SDK-dependent code from domain validation:

- `domain/services/` — country geometry and point-validation contracts
- `data/datasources/` — map SDK, GeoJSON, and geocoding adapters
- `presentation/providers/` — UI selection state and committed location state

### Country

Responsibilities:

- Country metadata
- ISO code and flag data
- Country search
- Popular/recent countries
- Country boundary loading
- Active-country persistence

### Location search

Responsibilities:

- Debounced search
- Search result identity
- Country-filtered results
- Coordinate normalization
- Search cache
- Search loading and empty states

### Favorites

Responsibilities:

- Stable location identity
- Duplicate prevention
- Add/remove
- Reorder
- Default location
- Local persistence
- Favorite weather refresh

### Settings

Responsibilities:

- Celsius/Fahrenheit
- Wind, pressure, precipitation, and visibility units
- Light/dark/system theme
- Language
- Location permission status
- Default location
- Preference persistence

## Shared UI

```text
lib/shared/
├── models/
├── enums/
└── widgets/
```

Use shared widgets for app scaffold, bottom navigation, search field, loading and error
states, empty state, bottom sheet, weather icon, temperature text, metric cards, and
hourly/daily forecast items.

## Riverpod ownership

Server state:

- Weather
- Forecast
- Search results
- Country metadata
- Favorites
- Settings

UI state:

- Selected country
- Pin coordinate
- Map camera and layer
- Bottom sheet
- Search query
- Loading interaction state

Camera movement must not trigger weather requests.

## Navigation

Routes:

- `/home`
- `/explore`
- `/saved`
- `/settings`
- `/weather-details`
- `/search`
- `/country-selector`
- `/location-details`
- `/forecast`

Use named routes and stable location IDs or normalized coordinates.
Keep the bottom navigation on Home, Explore, Saved, and Settings.

## Assets

```text
assets/
├── icons/
├── images/
├── animations/
├── country_data/
└── fonts/
```

Country data must document its source, license, version, and update process.
GeoJSON should remain available offline for the MVP.

## Testing

```text
test/
├── unit/
├── widget/
├── integration/
├── fixtures/
└── widget_test.dart
```

Minimum critical coverage:

- Weather DTO-to-domain mapping
- Unit conversions
- Coordinate normalization
- Point-in-polygon validation
- Multipolygon and boundary behavior
- Favorite duplicate prevention
- Cache expiry and cache keys
- Stale response protection
- Loading/error/empty/offline states
- Country switch and out-of-country pin behavior

## Recommended implementation sequence

1. Project foundation and dependencies
2. App configuration, theme, routing, and logging
3. Core failures and network boundaries
4. Weather domain/data integration
5. Home dashboard
6. Country metadata and boundary data
7. Explore map and geospatial validation
8. Map-to-weather orchestration
9. Weather details and charts
10. Favorites and settings
11. Offline caching and observability
12. Widget/unit/integration tests
13. Android/iOS QA and release configuration

## State and data conventions

- Use immutable domain entities.
- Use application-owned entities instead of provider DTOs.
- Store normalized SI values and convert units for display.
- Normalize favorite coordinates consistently.
- Deduplicate and cancel stale requests.
- Retain the last successful weather result during refresh.
- Do not present cache as live data.

## Architecture decision records

Create one ADR per major decision:

- `docs/decisions/001-map-provider.md`
- `docs/decisions/002-country-boundary-data.md`
- `docs/decisions/003-weather-api-backend.md`
- `docs/decisions/004-persistence.md`
- `docs/decisions/005-state-management.md`
- `docs/decisions/006-territory-policy.md`
