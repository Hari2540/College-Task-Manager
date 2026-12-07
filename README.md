# Campus — personal academic planner

## 1. Test locally (Mac)
Unzip, open this folder in VS Code, and leave config.js blank. In the VS Code terminal run:

```sh
python3 -m http.server 8000
```

Open http://localhost:8000. Add a task, edit its deadline, mark it completed, refresh the page, and edit a timetable entry. Local mode uses browser localStorage. Use Settings > Export JSON for a backup. The initial timetable is Semester 2, with OSL, CSL 3 and DSL allocations. Consecutive classes are grouped; Tuesday OC Lab includes the ten-minute break between periods 6 and 7.

## 2. Connect Supabase
1. Create a free project at https://supabase.com/dashboard.
2. Under Authentication > Users, create your own email/password account. Copy its UUID. Disable public signups in authentication settings. There is no profile table or registration screen.
3. Open SQL Editor, paste schema.sql, replace `REPLACE_WITH_YOUR_USER_UUID` with the UUID from step 2 and run it. The policy allows only that account to access its record.
4. Find the Project URL and public publishable key (legacy anon key also works) in the project's Connect/API settings. In config.js set `url` and `key` to those values. NEVER put a service_role key, secret key, database password, or your sign-in password in the frontend or repository.
5. Reload, sign in. On first sign-in, you can import your local edits if prompted. Alternatively use the JSON backup import. Cloud data is authoritative after connection; local data is not automatically merged. Existing cloud data will not be replaced unless you choose to import a backup.
6. Test on two browser windows. Cloud mode refreshes on window focus and every minute on planner pages. Conflicting saves are rejected using an optimistic version check; reapply the edit after the latest data loads.

## 3. Publish on GitHub Pages
Create a repository (public for standard free GitHub Pages), upload the files in this folder to its root, and commit. In Settings > Pages, choose Deploy from a branch, main, / (root). Open the resulting HTTPS address. The source code and seed timetable are public; your actual tasks and edits are protected by the database policy. If the default timetable is private, remove seedRows before publishing and enter classes after signing in. Keep private records and exported JSON backups out of the repository.

On Android Chrome open the HTTPS website, then use the browser menu > Install app or Add to Home screen. Sign in with the same credentials as on the Mac. The service worker caches the app shell; cloud mode needs internet for data reads/writes and is not an offline editing system. Local mode works offline after the shell is cached.

## 4. Reminders
Each task has a Calendar button that downloads an ICS event containing the selected reminder interval. Import it into your calendar and check that the alert is enabled; not all calendar apps honor imported alerts. Changes or completion in Campus do not automatically modify imported calendar events. There is no automatic background Web Push or scheduler in this version.

## 5. Design / storage
The app has no grades, profile management or attachments. Subjects are fixed to the current semester, with a General option for tasks. Timetable entries can be added/edited/deleted. Priority is based on deadline: overdue, <24h urgent, <48h high, <=5 days medium, otherwise low. Completed tasks are separate and can be restored. No manual priority override or recurring tasks yet.

For one user, a single JSONB planner row makes setup simple. Each save replaces that row; it is not designed for enormous histories or high-frequency multi-device writes. If usage grows substantially, migrate to normalized task/lesson tables. Export backups periodically, including before changing providers. Supabase free-tier availability/limits may change; do not assume perpetual free hosting. No payment details are needed for this source code.

## 6. Verification
JavaScript syntax is checked using node --check. Live Supabase authentication, RLS, Android installation, calendar notifications and browser UI flows require testing on your devices and project. No credentials are included.
