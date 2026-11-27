
import 'package:flutter_test/flutter_test.dart';
import 'package:jalibabe/main.dart';

void main() {
  testWidgets('Jalibabe app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const JalibabeApp());

    expect(find.text('Jalibabe'), findsWidgets);
  });
}
