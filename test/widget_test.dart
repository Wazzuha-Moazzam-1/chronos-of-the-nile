import 'package:chronos_of_the_nile/presentation/chronos_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the Chronos application boots', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChronosApp()));

    expect(find.text('CHRONOS OF THE NILE'), findsOneWidget);
    expect(find.text('Exploration status'), findsOneWidget);
  });
}
