# Offline Factory Management App (Intern Assignment)

## Overview
This is a cross-platform, offline-first mobile application built using **Flutter**.  
The app is designed for factory shop-floor usage where internet connectivity may be unreliable.

Operators can record machine downtime and maintenance activities offline, and supervisors can review and acknowledge alerts. All data is stored locally and automatically synced when internet connectivity is available.

---

## Features

### Authentication (Mocked)
- Login with any email
- Role selection: Operator / Supervisor
- No real backend authentication (mock JWT logic)

### Operator Features
- View machine list with status
- Record downtime with reason (works offline)
- Add maintenance tasks with notes (works offline)
- All data is saved locally and queued for sync

### Supervisor Features
- View incoming alert events (mocked stream)
- Acknowledge and clear alerts
- Alert lifecycle: CREATED → ACKNOWLEDGED → CLEARED

### Offline-First & Sync
- Data stored locally using SQLite
- Works in airplane mode
- Pending records are auto-synced when internet is available
- Sync runs automatically when the app restarts or Home screen loads

### Reports
- Machine-wise daily summary
- Downtime count per machine
- Top downtime reason per machine

---

## Tech Stack
- Flutter (Dart)
- Provider (state management)
- SQLite (sqflite)
- Connectivity Plus (internet detection)

---

## How to Run

### Prerequisites
- Flutter SDK installed
- Android Studio / Emulator

### Steps
```bash
flutter pub get
flutter run
