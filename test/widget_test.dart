import 'package:crane_lift_studio/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows dashboard title and create button', (tester) async {
    await tester.pumpWidget(const CraneLiftStudioApp());

    expect(find.text('Crane Lift Studio'), findsWidgets);
    expect(find.text('Create New Lift Plan'), findsOneWidget);
  });
}
