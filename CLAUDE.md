# CLAUDE.md

Personal Claude Code plugin marketplace. No app code — деливерится `marketplace.json`, `plugin.json`-ы и `SKILL.md`-ы.

## Неочевидные инварианты

- **Skill names глобально уникальны** между плагинами (per-skill ZIP'ы иначе коллидят).
- **Версия бампается в трёх местах:** `plugins/<name>/.claude-plugin/plugin.json`, соответствующая запись в `.claude-plugin/marketplace.json`, `plugins/<name>/CHANGELOG.md`. `metadata.version` в marketplace — отдельная, для самого каталога. SemVer.
- **Активация скилла идёт по `description`, не по `name`** — в описании должны быть фразы-триггеры (включая русские варианты, см. существующие скилы).
- **`userConfig`-подстановка:** объявить в `plugin.json`, ссылаться как `${user_config.<key>}` в `SKILL.md`.

## Команды

```bash
# Validate + build ZIPs (то же, что в CI)
bash scripts/build-skill-bundles.sh

# Локальная итерация
/plugin marketplace update sm-claude-plugins   # после правок — и рестарт Claude Code
```

Кэш рантайма: `~/.claude/plugins/cache/sm-claude-plugins/` — снести, если `update` залип.
