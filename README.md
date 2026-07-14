# musterwerk-firmen-wissen

Die kanonische Wissensbasis der **Musterwerk Digital GmbH**.

> **Öffentliches Demo.** Musterwerk Digital ist ein frei erfundenes Beispielunternehmen. Alle Firmen-, Projekt- und Personennamen sind fiktiv; jede Ähnlichkeit mit realen Firmen oder Personen ist zufällig. Dieses Repo zeigt, wie ein KI-Arbeitsmodell mit Git als Wissensbasis aussieht. Es enthält bewusst keine echten Daten und darf öffentlich abgerufen werden.

## Für Menschen

- Neu hier? → [`handbook/03-onboarding.md`](handbook/03-onboarding.md)
- Wie arbeiten wir? → [`handbook/01-arbeitsweise.md`](handbook/01-arbeitsweise.md)
- Wer arbeitet woran? → [`registry/projekte.yaml`](registry/projekte.yaml)

## Für KI-Assistenten

Lies zuerst [`AGENTS.md`](AGENTS.md) (Claude über den Adapter `CLAUDE.md`). Dort stehen die drei Zonen, der Protokoll-Grundsatz und wie hier gearbeitet wird.

## Das Prinzip in drei Sätzen

1. Wissen und Projektstand liegen in Git-Repos, nicht in Köpfen. Der KI-Assistent arbeitet direkt darauf.
2. Zwei Ebenen: diese Wissensbasis (für alle lesbar) plus ein Repo pro Kundenprojekt (Zugriff = Projektteam).
3. Aufgaben laufen als GitHub-Issues/Kanban, nicht als geteilte Datei. Ein Nie-Zonen-Hook hält Secrets und personenbezogene Daten aus dem Git.
