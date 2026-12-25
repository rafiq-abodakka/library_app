import 'package:flutter_test/flutter_test.dart';
import 'package:library_app/app/app.dart';

void main() {
  testWidgets('Borrower login appears', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Borrower Login'), findsOneWidget);
  });
}
