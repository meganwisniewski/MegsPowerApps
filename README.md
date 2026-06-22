# Meg's Work Dashboard — Power Apps Canvas App

A single, read-only **canvas app** that surfaces all of your work in one place:

| Source            | Connector                | Tier      | What you see                              |
| ----------------- | ------------------------ | --------- | ----------------------------------------- |
| SharePoint lists  | SharePoint               | Standard  | Tasks / project items, by status          |
| Outlook email     | Office 365 Outlook       | Standard  | Recent + flagged / unread mail            |
| OneDrive          | OneDrive for Business    | Standard  | Recently modified files                   |
| Jira              | Jira                     | **Premium** | Issues assigned to you (optional screen)  |
| Teams             | Microsoft Teams          | Standard  | Recent channel messages (see caveats)     |

This repository is the **source of truth**. The app is stored as
`pac` CLI canvas source, packed into a `.msapp`, and imported on your
work computer where you sign in to each connector.

> **Read [`docs/00-overview.md`](docs/00-overview.md) first.** It explains the
> end-to-end workflow and the two important caveats (Jira licensing,
> Teams chat limits) in plain terms.

---

## Quick start

```bash
# 1. Install the Power Platform CLI on your WORK computer (one time)
#    See docs/01-prerequisites.md

# 2. Pack the source in this repo into an importable .msapp
pac canvas pack --sources ./src --msapp ./out/MegsWorkDashboard.msapp

# 3. Import MegsWorkDashboard.msapp into Power Apps Studio
#    (make.powerapps.com  ->  Apps  ->  Import canvas app)
#    Then add/authorize each connector and Save & Publish.
#    Full walkthrough: docs/04-build-and-import.md
```

You do **not** put any passwords or tokens in this repo. Connectors are
authenticated interactively on your work machine after import — that is the
correct and secure pattern.

---

## Repository layout

```
MegsPowerApps/
├── README.md                  ← you are here
├── docs/
│   ├── 00-overview.md         ← architecture + the two caveats, read first
│   ├── 01-prerequisites.md    ← install pac CLI, licenses, permissions
│   ├── 02-sharepoint-setup.md ← list schema the app expects
│   ├── 03-connectors.md       ← every connector, auth, premium notes
│   ├── 04-build-and-import.md ← pac pack / import / publish, step by step
│   └── 05-powerfx-reference.md← paste-ready formulas, screen by screen
├── src/                       ← canvas app source (edit here, version here)
│   ├── CanvasManifest.json
│   ├── App.fx.yaml            ← OnStart: loads all data into collections
│   └── Screens/
│       ├── HomeScreen.fx.yaml
│       ├── SharePointScreen.fx.yaml
│       ├── EmailScreen.fx.yaml
│       ├── FilesScreen.fx.yaml
│       ├── JiraScreen.fx.yaml
│       └── TeamsScreen.fx.yaml
├── DataSources/               ← connector/data-source descriptors
├── Connections/               ← connection references (no secrets)
└── scripts/
    ├── pack.sh / pack.ps1     ← build the .msapp
    └── unpack.sh / unpack.ps1 ← re-sync source after editing in Studio
```

## The round-trip workflow (important)

Hand-authored canvas source is a great *starting point*, but the canonical,
reliable loop once the app exists is:

1. Edit in this repo **or** in Power Apps Studio.
2. If you edited in Studio: export the `.msapp`, then
   `pac canvas unpack` it back into `./src` and commit.
3. If you edited the source here: `pac canvas pack` and re-import.

`docs/04-build-and-import.md` covers both directions. Treat Studio and this
repo as two views of the same app, kept in sync through `pac`.
