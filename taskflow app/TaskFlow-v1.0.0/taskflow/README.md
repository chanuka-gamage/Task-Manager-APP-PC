<p align="center">
  <img src="branding/taskflow-icon-1024.png" width="120" alt="TaskFlow logo" />
</p>

<h1 align="center">TaskFlow</h1>
<p align="center"><strong>Plan. Focus. Get it done.</strong><br/>
A smart, local-first task manager for desktop, web, Android and iOS.<br/>
Created by <strong>Chanuka Gamage</strong> · A product of <strong>NAIDA Technologies</strong></p>

---

## Features

| Area | What you get |
|---|---|
| **Dashboard** | Total / completed / pending / overdue / today counts, weekly productivity chart, completion ring, today's tasks, upcoming deadlines, active projects, recent activity |
| **Tasks** | Create, edit, delete, view details, mark complete (with undo), priorities (Low → Urgent), due date + time, reminders, description, notes, category, tags, search, filters, sorting |
| **Projects** | Create / edit / delete, assign tasks, live progress %, overdue counts, project detail page |
| **Kanban** | To Do · In Progress · Review · Completed, drag-and-drop with persistent ordering (touch devices get a "Move to" menu) |
| **Calendar** | Month, week and day views; day view is an hourly schedule; click any slot to schedule a task |
| **Notifications** | Deadline, overdue and reminder alerts in an in-app centre; optional browser / phone notifications |
| **Analytics** | Daily, weekly, monthly productivity; completed vs pending; priority distribution; project progress; streak, on-time rate |
| **More** | Light / dark / auto theme with a toggle in the main window, global search (Ctrl/⌘ + K), notes, CSV export, backup & restore, profile, settings |

**Design:** modern SaaS layout, white/light theme plus dark mode, blue + purple accents, sidebar navigation on desktop, bottom navigation on phones, responsive from 320 px upwards.

## Quick start (desktop / web)

**Requirements:** Python 3.10+ (nothing else — the web app is pre-built in `frontend/dist`).

```bash
# macOS / Linux
./start.sh

# Windows: double-click start.bat   (or run it from a terminal)
```

The first run creates a virtual environment, installs three small Python packages and opens <http://localhost:8000>. Your data lives in `data/taskflow.db` (SQLite) and persists across restarts. The database is created and filled with demonstration data on first launch; reset it any time from **Settings → Data**.

Options: `./start.sh --port 9000`, `--db /path/to/file.db`. To use it from your phone on the same Wi‑Fi: `./start.sh --host 0.0.0.0` (TaskFlow has no login, so only do this on a network you trust).

### Manual start
```bash
cd backend
python -m venv .venv && source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python run.py --open
```

## Developing the front end

Needs Node.js 20+.

```bash
cd frontend
npm install
npm run build        # production bundle → frontend/dist (served by the backend)
npm run watch        # rebuild on change
npm run test:engine  # on-device engine tests
```

## Tests

```bash
cd backend && pip install pytest && python -m pytest tests -q        # 18 API tests against a real server
cd frontend && npm run test:engine                                   # 19 tests for the on-device engine
```

## Android & iOS apps

The same UI is packaged for phones with [Capacitor](https://capacitorjs.com). On phones TaskFlow runs **fully offline** using an on-device storage engine that implements exactly the same API as the Python backend. Logos, splash screens and store graphics are already generated (`frontend/resources`, `store-assets`, `branding`).

→ **Step-by-step build and store submission guide: [docs/MOBILE_PUBLISHING.md](docs/MOBILE_PUBLISHING.md)** — Windows users: run `frontend/build-android.bat`. Google Play needs an **.aab** (not .apk); the App Store build needs a Mac.
→ Store listing text, privacy policy and checklists: [store-assets/STORE_LISTING.md](store-assets/STORE_LISTING.md), [docs/PRIVACY_POLICY.md](docs/PRIVACY_POLICY.md)

You can also install TaskFlow as a PWA from any modern browser ("Install app" / "Add to Home Screen").

## User manual

→ [docs/USER_MANUAL.md](docs/USER_MANUAL.md)

## Project layout

```
taskflow/
├─ backend/               Python API + SQLite (Starlette, Pydantic, Uvicorn)
│  ├─ run.py              entry point
│  ├─ taskflow/           db.py · schemas.py (validation) · services.py (logic) · seed.py · app.py (HTTP)
│  └─ tests/
├─ frontend/              React + TypeScript + Tailwind CSS
│  ├─ src/                pages/ · components/ · engine/ (on-device API) · state.tsx · api.ts
│  ├─ public/             manifest, service worker, icons
│  ├─ resources/          source art for native icons & splash screens
│  ├─ dist/               pre-built production bundle
│  └─ capacitor.config.json Android / iOS shell config
├─ branding/              logo sources (TaskFlow + NAIDA Technologies)
├─ store-assets/          Play Store / App Store icons, feature graphic, listing text
├─ docs/                  user manual, publishing guide, privacy policy
├─ data/                  SQLite database lives here
└─ start.sh · start.bat   one-click launchers
```

## Database

SQLite, schema in `backend/taskflow/db.py`: `projects`, `tasks` (indexed by status / due date / project), `notes`, `notifications`, `activities`, `profile`, `settings`. Foreign keys are enforced; deleting a project keeps its tasks (or deletes them if you choose). Backups are plain JSON you can restore on any device — including moving data from desktop to phone.

## Technology notes

- **Backend:** Python with **Starlette + Pydantic** (the components FastAPI is built on) — chosen so the app installs with three small packages and runs everywhere. All input is validated with friendly per-field errors; all writes are transactional.
- **Charts:** custom SVG chart components (bar, line, donut, ring) instead of Recharts — zero extra dependencies, theme-aware and touch-friendly.
- **Icons:** the Lucide icon set via `react-icons/lu`.
- **Security:** binds to localhost by default, Host-header allow-list, CSRF header on all writes, parameterised SQL, CSV formula-injection protection, strict backup validation (a bad file never changes your data).

## Licence

© NAIDA Technologies. All rights reserved. Created by Chanuka Gamage.
