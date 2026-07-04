import 'package:flutter_test/flutter_test.dart';
import 'package:nav_bar_app/src/app.dart';

void main() {
  testWidgets('renders all navigation tabs', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Videos'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Terminal'), findsOneWidget);
  });
}
