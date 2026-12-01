import 'package:flutter/material.dart';

import 'package:saber/pages/ai/ai_chat_page.dart';

/// Morisnote: a slide-in AI sidebar overlay for the editor, so the student
/// can ask the tutor without leaving the note.
class AiSidebar extends StatelessWidget {
  const AiSidebar({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return Material(
      color: colorScheme.surface,
      elevation: 8,
      borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
      child: Column(
        children: [
          Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, size: 18, color: colorScheme.primary),
                const SizedBox(width: 8),
                const Text('Tanya AI'),
                const Spacer(),
                IconButton(
                  tooltip: 'Tutup',
                  onPressed: onClose,
                  icon: const Icon(Icons.close, size: 20),
                ),
              ],
            ),
          ),
          const Expanded(child: AiChatPanel()),
        ],
      ),
    );
  }
}
