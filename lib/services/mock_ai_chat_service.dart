import 'dart:math';
import 'package:flutter/material.dart';
import '../models/mood_entry.dart';
import '../models/mood_color_data.dart';
import '../services/storage_service.dart';

class MockAIChatService {
  final StorageService _storageService = StorageService();
  final Random _random = Random();

  // Greeting responses
  final List<String> _greetings = [
    'Hi! I\'m here to support you. How are you feeling today? 💙',
    'Hello! It\'s great to hear from you. What\'s on your mind? 🌟',
    'Hey there! I\'m here to listen. How can I help you today? 💜',
    'Hi! Thanks for reaching out. How are you doing? 🌈',
  ];

  // Empathetic responses for different emotions
  final Map<String, List<String>> _emotionResponses = {
    'anxious': [
      'I hear you. Anxiety can feel overwhelming. Try taking 5 deep breaths - breathe in for 4 counts, hold for 4, and exhale for 6. This activates your body\'s calm response. You\'re not alone in this feeling. 💙',
      'Anxiety is tough, but you\'re tougher. Have you tried the 5-4-3-2-1 grounding technique in the Wellness tab? It can help bring you back to the present moment. I\'m here with you. 🌟',
      'I understand how difficult anxiety feels. Your body is trying to protect you, even if it doesn\'t feel helpful right now. Try the box breathing exercise - it really works. You\'ve got this. 💪',
    ],
    'sad': [
      'I\'m sorry you\'re feeling down. It\'s okay to not be okay sometimes. These feelings are temporary, even when they feel endless. Would talking about what\'s bothering you help? I\'m here to listen. 💜',
      'Sadness is a valid emotion, and I\'m glad you\'re acknowledging it. Sometimes we need to sit with difficult feelings. Remember to be gentle with yourself. What usually helps you feel a bit better? 🌈',
      'I hear you, and I\'m here for you. Difficult emotions are part of being human. Have you tried journaling your thoughts? Sometimes getting them out helps. You\'re stronger than you know. 💙',
    ],
    'happy': [
      'That\'s wonderful! I love seeing you in a positive space. What\'s bringing you joy today? Savoring these moments helps build resilience for tougher times. Keep shining! ✨',
      'I\'m so glad you\'re feeling happy! This is beautiful. Make sure to capture this feeling - maybe write down what made you feel this way. You deserve this happiness! 🌟',
      'Your happiness is contagious! It\'s great to hear you\'re doing well. Enjoy this moment fully. What are you grateful for today? 💛',
    ],
    'stressed': [
      'Stress is really challenging. Let\'s break it down - what\'s the biggest thing weighing on you right now? Sometimes naming it helps. Also, try the breathing exercises in the Wellness tab. You can handle this. 💪',
      'I understand stress can feel overwhelming. Remember: you can only control what you can control. Focus on one small thing at a time. Have you taken a break today? Even 5 minutes helps. 🌿',
      'Stress is your body\'s way of saying it needs support. What\'s one thing you can let go of today? And remember to breathe - it sounds simple, but it really helps reset your nervous system. 💙',
    ],
    'angry': [
      'Anger is a valid emotion - it often tells us something important. What triggered this feeling? Once you identify it, you can address it. In the meantime, physical movement can help release that energy. 🔥',
      'I hear your frustration. Anger can be powerful, but you\'re in control of how you respond to it. Try counting to 10, taking deep breaths, or going for a quick walk. What do you need right now? 💪',
      'It\'s okay to feel angry. This emotion is trying to tell you something. Once you\'ve calmed down a bit, think about what boundary was crossed or what need wasn\'t met. I\'m here to help you process this. 🌟',
    ],
    'confused': [
      'Feeling confused is uncomfortable, but it often means you\'re on the edge of understanding something new. What\'s making you feel uncertain? Let\'s talk through it together. 🤔',
      'Confusion is okay - it means you\'re thinking deeply about something. Sometimes we need to sit with uncertainty before clarity comes. What questions are on your mind? 💭',
      'I understand feeling lost or confused. It\'s part of the human experience. What would help you gain clarity? Sometimes talking it out helps organize our thoughts. I\'m listening. 💜',
    ],
  };

