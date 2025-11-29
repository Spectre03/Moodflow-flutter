import 'package:flutter/material.dart';

class MoodColor {
  final String name;
  final Color color;
  final String emoji;
  final String mood;
  final String description;
  final String impact;
  final List<String> tips;

  const MoodColor({
    required this.name,
    required this.color,
    required this.emoji,
    required this.mood,
    required this.description,
    required this.impact,
    required this.tips,
  });
}

class MoodColorData {
  static const List<MoodColor> predefinedMoods = [
    MoodColor(
      name: 'Joyful Yellow',
      color: Color(0xFFFBBF24),
      emoji: '😊',
      mood: 'Happy & Optimistic',
      description: 'Feeling bright, cheerful, and full of positive energy. This sunny mood brings warmth and light to your day.',
      impact: 'Positive - Boosts creativity and social connections',
      tips: [
        'Share your happiness with others',
        'Try something new today',
        'Capture this moment in a journal',
      ],
    ),
    MoodColor(
      name: 'Serene Blue',
      color: Color(0xFF3B82F6),
      emoji: '😌',
      mood: 'Calm & Peaceful',
      description: 'A tranquil state of mind. You feel centered, balanced, and at ease with yourself and the world.',
      impact: 'Positive - Promotes clarity and focus',
      tips: [
        'Practice mindfulness or meditation',
        'Enjoy some quiet time',
        'Reflect on what brings you peace',
      ],
    ),
    MoodColor(
      name: 'Energetic Red',
      color: Color(0xFFEF4444),
      emoji: '🔥',
      mood: 'Passionate & Motivated',
      description: 'Full of energy and drive! You\'re ready to take on challenges and make things happen.',
      impact: 'Intense - Channel this energy productively',
      tips: [
        'Set and tackle a challenging goal',
        'Exercise or do physical activity',
        'Be mindful not to overwhelm yourself',
      ],
    ),
    MoodColor(
      name: 'Balanced Green',
      color: Color(0xFF10B981),
      emoji: '🌿',
      mood: 'Grounded & Stable',
      description: 'Feeling harmonious and balanced. You\'re in tune with yourself and your surroundings.',
      impact: 'Positive - Supports growth and renewal',
      tips: [
        'Spend time in nature',
        'Focus on personal growth',
        'Help others or volunteer',
      ],
    ),
    MoodColor(
      name: 'Creative Purple',
      color: Color(0xFFA855F7),
      emoji: '✨',
      mood: 'Inspired & Imaginative',
      description: 'Your creative juices are flowing! You feel inspired and ready to express yourself.',
      impact: 'Positive - Enhances creativity and intuition',
      tips: [
        'Work on a creative project',
        'Explore new ideas',
        'Express yourself through art or writing',
      ],
    ),
    MoodColor(
      name: 'Warm Orange',
      color: Color(0xFFF97316),
      emoji: '🧡',
      mood: 'Enthusiastic & Social',
      description: 'Feeling warm, friendly, and ready to connect with others. Your social energy is high!',
      impact: 'Positive - Encourages connection and warmth',
      tips: [
        'Reach out to friends or family',
        'Join a social activity',
        'Spread kindness and positivity',
      ],
    ),
    MoodColor(
      name: 'Gentle Pink',
      color: Color(0xFFEC4899),
      emoji: '💗',
      mood: 'Loving & Compassionate',
      description: 'Your heart is open and full of love. You feel compassionate towards yourself and others.',
      impact: 'Positive - Nurtures relationships and self-love',
      tips: [
        'Practice self-care',
        'Show appreciation to loved ones',
        'Do something kind for yourself',
      ],
    ),
    MoodColor(
      name: 'Deep Indigo',
      color: Color(0xFF6366F1),
      emoji: '🌙',
      mood: 'Reflective & Thoughtful',
      description: 'In a contemplative mood, thinking deeply about life, goals, and meaning.',
      impact: 'Neutral - Good for introspection',
      tips: [
        'Journal your thoughts',
        'Set meaningful goals',
        'Have deep conversations',
      ],
    ),
    MoodColor(
      name: 'Cloudy Gray',
      color: Color(0xFF6B7280),
      emoji: '😐',
      mood: 'Neutral & Uncertain',
      description: 'Feeling neither good nor bad, just existing. It\'s okay to have these days.',
      impact: 'Neutral - A natural part of life',
      tips: [
        'Be gentle with yourself',
        'Do small, manageable tasks',
        'Reach out if you need support',
      ],
    ),
    MoodColor(
      name: 'Stormy Dark Blue',
      color: Color(0xFF1E3A8A),
      emoji: '😔',
      mood: 'Sad & Low',
      description: 'Feeling down or melancholic. Remember, this is temporary and it\'s okay to not be okay.',
      impact: 'Challenging - Needs care and attention',
      tips: [
        'Talk to someone you trust',
        'Practice self-compassion',
        'Consider professional support if needed',
        'Do gentle activities that comfort you',
      ],
    ),
    MoodColor(
      name: 'Anxious Teal',
      color: Color(0xFF14B8A6),
      emoji: '😰',
      mood: 'Anxious & Restless',
      description: 'Feeling worried or on edge. Your mind might be racing with concerns.',
      impact: 'Challenging - Needs calming techniques',
      tips: [
        'Practice deep breathing exercises',
        'Ground yourself in the present moment',
        'Write down your worries',
        'Talk to someone or seek support',
      ],
    ),
    MoodColor(
      name: 'Frustrated Crimson',
      color: Color(0xFFDC2626),
      emoji: '😤',
      mood: 'Frustrated & Irritated',
      description: 'Things aren\'t going as planned and you\'re feeling annoyed or frustrated.',
      impact: 'Challenging - Needs healthy outlets',
      tips: [
        'Take a break and step away',
        'Physical exercise can help',
        'Identify what you can control',
        'Practice patience with yourself',
      ],
    ),
  ];

  static MoodColor? findClosestMood(Color selectedColor) {
    if (predefinedMoods.isEmpty) return null;

    MoodColor closest = predefinedMoods[0];
    double minDistance = _colorDistance(selectedColor, closest.color);

    for (var mood in predefinedMoods) {
      double distance = _colorDistance(selectedColor, mood.color);
      if (distance < minDistance) {
        minDistance = distance;
        closest = mood;
      }
    }

    return closest;
  }

  static double _colorDistance(Color c1, Color c2) {
    // Calculate Euclidean distance in RGB space
    int rDiff = c1.red - c2.red;
    int gDiff = c1.green - c2.green;
    int bDiff = c1.blue - c2.blue;
    
    return (rDiff * rDiff + gDiff * gDiff + bDiff * bDiff).toDouble();
  }
}
