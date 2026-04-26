# Changelog

All notable changes to the `sm-devtools` plugin will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-04-27

### Added

- Initial release.
- `dokploy-deploy` skill — Dockerfile + GitHub Actions scaffolding for Dokploy on DigitalOcean. Includes asset templates for Node.js/NestJS, Nuxt, and Telegram bots, plus references for Dokploy UI configuration, MongoDB connection setup, and a deployment checklist.
- `ralphex-setup` skill — autonomous-agent plan execution scaffolding. Detects tech stack, generates `.ralphex/config`, custom review agents (Vue/Nuxt, NestJS, FSD architecture, MongoDB, Telegram bots, security, performance), and an example plan.
- `raycast-extensions` skill — Raycast extension and Script Command authoring. Covers UI components, hooks, OAuth, AI API, menu bar commands, and Store publishing.

### Security

- Redacted MongoDB password placeholder in `dokploy-deploy/references/mongo-env.md` (was a real password in the source skill — never carried into this public repo).
