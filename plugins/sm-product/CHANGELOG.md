# Changelog

All notable changes to the `sm-product` plugin will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-04-27

### Added

- Initial release.
- `idea-lab` skill — structured brainstorming for new project ideas. Two modes: from-scratch (Spark → Shape → Research → Action Items) and with-an-idea (Capture → Shape → Research → Action Items). Saves project canvas, research notes, and action items to the configured Obsidian vault.
- `product-manager` skill — PRD authoring with JTBD analysis, Impact Mapping, and user stories with acceptance criteria. Includes `references/prd-template.md` and customizable `references/project-context.md`.
- `userConfig.obsidian_vault_path` (type `directory`) — replaces the previously hardcoded vault path. Default: `~/Documents/personal`.
