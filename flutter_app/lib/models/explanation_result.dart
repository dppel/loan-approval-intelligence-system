class ExplanationResult {
  const ExplanationResult({required this.topReasons, required this.baseValue});

  final List<ShapReason> topReasons;
  final double baseValue;

  factory ExplanationResult.fromJson(Map<String, dynamic> json) {
    final reasons = json['top_reasons'] as List<dynamic>? ?? [];

    return ExplanationResult(
      topReasons: reasons
          .map((reason) => ShapReason.fromJson(reason as Map<String, dynamic>))
          .toList(),
      baseValue: (json['base_value'] as num).toDouble(),
    );
  }
}

class ShapReason {
  const ShapReason({
    required this.feature,
    required this.shapValue,
    required this.featureValue,
    required this.impact,
  });

  final String feature;
  final double shapValue;
  final dynamic featureValue;
  final String impact;

  bool get pushesApproval => shapValue >= 0;

  factory ShapReason.fromJson(Map<String, dynamic> json) {
    return ShapReason(
      feature: json['feature'].toString(),
      shapValue: (json['shap_value'] as num).toDouble(),
      featureValue: json['feature_value'],
      impact: json['impact'].toString(),
    );
  }
}
