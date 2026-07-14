# 02 Tooling (Owner: tim-roth · Stand 14.07.2026)

Fiktives Demo der Musterwerk Digital GmbH.

## Werkzeug-Landkarte

| Tool | Rolle | Zuhause für |
|---|---|---|
| Git (GitHub) | Quelle der Wahrheit | Code, Projekt-Repos, firmen-wissen |
| KI-Assistent (Claude) | der Arbeits-Assistent | kein Datenspeicher, ist der Zugangspunkt |
| Passwortmanager | Secrets | Zugangsdaten, NIE an KI angebunden |
| Design-Tool | Design-Quelle | Layouts, Tokens |

## Grundsätze

- Jede Information hat genau ein Zuhause. Kein Inhalt lebt in zwei Systemen.
- Secrets in den Passwortmanager, nie ins Git. Der Nie-Zonen-Hook blockt sie zusätzlich.
- Der KI-Assistent bekommt nie Passwörter.
