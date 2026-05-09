import 'package:flutter/material.dart';
import 'package:flutter_app/models/explanation_result.dart';

class ExplainCard extends StatelessWidget {
  const ExplainCard({super.key, required this.explanation});

  final ExplanationResult? explanation;

  @override
  Widget build(BuildContext context) {
    final result = explanation;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Explainability',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 14),
            if (result == null)
              const Text('Run Explain to see the strongest SHAP reasons.')
            else
              ...result.topReasons.take(6).map((reason) {
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    reason.pushesApproval
                        ? Icons.trending_up
                        : Icons.trending_down,
                    color: reason.pushesApproval ? Colors.green : Colors.red,
                  ),
                  title: Text(reason.feature),
                  subtitle: Text(reason.impact),
                  trailing: Text(reason.shapValue.toStringAsFixed(3)),
                );
              }),
          ],
        ),
      ),
    );
  }
}
