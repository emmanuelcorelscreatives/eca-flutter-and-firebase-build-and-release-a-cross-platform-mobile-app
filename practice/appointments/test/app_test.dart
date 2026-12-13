import 'package:course_appointments/appointments.dart';
import 'package:course_appointments/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('local edit validates, syncs, returns to list, switches owners', (
    tester,
  ) async {
    await tester.pumpWidget(const AppointmentApp());
    await tester.tap(find.text('Continue as alex (demo)'));
    await tester.pumpAndSettle();
    expect(find.text('Sink repair'), findsNothing);
    await tester.tap(find.text('Service visit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '  ');
    await tester.tap(find.text('Queue draft'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a title of 1 to 80 characters'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'Updated visit');
    await tester.tap(find.text('Queue draft'));
    await tester.pumpAndSettle();
    expect(find.text('Draft queued — not confirmed'), findsOneWidget);
    await tester.tap(find.text('Sync draft'));
    await tester.pumpAndSettle();
    expect(find.text('Sync: saved (simulation)'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Updated visit'), findsOneWidget);
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue as morgan (demo)'));
    await tester.pumpAndSettle();
    expect(find.text('Updated visit'), findsNothing);
    expect(find.text('Sink repair'), findsOneWidget);
  });

  testWidgets('back without queue leaves the list unchanged', (tester) async {
    await tester.pumpWidget(const AppointmentApp());
    await tester.tap(find.text('Continue as alex (demo)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Service visit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Not queued');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Service visit'), findsOneWidget);
    expect(find.text('Not queued'), findsNothing);
    expect(find.textContaining('local draft'), findsNothing);
  });

  testWidgets('empty fixture renders without inventing appointments', (
    tester,
  ) async {
    await tester.pumpWidget(AppointmentApp(lab: AppointmentLab(seed: false)));
    await tester.tap(find.text('Continue as alex (demo)'));
    await tester.pumpAndSettle();
    expect(find.text('No appointments'), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });
}
