# 🚀 ComplyPilot V1.0 – AI-Powered Compliance Co-Pilot

*Compliance-as-a-Service (CaaS) for Indian SME Stockbrokers*

## 🎯 1. Context & Vision

- **Problem:** SME stockbrokers lack real-time surveillance and rely on manual processes—risking regulatory non-compliance.
- **Solution:** ComplyPilot is a demo (with sample data) offering trade monitoring, AI-guided compliance analysis, and centralized tools.

---

## 🛠️ 2. Key Features

### 📊 Surveillance Dashboard
- Summary stat cards (e.g. total alerts, critical flags)
- Alerts table where the status (`Normal`, `Review`, `Flagged`) can be changed manually
- Starts with 5 sample trades

### 🤖 AI Co-Pilot
- Single-click analysis: Python checks the trade against the active rules
- LLaMA 3 writes only the potential risk and recommended actions
- Allows instant “Add to Watchlist” during review

### ⚙️ Rule Engine
- Card-based interface to **create**, **view**, **activate**, **deactivate**, or **delete** compliance rules
- Rule changes apply to AI analysis, not to saved dashboard statuses
- AI Co-Pilot always references the current, active rule-set

### 🔍 Client Watchlist
- Add clients directly during the AI review
- Central page listing all clients under special monitoring

### 🔔 Notifications
- Informative toast popups for user actions: `New rule created`, `Rule status changed`, `Client added to watchlist`, etc.

---

## 💻 3. Tech Stack Overview

| Component | Technology |
|---|---|
| Backend API | Python 3.12, FastAPI, SQLAlchemy |
| Database | SQLite |
| Frontend | React.js, Material-UI (MUI) |
| AI Layer | LLaMA 3 (via LM Studio, local model inference) |
| Authentication | JWT tokens and Passlib for secure password hashing |

### 📸 Screenshots

Here is the main dashboard of ComplyPilot.

![ComplyPilot Live Surveillance Dashboard](./complypilot/docs/images/dashboard.png)

The AI Co-Pilot provides instant analysis and clear next steps.

![AI Co-Pilot generating compliance advice](./complypilot/docs/images/ai_copilot.png)

The dynamic Rule Engine allows compliance officers to customize the AI's logic by activating or deactivating rules instantly.

![ComplyPilot Rule Engine](./complypilot/docs/images/rule_engine.png)

---

## 🚀 4. Quick Start Guide (Windows)

### ✅ Prerequisites
- Python 3.12
- Node.js v18+
- LM Studio with a LLaMA 3 model downloaded

### 🧱 Step 1: Get the code

Download the ZIP (**Code → Download ZIP**) and extract it, or clone with Git:

```bash
git clone https://github.com/apoorvbhargav/Comply-Pilot.git
```

Then open the `complypilot` project folder inside the downloaded files.

### 🐍 Step 2: Backend setup (first time only)

Open a terminal in `complypilot/backend`:

```bash
python -m venv venv
venv\Scripts\python -m pip install -r requirements.txt
```

### 🌐 Step 3: Frontend setup (first time only)

Open a terminal in `complypilot/frontend`:

```bash
npm install
```

### ▶️ Step 4: Run the app

1. Double-click `start.bat` in the `complypilot` folder. Keep both windows open.
2. In LM Studio, load the model and click **Start Server** (port 1234, needed for AI analysis).
3. Open http://localhost:3000 if it doesn't open by itself.

### 🔐 Step 5: Log in

- **Email:** `admin@complypilot.com`
- **Password:** `password`

---

## 🛠️ 5. Troubleshooting

- **`uvicorn` not found:** repeat the two commands in Step 2.
- **`no such table: users`:** stop the backend, delete `complypilot.db` and start it again. This also erases added rules and watchlist entries.
- **“module not found” in frontend:** run `npm install` again, then restart.

---

ComplyPilot V1.0 – AI-Powered Compliance Co-Pilot

© 2026 Apoorv Bhargava. All Rights Reserved.
