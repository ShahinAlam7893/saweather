# Dependency Rules

## Presentation

May depend on:

- Domain repositories and use cases
- Application-owned entities
- Riverpod providers
- Shared widgets

Must not depend on:

- Dio
- WeatherAPI DTOs
- Map SDK implementation types
- Direct local database models

## Domain

May depend on:

- Pure Dart entities
- Repository contracts
- Business use cases
- Geospatial and coordinate value objects

Must not depend on:

- Flutter
- Provider packages
- Dio
- WeatherAPI
- Google Maps, Mapbox, or MapLibre
- Local database packages

## Data

May depend on:

- Domain contracts and entities
- Networking packages
- Map/geocoding SDKs
- Serialization and persistence packages

Must not:

- Leak provider-specific DTOs into presentation or domain code
- Put UI state in data sources
- Hide cache-policy decisions in widgets
