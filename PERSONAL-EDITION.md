# Personal edition implementation

Baseline: `2af8a46cdd7245297605fd046f22eeecefe6d211` (Forel 1.2.2). The original main branch is retained.

- `LocalEdition.allLocalFeaturesAvailable` is the independent local capability policy. The application model passes this policy to existing engine, database and watcher compatibility APIs.
- External licensing dependencies, keychain/token managers, purchase/activation UI and the upstream updater were removed. Existing free-plan test paths remain in core for upstream regression compatibility; the running personal edition uses the full feature path.
- Package identity and data storage are separated from the official app.
- Upstream trademark assets are excluded from the new build.
- Added regression coverage for more than two watched folders and the exhausted monthly-allowance case.
- No official license, activation server, or paid entitlement is claimed.
- No macOS runtime/build result has been established by the source modification alone. Validate locally before enabling important automation rules.
