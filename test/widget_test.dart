import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crane_dashboard/screens/dashboard_screen.dart';

void main() {
  testWidgets('Dashboard loads and shows crane cards',
          (WidgetTester tester) async {
        // Build the dashboard inside MaterialApp
            await tester.pumpWidget(
              MaterialApp(
                home: DashboardScreen(),
              ),
            );

            // Let async updates settle
        await tester.pumpAndSettle();

        // Verify dashboard title
        expect(find.text('Crane Dashboard'), findsOneWidget);

        // Verify at least one crane card is shown
        expect(find.byType(ListTile), findsWidgets);
      });
}
