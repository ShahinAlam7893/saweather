# Saweather

Production-oriented Flutter weather application for country-restricted map exploration.

## MVP scope

- Home weather dashboard
- Country search and selection
- Interactive map
- Tap and drag pin selection
- Full-geometry country boundary validation
- Coordinate-based current weather and forecast
- Location search
- Weather details and charts
- Favorite locations
- Unit, theme, and location preferences
- Offline cached weather and recoverable error states

## Architecture

The project uses feature-first Clean Architecture with Riverpod.

- `lib/app/` — application composition, router, theme, and configuration
- `lib/core/` — cross-feature infrastructure and shared utilities
- `lib/shared/` — application-owned models, enums, and reusable widgets
- `lib/features/` — independent product features
- `assets/` — icons, images, animations, fonts, and bundled country data
- `test/` — unit, widget, integration, and fixture data
- `docs/` — architecture notes and implementation decisions

See [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) for the complete folder and file plan.

## Development rules

1. Widgets render state and dispatch user actions.
2. Providers must not contain raw Dio or provider-specific JSON logic.
3. Data models map into domain entities at the repository boundary.
4. Domain code must not import Flutter or WeatherAPI types.
5. Coordinate rounding and cache keys must be consistent across features.
6. Camera movement never automatically fetches weather.
7. Weather fetching occurs only after a valid committed map selection.
8. Cached weather must show its last-updated time when displayed offline.
9. Provider credentials must not be shipped as secret values in the mobile client.

## Before implementation

Resolve these decisions and record them in the docs:

- Map SDK and API platform
- Country boundary dataset and licensing
- Territory and disputed-border policy
- WeatherAPI subscription and forecast entitlement
- Reverse-geocoding provider
- Production backend/API gateway
- Persistence choice for favorites and structured cache
