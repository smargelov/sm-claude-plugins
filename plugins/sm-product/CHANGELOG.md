# Changelog

All notable changes to the `sm-product` plugin will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Repo-level GitHub Actions workflow `.github/workflows/build-skill-bundles.yml` that builds per-plugin and per-skill ZIPs on every `v*` tag, publishes them as GitHub Release assets, and uploads them as 30-day workflow artifacts on manual runs. Affects packaging of this plugin's skills (`idea-lab`, `llm-council`, `product-manager`).

## [0.2.0] - 2026-05-07

### Added

- `llm-council` skill — pressure-tests a real decision through 5 independent advisors (different thinking lenses), runs an anonymized peer-review round, then produces a chairman synthesis with verdict, blind spots, and a single concrete next step. Methodology adapted from Andrej Karpathy's LLM Council; Claude Code form factor adapted from `aiwithremy/claude-skills-llm-council`.
- Three preset advisor councils shipped in `skills/llm-council/presets/`:
  - `universal.md` — Contrarian / First-Principles / Expansionist / Outsider / Executor (default; for life and business decisions).
  - `technical.md` — Architect / Pragmatist / Reliability & Security Reviewer / Maintainer / Performance & Cost Analyst (for engineering trade-offs).
  - `product.md` — Customer Advocate / Skeptic / Growth Strategist / Designer / Business Analyst (for product decisions).
- Russian and English trigger phrases for `llm-council` ("council this", "созови совет", "стресс-тест", "технический совет", "продуктовый совет", etc.).
- Reuse of the existing `obsidian_vault_path` userConfig — `llm-council` saves session transcripts to `{vault}/council/`.

### Changed

- `plugin.json` description and keywords updated to reflect the new skill.
- `userConfig.obsidian_vault_path` description updated to document its use by both `idea-lab` and `llm-council`.

## [0.1.0] - 2026-04-27

### Added

- Initial release.
- `idea-lab` skill — structured brainstorming for new project ideas. Two modes: from-scratch (Spark → Shape → Research → Action Items) and with-an-idea (Capture → Shape → Research → Action Items). Saves project canvas, research notes, and action items to the configured Obsidian vault.
- `product-manager` skill — PRD authoring with JTBD analysis, Impact Mapping, and user stories with acceptance criteria. Includes `references/prd-template.md` and customizable `references/project-context.md`.
- `userConfig.obsidian_vault_path` (type `directory`) — replaces the previously hardcoded vault path. Default: `~/Documents/personal`.
