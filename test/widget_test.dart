import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:al_mueen/data/book_data.dart';
import 'package:al_mueen/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('page guide registry contains 25 ordered entries', () {
    expect(bookPageNotes, hasLength(25));
    expect(bookPageNotes.map((page) => page.pdfPage).toList(),
        List<int>.generate(25, (index) => index + 1));
    for (final page in bookPageNotes) {
      expect(page.title.trim(), isNotEmpty, reason: 'PDF page ${page.pdfPage}');
      expect(page.summary.trim(), isNotEmpty, reason: 'PDF page ${page.pdfPage}');
    }
  });

  test('all 22 indexed topics have summaries, points, and their own questions', () {
    expect(studySections, hasLength(22));
    expect(studySections.map((section) => section.id).toSet(), hasLength(22));

    final sectionIds = studySections.map((section) => section.id).toSet();
    expect(studySections.where((section) => section.group == 'الجانب العملي'),
        hasLength(7));
    expect(studySections.where((section) => section.group == 'الجانب النظري'),
        hasLength(14));
    expect(studySections.where((section) => section.group == 'تمهيد'),
        hasLength(1));

    for (final section in studySections) {
      expect(section.title.trim(), isNotEmpty, reason: section.id);
      expect(section.summary.trim(), isNotEmpty, reason: section.title);
      expect(section.pages.trim(), isNotEmpty, reason: section.title);
      expect(section.points, isNotEmpty, reason: section.title);
      expect(section.points.every((point) => point.trim().isNotEmpty), isTrue,
          reason: section.title);

      final sectionQuestions = questionBank
          .where((question) => question.sectionId == section.id)
          .toList();
      expect(sectionQuestions.length, greaterThanOrEqualTo(5),
          reason: 'Insufficient quiz questions for ${section.title}');
    }

    expect(
      questionBank.every((question) => sectionIds.contains(question.sectionId)),
      isTrue,
    );
  });

  test('all practice questions have complete and valid answer data', () {
    expect(questionBank, hasLength(125));
    expect(questionBank.map((question) => question.prompt).toSet(), hasLength(125));

    for (final question in questionBank) {
      expect(question.prompt.trim(), isNotEmpty);
      expect(question.options, hasLength(3), reason: question.prompt);
      expect(question.options.toSet(), hasLength(3), reason: question.prompt);
      expect(question.options.every((option) => option.trim().isNotEmpty), isTrue,
          reason: question.prompt);
      expect(question.answer, inInclusiveRange(0, 2), reason: question.prompt);
      expect(question.explanation.trim(), isNotEmpty, reason: question.prompt);
      expect(question.page.trim(), isNotEmpty, reason: question.prompt);
    }
  });

  test('question bank is balanced across practical and theoretical sections', () {
    for (final section in studySections) {
      final count = questionBank.where((q) => q.sectionId == section.id).length;
      expect(count, greaterThanOrEqualTo(5), reason: section.title);
    }
    expect(questionBank.length, greaterThan(120));
  });

  testWidgets('first launch displays the Arabic introduction', (tester) async {
    await tester.pumpWidget(const AlMueenApp());
    await tester.pumpAndSettle();

    expect(find.text('المعين'), findsOneWidget);
    expect(find.byKey(const ValueKey('app-intro-icon')), findsOneWidget);
    expect(find.text('الدخول إلى الكتاب'), findsOneWidget);
  });

  testWidgets('introduction opens the app and its index', (tester) async {
    await tester.pumpWidget(const AlMueenApp());
    await tester.pumpAndSettle();

    final startButton = find.text('الدخول إلى الكتاب');
    await tester.ensureVisible(startButton);
    await tester.pumpAndSettle();
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    expect(find.text('مرحباً بك في المعين'), findsOneWidget);

    await tester.tap(find.text('الفهرس'));
    await tester.pumpAndSettle();

    expect(find.text('جميع موضوعات الدليل'), findsOneWidget);
  });

  testWidgets('home and navigation remain usable on phone and tablet layouts', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pumpAndSettle();
    expect(find.text('مرحباً بك في المعين'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('الفهرس'));
    await tester.pumpAndSettle();
    expect(find.text('جميع موضوعات الدليل'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('الاختبار'));
    await tester.pumpAndSettle();
    expect(find.text('الاختبار الشامل'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(800, 1280);
    await tester.pumpAndSettle();
    await tester.tap(find.text('المزيد'));
    await tester.pumpAndSettle();
    expect(find.text('دليل صفحات الملف'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('quiz answers show feedback and a final result', (tester) async {
    final question = questionBank.first;
    var finishedScore = -1;

    await tester.pumpWidget(
      MaterialApp(
        home: QuizScreen(
          questions: [question],
          title: 'اختبار تجريبي',
          onFinished: (score) => finishedScore = score,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(question.options[question.answer]));
    await tester.pumpAndSettle();
    expect(find.text('إجابة صحيحة'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -900));
    await tester.pumpAndSettle();
    final resultButton = find.text('عرض النتيجة');
    await tester.ensureVisible(resultButton);
    await tester.pumpAndSettle();
    await tester.tap(resultButton);
    await tester.pumpAndSettle();
    expect(find.text('1 من 1'), findsOneWidget);
    expect(finishedScore, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('every topic opens its own quiz screen', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final section in studySections) {
      final questions = questionBank
          .where((question) => question.sectionId == section.id)
          .toList();
      final navigatorKey = GlobalKey<NavigatorState>();

      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigatorKey,
          home: SectionScreen(
            section: section,
            isFavorite: false,
            onToggleFavorite: () {},
            onStartQuiz: () {
              navigatorKey.currentState!.push(
                MaterialPageRoute<void>(
                  builder: (_) => QuizScreen(
                    questions: questions,
                    title: section.title,
                    onFinished: (_) {},
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final quizButton = find.text('اختبر نفسك في هذا الموضوع');
      expect(quizButton, findsOneWidget, reason: section.title);
      await tester.tap(quizButton);
      await tester.pumpAndSettle();

      expect(find.text('السؤال 1'), findsOneWidget, reason: section.title);
      expect(find.text(questions.first.prompt), findsOneWidget,
          reason: section.title);
    }
  });
}
