# Compiler CLI and package integration tests

Package-local tests for each workspace member live under `packages/<pkg>/tests/`.
Each package defines its own executors in `tests/Tests/*.vuna` and references them through
`[executors]` mappings in `case.toml`. This directory holds compiler CLI, package
dependency, workspace and negative fixture integration tests.