  // General supportive responses
  final List<String> _supportiveResponses = [
    'I\'m here to listen. Tell me more about what you\'re experiencing. Your feelings are valid. 💙',
    'Thank you for sharing that with me. It takes courage to open up about how we feel. How can I support you right now? 🌟',
    'I hear you. Emotions can be complex and sometimes overwhelming. You\'re doing great by acknowledging them. What do you need in this moment? 💜',
    'That sounds challenging. Remember, you don\'t have to go through this alone. I\'m here, and there are people who care about you. What would help right now? 🌈',
  ];

  // Pattern analysis responses
  final List<String> _patternAnalysisTemplates = [
    'Looking at your recent moods, I notice {observation}. {trend}. My suggestion: {suggestion}',
    'Your mood pattern shows {observation}. This {trend}. Consider: {suggestion}',
    'I see {observation} in your emotional journey. {trend}. Here\'s what might help: {suggestion}',
  ];

  Future<String> sendMessage(String message) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate thinking

    final lowerMessage = message.toLowerCase();

    // Check for greetings
    if (_isGreeting(lowerMessage)) {
      return _greetings[_random.nextInt(_greetings.length)];
    }

    // Check for specific emotions
    for (var emotion in _emotionResponses.keys) {
      if (lowerMessage.contains(emotion) || 
          lowerMessage.contains(emotion.substring(0, emotion.length - 1))) {
        return _emotionResponses[emotion]![_random.nextInt(_emotionResponses[emotion]!.length)];
      }
    }

    // Check for mood pattern analysis request
    if (lowerMessage.contains('pattern') || lowerMessage.contains('analyze')) {
      return await analyzeMoodPattern();
    }

    // Check for coping strategy request
    if (lowerMessage.contains('coping') || lowerMessage.contains('strategy') || 
        lowerMessage.contains('help me')) {
      return _getCopingStrategy();
    }

    // Check for crisis keywords
    if (_containsCrisisKeywords(lowerMessage)) {
      return _getCrisisResponse();
    }

