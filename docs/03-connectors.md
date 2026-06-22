# 03 — Connectors

A **connector** is the bridge between the app and a data source. After you
import the `.msapp`, Power Apps Studio will prompt you to add a connection
for each connector the app references. **You sign in interactively** — no
secrets are stored in this repo.

## The five connectors

### 1. SharePoint  (Standard)
- **Add in Studio:** Data → Add data → **SharePoint** → sign in → pick your
  site → pick the `Work Items` list (or your existing list).
- **Used by:** Home tiles, SharePoint screen.
- **Auth:** your work account; no extra setup.

### 2. Office 365 Outlook  (Standard)
- **Add in Studio:** Data → Add data → **Office 365 Outlook** → sign in.
- **Used by:** Email screen, Home "unread mail" tile.
- **Key actions used:** `Office365Outlook.GetEmailsV3` (recent mail),
  filtered to unread / important in the Power Fx.
- **Auth:** your mailbox; consented on first use.

### 3. OneDrive for Business  (Standard)
- **Add in Studio:** Data → Add data → **OneDrive for Business** → sign in.
- **Used by:** Files screen, Home "recent files" tile.
- **Key actions used:** `OneDriveForBusiness.ListRootFolderV2` and
  `ListFolderV2` to walk recent items.
- **Auth:** your OneDrive; consented on first use.

### 4. Jira  (PREMIUM ⚠)
- **Add in Studio:** Data → Add data → **Jira** → provide your Jira site
  (e.g. `your-org.atlassian.net`) and sign in / API token.
- **Used by:** Jira screen, Home "my open issues" tile.
- **Key actions used:** `Jira.GetIssues` with a JQL filter like
  `assignee = currentUser() AND statusCategory != Done`.
- **Requires:** Power Apps **Premium** license **and** the Jira connector
  permitted by your tenant's DLP policy.
- **If unavailable:** set `varEnableJira = false` in `App.OnStart`. The Jira
  screen is wrapped so a missing connection shows a friendly message instead
  of erroring.

### 5. Microsoft Teams  (Standard, with limits)
- **Add in Studio:** Data → Add data → **Microsoft Teams** → sign in.
- **Used by:** Teams screen.
- **Key actions used:** `MicrosoftTeams.GetAllTeams`,
  `GetChannelsForGroup`, and `GetMessageDetails` to show **recent channel
  messages**.
- **Limit:** private 1:1 / group **chat** messages are **not** readable
  through the standard connector (Microsoft restriction). See stretch goal
  below.

## How auth works on import (the secure part)

```
   This repo (source, NO secrets)
            │  pac canvas pack
            ▼
     MegsWorkDashboard.msapp  ──import──►  Power Apps Studio (your work PC)
                                                │
                                                │ you click "Add connection"
                                                ▼
                                   you sign in to each service interactively
                                   (tokens live in YOUR Power Platform env,
                                    never in git)
```

## Stretch goal — private Teams chats via Microsoft Graph
Only if you genuinely need private chat content:
1. Register an app in **Entra ID (Azure AD)** with delegated Graph scopes
   `Chat.Read` / `ChatMessage.Read`.
2. Get **admin consent** (most tenants require it for chat scopes).
3. Build a **custom connector** wrapping the Graph `/me/chats/.../messages`
   endpoints.
4. Add that custom connector to the app like any other.

This needs admin cooperation and is intentionally **not** scaffolded here.

Next: [`04-build-and-import.md`](04-build-and-import.md).
