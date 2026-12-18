import 'package:grocessary_layout_practice/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home navigates to Categories and Product Details',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Explore Categories'), findsOneWidget);

    // Cart button -> Categories
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Categories'), findsWidgets);

    // Back button -> Home
    await tester.tap(find.byIcon(Icons.arrow_back_ios));
    await tester.pumpAndSettle();
    expect(find.text('Explore Categories'), findsOneWidget);

    // Location button -> Product Details
    await tester.tap(find.byIcon(Icons.location_on_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Product Details'), findsOneWidget);
  });
}
