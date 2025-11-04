import 'package:flutter/material.dart';

class AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isDisabled;
  final VoidCallback onTap;

  const AnswerOption({
    super.key,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.isDisabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme scheme = Theme.of(context).colorScheme;
    Color bg;
    Color fg;
    if (isSelected) {
      bg = isCorrect ? Colors.green.shade600 : Colors.red.shade600;
      fg = Colors.white;
    } else if (isDisabled && isCorrect) {
      bg = Colors.green.shade50;
      fg = Colors.green.shade800;
    } else {
      bg = scheme.surface;
      fg = scheme.onSurface;
    }

    return InkWell(
      onTap: isDisabled ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg.withOpacity(isDisabled ? 0.9 : 0.95),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? (isCorrect ? Colors.green.shade700 : Colors.red.shade700)
                : scheme.outlineVariant,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: fg,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (isDisabled && isCorrect)
              Icon(Icons.check_circle, color: Colors.green.shade700),
          ],
        ),
      ),
    );
  }
}


