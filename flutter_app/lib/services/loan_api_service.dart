import 'dart:convert';

import 'package:flutter_app/models/explanation_result.dart';
import 'package:flutter_app/models/loan_application.dart';
import 'package:flutter_app/models/prediction_result.dart';
import 'package:flutter_app/models/what_if_result.dart';
import 'package:flutter_app/utils/app_constants.dart';
import 'package:http/http.dart' as http;

class ExplainResponse {
  const ExplainResponse({required this.prediction, required this.explanation});

  final PredictionResult prediction;
  final ExplanationResult explanation;
}

class LoanApiService {
  LoanApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<PredictionResult> predict(LoanApplication application) async {
    final json = await _postJson('/predict', application.toJson());
    return PredictionResult.fromJson(json);
  }

  Future<ExplainResponse> explain(LoanApplication application) async {
    final json = await _postJson('/explain', application.toJson());

    return ExplainResponse(
      prediction: PredictionResult.fromJson(
        json['prediction'] as Map<String, dynamic>,
      ),
      explanation: ExplanationResult.fromJson(
        json['explanation'] as Map<String, dynamic>,
      ),
    );
  }

  Future<WhatIfResult> runWhatIf({
    required LoanApplication application,
    required double applicantIncome,
    required double loanAmount,
    required double creditHistory,
  }) async {
    final json = await _postJson('/what-if', {
      'application': application.toJson(),
      'changes': {
        'ApplicantIncome': applicantIncome,
        'LoanAmount': loanAmount,
        'Credit_History': creditHistory,
      },
    });

    return WhatIfResult.fromJson(json);
  }

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> body,
  ) async {
    final response = await _client.post(
      Uri.parse('${AppConstants.apiBaseUrl}$path'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API ${response.statusCode}: ${response.body}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
