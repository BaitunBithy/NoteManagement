import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/note.dart';

/// A thin wrapper around the Firestore client that exposes the
/// CRUD operations used by the UI layer.
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Name of the collection that holds notes.
  static const String notesCollection = 'notes';

  /// Live stream of all notes, ordered by most recently updated first.
  Stream<List<Note>> notesStream() {
    return _db
        .collection(notesCollection)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Note.fromFirestore).toList());
  }

  /// Creates a new note document and returns the generated id.
  Future<String> addNote({
    required String title,
    required String description,
  }) async {
    final now = DateTime.now();
    final docRef = await _db.collection(notesCollection).add({
      'title': title,
      'description': description,
      'createdAt': now,
      'updatedAt': now,
    });
    return docRef.id;
  }

  /// Updates an existing note's [title] and [description].
  Future<void> updateNote({
    required String id,
    required String title,
    required String description,
  }) async {
    await _db.collection(notesCollection).doc(id).update({
      'title': title,
      'description': description,
      'updatedAt': DateTime.now(),
    });
  }

  /// Deletes a note by its document id.
  Future<void> deleteNote(String id) async {
    await _db.collection(notesCollection).doc(id).delete();
  }
}
