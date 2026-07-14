# Dieses Demo ausprobieren

Musterwerk Digital ist ein fiktives Unternehmen. Diese Repos sind öffentlich, du brauchst keinen Zugang und musst nichts herunterladen. So probierst du das KI-Arbeitsmodell mit einem Assistenten (z.B. Claude Code) aus:

## 1. Landkarte hinterlegen (einmal, optional)

Damit der Assistent weiß, wo das Demo liegt, eine kurze Notiz in die globale Assistenten-Konfig (`~/.claude/CLAUDE.md`):

```
## Demo Musterwerk Digital (öffentlich auf GitHub)
Wissensbasis: FermainPariz/musterwerk-firmen-wissen (registry/projekte.yaml).
Projekt: FermainPariz/musterwerk-projekt-cafe-morgentau.
Projektfragen per gh abrufen, nichts klonen. gh api repos/FermainPariz/<repo>/contents/<datei>, gh issue list --repo ...
```

## 2. Fragen

Dann einfach fragen, z.B.:
- "Wie ist der Stand beim Café-Morgentau-Projekt?" → der Assistent liest die Registry und das Kanban.
- "Welche Projekte gibt es bei Musterwerk?" → aus `registry/projekte.yaml`.
- "Was sind die Regeln für neue Mitarbeiter?" → aus `handbook/03-onboarding.md`.

## Ohne Assistent, nur schauen

- Wissensbasis: dieses Repo durchklicken.
- Aufgaben-Kanban: der Projects-Reiter des Projekt-Repos.
- Alles direkt per API: `gh api repos/FermainPariz/musterwerk-firmen-wissen/contents/registry/projekte.yaml --jq '.content' | base64 -d`
