import 'package:flutter_app/models/prediction_result.dart';

class WhatIfResult {
  const WhatIfResult({
    required this.originalPrediction,
    required this.modifiedPrediction,
  });

  final PredictionResult originalPrediction;
  final PredictionResult modifiedPrediction;

  factory WhatIfResult.fromJson(Map<String, dynamic> json) {
    return WhatIfResult(
      originalPrediction: PredictionResult.fromJson(
        json['original_prediction'] as Map<String, dynamic>,
      ),
      modifiedPrediction: PredictionResult.fromJson(
        json['modified_prediction'] as Map<String, dynamic>,
      ),
    );
  }
}
