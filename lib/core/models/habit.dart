import 'package:flutter/material.dart';

enum TimeOfDaySlot {
  allDay('All Day'),
  morning('Morning'),
  midDay('Mid-day'),
  afternoon('Afternoon'),
  evening('Evening');

  const TimeOfDaySlot(this.label);
  final String label;
}

enum HabitType { boolean, count, duration }

class Habit {
  const Habit({
    required this.id,
    required this.title,
    required this.category,
    required this.slot,
    required this.type,
    required this.targetValue,
    required this.unit,
    required this.tintBg,
    required this.tintFg,
    required this.iconKey,
    this.completedDates = const {},
    this.archived = false,
  });

  final String id;
  final String title;
  final String category;
  final TimeOfDaySlot slot;
  final HabitType type;
  final int targetValue;
  final String unit;
  final Color tintBg;
  final Color tintFg;
  final String iconKey;
  final Set<String> completedDates; // YYYY-MM-DD
  final bool archived;

  bool isCompletedOn(DateTime date) => completedDates.contains(_key(date));

  Habit toggleDate(DateTime date) {
    final k = _key(date);
    final next = Set<String>.from(completedDates);
    if (next.contains(k)) {
      next.remove(k);
    } else {
      next.add(k);
    }
    return copyWith(completedDates: next);
  }

  Habit copyWith({
    String? title,
    String? category,
    TimeOfDaySlot? slot,
    HabitType? type,
    int? targetValue,
    String? unit,
    Set<String>? completedDates,
    bool? archived,
  }) {
    return Habit(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      slot: slot ?? this.slot,
      type: type ?? this.type,
      targetValue: targetValue ?? this.targetValue,
      unit: unit ?? this.unit,
      tintBg: tintBg,
      tintFg: tintFg,
      iconKey: iconKey,
      completedDates: completedDates ?? this.completedDates,
      archived: archived ?? this.archived,
    );
  }

  static String _key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'slot': slot.name,
        'type': type.name,
        'targetValue': targetValue,
        'unit': unit,
        'iconKey': iconKey,
        'completedDates': completedDates.toList(),
        'archived': archived,
      };
}
