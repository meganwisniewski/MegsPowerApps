# 01 — Prerequisites

Do these once on your **work computer** (the machine that has access to your
company's SharePoint, Outlook, OneDrive, Jira, and Teams).

## 1. Accounts & licenses

| Need                                   | Why                                    | How to check                                            |
| -------------------------------------- | -------------------------------------- | ------------------------------------------------------- |
| Microsoft 365 work account             | Standard connectors (SP/Outlook/OneDrive/Teams) | You already sign in to Office with it             |
| Power Apps access                      | To import & run canvas apps            | Go to <https://make.powerapps.com> — it should load     |
| **Power Apps Premium** (optional)      | Only for the **Jira** screen           | Ask your admin, or check Power Apps → ⚙ → "Plan details" |
| Permission to add connectors           | Some orgs lock connectors via DLP      | If a connector is blocked, ask your Power Platform admin |

> If you have **no** premium license, you can still ship the full dashboard
> minus Jira. Everything else is standard.

## 2. Install the Power Platform CLI (`pac`)

The CLI packs the source in this repo into an importable `.msapp`.

### Option A — Windows (recommended for work machines)
```powershell
# Standalone MSI (no admin needed in most orgs):
#   https://aka.ms/PowerAppsCLI
# OR via dotnet tool (if you have the .NET SDK):
dotnet tool install --global Microsoft.PowerApps.CLI.Tool
```

### Option B — VS Code extension
Install the **Power Platform Tools** extension in VS Code — it bundles `pac`
and gives you a GUI for auth and solution management.

### Verify
```powershell
pac --version
pac help canvas
```
You should see `canvas pack` and `canvas unpack` listed.

## 3. Authenticate the CLI to your environment
```powershell
pac auth create --name work --environment <your-environment-url-or-id>
pac auth list      # confirm "work" is the active (*) profile
```
Find your environment URL at <https://make.powerapps.com> → ⚙ → **Session
details**, or in the Power Platform Admin Center.

## 4. Clone this repo onto the work machine
```bash
git clone <this-repo-url> MegsPowerApps
cd MegsPowerApps
```

You're ready. Next: [`02-sharepoint-setup.md`](02-sharepoint-setup.md).
