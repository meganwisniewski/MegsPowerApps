# Connections

**This folder intentionally holds no credentials.**

Connections (the authenticated links to SharePoint, Outlook, OneDrive, Jira,
and Teams) are created **interactively in Power Apps Studio** after you import
the `.msapp` on your work computer. Their tokens are stored securely in your
Power Platform environment, never in source control.

When you `pac canvas unpack` an app that already has connections, `pac` writes
non-secret **connection references** here (display names + connector IDs).
Those are safe to commit; actual secrets are not included.

See `docs/03-connectors.md` for the add-and-authorize walkthrough.
