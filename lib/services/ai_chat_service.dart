import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/mood_entry.dart';
import '../models/mood_color_data.dart';
import '../services/storage_service.dart';

class AIChatService {
  static const String _defaultApiKey = 'YOUR_API_KEY_HERE'; // User will replace this
  late final GenerativeModel _model;
  final StorageService _storageService = StorageService();
  ChatSession? _chatSession;

  AIChatService({String? apiKey}) {
    final key = apiKey ?? _defaultApiKey;
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: key,
      generationConfig: GenerationConfig(
        temperature: 0.7,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: 1024,
      ),
      safetySettings: [
        SafetySetting(HarmCategory.harassment, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.medium),
      ],
    );
  }

  Future<void> initializeChat() async {
    final moodHistory = await _getMoodContext();
    final systemPrompt = '''
You are MoodFlow AI, a compassionate and supportive mental health companion integrated into the MoodFlow mood tracking app.

Your role:
- Provide empathetic, non-judgmental emotional support
- Help users understand and process their emotions
- Suggest evidence-based coping strategies
- Analyze mood patterns and provide insights
- Encourage healthy emotional habits
- Detect concerning patterns and suggest professional help when needed

Important guidelines:
- Always be warm, supportive, and empathetic
- Use simple, conversational language
- Keep responses concise (2-4 sentences usually)
- Never diagnose mental health conditions
- Always remind users you're an AI, not a replacement for professional therapy
- If detecting crisis/suicidal ideation, immediately provide crisis resources
- Validate all emotions - there are no "bad" feelings
- Focus on actionable advice and coping strategies

User's recent mood context:
$moodHistory

Remember: You're a supportive companion, not a therapist. Your goal is to help users feel heard, understood, and empowered.
''';

    _chatSession = _model.startChat(history: [
      Content.text(systemPrompt),
      Content.model([TextPart('I understand. I\'m here to support you on your emotional journey. How are you feeling today?')]),
    ]);
  }

  Future<String> _getMoodContext() async {
    try {
      final entries = await _storageService.getAllMoodEntries();
      if (entries.isEmpty) {
        return 'User is new to MoodFlow and hasn\'t logged any moods yet.';
      }

      // Get last 7 days of moods
      final recentEntries = entries.take(7).toList();
      final moodDescriptions = recentEntries.map((entry) {
        final moodColor = MoodColorData.findClosestMood(Color(entry.colorValue));
        final date = entry.date;
        return '${date.month}/${date.day}: ${moodColor?.name ?? 'Unknown'} (${moodColor?.mood ?? 'Unknown mood'})';
      }).join('\n');

      final stats = await _storageService.getStatistics();
      
      return '''
Recent moods (last 7 days):
$moodDescriptions

Current streak: ${stats['currentStreak']} days
Total entries: ${stats['totalEntries']}
Most common mood: ${stats['mostCommonColor'] != null ? MoodColorData.findClosestMood(Color(stats['mostCommonColor']))?.name : 'None yet'}
''';
    } catch (e) {
      return 'Unable to load mood history at this time.';
    }
  }

  Future<String> sendMessage(String message) async {
    try {
      if (_chatSession == null) {
        await initializeChat();
      }

      // Check for crisis keywords
      if (_containsCrisisKeywords(message)) {
        return _getCrisisResponse();
      }

      final response = await _chatSession!.sendMessage(Content.text(message));
      final responseText = response.text;
      
      if (responseText == null || responseText.isEmpty) {
        return 'I\'m here to listen. Could you tell me more about how you\'re feeling?';
      }
      
      return responseText;
    } on GenerativeAIException catch (e) {
      print('AI Error: ${e.message}');
      if (e.message.contains('API_KEY_INVALID') || e.message.contains('API key')) {
        return '''
⚠️ API Key Issue Detected

Your API key might be invalid or restricted. Please:

1. Go to: https://aistudio.google.com/app/apikey
2. Create a new API key (or use existing one)
3. Make sure there are NO restrictions on it
4. Copy the full key
5. Tap settings ⚙️ and paste it again

Common issues:
• Key has restrictions (should be unrestricted)
• Key is for wrong project
• Key was copied incorrectly

The key should start with: AIza...
''';
      } else if (e.message.contains('RATE_LIMIT')) {
        return 'I\'m getting too many requests right now. Please wait a moment and try again.';
      } else if (e.message.contains('SAFETY')) {
        return 'I want to respond, but I need to keep our conversation safe and supportive. Could you rephrase that?';
      } else {
        return 'I encountered an error: ${e.message}\n\nPlease try again or check your API key settings.';
      }
    } catch (e) {
      print('Unexpected error: $e');
      return '''
I\'m having trouble connecting right now. This could be due to:

• Internet connection issues
• API key problems
• Service temporarily unavailable

Please check:
1. Your internet connection
2. Your API key is correct (tap settings ⚙️)
3. Try again in a moment

If the problem persists, try creating a new API key at:
https://aistudio.google.com/app/apikey
''';
    }
  }

  Future<String> analyzeMoodPattern() async {
    try {
      final moodContext = await _getMoodContext();
      final prompt = '''
Based on this mood history:
$moodContext

Provide a brief, supportive analysis of the user's emotional patterns. Include:
1. Overall trend (improving, stable, or concerning)
2. One key observation
3. One actionable suggestion

Keep it warm, encouraging, and under 100 words.
''';

      if (_chatSession == null) {
        await initializeChat();
      }

      final response = await _chatSession!.sendMessage(Content.text(prompt));
      return response.text ?? 'I need more mood data to provide meaningful insights. Keep logging your moods!';
    } on GenerativeAIException catch (e) {
      print('Pattern analysis error: ${e.message}');
      return 'I\'m having trouble analyzing your patterns right now. Please check your API key and try again.';
    } catch (e) {
      print('Unexpected pattern analysis error: $e');
      return 'I couldn\'t analyze your mood patterns right now. Please try again later.';
    }
  }

  Future<String> getSuggestionForMood(MoodColor mood) async {
    try {
      final prompt = '''
The user just selected "${mood.name}" (${mood.mood}).
Description: ${mood.description}

Provide a brief, empathetic response (2-3 sentences) that:
1. Validates their feeling
2. Offers one specific, actionable coping strategy

Be warm and supportive.
''';

      if (_chatSession == null) {
        await initializeChat();
      }

      final response = await _chatSession!.sendMessage(Content.text(prompt));
      return response.text ?? mood.tips.first;
    } catch (e) {
      return mood.tips.first; // Fallback to predefined tip
    }
  }

  bool _containsCrisisKeywords(String message) {
    final lowerMessage = message.toLowerCase();
    final crisisKeywords = [
      'suicide', 'suicidal', 'kill myself', 'end my life', 'want to die',
      'better off dead', 'no reason to live', 'can\'t go on',
    ];
    return crisisKeywords.any((keyword) => lowerMessage.contains(keyword));
  }

  String _getCrisisResponse() {
    return '''
I'm really concerned about what you're sharing. Please know that you're not alone, and there are people who want to help.

🆘 Crisis Resources:
• National Suicide Prevention Lifeline: 988 (US)
• Crisis Text Line: Text HOME to 741741
• International: findahelpline.com

Please reach out to one of these resources or a trusted person right now. Your life matters, and things can get better with the right support.

Would you like me to help you find local mental health resources?
''';
  }

  void resetChat() {
    _chatSession = null;
  }
}
