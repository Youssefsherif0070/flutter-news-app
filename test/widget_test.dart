import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tap_news/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    dotenv.testLoad(fileInput: '');
  });

  testWidgets('app starts on the splash screen then shows Discover',
      (tester) async {
    await tester.pumpWidget(const FlutterNews());

    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('News'), findsOneWidget);

    // Splash navigates home after 3 seconds.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Discover'), findsOneWidget);
  });
}
