import 'package:flutter/material.dart';
import 'package:flutter_app/models/explanation_result.dart';
import 'package:flutter_app/models/loan_application.dart';
import 'package:flutter_app/models/prediction_result.dart';
import 'package:flutter_app/models/what_if_result.dart';
import 'package:flutter_app/services/loan_api_service.dart';
import 'package:flutter_app/utils/app_constants.dart';
import 'package:flutter_app/utils/validators.dart';
import 'package:flutter_app/widgets/error_banner.dart';
import 'package:flutter_app/widgets/explain_card.dart';
import 'package:flutter_app/widgets/prediction_card.dart';
import 'package:flutter_app/widgets/what_if_card.dart';

class LoanDashboardScreen extends StatefulWidget {
  const LoanDashboardScreen({super.key});

  @override
  State<LoanDashboardScreen> createState() => _LoanDashboardScreenState();
}

class _LoanDashboardScreenState extends State<LoanDashboardScreen> {
  final _apiService = LoanApiService();
  final _formKey = GlobalKey<FormState>();
  final _applicantIncomeController = TextEditingController(text: '5000');
  final _coapplicantIncomeController = TextEditingController(text: '1500');
  final _loanAmountController = TextEditingController(text: '150');
  final _whatIfIncomeController = TextEditingController(text: '7000');
  final _whatIfLoanAmountController = TextEditingController(text: '120');

  String _gender = 'Male';
  String _married = 'Yes';
  String _dependents = '1';
  String _education = 'Graduate';
  String _selfEmployed = 'No';
  double _loanTerm = 360;
  double _creditHistory = 1;
  double _whatIfCreditHistory = 1;
  String _propertyArea = 'Urban';

  bool _isLoading = false;
  String? _errorMessage;
  PredictionResult? _prediction;
  ExplanationResult? _explanation;
  WhatIfResult? _whatIfResult;

  @override
  void dispose() {
    _applicantIncomeController.dispose();
    _coapplicantIncomeController.dispose();
    _loanAmountController.dispose();
    _whatIfIncomeController.dispose();
    _whatIfLoanAmountController.dispose();
    super.dispose();
  }

  LoanApplication _buildApplication() {
    return LoanApplication(
      gender: _gender,
      married: _married,
      dependents: _dependents,
      education: _education,
      selfEmployed: _selfEmployed,
      applicantIncome: double.parse(_applicantIncomeController.text),
      coapplicantIncome: double.parse(_coapplicantIncomeController.text),
      loanAmount: double.parse(_loanAmountController.text),
      loanAmountTerm: _loanTerm,
      creditHistory: _creditHistory,
      propertyArea: _propertyArea,
    );
  }

  Future<void> _runPredict() async {
    if (!_validateForm()) return;

    await _runRequest(() async {
      _prediction = await _apiService.predict(_buildApplication());
    });
  }

  Future<void> _runExplain() async {
    if (!_validateForm()) return;

    await _runRequest(() async {
      final result = await _apiService.explain(_buildApplication());
      _prediction = result.prediction;
      _explanation = result.explanation;
    });
  }

  Future<void> _runWhatIf() async {
    if (!_validateForm()) return;

    await _runRequest(() async {
      _whatIfResult = await _apiService.runWhatIf(
        application: _buildApplication(),
        applicantIncome: double.parse(_whatIfIncomeController.text),
        loanAmount: double.parse(_whatIfLoanAmountController.text),
        creditHistory: _whatIfCreditHistory,
      );
    });
  }

  Future<void> _runRequest(Future<void> Function() request) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await request();
    } catch (error) {
      _errorMessage =
          'Cannot connect to the backend. Make sure FastAPI is running at ${AppConstants.apiBaseUrl}.\n$error';
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  bool _validateForm() {
    return _formKey.currentState?.validate() ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Approval Intelligence System'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _buildInputPanel()),
                            const SizedBox(width: 20),
                            Expanded(flex: 6, child: _buildResultsPanel()),
                          ],
                        )
                      : Column(
                          children: [
                            _buildInputPanel(),
                            const SizedBox(height: 20),
                            _buildResultsPanel(),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputPanel() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Loan Application',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _dropdown('Gender', _gender, [
                'Male',
                'Female',
              ], (value) => _gender = value),
              _dropdown('Married', _married, [
                'Yes',
                'No',
              ], (value) => _married = value),
              _dropdown('Dependents', _dependents, [
                '0',
                '1',
                '2',
                '3+',
              ], (value) => _dependents = value),
              _dropdown('Education', _education, [
                'Graduate',
                'Not Graduate',
              ], (value) => _education = value),
              _dropdown('Self Employed', _selfEmployed, [
                'No',
                'Yes',
              ], (value) => _selfEmployed = value),
              _numberField('Applicant Income', _applicantIncomeController),
              _numberField('Coapplicant Income', _coapplicantIncomeController),
              _numberField('Loan Amount', _loanAmountController),
              _dropdown<double>('Loan Term', _loanTerm, [
                360,
                180,
                120,
                60,
                480,
                300,
                240,
                84,
                36,
                12,
              ], (value) => _loanTerm = value),
              _dropdown<double>('Credit History', _creditHistory, [
                1,
                0,
              ], (value) => _creditHistory = value),
              _dropdown('Property Area', _propertyArea, [
                'Urban',
                'Semiurban',
                'Rural',
              ], (value) => _propertyArea = value),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: _isLoading ? null : _runPredict,
                    icon: const Icon(Icons.analytics_outlined),
                    label: const Text('Predict'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _isLoading ? null : _runExplain,
                    icon: const Icon(Icons.psychology_alt_outlined),
                    label: const Text('Explain'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultsPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isLoading) const LinearProgressIndicator(),
        if (_errorMessage != null) ...[
          ErrorBanner(message: _errorMessage!),
          const SizedBox(height: 12),
        ],
        PredictionCard(prediction: _prediction),
        const SizedBox(height: 16),
        ExplainCard(explanation: _explanation),
        const SizedBox(height: 16),
        WhatIfCard(
          incomeController: _whatIfIncomeController,
          loanAmountController: _whatIfLoanAmountController,
          creditHistory: _whatIfCreditHistory,
          onCreditHistoryChanged: (value) {
            setState(() => _whatIfCreditHistory = value);
          },
          onRun: _isLoading ? null : _runWhatIf,
          result: _whatIfResult,
          validator: Validators.requiredNumber,
        ),
      ],
    );
  }

  Widget _dropdown<T>(
    String label,
    T value,
    List<T> options,
    void Function(T value) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: options
            .map(
              (option) => DropdownMenuItem<T>(
                value: option,
                child: Text(option.toString()),
              ),
            )
            .toList(),
        onChanged: (selected) {
          if (selected == null) return;
          setState(() => onChanged(selected));
        },
      ),
    );
  }

  Widget _numberField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: label),
        validator: Validators.requiredNumber,
      ),
    );
  }
}
