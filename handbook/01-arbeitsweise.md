# 01 Arbeitsweise (Owner: lena-berg · Stand 14.07.2026)

Fiktives Demo der Musterwerk Digital GmbH.

## Kernidee

- Firmenwissen lebt in Git-Repos (`musterwerk-firmen-wissen` + Projekt-Repos), nicht in Köpfen oder verstreuten Dateien.
- KI-Assistenten arbeiten direkt auf diesen Repos. Transparenz entsteht über Protokolle (`protokoll/`).
- Jede Information hat genau einen Ort, alles andere verweist.

## Zwei Ebenen

| Ebene | Repo | Zugriff | Inhalt |
|---|---|---|---|
| Firma | `musterwerk-firmen-wissen` | alle lesbar, kuratiert | handbook/, registry/, vorlagen/ |
| Projekt | je Projekt-Repo | Projektteam | AGENTS.md, BOARD.md, docs/, protokoll/ |

## Aufgaben und Takt

- Aufgaben laufen als GitHub-Issues/Kanban je Projekt, nicht als geteilte Board-Datei.
- Montags 15 Minuten: Kanban durchgehen, Blocker klären, Learnings destillieren (was gehört ins Handbook?).
- Der Assistent führt BOARD-Übersicht und Protokoll mit.
