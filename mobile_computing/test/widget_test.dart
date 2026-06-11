import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_computing/main.dart';
import 'package:mobile_computing/models/item.dart';

void main() {
  testWidgets('Bus Navigation smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the Bus List Page is loaded and displays the title.
    expect(find.text('Daftar Bus'), findsOneWidget);

    // Verify that the first mock bus's name is displayed.
    expect(find.text(Bus.mockBuses.first.name), findsOneWidget);
  });
}
