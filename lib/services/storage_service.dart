import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_entry.dart';

class StorageService {
  static const String _moodEntriesKey = 'mood_entries';
  
  // Save a mood entry
  Future<void> saveMoodEntry(MoodEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = await getAllMoodEntries();
    
    // Remove existing entry for the same date if any
    entries.removeWhere((e) => e.dateOnly == entry.dateOnly);
    
    // Add new entry
    entries.add(entry);
    
    // Save to storage
    final jsonList = entries.map((e) => e.toJson()).toList();
    await prefs.setString(_moodEntriesKey, jsonEncode(jsonList));
  }
  
  // Get all mood entries
  Future<List<MoodEntry>> getAllMoodEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_moodEntriesKey);
    
    if (jsonString == null) return [];
    
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => MoodEntry.fromJson(json)).toList();
  }
  
  // Get mood entry for a specific date
  Future<MoodEntry?> getMoodEntryForDate(DateTime date) async {
    final entries = await getAllMoodEntries();
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    try {
      return entries.firstWhere((entry) => entry.dateOnly == dateOnly);
    } catch (e) {
      return null;
    }
  }
  
  // Get mood entries for a date range
  Future<List<MoodEntry>> getMoodEntriesInRange(DateTime start, DateTime end) async {
    final entries = await getAllMoodEntries();
    return entries.where((entry) {
      return entry.date.isAfter(start.subtract(const Duration(days: 1))) &&
             entry.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }
  
  // Delete a mood entry
  Future<void> deleteMoodEntry(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = await getAllMoodEntries();
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    entries.removeWhere((entry) => entry.dateOnly == dateOnly);
    
    final jsonList = entries.map((e) => e.toJson()).toList();
    await prefs.setString(_moodEntriesKey, jsonEncode(jsonList));
  }
  
  // Get statistics
  Future<Map<String, dynamic>> getStatistics() async {
    final entries = await getAllMoodEntries();
    
    if (entries.isEmpty) {
      return {
        'totalEntries': 0,
        'currentStreak': 0,
        'mostCommonColor': null,
        'colorDistribution': <int, int>{},
      };
    }
    
    // Sort by date
    entries.sort((a, b) => a.date.compareTo(b.date));
    
    // Calculate current streak
    int currentStreak = 0;
    DateTime today = DateTime.now();
    DateTime checkDate = DateTime(today.year, today.month, today.day);
    
    while (true) {
      final entry = await getMoodEntryForDate(checkDate);
      if (entry == null) break;
      currentStreak++;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }
    
    // Calculate color distribution
    Map<int, int> colorDistribution = {};
    for (var entry in entries) {
      colorDistribution[entry.colorValue] = 
          (colorDistribution[entry.colorValue] ?? 0) + 1;
    }
    
    // Find most common color
    int? mostCommonColor;
    int maxCount = 0;
    colorDistribution.forEach((color, count) {
      if (count > maxCount) {
        maxCount = count;
        mostCommonColor = color;
      }
    });
    
    return {
      'totalEntries': entries.length,
      'currentStreak': currentStreak,
      'mostCommonColor': mostCommonColor,
      'colorDistribution': colorDistribution,
    };
  }
}
