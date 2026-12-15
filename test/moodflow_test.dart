import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:moodflow/models/mood_entry.dart';
import 'package:moodflow/models/mood_color_data.dart';
import 'package:moodflow/services/storage_service.dart';
import 'package:moodflow/services/mock_ai_chat_service.dart';

void main() {
  group('MoodEntry Model Tests', () {
    test('toJson and fromJson preserve date, colorValue, and note', () {
      final date = DateTime(2026, 12, 15, 10, 30);
      final entry = MoodEntry(
        date: date,
        colorValue: 0xFFFBBF24,
        note: 'Feeling great today',
      );

      final json = entry.toJson();
      final decoded = MoodEntry.fromJson(json);

      expect(decoded.date, date);
      expect(decoded.colorValue, 0xFFFBBF24);
      expect(decoded.note, 'Feeling great today');
      expect(decoded.dateOnly, DateTime(2026, 12, 15));
    });
  });

  group('MoodColorData Tests', () {
    test('predefinedMoods contains 12 moods and matches exact color', () {
      expect(MoodColorData.predefinedMoods.length, 12);

      final matched = MoodColorData.findClosestMood(const Color(0xFFFBBF24));
      expect(matched.name, 'Joyful Yellow');
      expect(matched.emoji, '😊');
    });

    test('findClosestMood returns valid mood for arbitrary color', () {
      final matched = MoodColorData.findClosestMood(const Color(0xFF1E3A8A));
      expect(matched.name, isNotEmpty);
      expect(matched.tips, isNotEmpty);
    });
  });

  group('StorageService CRUD Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('save, read, update, and delete mood entry', () async {
      final storage = StorageService();
      final today = DateTime(2026, 12, 15);

      await storage.saveMoodEntry(
        MoodEntry(date: today, colorValue: 0xFFFBBF24, note: 'Initial'),
      );

      var all = await storage.getAllMoodEntries();
      expect(all.length, 1);
      expect(all.first.note, 'Initial');

      // Update same day replaces existing entry
      await storage.saveMoodEntry(
        MoodEntry(date: today, colorValue: 0xFF3B82F6, note: 'Updated'),
      );

      final fetched = await storage.getMoodEntryForDate(today);
      expect(fetched, isNotNull);
      expect(fetched!.colorValue, 0xFF3B82F6);
      expect(fetched.note, 'Updated');

      // Delete entry
      await storage.deleteMoodEntry(today);
      all = await storage.getAllMoodEntries();
      expect(all, isEmpty);
    });
  });

  group('MockAIChatService Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('returns empathetic response for normal input', () async {
      final ai = MockAIChatService();
      final response = await ai.sendMessage('I feel stressed about my exam');
      expect(response.trim(), isNotEmpty);
    });

    test('returns pattern analysis message', () async {
      final ai = MockAIChatService();
      final analysis = await ai.analyzeMoodPattern();
      expect(analysis.trim(), isNotEmpty);
    });
  });
}
