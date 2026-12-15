# Final Semester Project Report — MoodFlow

**Student Name:** Obaidullah Arshad  
**SAP ID:** 44316  
**Course:** Mobile Application Development (Project 2)  
**Institution:** Riphah International University  
**Application Name:** MoodFlow (`moodflow`)  
**Repository:** [https://github.com/Spectre03/Moodflow-flutter](https://github.com/Spectre03/Moodflow-flutter)  
**Date:** December 15, 2026  

---

## 1. Project Title and Introduction

**Project Title:** MoodFlow — Color-Based Emotional Wellness & AI Companion App  

**Introduction:**  
MoodFlow is a cross-platform mobile application developed in **Flutter (Dart)** using **Material Design 3**. It helps users log, visualize, and understand their daily emotions through **color psychology** instead of plain numerical ratings. The application combines daily mood capture, an interactive monthly calendar, analytical streak and mood distribution insights, offline mindfulness exercises, and a hybrid AI companion powered by Google Gemini with an automatic offline fallback.

---

## 2. Problem Statement, Objectives, and Target Users

### Problem Statement
Many existing mood-tracking apps rely on repetitive text forms or basic 1–5 rating scales, which causes user drop-off and fails to capture nuanced emotional states. Additionally, many apps require cloud accounts or constant internet connectivity, raising privacy concerns for sensitive emotional data.

### Objectives
- Provide an intuitive, engaging way to log daily emotions using an interactive color spectrum.
- Persist mood history locally on the device so user data remains private and available across restarts.
- Present actionable emotional trends (streaks and top mood color distributions) on-device.
- Offer immediate self-care tools (breathing/grounding exercises, wellness tips, and quotes) that work completely offline.
- Integrate a conversational AI companion that adapts to the user's logged mood history and handles offline/CORS limitations gracefully.

### Target Users
- University students and young adults managing academic or daily stress.
- Individuals looking for a private, lightweight emotional journal and mindfulness companion.

---

## 3. Functional Requirements and Feature List

### Core Functional Requirements
1. **Mood Logging (Create/Update):** Users can select any color on the Today screen; the app matches it to the closest predefined mood archetype and saves it for the current date.
2. **Mood History Viewing & Deletion (Read/Delete):** Users can view logged moods on a monthly calendar, inspect details for any date, and delete entries.
3. **Analytics & Streaks:** The app calculates the user's consecutive daily logging streak, total entries, and top 5 mood color percentages.
4. **Offline Wellness Toolkit:** Users can browse 12 daily quotes, cycle through 25+ wellness tips, refresh quick-action cards, and follow 5 guided mindfulness exercises.
5. **AI Emotional Support Chat:** Users can chat with an AI companion, trigger mood pattern analysis, configure a Gemini API key in Settings, and rely on an automatic offline fallback when needed.
6. **Input Validation & Feedback:** Blank chat messages and invalid/empty API keys are handled with clear feedback (`SnackBar` / status indicators).

---

## 4. Application Screen-Flow / Navigation Diagram

```mermaid
flowchart TD
    A["App Launch (MoodPaletteApp)"] --> B["MainNavigation (IndexedStack + Bottom NavigationBar)"]
    B --> C["Tab 1: Today (HomeScreen)"]
    B --> D["Tab 2: Calendar (CalendarScreen)"]
    B --> E["Tab 3: Insights (InsightsScreen)"]
    B --> F["Tab 4: Wellness (DailyTipsScreen)"]
    B --> G["Tab 5: AI Chat (AIChatScreen)"]

    C --> C1["Pick Color -> Match Mood -> Save Entry (SharedPreferences)"]
    D --> D1["Tap Date -> View Mood Details / Delete Entry"]
    E --> E1["View Streak, Total Entries & Top 5 Mood Bars"]
    F --> F1["Cycle Tips, Refresh Quick Actions & Swipe 5 Exercises"]
    G --> G1["Send Message / Quick Action (Gemini API or Mock Fallback)"]
    G --> G2["Settings Dialog (Save/Update Gemini API Key)"]
```

---

## 5. Screenshots of the Completed Application

1. **Today (Home Screen):**

![MoodFlow Home Screen](screenshots/home_screen.png)

2. **Calendar Screen:** *(Available during live demonstration)*
3. **Insights Screen:** *(Available during live demonstration)*
4. **Wellness Screen:** *(Available during live demonstration)*
5. **AI Chat Screen & Settings Dialog:** *(Available during live demonstration)*

---

## 6. Description of Main Screens and Core Features

1. **Today (`HomeScreen` — `lib/screens/home_screen.dart`):**  
   Displays a time-based greeting (Morning/Afternoon/Evening), an animated branding header, an interactive color picker (`ColorPickerWidget`), real-time matching against 12 mood archetypes (`MoodColorData`), impact assessment, personalized tips, and an animated **Save Mood** button.
2. **Calendar (`CalendarScreen` — `lib/screens/calendar_screen.dart`):**  
   Renders a monthly calendar (`MoodCalendar` built on `table_calendar`) with glowing color-coded dots on logged dates. Tapping a date displays its stored mood details and provides a delete option.
3. **Insights (`InsightsScreen` — `lib/screens/insights_screen.dart`):**  
   Aggregates stored `MoodEntry` records to display the current logging streak, total entries, most frequent mood color, and animated distribution bars for the top 5 moods.
4. **Wellness (`DailyTipsScreen` — `lib/screens/daily_tips_screen.dart`):**  
   Provides daily inspirational quotes, rotating wellness tips ("Next Tip"), refreshable quick-action cards, and an interactive carousel of 5 guided exercises (Box Breathing 4-4-4-4, 4-7-8 Breathing, Body Scan, 5-4-3-2-1 Grounding, Loving-Kindness Meditation).
5. **AI Chat (`AIChatScreen` — `lib/screens/ai_chat_screen.dart`):**  
   Provides a conversational interface with quick-action prompts (analyze mood patterns, coping strategies, understand emotions, request support), a status indicator (Real AI vs. Offline Mode), and a Settings dialog for entering a Google Gemini API key.

---

## 7. Application Structure and Major Code Components

```text
lib/
├── main.dart                         # App entry point, Material 3 theme setup, IndexedStack navigation
├── models/
│   ├── mood_entry.dart               # MoodEntry data model with toJson() / fromJson() & dateOnly
│   └── mood_color_data.dart          # 12 predefined moods & Euclidean RGB color-matching algorithm
├── screens/
│   ├── home_screen.dart              # Daily mood selection & saving
│   ├── calendar_screen.dart          # Monthly calendar view & entry deletion
│   ├── insights_screen.dart          # Streak & mood distribution analytics
│   ├── daily_tips_screen.dart        # Quotes, tips, quick actions & mindfulness exercises
│   └── ai_chat_screen.dart           # Hybrid AI chat UI & API key settings
├── services/
│   ├── storage_service.dart          # SharedPreferences JSON CRUD operations
│   ├── ai_chat_service.dart          # Google Gemini (gemini-pro) integration + mood context injection
│   └── mock_ai_chat_service.dart     # Offline rule-based AI fallback service
├── theme/
│   └── app_theme.dart                # Light & Dark Material 3 themes, gradients, Poppins typography
└── widgets/
    ├── color_picker_widget.dart      # Custom color selection widget
    ├── glassmorphic_card.dart        # Reusable frosted-glass card container
    └── mood_calendar.dart            # Custom TableCalendar wrapper with mood dot markers
```

---

## 8. Data Storage, Data Operations, and External Integrations

### Local Data Storage & CRUD (`StorageService` & `MoodEntry`)
- **Storage Mechanism:** `SharedPreferences` stores a JSON-encoded list of `MoodEntry` objects under the key `'mood_entries'`.
- **Create / Update:** `saveMoodEntry(MoodEntry)` reads existing entries, removes any existing entry matching `entry.dateOnly` (ensuring one entry per calendar day), appends the new entry, and writes the updated JSON list.
- **Read:** `getAllMoodEntries()`, `getMoodEntryForDate(DateTime)`, and `getMoodEntriesInRange(DateTime, DateTime)` decode stored JSON into `MoodEntry` objects.
- **Delete:** `deleteMoodEntry(DateTime)` removes the matching date entry and persists the updated list.

### External API Integration (`AIChatService`)
- **API:** Google Gemini (`google_generative_ai` SDK, `gemini-pro` model).
- **Context Injection:** `initializeChat()` and `analyzeMoodPattern()` read recent entries via `StorageService` and inject them into the Gemini prompt so advice reflects the user's real mood history.
- **Error Handling & Fallback:** If the API key is missing/invalid, network is unavailable, or browser CORS blocks requests on Web, `AIChatScreen` catches the failure and seamlessly switches to `MockAIChatService`.
- **Credential Safety:** No real API key is committed in source code (`_defaultApiKey = 'YOUR_API_KEY_HERE'`); users supply their own key at runtime.

---

## 9. Complex Computing Problem Characteristics (CCPCs)

### 9.1 CCPC Implementation Matrix

| Selected CCPC | Problem / Challenge | Analysis / Design Decision | Implementation in the Application | Evidence |
| :--- | :--- | :--- | :--- | :--- |
| **CCPC1 – Range of Conflicting Requirements** | Balancing live generative AI support against offline availability, web browser CORS restrictions, and API key privacy without hard-coding secrets. | Evaluated pure cloud AI (fails offline/on web CORS) vs. pure static responses (lacks personalization). Chose a **Hybrid AI architecture** with runtime user-supplied API keys in `SharedPreferences` and automatic fallback to a local engine. | `AIChatScreen` attempts `AIChatService` (Gemini) when a valid key exists and catches failures to fall back to `MockAIChatService`, updating the UI status badge accordingly. | `lib/screens/ai_chat_screen.dart`, `lib/services/ai_chat_service.dart`, `lib/services/mock_ai_chat_service.dart`, Test Case `TC-09` |
| **CCPC2 – Depth of Analysis Required** | Converting continuous arbitrary RGB/HSV color selections from a free-form color picker into meaningful psychological mood labels, descriptions, and coping tips. | Needed an algorithm to map any 24-bit color to a discrete set of 12 emotional archetypes without restricting the user to a rigid dropdown. Selected **Euclidean distance in RGB color space** to find the nearest mood archetype. | `MoodColorData.findClosestMood(Color)` computes the closest match among 12 `MoodColor` archetypes and dynamically updates emoji, mood name, impact, and tips. | `lib/models/mood_color_data.dart`, `lib/screens/home_screen.dart`, `test/moodflow_test.dart` (`MoodColorData Tests`), `TC-02` |
| **CCPC8 – Interdependence** | Coordinating shared emotional data across 5 independent screens (`Today`, `Calendar`, `Insights`, `Wellness`, `AI Chat`), local persistence, and AI prompt context without losing UI state on tab switches. | Used `IndexedStack` in `MainNavigation` to preserve tab state, a centralized `StorageService` for consistent JSON CRUD, and injected stored mood history into `AIChatService` prompts. | `MainNavigation` (`lib/main.dart`) + `StorageService` (`lib/services/storage_service.dart`) + `_getMoodContext()` in `AIChatService` and `MockAIChatService`. | `lib/main.dart`, `lib/services/storage_service.dart`, `test/moodflow_test.dart` (`StorageService CRUD Tests`), `TC-01`, `TC-04`, `TC-10` |

### 9.2 Evidence Summary (Requirements, Design, Implementation, Verification)
- **Requirements Evidence:** Section 2 & 3 (problem statement, target users, functional requirements).
- **Design Evidence:** Section 4 (screen-flow diagram), Section 7 (layered folder architecture), Section 8 (JSON data model & hybrid AI design).
- **Implementation Evidence:** Source files in `lib/models/`, `lib/screens/`, `lib/services/`, `lib/widgets/`, `lib/theme/`.
- **Verification Evidence:** Automated unit tests in `test/moodflow_test.dart` and functional test cases in `TEST_REPORT.md` / Section 10 below.

---

## 10. Testing Approach, Test Cases, and Results

- **Automated Unit Tests (`test/moodflow_test.dart`):** Tests `MoodEntry` JSON round-trip, `MoodColorData.findClosestMood` matching, `StorageService` CRUD with `SharedPreferences.setMockInitialValues`, and `MockAIChatService` responses.
- **Manual Functional Test Cases (see `TEST_REPORT.md` for full matrix):**
  - `TC-01`: 5-tab navigation with `IndexedStack` state preservation — **Pass**
  - `TC-02` & `TC-03`: Color selection mood matching & saving to `SharedPreferences` — **Pass**
  - `TC-04`: Persistence across app restart — **Pass**
  - `TC-05`: Calendar date inspection & deletion — **Pass**
  - `TC-06`: Insights streak & top 5 mood distribution calculation — **Pass**
  - `TC-07`: Wellness quotes, tips, and 5-exercise carousel — **Pass**
  - `TC-08`, `TC-09`, `TC-10`: AI Chat empty-input validation, offline/CORS fallback, and mood pattern analysis — **Pass**

---

## 11. Known Limitations

1. **Gemini API on Flutter Web:** Direct client-side calls to Google Gemini are blocked by browser CORS policies; live Gemini responses require running on Android, iOS, or Windows Desktop, while Web automatically uses `MockAIChatService`.
2. **Local-Only Storage:** Data is stored locally via `SharedPreferences` (no cloud sync across devices).
3. **Home Screen Note Input:** `MoodEntry` supports an optional `note` field in the data model, which can be expanded with a note text field in future updates.

---

## 12. References and Acknowledgements

- **Flutter & Dart SDK** — Cross-platform UI framework ([https://flutter.dev](https://flutter.dev))
- **`shared_preferences`** — Local key-value persistence
- **`table_calendar`** — Interactive monthly calendar widget
- **`flutter_colorpicker`** — Color spectrum picker widget
- **`google_fonts`** — Poppins typography
- **`google_generative_ai`** — Official Google Gemini Dart SDK
- **`intl`** — Date and time formatting
- **`flutter_lints`** — Recommended Dart static analysis rules
