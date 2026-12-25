# 🚀 ComplyPilot V1.0 – AI-Assisted Compliance Co-Pilot
*Compliance-as-a-Service (CaaS) for Indian SME Stockbrokers (Prototype)*

## 🎯 1. Context & Vision
- **Problem:** SME stockbrokers often depend on manual trade surveillance, which raises the risk of non-compliance.
- **Solution:** ComplyPilot brings trade alerts, compliance rules, a client watchlist and AI-written guidance into one dashboard.

> This prototype runs on sample trade data. It is not connected to a live market feed.

## 🛠️ 2. Key Features

### 📊 Surveillance Dashboard
- Summary cards: active alerts, flagged, in review, watchlisted clients
- Trade table where the officer can set each status to `Normal`, `Review` or `Flagged`

### 🤖 AI Co-Pilot
- **Python checks the rules:** violations and severity come from code, using the active rules
- **AI explains:** a local LLaMA 3 model writes the potential risk and recommended actions
- Add the client to the watchlist from the same window, with the reason pre-filled

### ⚙️ Rule Engine
- Add, activate/deactivate and delete rules
- Supported types: Trade Value, Trade Volume (penny stocks only), Penny Stock Value
- Analysis always uses the currently active rules

### 🔍 Client Watchlist
- Lists monitored clients with the reason, who added them and when

### 🔔 Notifications
- Toast messages for actions such as status changes and rule updates

## 💻 3. Tech Stack

| Component | Technology |
|---|---|
| Backend API | Python, FastAPI, SQLAlchemy |
| Database | SQLite |
| Frontend | React, Material-UI (MUI) |
| AI Layer | LLaMA 3 via LM Studio (local) |
| Authentication | JWT, Passlib (bcrypt) |

## 📸 Screenshots

![Surveillance Dashboard](complypilot/docs/images/dashboard.png)

![AI Co-Pilot analysis](complypilot/docs/images/ai_copilot.png)

![Rule Engine](complypilot/docs/images/rule_engine.png)

## 🚀 4. Quick Start

### Prerequisites
- Python 3.10+
- Node.js 20+
- Git
- LM Studio with a LLaMA 3 model downloaded

### Step 1: Clone
```bash
git clone https://github.com/apoorvbhargav/Comply-Pilot.git
cd Comply-Pilot/complypilot
```

### Step 2: Backend (Terminal 1)
```bash
cd backend
python -m venv venv

# Windows
.\venv\Scripts\activate
# macOS / Linux
source venv/bin/activate

pip install -r requirements.txt
uvicorn main:app --reload
```

On first run, the database is created automatically with sample trades, rules and a demo user.  
The API runs at http://localhost:8000 (API docs: http://localhost:8000/docs).

### Step 3: Frontend (Terminal 2, from the `complypilot` folder)
```bash
cd frontend
npm install
npm start
```

The app opens at http://localhost:3000. Keep the backend terminal running, as the frontend gets its data from it.

### Step 4: Start the AI
Open LM Studio, load the LLaMA 3 model and start the local server (port `1234`).

### Step 5: Log in
Open http://localhost:3000

- **Email:** `admin@complypilot.com`
- **Password:** `password`

### ⚡ Run again (Windows)
After completing the setup once, double-click `start.bat` in the `complypilot` folder, then start the LM Studio server.

## ⚠️ 5. Current Limitations
- Trade data is sample data, and penny stocks are a fixed list (SUZLON, YESBANK, IDEA)
- Rules cannot be edited from the UI, and rule changes do not update the status of existing trades
- The "Frequency" rule is listed (inactive) but its logic is not implemented
- Dashboard status and AI Co-Pilot severity are calculated separately, so they may differ
- Watchlist entries cannot be removed, and the same client can be added twice
- Reports are placeholders and cannot be downloaded yet
- Settings preferences are not saved, and email notifications are not implemented
- Demo credentials and a hard-coded secret key: not for production use

## 🧯 6. Troubleshooting
- **`uvicorn` not recognized:** activate the virtual environment and run `pip install -r requirements.txt`
- **`no such table: users`:** delete `backend/complypilot.db` and restart the backend
- **`module not found` in frontend:** run `npm install` again, then `npm start`
- **AI analysis not connecting:** check that the LM Studio server is running

---

© 2026 Apoorv Bhargava. All Rights Reserved.

