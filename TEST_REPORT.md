# MoodFlow — Testing & Quality Assurance Report

**Project:** MoodFlow (`moodflow` / `flutter_application_1`)  
**Course:** Mobile Application Development (Project 2)  
**Date:** December 15, 2026  
**Target Platforms:** Android / iOS / Windows Desktop / Web  

---

## 1. Testing Approach

The MoodFlow application was verified across two layers:
1. **Automated Unit & Service Tests (`test/moodflow_test.dart`)**:
   - Verifies `MoodEntry` JSON serialization and deserialization (`toJson` / `fromJson` / `dateOnly`).
   - Verifies `MoodColorData` color-matching algorithm (`findClosestMood`) across predefined and arbitrary colors.
   - Verifies `StorageService` Create, Read, Update, and Delete (CRUD) persistence using `SharedPreferences.setMockInitialValues`.
   - Verifies `MockAIChatService` offline fallback responses and mood pattern analysis.
2. **Manual Functional & UI Testing**:
   - End-to-end verification of all 5 navigation tabs (`Today`, `Calendar`, `Insights`, `Wellness`, `AI Chat`), data persistence across restarts, input validation, and error handling.

---

## 2. Functional & UI Test Cases

| ID | Feature / Screen | Test Scenario | Expected Result | Status |
| :--- | :--- | :--- | :--- | :--- |
| **TC-01** | App Launch & Navigation | Launch app and tap all 5 bottom navigation tabs | All 5 screens load cleanly with preserved state (`IndexedStack`) and no broken routes | **Pass** |
| **TC-02** | Today (Home) — Mood Selection | Pick a color using the color picker | Closest mood archetype, emoji, description, impact, and tips update in real time | **Pass** |
| **TC-03** | Today (Home) — Save Mood | Tap **Save Mood** button | Entry is saved to `SharedPreferences` and floating confirmation `SnackBar` appears | **Pass** |
| **TC-04** | Data Persistence | Save a mood, close/reload the app, reopen | Saved mood for today remains loaded on Home, Calendar, and Insights | **Pass** |
| **TC-05** | Calendar — Read & Delete | Tap a date with a logged mood dot, then delete | Mood details display; deleting removes entry and updates calendar dot | **Pass** |
| **TC-06** | Insights — Analytics | Log moods across multiple days and open Insights | Streak counter, total entries, and top mood distribution bars reflect stored data | **Pass** |
| **TC-07** | Wellness — Exercises & Tips | Cycle through quotes, tap **Next Tip**, swipe exercise carousel | Rotating tips, quick actions, and 5 guided exercises render without overflow | **Pass** |
| **TC-08** | AI Chat — Input Validation | Attempt to send an empty/whitespace-only message | Empty message is ignored; no blank chat bubble is sent | **Pass** |
| **TC-09** | AI Chat — Offline / Web Fallback | Send message without a Gemini API key or on Web (CORS) | App falls back to `MockAIChatService` without crashing and displays offline status | **Pass** |
| **TC-10** | AI Chat — Pattern Analysis | Tap Quick Action -> **Analyze Mood Patterns** | App reads stored mood history and returns a contextual summary | **Pass** |

---

## 3. Code Quality & Pre-Submission Cleanup

- **Debug Statements Removed:** Removed `print(...)` debug statements from `lib/screens/ai_chat_screen.dart` and `lib/services/ai_chat_service.dart`.
- **Secret Management:** Verified no live API keys or credentials are hard-coded (`_defaultApiKey` uses placeholder `'YOUR_API_KEY_HERE'`; keys are stored at runtime in `SharedPreferences`).
- **Automated Test Suite Added:** Added `test/moodflow_test.dart` covering models, color matching, local CRUD storage, and AI fallback logic.

---

## 4. Known Limitations

1. **Google Gemini API on Web:** Browser CORS policy blocks direct client-side requests to the Gemini API on Flutter Web; the app automatically falls back to `MockAIChatService` on web browsers and uses live Gemini on Desktop/Android/iOS when a valid API key is configured.
2. **Local-Only Persistence:** Mood entries are stored locally via `SharedPreferences` rather than a remote cloud database, prioritizing user privacy and offline availability.
