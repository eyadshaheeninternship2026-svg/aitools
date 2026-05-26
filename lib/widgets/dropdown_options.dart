import 'package:flutter/material.dart';

import '../services/chatbot_service.dart';
import '../theme/app_theme.dart';

class DropdownOptions extends StatelessWidget {
  final void Function(String option) onOptionSelected;

  const DropdownOptions({super.key, required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    final options = ChatbotService.dropdownOptions;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E1E42), Color(0xFF2A2A5A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.primaryColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'اقتراحات سريعة:',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 12),
          ...options.map((option) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                onPressed: () => onOptionSelected(option),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: AppTheme.primaryColor.withValues(alpha: 0.25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    option,
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
