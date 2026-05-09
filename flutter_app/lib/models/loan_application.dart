class LoanApplication {
  const LoanApplication({
    required this.gender,
    required this.married,
    required this.dependents,
    required this.education,
    required this.selfEmployed,
    required this.applicantIncome,
    required this.coapplicantIncome,
    required this.loanAmount,
    required this.loanAmountTerm,
    required this.creditHistory,
    required this.propertyArea,
  });

  final String gender;
  final String married;
  final String dependents;
  final String education;
  final String selfEmployed;
  final double applicantIncome;
  final double coapplicantIncome;
  final double loanAmount;
  final double loanAmountTerm;
  final double creditHistory;
  final String propertyArea;

  Map<String, dynamic> toJson() {
    return {
      'Gender': gender,
      'Married': married,
      'Dependents': dependents,
      'Education': education,
      'Self_Employed': selfEmployed,
      'ApplicantIncome': applicantIncome,
      'CoapplicantIncome': coapplicantIncome,
      'LoanAmount': loanAmount,
      'Loan_Amount_Term': loanAmountTerm,
      'Credit_History': creditHistory,
      'Property_Area': propertyArea,
    };
  }
}
