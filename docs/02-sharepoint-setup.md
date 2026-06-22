# 02 — SharePoint setup

The dashboard reads from a SharePoint **list** that holds your work items.
You can point it at a list you already use, or create the simple "Work Items"
list below. The app expects a small, predictable set of columns.

## Expected columns

| Column (internal name) | Type                         | Used for                            |
| ---------------------- | ---------------------------- | ----------------------------------- |
| `Title`                | Single line of text          | Item name (built in)                |
| `Status`               | Choice: `Not Started` / `In Progress` / `Blocked` / `Done` | Dashboard status counts |
| `DueDate`              | Date                         | "Due soon" sorting / highlighting   |
| `Priority`             | Choice: `Low` / `Medium` / `High` | Optional sort                  |
| `AssignedTo`           | Person                       | Filter to "my" items                |
| `Link`                 | Hyperlink                    | Click-through to the source         |

> If your existing list uses different names, you don't have to rename
> anything — just update the field references in
> `docs/05-powerfx-reference.md` and `src/Screens/SharePointScreen.fx.yaml`.

## Option A — point at an existing list
Note its **site URL** and **list name**. You'll select them when you add the
SharePoint connector after import. Then map your column names in the Power Fx
(see reference doc). Done.

## Option B — create a fresh "Work Items" list

1. Go to your SharePoint site → **New → List → Blank list** → name it
   `Work Items`.
2. Add the columns from the table above.
3. (Optional) Add a few sample rows so the dashboard has data on first run.

### Provision columns quickly with PnP PowerShell (optional)
If you have **PnP.PowerShell** installed and permission to run it:

```powershell
Connect-PnPOnline -Url "https://<tenant>.sharepoint.com/sites/<yoursite>" -Interactive

$list = New-PnPList -Title "Work Items" -Template GenericList -OnQuickLaunch

Add-PnPField -List $list -DisplayName "Status" -InternalName "Status" -Type Choice `
  -Choices "Not Started","In Progress","Blocked","Done" -AddToDefaultView
Add-PnPField -List $list -DisplayName "Due Date" -InternalName "DueDate" -Type DateTime -AddToDefaultView
Add-PnPField -List $list -DisplayName "Priority" -InternalName "Priority" -Type Choice `
  -Choices "Low","Medium","High" -AddToDefaultView
Add-PnPField -List $list -DisplayName "Assigned To" -InternalName "AssignedTo" -Type User -AddToDefaultView
Add-PnPField -List $list -DisplayName "Link" -InternalName "Link" -Type URL -AddToDefaultView
```

> PnP PowerShell may itself require admin app-registration in locked-down
> tenants. If `Connect-PnPOnline` is blocked, just create the columns in the
> SharePoint UI — it takes a couple of minutes.

Next: [`03-connectors.md`](03-connectors.md).
