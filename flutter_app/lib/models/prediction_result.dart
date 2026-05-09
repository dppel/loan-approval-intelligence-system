class PredictionResult {
  const PredictionResult({
    required this.prediction,
    required this.predictionLabel,
    required this.approvalProbability,
    required this.riskCategory,
  });

  final String prediction;
  final int predictionLabel;
  final double approvalProbability;
  final String riskCategory;

  bool get isApproved => prediction == 'Approved';

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      prediction: json['prediction'].toString(),
      predictionLabel: json['prediction_label'] as int,
      approvalProbability: (json['approval_probability'] as num).toDouble(),
      riskCategory: json['risk_category'].toString(),
    );
  }
}
