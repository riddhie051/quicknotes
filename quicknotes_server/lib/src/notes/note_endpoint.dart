import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages Create, Read, Update, and Delete (CRUD) operations for QuickNotes.
///
/// Accessed on the Flutter client via `client.note`.
class NoteEndpoint extends Endpoint {
  /// Returns all saved notes ordered by most recently updated first.
  Future<List<Note>> getAllNotes(Session session) async {
    return Note.db.find(
      session,
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Returns a single note by [id], or `null` if it does not exist.
  Future<Note?> getNoteById(Session session, int id) async {
    return Note.db.findById(session, id);
  }

  /// Creates and persists a new note with [title] and [description].
  Future<Note> createNote(
    Session session,
    String title,
    String description,
  ) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Title cannot be empty.');
    }

    final now = DateTime.now().toUtc();
    final note = Note(
      title: trimmedTitle,
      description: description.trim(),
      createdAt: now,
      updatedAt: now,
    );

    return Note.db.insertRow(session, note);
  }

  /// Updates an existing note's title and description.
  Future<Note> updateNote(Session session, Note note) async {
    final id = note.id;
    if (id == null) {
      throw ArgumentError('Cannot update a note without an id.');
    }

    final trimmedTitle = note.title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError.value(note.title, 'title', 'Title cannot be empty.');
    }

    final existing = await Note.db.findById(session, id);
    if (existing == null) {
      throw StateError('Note with id $id was not found.');
    }

    final updated = existing.copyWith(
      title: trimmedTitle,
      description: note.description.trim(),
      updatedAt: DateTime.now().toUtc(),
    );

    return Note.db.updateRow(session, updated);
  }

  /// Deletes the note with [id]. Returns `true` if deleted, `false` if missing.
  Future<bool> deleteNote(Session session, int id) async {
    final existing = await Note.db.findById(session, id);
    if (existing == null) {
      return false;
    }

    await Note.db.deleteRow(session, existing);
    return true;
  }
}
