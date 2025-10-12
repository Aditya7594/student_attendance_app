// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:student_attendance_app/main.dart';

void main() {
  testWidgets('Student Attendance App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudentAttendanceApp());

    // Verify that the app title is displayed.
    expect(find.text('Student Attendance App'), findsOneWidget);
    
    // Verify that the import section is present.
    expect(find.text('Import Students'), findsOneWidget);
    
    // Verify that the stats section is present.
    expect(find.text('Quick Stats'), findsOneWidget);
    
    // Verify that the absentees section is present.
    expect(find.text('Today\'s Absentees'), findsOneWidget);
  });
}
