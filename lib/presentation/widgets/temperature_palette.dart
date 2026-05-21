import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class TemperaturePalette extends StatelessWidget {
  const TemperaturePalette({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final levels = [-3, -2, -1, 0, 1, 2, 3];
    return Column(
      children: [
        Row(
          children: levels.map((level) {
            final isSelected = level == selected;
            return Expanded(
              child: GestureDetector(
                onTap: () => onSelect(level),
                child: Container(
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.tempPalette[level],
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? const Center(
                          child: Icon(Icons.check,
                              size: 14, color: Colors.white),
                        )
                      : null,
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 4),
        Row(
          children: levels.map((level) {
            return Expanded(
              child: Text(
                level == 0 ? 'N' : level.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight:
                      level == 0 ? FontWeight.bold : FontWeight.normal,
                  color: level == selected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
