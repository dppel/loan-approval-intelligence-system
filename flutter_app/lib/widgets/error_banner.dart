import 'package:flutter/material.dart';

class ErrorBanner extends StatelessWidget {
  const ErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.withAlpha(20),
        border: Border.all(color: Colors.red.withAlpha(80)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(message),
    );
  }
}
