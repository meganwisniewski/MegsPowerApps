# 06 — After import: wire up your live data

The app imports with **empty collections** so it opens cleanly before any
connectors exist. Each gallery shows three fields: `Title`, `Subtitle`,
`Meta`. To make your work appear live, do two things in Power Apps Studio
after importing `MegsWorkDashboard.msapp`:

1. **Add each connector** — Data → Add data (see `docs/03-connectors.md`).
2. **Replace `App.OnStart`** with the block below, then **App → Run OnStart**
   (or reopen the app).

These formulas map each source into the `{Title, Subtitle, Meta}` shape the
galleries already use — so nothing else needs editing. Adjust column names in
`<angle brackets>` to match your data.

```powerfx
// SharePoint work items
ClearCollect(colSharePoint,
    ForAll(
        Filter('<Work Items>', Status.Value <> "Done"),
        { Title: Title, Subtitle: Status.Value, Meta: Text(DueDate, "[$-en-US]mm/dd") }
    )
);

// Outlook — recent mail
ClearCollect(colEmail,
    ForAll(
        Office365Outlook.GetEmailsV3({ folderPath: "Inbox", top: 25 }).value,
        { Title: Subject, Subtitle: From, Meta: "" }
    )
);

// OneDrive — recent files
ClearCollect(colFiles,
    ForAll(
        FirstN(SortByColumns(OneDriveForBusiness.ListRootFolderV2().value, "LastModifiedDateTime", SortOrder.Descending), 25),
        { Title: Name, Subtitle: Text(LastModifiedDateTime, DateTimeFormat.ShortDateTime), Meta: "" }
    )
);

// Jira — my open issues (PREMIUM connector)
ClearCollect(colJira,
    ForAll(
        Jira.GetIssues({ jql: "assignee = currentUser() AND statusCategory != Done ORDER BY updated DESC" }).issues,
        { Title: key, Subtitle: fields.summary, Meta: fields.status.name }
    )
);

// Teams — your teams (channel activity)
ClearCollect(colTeams,
    ForAll(
        MicrosoftTeams.GetAllTeams().value,
        { Title: displayName, Subtitle: "", Meta: "" }
    )
);
```

## Notes
- **Don't have Jira Premium?** Just delete the `colJira` block above — the
  Jira screen will simply show no rows. Nothing else breaks.
- **Refresh:** to add a refresh button later, set its `OnSelect` to the single
  `ClearCollect(...)` block for that source.
- **Counts** on the Home screen (`CountRows(colSharePoint)` etc.) light up
  automatically once the collections are populated.
- If a column name is wrong you'll see a red squiggle on that one line —
  fix just that field reference; the rest keep working.
