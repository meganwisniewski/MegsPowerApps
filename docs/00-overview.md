# 00 — Overview & architecture

## What this app is

A **read-only canvas app** ("Meg's Work Dashboard") that aggregates work
items from five sources into one place. It does not write back to any system —
every screen is a live view that refreshes from its connector.

```
                          ┌─────────────────────────────┐
                          │        Home (dashboard)      │
                          │  tiles: counts + recent items│
                          └───────────────┬──────────────┘
                                          │ navigate
        ┌──────────────┬──────────────────┼───────────────┬──────────────┐
        ▼              ▼                  ▼                ▼              ▼
  SharePoint        Email              Files            Jira           Teams
  (lists)         (Outlook)         (OneDrive)       (premium)      (channels)
        │              │                  │                │              │
        └──────────────┴──────────────────┴────────────────┴──────────────┘
                         each loaded into an in-app collection
                         in App.OnStart and refreshable per screen
```

## How the data flows

1. **`App.OnStart`** loads each source into a named collection
   (`colSharePoint`, `colEmail`, `colFiles`, `colJira`, `colTeams`).
2. The **Home** screen shows summary tiles (counts) and the most recent few
   items per source.
3. Each **detail screen** shows the full list for one source, with a manual
   **Refresh** button that re-pulls that collection.
4. Nothing is cached to disk and nothing is written back — it is a viewer.

## The two caveats you must know up front

### 1. Jira is a PREMIUM connector
The Jira connector is not in the standard Microsoft 365 license. To use the
Jira screen live, your workplace needs **Power Apps Premium** (per-app or
per-user plan) assigned to your account. If that is not available:

- The app still works — the Jira screen is built to **fail gracefully** and
  show a "Jira not connected" message rather than break the dashboard.
- You can hide the Jira tile by setting `varEnableJira = false` in
  `App.OnStart` (see `docs/05-powerfx-reference.md`).

Ask your IT/Power Platform admin: *"Do I have a Power Apps Premium / per-user
license, and is the Jira connector allowed by our DLP policy?"*

### 2. Teams "chats" vs Teams "messages"
Microsoft intentionally restricts reading **private 1:1 / group chat
messages** from canvas apps — it requires a custom Microsoft Graph
registration with admin consent, which is out of scope for a no-code import.

What the Teams screen **can** do with the standard connector:
- List your **Teams and channels**
- Show **recent messages from channels** you choose

If you truly need private chat content, that needs a custom connector backed
by Microsoft Graph and admin approval — documented as a stretch goal in
`docs/03-connectors.md`, not built here.

## Why version-control the app at all?

- **History & rollback** — every change to the app is a diff you can review.
- **Reproducibility** — rebuild the exact `.msapp` on any machine.
- **Review** — changes go through normal git/PR flow before they hit the
  live app.

Next: [`01-prerequisites.md`](01-prerequisites.md).
