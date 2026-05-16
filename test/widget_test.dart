import 'package:flutter_test/flutter_test.dart';

import 'package:tiny_budget_battle_flutter/main.dart';

void main() {
  testWidgets('shows playable budget battle start screen', (tester) async {
    await tester.pumpWidget(const TinyBudgetBattleApp());

    expect(find.text('Tiny Budget Battle'), findsOneWidget);
    expect(find.text('Day 1 / 30'), findsOneWidget);
    expect(find.text('Score'), findsOneWidget);
  });
}
