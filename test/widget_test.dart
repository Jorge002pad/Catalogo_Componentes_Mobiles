import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_lab/app/app.dart';

void main() {
  testWidgets('Muestra el inicio del catálogo', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterUiLabApp());
    expect(find.text('Explora componentes'), findsOneWidget);
    expect(find.text('FilledButton'), findsOneWidget);
  });
}
