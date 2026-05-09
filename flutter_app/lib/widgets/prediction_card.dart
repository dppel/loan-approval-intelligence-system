import 'package:flutter/material.dart';
import 'package:flutter_app/models/prediction_result.dart';
import 'package:flutter_app/widgets/metric_tile.dart';

class PredictionCard extends StatelessWidget {
  const PredictionCard({super.key, required this.prediction});

  final PredictionResult? prediction;

  @override
  Widget build(BuildContext context) {
    final result = prediction;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Prediction', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 14),
            if (result == null)
              const Text('Run Predict or Explain to see the model decision.')
            else
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  MetricTile(
                    label: 'Decision',
                    value: result.prediction,
                    color: result.isApproved ? Colors.green : Colors.red,
                    icon: result.isApproved
                        ? Icons.check_circle_outline
                        : Icons.cancel_outlined,
                  ),
                  MetricTile(
                    label: 'Approval Probability',
                    value:
                        '${(result.approvalProbability * 100).toStringAsFixed(1)}%',
                    color: Colors.blue,
                    icon: Icons.percent,
                  ),
                  MetricTile(
                    label: 'Risk',
                    value: result.riskCategory,
                    color: Colors.orange,
                    icon: Icons.shield_outlined,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
