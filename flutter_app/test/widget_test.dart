import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app/main.dart';

void main() {
  testWidgets('renders loan approval application shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LoanApprovalApp());

    expect(find.text('Loan Approval Intelligence System'), findsWidgets);
    expect(find.text('Loan Application'), findsOneWidget);
    expect(find.byIcon(Icons.analytics_outlined), findsOneWidget);
    expect(find.byIcon(Icons.psychology_alt_outlined), findsOneWidget);
  });
}
