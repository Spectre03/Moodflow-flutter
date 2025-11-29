import 'dart:convert';

class MoodEntry {
  final DateTime date;
  final int colorValue; // Store color as int
  final String? note;

  MoodEntry({
    required this.date,
    required this.colorValue,
    this.note,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'colorValue': colorValue,
      'note': note,
    };
  }

  // Create from JSON
  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      date: DateTime.parse(json['date']),
      colorValue: json['colorValue'],
      note: json['note'],
    );
  }

  // Get date without time for comparison
  DateTime get dateOnly {
    return DateTime(date.year, date.month, date.day);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MoodEntry &&
        other.dateOnly == dateOnly &&
        other.colorValue == colorValue;
  }

  @override
  int get hashCode => dateOnly.hashCode ^ colorValue.hashCode;
}
