import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Note endpoint', (sessionBuilder, endpoints) {
    test('createNote persists a note and getAllNotes returns it', () async {
      final created = await endpoints.note.createNote(
        sessionBuilder,
        '  Grocery List  ',
        '  Milk, eggs, bread  ',
      );

      expect(created.id, isNotNull);
      expect(created.title, 'Grocery List');
      expect(created.description, 'Milk, eggs, bread');

      final notes = await endpoints.note.getAllNotes(sessionBuilder);
      expect(notes, hasLength(1));
      expect(notes.first.id, created.id);
      expect(notes.first.title, 'Grocery List');
    });

    test('createNote throws when title is empty', () async {
      await expectLater(
        () => endpoints.note.createNote(sessionBuilder, '   ', 'Some body'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('getNoteById returns matching note or null', () async {
      final created = await endpoints.note.createNote(
        sessionBuilder,
        'Meeting Notes',
        'Discuss launch timeline',
      );

      final fetched = await endpoints.note.getNoteById(
        sessionBuilder,
        created.id!,
      );
      expect(fetched, isNotNull);
      expect(fetched!.title, 'Meeting Notes');

      final missing = await endpoints.note.getNoteById(sessionBuilder, 999999);
      expect(missing, isNull);
    });

    test('updateNote modifies title/description and keeps createdAt', () async {
      final created = await endpoints.note.createNote(
        sessionBuilder,
        'Draft Title',
        'Draft Body',
      );

      await Future<void>.delayed(const Duration(milliseconds: 10));

      final updated = await endpoints.note.updateNote(
        sessionBuilder,
        created.copyWith(
          title: 'Final Title',
          description: 'Final Body',
        ),
      );

      expect(updated.id, created.id);
      expect(updated.title, 'Final Title');
      expect(updated.description, 'Final Body');
      expect(updated.createdAt, created.createdAt);
      expect(
        updated.updatedAt.isAfter(created.updatedAt) ||
            updated.updatedAt.isAtSameMomentAs(created.updatedAt),
        isTrue,
      );
    });

    test('getAllNotes returns most recently updated note first', () async {
      final first = await endpoints.note.createNote(
        sessionBuilder,
        'First Note',
        'Created first',
      );
      await Future<void>.delayed(const Duration(milliseconds: 15));
      final second = await endpoints.note.createNote(
        sessionBuilder,
        'Second Note',
        'Created second',
      );
      await Future<void>.delayed(const Duration(milliseconds: 15));
      await endpoints.note.updateNote(
        sessionBuilder,
        first.copyWith(title: 'First Note Updated'),
      );

      final notes = await endpoints.note.getAllNotes(sessionBuilder);
      expect(notes.map((n) => n.id).toList(), [first.id, second.id]);
    });

    test(
      'deleteNote removes an existing note and returns false when missing',
      () async {
        final created = await endpoints.note.createNote(
          sessionBuilder,
          'Temporary Note',
          'Will be deleted',
        );

        final deleted = await endpoints.note.deleteNote(
          sessionBuilder,
          created.id!,
        );
        expect(deleted, isTrue);

        final deletedAgain = await endpoints.note.deleteNote(
          sessionBuilder,
          created.id!,
        );
        expect(deletedAgain, isFalse);

        final remaining = await endpoints.note.getAllNotes(sessionBuilder);
        expect(remaining, isEmpty);
      },
    );
  });
}
