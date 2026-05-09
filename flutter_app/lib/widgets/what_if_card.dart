import 'package:flutter/material.dart';
import 'package:flutter_app/models/prediction_result.dart';
import 'package:flutter_app/models/what_if_result.dart';

class WhatIfCard extends StatelessWidget {
  const WhatIfCard({
    super.key,
    required this.incomeController,
    required this.loanAmountController,
    required this.creditHistory,
    required this.onCreditHistoryChanged,
    required this.onRun,
    required this.result,
    required this.validator,
  });

  final TextEditingController incomeController;
  final TextEditingController loanAmountController;
  final double creditHistory;
  final ValueChanged<double> onCreditHistoryChanged;
  final VoidCallback? onRun;
  final WhatIfResult? result;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What-if Analysis',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: incomeController,
                    decoration: const InputDecoration(
                      labelText: 'New Applicant Income',
                    ),
                    validator: validator,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: loanAmountController,
                    decoration: const InputDecoration(
                      labelText: 'New Loan Amount',
                    ),
                    validator: validator,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<double>(
              initialValue: creditHistory,
              decoration: const InputDecoration(
                labelText: 'New Credit History',
              ),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Good credit history')),
                DropdownMenuItem(value: 0, child: Text('No credit history')),
              ],
              onChanged: (value) {
                if (value != null) onCreditHistoryChanged(value);
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onRun,
              icon: const Icon(Icons.compare_arrows),
              label: const Text('Run What-if'),
            ),
            if (result != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _SmallDecision(
                      title: 'Original',
                      data: result!.originalPrediction,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SmallDecision(
                      title: 'Modified',
                      data: result!.modifiedPrediction,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SmallDecision extends StatelessWidget {
  const _SmallDecision({required this.title, required this.data});

  final String title;
  final PredictionResult data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          Text(data.prediction),
          Text(
            '${(data.approvalProbability * 100).toStringAsFixed(1)}% approval',
          ),
          Text(data.riskCategory),
        ],
      ),
    );
  }
}
