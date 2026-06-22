# 05 — Power Fx reference (paste-ready)

Every formula the app uses, organized by where it goes. If `pac canvas pack`
gives you trouble on the first build, you can also create the app in Studio
and paste these in directly — the logic is identical either way.

Adjust names in **`<angle brackets>`** to match your environment.

---

## App → OnStart  (loads everything once)

```powerfx
// Feature flags — turn a source off if you can't license/connect it
Set(varEnableJira, true);      // set false if no Power Apps Premium
Set(varEnableTeams, true);

// --- SharePoint work items ---
ClearCollect(
    colSharePoint,
    Filter(
        '<Work Items>',
        Status.Value <> "Done"
    )
);

// --- Outlook: recent unread / important mail ---
ClearCollect(
    colEmail,
    Office365Outlook.GetEmailsV3(
        {
            folderPath: "Inbox",
            fetchOnlyUnread: false,
            top: 25,
            importance: "Any"
        }
    ).value
);

// --- OneDrive: recently modified files ---
ClearCollect(
    colFiles,
    FirstN(
        SortByColumns(
            OneDriveForBusiness.ListRootFolderV2().value,
            "LastModifiedDateTime",
            SortOrder.Descending
        ),
        25
    )
);

// --- Jira: my open issues (premium, guarded) ---
If(
    varEnableJira,
    IfError(
        ClearCollect(
            colJira,
            Jira.GetIssues(
                { jql: "assignee = currentUser() AND statusCategory != Done ORDER BY updated DESC" }
            ).issues
        ),
        Set(varJiraError, true)   // connection missing -> screen shows message
    )
);

// --- Teams: recent channel messages (standard connector limits apply) ---
If(
    varEnableTeams,
    IfError(
        ClearCollect(colTeams, MicrosoftTeams.GetAllTeams().value),
        Set(varTeamsError, true)
    )
);
```

---

## Home screen

### Status count tiles (labels)
```powerfx
// "In Progress" count
CountRows(Filter(colSharePoint, Status.Value = "In Progress"))

// "Blocked" count
CountRows(Filter(colSharePoint, Status.Value = "Blocked"))

// Unread mail count
CountRows(Filter(colEmail, IsRead = false))

// My open Jira issues
If(varEnableJira && !varJiraError, CountRows(colJira), 0)
```

### "Recent items" gallery (Items)
```powerfx
FirstN(
    SortByColumns(colSharePoint, "DueDate", SortOrder.Ascending),
    5
)
```

### Tile visibility (hide Jira tile if disabled)
```powerfx
// Jira tile .Visible
varEnableJira
```

---

## SharePoint screen

```powerfx
// Gallery .Items — sort by due date, search box support
SortByColumns(
    Filter(
        colSharePoint,
        IsBlank(txtSearch.Text) || StartsWith(Title, txtSearch.Text)
    ),
    "DueDate",
    SortOrder.Ascending
)

// Row title label .Text          -> ThisItem.Title
// Row status label .Text         -> ThisItem.Status.Value
// Due-soon color .Color          ->
If(ThisItem.DueDate < Today() + 2, Color.Red, Color.Black)

// Refresh button .OnSelect
ClearCollect(colSharePoint, Filter('<Work Items>', Status.Value <> "Done"))
```

---

## Email screen

```powerfx
// Gallery .Items
SortByColumns(colEmail, "DateTimeReceived", SortOrder.Descending)

// Subject .Text     -> ThisItem.Subject
// From .Text        -> ThisItem.From
// Unread bold .FontWeight ->
If(ThisItem.IsRead, FontWeight.Normal, FontWeight.Bold)

// Refresh .OnSelect
ClearCollect(colEmail, Office365Outlook.GetEmailsV3({folderPath:"Inbox", top:25}).value)
```

---

## Files screen

```powerfx
// Gallery .Items
colFiles

// Name .Text         -> ThisItem.Name
// Modified .Text      -> Text(ThisItem.LastModifiedDateTime, DateTimeFormat.ShortDateTime)
// Open file .OnSelect -> Launch(ThisItem.WebUrl)   // if the field is present

// Refresh .OnSelect
ClearCollect(
    colFiles,
    FirstN(SortByColumns(OneDriveForBusiness.ListRootFolderV2().value,"LastModifiedDateTime",SortOrder.Descending),25)
)
```

---

## Jira screen (premium, guarded)

```powerfx
// Whole gallery container .Visible
varEnableJira && !varJiraError

// "Not connected" message label .Visible
!varEnableJira || varJiraError

// Gallery .Items
colJira

// Key .Text       -> ThisItem.key
// Summary .Text   -> ThisItem.fields.summary
// Status .Text    -> ThisItem.fields.status.name
// Open .OnSelect  -> Launch("https://<your-org>.atlassian.net/browse/" & ThisItem.key)
```

---

## Teams screen (standard connector limits)

```powerfx
// Teams list gallery .Items
colTeams

// Team name .Text -> ThisItem.displayName

// On selecting a team -> load its channels
ClearCollect(colChannels, MicrosoftTeams.GetChannelsForGroup(ThisItem.id).value)

// NOTE: private 1:1 / group chat messages are NOT available here.
// See docs/03-connectors.md "Stretch goal" for the Graph custom-connector path.
```

---

## Tip: refresh everything
Add a global **Refresh** button (e.g. on Home) that simply re-runs the
OnStart logic:

```powerfx
// Refresh-all button .OnSelect
Reload();   // re-runs App.OnStart in newer authoring versions
// (older versions: copy the OnStart ClearCollect block here)
```
