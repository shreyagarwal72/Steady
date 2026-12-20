import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/models/habit.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';

class CreateHabitSheet extends ConsumerStatefulWidget {
  const CreateHabitSheet({super.key});

  @override
  ConsumerState<CreateHabitSheet> createState() => _CreateHabitSheetState();
}

class _CreateHabitSheetState extends ConsumerState<CreateHabitSheet> {
  final _titleController = TextEditingController();
  final _targetController = TextEditingController(text: '1');
  final _unitController = TextEditingController(text: 'times');
  TimeOfDaySlot _slot = TimeOfDaySlot.morning;
  HabitType _type = HabitType.boolean;
  String _category = 'Essential';

  @override
  void dispose() {
    _titleController.dispose();
    _targetController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final target = int.tryParse(_targetController.text.trim()) ?? 1;
    final unit = _type == HabitType.boolean
        ? 'done'
        : (_unitController.text.trim().isEmpty ? 'times' : _unitController.text.trim());

    final habit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: _category,
      slot: _slot,
      type: _type,
      targetValue: target,
      unit: unit,
      tintBg: AppColors.orangeSoftLight,
      tintFg: AppColors.orange,
      iconKey: 'activity',
    );

    HapticFeedback.lightImpact();
    ref.read(habitsProvider.notifier).addHabit(habit);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkInkTertiary : AppColors.lightInkTertiary,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('New Habit', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 14),
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'e.g., Morning Journal',
              filled: true,
              fillColor: isDark ? AppColors.darkMuted : AppColors.lightMuted,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Time of Day', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: TimeOfDaySlot.values.map((slot) {
              final active = slot == _slot;
              return ChoiceChip(
                label: Text(slot.label),
                selected: active,
                selectedColor: AppColors.orange,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : null,
                ),
                onSelected: (_) => setState(() => _slot = slot),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Text('Type', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Row(
            children: [
              _TypeChip(
                label: 'Check-off',
                selected: _type == HabitType.boolean,
                onTap: () => setState(() => _type = HabitType.boolean),
              ),
              const SizedBox(width: 8),
              _TypeChip(
                label: 'Count',
                selected: _type == HabitType.count,
                onTap: () => setState(() => _type = HabitType.count),
              ),
              const SizedBox(width: 8),
              _TypeChip(
                label: 'Duration',
                selected: _type == HabitType.duration,
                onTap: () => setState(() => _type = HabitType.duration),
              ),
            ],
          ),
          if (_type != HabitType.boolean) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _targetController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Target',
                      filled: true,
                      fillColor: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _unitController,
                    decoration: InputDecoration(
                      labelText: 'Unit (min, glasses)',
                      filled: true,
                      fillColor: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _save,
              icon: const Icon(LucideIcons.check, size: 18),
              label: const Text('Save Habit'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.lightInk : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.lightInk : AppColors.lightInkTertiary,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : null,
          ),
        ),
      ),
    );
  }
}