    // Default supportive response
    return _supportiveResponses[_random.nextInt(_supportiveResponses.length)];
  }

  bool _isGreeting(String message) {
    final greetings = ['hello', 'hi', 'hey', 'good morning', 'good afternoon', 'good evening'];
    return greetings.any((greeting) => message.startsWith(greeting));
  }

  Future<String> analyzeMoodPattern() async {
    try {
      final entries = await _storageService.getAllMoodEntries();
      
      if (entries.isEmpty) {
        return 'I don\'t have enough mood data yet to analyze patterns. Keep logging your moods daily, and I\'ll be able to provide insights! 📊';
      }

      if (entries.length < 3) {
        return 'You\'re building a great habit! Log a few more moods, and I\'ll be able to identify patterns and trends in your emotional journey. Keep it up! 🌟';
      }

      final stats = await _storageService.getStatistics();
      final recentMoods = entries.take(7).toList();
      
      // Analyze trend
      String observation = '';
      String trend = '';
      String suggestion = '';

      if (stats['currentStreak'] >= 5) {
        observation = 'you\'ve been consistently tracking your moods for ${stats['currentStreak']} days';
        trend = 'This shows great self-awareness and commitment to your emotional wellbeing';
        suggestion = 'Keep up this amazing streak! Consider adding notes to your entries for deeper insights';
      } else if (stats['totalEntries'] >= 10) {
        final mostCommon = stats['mostCommonColor'] != null 
            ? MoodColorData.findClosestMood(Color(stats['mostCommonColor']))?.name 
            : null;
        observation = 'your most common mood is $mostCommon';
        trend = 'This suggests a general emotional baseline';
        suggestion = 'Notice what activities or situations lead to different moods';
      } else {
        observation = 'you\'re starting to build emotional awareness';
        trend = 'Every mood you log helps you understand yourself better';
        suggestion = 'Try to log your mood at the same time each day for better patterns';
      }

      final template = _patternAnalysisTemplates[_random.nextInt(_patternAnalysisTemplates.length)];
      return '📊 ' + template
          .replaceAll('{observation}', observation)
          .replaceAll('{trend}', trend)
          .replaceAll('{suggestion}', suggestion);
          
    } catch (e) {
      return 'I\'m having trouble accessing your mood data right now. Please try again in a moment.';
    }
  }

  String _getCopingStrategy() {
    final strategies = [
      '💡 Try the 5-4-3-2-1 grounding technique: Name 5 things you see, 4 you can touch, 3 you hear, 2 you smell, and 1 you taste. This brings you back to the present moment and can interrupt anxious thoughts.',
      '🫁 Practice box breathing: Breathe in for 4 counts, hold for 4, exhale for 4, hold for 4. Repeat 4 times. This activates your parasympathetic nervous system and promotes calm.',
      '📝 Try journaling: Write down your thoughts and feelings without judgment. Getting them out of your head and onto paper can provide relief and clarity.',
      '🚶 Take a mindful walk: Even 10 minutes of movement can shift your mood. Pay attention to your surroundings - the sights, sounds, and sensations.',
      '💪 Progressive muscle relaxation: Tense and release each muscle group from your toes to your head. This releases physical tension that often accompanies emotional stress.',
      '🎵 Create a mood-shifting playlist: Music can powerfully influence our emotional state. Have playlists ready for when you need an energy boost or calming down.',
    ];
    return strategies[_random.nextInt(strategies.length)];
  }

  bool _containsCrisisKeywords(String message) {
    final crisisKeywords = [
      'suicide', 'suicidal', 'kill myself', 'end my life', 'want to die',
      'better off dead', 'no reason to live', 'can\'t go on',
    ];
    return crisisKeywords.any((keyword) => message.contains(keyword));
  }

  String _getCrisisResponse() {
    return '''
I'm really concerned about what you're sharing. Please know that you're not alone, and there are people who want to help.

🆘 Crisis Resources:
• National Suicide Prevention Lifeline: 988 (US)
• Crisis Text Line: Text HOME to 741741
• International: findahelpline.com

Please reach out to one of these resources or a trusted person right now. Your life matters, and things can get better with the right support.

I'm an AI and not equipped to handle crisis situations, but these trained professionals are available 24/7 and truly want to help. 💜
''';
  }

  Future<String> getSuggestionForMood(MoodColor mood) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    final responses = {
      'Joyful': 'I love that you\'re feeling joyful! This is wonderful. Make sure to savor this moment and maybe write down what\'s bringing you joy. These positive memories become anchors during tougher times. Keep shining! ✨',
      'Serene': 'Feeling calm and peaceful is such a gift. You\'re in a great space for reflection or meditation. Consider what helped you reach this state so you can recreate it when needed. Enjoy this tranquility. 🌊',
      'Energetic': 'That energy is amazing! Channel it into something productive or creative. This is a great time to tackle challenges or try something new. Just remember to pace yourself so you don\'t burn out. 🔥',
      'Balanced': 'Being grounded and balanced is a wonderful state. You\'re in harmony right now. This is a good time for planning, decision-making, or helping others. Appreciate this equilibrium. 🌿',
      'Creative': 'Your creative energy is flowing! This is the perfect time to work on projects, brainstorm ideas, or express yourself artistically. Don\'t hold back - let your imagination run wild. ✨',
      'Warm': 'Your warmth and enthusiasm are beautiful! This is great energy for connecting with others and spreading positivity. Reach out to someone you care about - they\'ll appreciate it. 🧡',
      'Gentle': 'Feeling loving and compassionate is precious. Direct some of that kindness toward yourself too. This is a good time for self-care and nurturing relationships. You deserve love. 💗',
      'Reflective': 'Deep thinking can lead to important insights. Take time to journal or meditate on what\'s on your mind. These contemplative moments often bring clarity and wisdom. 🌙',
      'Neutral': 'It\'s okay to feel neutral sometimes. Not every day needs to be extreme. Use this calm space to check in with yourself and see what you need. You\'re doing fine. 😌',
      'Sad': 'I\'m sorry you\'re feeling down. Sadness is a valid emotion that deserves acknowledgment. Be gentle with yourself, reach out to someone if you can, and remember this feeling is temporary. 💙',
      'Anxious': 'Anxiety is really uncomfortable. Try the breathing exercises in the Wellness tab - they genuinely help. Remember, your thoughts aren\'t facts. You\'re safe right now. 💜',
      'Frustrated': 'Frustration shows you care about something. Once you calm down, think about what you can control and let go of what you can\'t. Physical activity can help release this energy. 💪',
    };

    for (var key in responses.keys) {
      if (mood.name.contains(key)) {
        return responses[key]!;
      }
    }

    return mood.tips.first;
  }

  void resetChat() {
    // Nothing to reset for mock AI
  }
}
