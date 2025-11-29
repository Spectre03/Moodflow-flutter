# 🎨 MoodFlow - Your AI-Powered Emotional Wellness Companion

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart&logoColor=white)
![AI Powered](https://img.shields.io/badge/AI-Gemini%20%2B%20Mock-4285F4?logo=google&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

**Track your emotions through colors. Get AI-powered insights. Build emotional awareness.**

[Features](#-features) • [Quick Start](#-quick-start) • [Screenshots](#-app-preview) • [AI Setup](#-ai-setup) • [Documentation](#-documentation)

</div>

---

## ✨ What is MoodFlow?

MoodFlow is a revolutionary mood tracking app that combines **beautiful design**, **intelligent mood analysis**, and **AI-powered emotional support** to help you understand and manage your emotions better.

Unlike traditional mood trackers, MoodFlow uses:
- 🎨 **Color-based mood selection** - Express emotions visually
- 🤖 **Hybrid AI system** - Real AI (Gemini) + Smart offline mode
- 💡 **75+ wellness resources** - Tips, exercises, quotes
- 📊 **Pattern recognition** - Understand your emotional trends
- 🎯 **Gamification** - Streaks and progress tracking

---

## 🚀 Quick Start

### Prerequisites
- Flutter 3.10 or higher
- Dart 3.0 or higher
- Chrome/Edge browser OR Windows/Mac desktop

### Installation

```bash
# 1. Clone or download the project
cd flutter_application_1

# 2. Install dependencies
flutter pub get

# 3. Run on web (Mock AI - works immediately!)
flutter run -d chrome

# 4. OR run on desktop (Real AI supported!)
flutter run -d windows  # Requires Developer Mode enabled
```

**That's it!** The app works immediately with intelligent Mock AI. No API key required!

---

## 🎯 Features

### 🏠 **Home Screen - Mood Tracking**
- **Real-time color picker** with instant mood matching
- **12 predefined moods** with emoji, descriptions, and impact assessments
- **Personalized tips** for each emotional state (3-4 per mood)
- **Time-based greetings** (Morning/Afternoon/Evening)
- **Smooth animations** and visual feedback

### 📅 **Calendar - Visual Journey**
- **Monthly mood calendar** with color-coded days
- **Tap to view/edit/delete** past entries
- **Streak tracking** to build consistency
- **Visual patterns** to spot trends

### 📊 **Insights - Analytics**
- **Current streak counter** with fire emoji
- **Total mood entries** logged
- **Most common mood** with color display
- **Top 5 color distribution** with progress bars
- **Beautiful stat cards** with glassmorphism

### 🧘 **Wellness - Daily Content**
- **12 rotating inspirational quotes** (changes daily)
- **25+ wellness tips** with "Next Tip" button
- **24 quick action cards** (refreshable grid)
- **5 detailed exercises:**
  - Box Breathing (4-4-4-4)
  - 4-7-8 Breathing (sleep aid)
  - Body Scan Meditation
  - 5-4-3-2-1 Grounding
  - Loving-Kindness Meditation
- **Step-by-step instructions** with benefits

### 🤖 **AI Chat - Emotional Support**
- **Hybrid AI system:**
  - ✅ **Real AI (Google Gemini)** - Works on desktop
  - ✅ **Mock AI** - Works on web (automatic fallback)
- **Status indicator** - Shows "Real AI" or "Offline Mode"
- **Emotion detection** - Recognizes anxiety, sadness, happiness, stress, anger, confusion
- **Mood pattern analysis** - Uses your actual mood data
- **Coping strategies** - 6 evidence-based techniques
- **Crisis detection** - Identifies concerning language and provides resources
- **Quick actions** - 4 preset prompts for instant help
- **50+ intelligent responses** - Feels natural and supportive

---

## 🎨 App Preview

### Color Palette
**Light Mode:** Warm coral pink & peach gradients  
**Dark Mode:** Soft lavender & rose purple gradients

### Design Features
- ✨ Glassmorphism effects
- 🌈 Smooth gradient backgrounds
- 💫 Delightful animations
- 🎭 Real-time color transitions
- 💎 Premium typography (Google Fonts - Inter)

---

## 🤖 AI Setup

### Option 1: Use Mock AI (Default - No Setup!)
**Works on:** Web, Desktop, Mobile  
**Setup:** None required  
**Features:** All AI features work offline

The app automatically uses intelligent Mock AI that:
- Detects emotions in your messages
- Provides empathetic responses
- Analyzes your mood patterns
- Suggests coping strategies
- Detects crisis situations

### Option 2: Enable Real AI (Optional)
**Works on:** Desktop only (Windows/Mac/Linux)  
**Requires:** Free Google Gemini API key

#### Steps:
1. **Get API Key:**
   - Visit: [aistudio.google.com/app/apikey](https://aistudio.google.com/app/apikey)
   - Click "Create API Key"
   - Copy the key

2. **Add to App:**
   - Run app on desktop: `flutter run -d windows`
   - Go to AI Chat tab
   - Tap settings icon (⚙️)
   - Paste your API key
   - Tap "Save & Try"

3. **Status Indicator:**
   - 🟢 **Green dot** = Real AI connected
   - 🟠 **Orange dot** = Offline mode (Mock AI)

#### Why Real AI Doesn't Work on Web:
Web browsers block external API calls (CORS policy). This is a browser security feature, not a bug. The Mock AI provides the same features without this limitation!

---

## 📊 Content Statistics

| Category | Count |
|----------|-------|
| Mood Definitions | 12 |
| Inspirational Quotes | 12 |
| Wellness Tips | 25+ |
| Quick Actions | 24 |
| Breathing Exercises | 5 |
| AI Responses | 50+ |
| **Total Content** | **125+** |

---

## 🏗️ Project Structure

```
lib/
├── main.dart                      # App entry & navigation (5 screens)
├── models/
│   ├── mood_entry.dart           # Mood data model
│   └── mood_color_data.dart      # 12 mood definitions with tips
├── services/
│   ├── storage_service.dart      # Local storage (SharedPreferences)
│   ├── ai_chat_service.dart      # Real AI (Google Gemini)
│   └── mock_ai_chat_service.dart # Mock AI (offline fallback)
├── theme/
│   └── app_theme.dart            # Design system & color palette
├── widgets/
│   ├── color_picker_widget.dart  # Real-time color picker
│   ├── glassmorphic_card.dart    # Reusable glass effect
│   └── mood_calendar.dart        # Calendar with mood indicators
└── screens/
    ├── home_screen.dart          # Mood logging with intelligence
    ├── calendar_screen.dart      # Visual mood history
    ├── insights_screen.dart      # Statistics & analytics
    ├── daily_tips_screen.dart    # Wellness content hub
    └── ai_chat_screen.dart       # Hybrid AI companion
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  shared_preferences: ^2.2.2    # Local data storage
  intl: ^0.19.0                 # Date formatting
  table_calendar: ^3.0.9        # Calendar UI component
  flutter_colorpicker: ^1.0.3   # Color selection widget
  google_fonts: ^6.1.0          # Premium typography
  google_generative_ai: ^0.2.2  # Real AI integration
```

---

## 🎯 Use Cases

Perfect for:
- 🧘 **Daily mood tracking** - Quick 30-second logging
- 📊 **Emotional pattern recognition** - Spot trends over time
- 💪 **Building coping skills** - Learn evidence-based techniques
- 🌱 **Personal growth** - Increase emotional awareness
- 🎯 **Habit formation** - Build consistency with streaks
- 💬 **Emotional support** - Get AI-powered guidance
- 📚 **Mental health education** - Learn about emotions

---

## 🔒 Privacy & Security

- ✅ **All mood data stored locally** (SharedPreferences)
- ✅ **No account required** - No sign-up, no login
- ✅ **No data collection** - Your data stays on your device
- ✅ **Optional AI** - Works completely offline
- ✅ **API key stored securely** - Only on your device
- ✅ **You control your data** - Export/delete anytime

---

## 🎨 Design Philosophy

MoodFlow is designed to:
1. **Make mood tracking enjoyable** - Beautiful UI, smooth animations
2. **Provide immediate value** - Instant tips and insights
3. **Build healthy habits** - Gamification and streaks
4. **Validate all emotions** - Non-judgmental, supportive
5. **Educate users** - Teach about emotions and coping
6. **Be accessible** - Works offline, no setup required

---

## 🚀 Running the App

### Web (Recommended for Quick Demo)
```bash
flutter run -d chrome
```
- ✅ Works immediately
- ✅ Mock AI enabled
- ✅ All features available
- ❌ Real AI not supported (CORS)

### Windows Desktop
```bash
# Enable Developer Mode first (Settings → For developers)
flutter run -d windows
```
- ✅ Real AI supported
- ✅ Mock AI fallback
- ✅ Better performance
- ✅ Full feature set

### Build for Production
```bash
# Web
flutter build web

# Windows
flutter build windows

# Android
flutter build apk

# iOS (Mac only)
flutter build ios
```

---

## 🆘 Troubleshooting

### "Flutter command not found"
Add Flutter to your system PATH or use full path to flutter executable.

### "Visual Studio toolchain missing" (Windows)
Install Visual Studio 2022 Community with "Desktop development with C++" workload.

### "AI not responding"
- On web: This is normal - use Mock AI (automatic)
- On desktop: Check API key in settings

### "Developer Mode required" (Windows)
Enable in Settings → Privacy & Security → For developers → Developer Mode

---

## 💡 Pro Tips

1. **Log moods daily** - Build a streak for better insights
2. **Try different emotions** - Explore all 12 mood colors
3. **Use quick actions** - Tap 💡 in AI chat for instant prompts
4. **Refresh wellness content** - Get new tips and actions
5. **Practice exercises** - Try all 5 breathing techniques
6. **Check patterns** - Review calendar weekly for trends

---

## 🎉 What Makes MoodFlow Special

### vs. Other Mood Trackers:

| Feature | MoodFlow | Others |
|---------|----------|--------|
| AI Companion | ✅ Hybrid (Real + Mock) | ❌ or 💰 Paid |
| Works Offline | ✅ Fully functional | ❌ Limited |
| Mood Descriptions | ✅ 12 detailed | ❌ Basic |
| Wellness Content | ✅ 125+ pieces | ❌ Limited |
| Design Quality | ✅ Premium | ❌ Basic |
| Setup Required | ✅ None | ❌ Account needed |
| Cost | ✅ FREE | 💰 Subscription |
| Privacy | ✅ 100% local | ⚠️ Cloud storage |

---

## 📚 Documentation

- **[FEATURES.md](FEATURES.md)** - Complete feature list
- **[AI_CHATBOT_SETUP.md](AI_CHATBOT_SETUP.md)** - Detailed AI setup guide
- **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** - Common issues & solutions
- **[COMPLETE.md](COMPLETE.md)** - Implementation summary

---

## 🤝 Contributing

This is a personal project, but suggestions are welcome! Feel free to:
- Report bugs
- Suggest features
- Share feedback
- Fork and customize

---

## 📄 License

MIT License - Feel free to use and modify for personal or commercial projects.

---

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework
- **Google** - Gemini AI API
- **Package Maintainers** - All dependencies
- **Mental Health Professionals** - Guidance on wellness content
- **Design Community** - Inspiration for UI/UX

---

## 📞 Support

Having issues?
1. Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
2. Review documentation files
3. Run `flutter doctor` to check setup
4. Ensure dependencies are installed

---

## 🎯 Roadmap

Future enhancements:
- [ ] Mood journaling with notes
- [ ] Daily reminders & notifications
- [ ] Export mood calendar as image
- [ ] Home screen widgets
- [ ] Social sharing features
- [ ] Multiple moods per day
- [ ] Custom color palettes
- [ ] Advanced analytics & charts
- [ ] Voice mood logging
- [ ] Integration with health apps

---

<div align="center">

## 💜 Made with Flutter

**MoodFlow - Where emotions meet intelligence**

Track your moods • Understand your patterns • Get AI-powered support

**All for FREE** 🚀

---

### Quick Links

[🚀 Get Started](#-quick-start) • [🤖 AI Setup](#-ai-setup) • [📚 Docs](#-documentation) • [🎨 Features](#-features)

---

**Star ⭐ this project if you find it helpful!**

</div>
