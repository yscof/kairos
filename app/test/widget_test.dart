import 'package:flutter_test/flutter_test.dart';

import 'package:kairos/main.dart';

void main() {
  testWidgets('피드 화면이 렌더링된다', (WidgetTester tester) async {
    await tester.pumpWidget(const KairosApp());

    expect(find.text('KAIROS'), findsOneWidget);
    expect(find.text('왜 중요한가'), findsWidgets);
  });
}
