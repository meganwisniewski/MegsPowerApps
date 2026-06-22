# 04 — Build & import

This is the hands-on part: turn the source in this repo into a running app on
your work computer.

## A. Pack the source into a `.msapp`

From the repo root:

```bash
# macOS/Linux
./scripts/pack.sh

# Windows PowerShell
./scripts/pack.ps1

# …or directly:
pac canvas pack --sources ./src --msapp ./out/MegsWorkDashboard.msapp
```

This produces `out/MegsWorkDashboard.msapp`.

> **First-time note.** Hand-authored canvas source is a strong starting
> point, but `pac canvas pack` is strict about control templates and IDs. If
> `pack` reports validation errors on the very first build, use the
> **bootstrap path** below once, then this repo becomes the clean source of
> truth going forward.

### Bootstrap path (only if first `pack` fails)
1. In <https://make.powerapps.com> create a **blank canvas app** named
   `Meg's Work Dashboard`, save it, and **export the .msapp**
   (File → Save as → This computer, or download from Apps list).
2. `pac canvas unpack --msapp <downloaded>.msapp --sources ./src_base`
   to see the exact baseline structure your CLI version expects.
3. Copy the screen logic from this repo's `src/` and the formulas in
   `docs/05-powerfx-reference.md` into that baseline, then `pack` again.

This one-time reconciliation aligns the source with your installed `pac`
version, after which `pack`/`unpack` round-trips cleanly.

## B. Import into Power Apps Studio

1. Go to <https://make.powerapps.com> → **Apps** → **Import canvas app**.
2. Upload `out/MegsWorkDashboard.msapp`.
3. Open the imported app to **edit**.

## C. Add & authorize connectors

In Studio, left rail → **Data** → **Add data**, and add each:

- SharePoint  → pick site + `Work Items` list
- Office 365 Outlook → sign in
- OneDrive for Business → sign in
- Microsoft Teams → sign in
- Jira → only if you have Premium (sign in / API token)

For each one Studio walks you through an interactive sign-in. Tokens are
stored in your Power Platform environment, **not** in this repo.

## D. Map your data sources (if names differ)
If your SharePoint list or columns are named differently than the defaults,
update the references — see `docs/05-powerfx-reference.md`. Most users with
the provided `Work Items` list need no changes.

## E. Save, publish, run "live"
1. **File → Save** (saves to your environment / the cloud).
2. **Publish** so the live version updates.
3. **Play** (▶) to run it, or pin it: in the Power Apps mobile app or the
   web Player it now shows your live work, refreshing from each connector.

## F. Keeping the repo in sync (round-trip)

When you tweak the app in Studio later, bring those changes back into git:

```bash
# Export the .msapp from Studio (Save as → This computer), then:
./scripts/unpack.sh   # or unpack.ps1
#   = pac canvas unpack --msapp ./out/MegsWorkDashboard.msapp --sources ./src
git add -A && git commit -m "Sync app changes from Studio"
```

Now the repo and the live app agree, and every future change is reviewable.
