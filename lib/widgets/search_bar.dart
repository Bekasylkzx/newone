import 'package:flutter/material.dart';

class TaskSearchBar extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const TaskSearchBar({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search tasks...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          isDense: true,
        ),
        onChanged: onChanged,
      ),
    );
  }
}

