# ⏱️ Flutter Clean Stopwatch (Bloc + Ticker + Cupertino UI)

This project implements a **high-precision stopwatch** in Flutter following clean architecture principles. It showcases how to properly separate business logic from UI rendering while ensuring time accuracy and smooth screen updates.

### ✅ Key Concepts Demonstrated

| Concept | Why it matters |
|--------|------------------|
| `Stopwatch` for time measurement | Accurate, not affected by UI lag or event loop delays |
| `Bloc` for state management | Clear separation of concerns, scalable architecture |
| `Ticker` for UI updates | Syncs with device refresh rate (60/90/120Hz) for smooth animations |
| Cupertino UI | Native iOS look & feel with a polished design |

> ❗ Unlike typical approaches that use `Timer.periodic` — which leads to drift and inaccurate time — this implementation uses `Stopwatch` to measure real elapsed time and `Ticker` only to repaint the UI.

---

## 🧠 Why This Approach?

Most stopwatch examples online use a `Timer` both to *measure* and *update* time.

This is **wrong** because:

- `Timer` is not precise; it depends on the event loop and can drift
- If the UI freezes or the device is under load, time calculation becomes inaccurate
- It mixes UI concerns with business logic

This project fixes that by splitting responsibilities:

| Responsibility | Implementation |
|----------------|----------------|
| Measure time | `Stopwatch` (domain layer) |
| Manage state | `Bloc` (application layer) |
| Render UI | `Ticker` + Flutter widgets (presentation layer) |

This design is **interview-ready** and reflects production-grade thinking.

---

## 🧱 Architecture Overview

lib/
│
├── domain/
│ └── stopwatch_service.dart # Encapsulates Stopwatch – pure Dart logic
│
├── application/
│ └── stopwatch_bloc.dart # Bloc with events & states for start/pause/reset
│
└── presentation/
└── stopwatch_screen.dart # UI (Cupertino) using a Ticker for repainting

yaml
Copiar código

- The **domain layer** has no Flutter or Bloc imports → 100% testable and reusable
- The **Bloc layer** orchestrates transitions and exposes state to the UI
- The **UI layer** is passive: it renders what the Bloc provides

---

## 🚀 Getting Started

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Run the app
```bash
flutter run
```