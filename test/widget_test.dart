import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:al_mueen/data/book_data.dart';
import 'package:al_mueen/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('page guide covers all 25 PDF pages', () {
    expect(bookPageNotes, hasLength(25));
    expect(bookPageNotes.map((page) => page.pdfPage).toSet(), hasLength(25));
    expect(bookPageNotes.first.pdfPage, 1);
    expect(bookPageNotes.last.pdfPage, 25);
  });

  test('every practice question belongs to an indexed section', () {
    final sectionIds = studySections.map((section) => section.id).toSet();

    expect(studySections, hasLength(22));
    expect(questionBank, isNotEmpty);

    for (final question in questionBank) {
      expect(sectionIds, contains(question.sectionId));
      expect(question.options, hasLength(4));
      expect(question.answer, inInclusiveRange(0, question.options.length - 1));
    }
  });

  testWidgets('first launch displays the Arabic introduction', (tester) async {
    await tester.pumpWidget(const AlMueenApp());
    await tester.pumpAndSettle();

    expect(find.text('مقدمة الكتاب'), findsOneWidget);
    expect(find.text('ابدأ استخدام التطبيق'), findsOneWidget);
  });

  testWidgets('introduction opens the app and its index', (tester) async {
    await tester.pumpWidget(const AlMueenApp());
    await tester.pumpAndSettle();

    final startButton = find.text('ابدأ استخدام التطبيق');
    await tester.ensureVisible(startButton);
    await tester.pumpAndSettle();
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    expect(find.text('مرحباً بك في المعين'), findsOneWidget);

    await tester.tap(find.text('الفهرس'));
    await tester.pumpAndSettle();

    expect(find.text('جميع موضوعات الدليل'), findsOneWidget);
  });
}
