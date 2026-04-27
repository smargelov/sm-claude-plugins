# Changelog

All notable changes to the `sm-frontend` plugin will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-04-27

### Added

- Initial release.
- `organize-vue-script` skill — reorganizes `<script setup>` of Vue 3 SFCs, composables, and Pinia stores into business-logic blocks (`COMMON ENTITIES`, feature blocks, `VALIDATION`, `UTILITIES`) with strict within-block ordering. Auto-detects type-check / lint / format commands from `package.json` and the project's package manager (`npm` / `pnpm` / `yarn` / `bun`). Move-only — never rewrites, renames, or modifies imports / template / styles. Adapted from the project-local `/organize-script` slash command in `maildoso-ui`.
