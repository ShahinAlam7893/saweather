# Map Selection Policy

1. An active country is required before a point is treated as a selectable point.
2. Camera bounds are not authoritative.
3. Point-in-polygon validation uses the selected country's complete polygon/multipolygon geometry.
4. Tap and drag pin releases commit a selection.
5. Pointer movement and camera movement do not trigger weather requests.
6. Invalid points preserve the last valid pin and show concise feedback.
7. Changing country clears or revalidates the previous selection.
8. Coordinate identity must use normalized latitude/longitude.
9. Boundary behavior and disputed territory rules must be documented before release.
10. Antimeridian, islands, holes, enclaves, exclaves, and ocean/land boundaries require dedicated tests.
