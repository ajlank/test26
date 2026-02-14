import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:one_ummah/core/services/firebase/models/models.dart';

/// Content type enum for collections
enum ContentType { quran, hadith, dua }

/// Backend as a Service - Handles all Firestore operations for user collections
class BackendAsAService {
  final FirebaseFirestore _firestore;
  String? _userEmail;

  BackendAsAService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Set the current user email for Firestore document path
  void setUserEmail(String email) {
    _userEmail = email;
  }

  /// Get the current user email
  String? get userEmail => _userEmail;

  /// Check if user is set
  bool get hasUser => _userEmail != null && _userEmail!.isNotEmpty;

  /// Get user document reference
  /// Structure: user_data/{email}/collections...
  DocumentReference<Map<String, dynamic>> get _userDoc {
    if (!hasUser) {
      throw StateError('User email not set');
    }
    return _firestore.collection('user_data').doc(_userEmail);
  }

  // ==================== FOLDERS ====================

  /// Get all folders
  Future<List<FsFolder>> getFolders() async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc.collection('folders').get();
      return snapshot.docs
          .map((doc) => FsFolder.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get folders updated after timestamp
  Future<List<FsFolder>> getFoldersUpdatedAfter(int timestamp) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('folders')
          .where('ua', isGreaterThan: timestamp)
          .get();
      return snapshot.docs
          .map((doc) => FsFolder.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Save a folder
  Future<void> saveFolder(FsFolder folder) async {
    if (!hasUser) return;
    await _userDoc.collection('folders').doc(folder.id).set(folder.toMap());
  }

  /// Save multiple folders in batch
  Future<void> saveFolders(List<FsFolder> folders) async {
    if (!hasUser || folders.isEmpty) return;
    final batch = _firestore.batch();
    for (final folder in folders) {
      batch.set(_userDoc.collection('folders').doc(folder.id), folder.toMap());
    }
    await batch.commit();
  }

  /// Delete a folder
  Future<void> deleteFolder(String folderId) async {
    if (!hasUser) return;
    await _userDoc.collection('folders').doc(folderId).delete();
  }

  // ==================== QURAN ITEMS ====================

  /// Get all Quran items
  Future<List<FsQuranItem>> getQuranItems() async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc.collection('quran').get();
      return snapshot.docs
          .map((doc) => FsQuranItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Quran items updated after timestamp
  Future<List<FsQuranItem>> getQuranItemsUpdatedAfter(int timestamp) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('quran')
          .where('ua', isGreaterThan: timestamp)
          .get();
      return snapshot.docs
          .map((doc) => FsQuranItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Quran items by type
  Future<List<FsQuranItem>> getQuranItemsByType(String type) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('quran')
          .where('t', isEqualTo: type)
          .get();
      return snapshot.docs
          .map((doc) => FsQuranItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Save a Quran item
  Future<void> saveQuranItem(FsQuranItem item) async {
    if (!hasUser) return;
    await _userDoc.collection('quran').doc(item.docId).set(item.toMap());
  }

  /// Save multiple Quran items in batch
  Future<void> saveQuranItems(List<FsQuranItem> items) async {
    if (!hasUser || items.isEmpty) return;
    final batch = _firestore.batch();
    for (final item in items) {
      batch.set(_userDoc.collection('quran').doc(item.docId), item.toMap());
    }
    await batch.commit();
  }

  /// Delete a Quran item
  Future<void> deleteQuranItem(int surahId, int ayahId, String type) async {
    if (!hasUser) return;
    final docId = '${surahId}_${ayahId}_$type';
    await _userDoc.collection('quran').doc(docId).delete();
  }

  /// Check if Quran item exists
  Future<bool> quranItemExists(int surahId, int ayahId, String type) async {
    if (!hasUser) return false;
    final docId = '${surahId}_${ayahId}_$type';
    final doc = await _userDoc.collection('quran').doc(docId).get();
    return doc.exists;
  }

  // ==================== HADITH ITEMS ====================

  /// Get all Hadith items
  Future<List<FsHadithItem>> getHadithItems() async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc.collection('hadith').get();
      return snapshot.docs
          .map((doc) => FsHadithItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Hadith items updated after timestamp
  Future<List<FsHadithItem>> getHadithItemsUpdatedAfter(int timestamp) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('hadith')
          .where('ua', isGreaterThan: timestamp)
          .get();
      return snapshot.docs
          .map((doc) => FsHadithItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Hadith items by type
  Future<List<FsHadithItem>> getHadithItemsByType(String type) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('hadith')
          .where('t', isEqualTo: type)
          .get();
      return snapshot.docs
          .map((doc) => FsHadithItem.fromMap(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Save a Hadith item
  Future<void> saveHadithItem(FsHadithItem item) async {
    if (!hasUser) return;
    await _userDoc.collection('hadith').doc(item.docId).set(item.toMap());
  }

  /// Save multiple Hadith items in batch
  Future<void> saveHadithItems(List<FsHadithItem> items) async {
    if (!hasUser || items.isEmpty) return;
    final batch = _firestore.batch();
    for (final item in items) {
      batch.set(_userDoc.collection('hadith').doc(item.docId), item.toMap());
    }
    await batch.commit();
  }

  /// Delete a Hadith item
  Future<void> deleteHadithItem(
    String bookName,
    int chapterId,
    int hadithId,
    String type,
  ) async {
    if (!hasUser) return;
    final docId = '${bookName}_${chapterId}_${hadithId}_$type';
    await _userDoc.collection('hadith').doc(docId).delete();
  }

  // ==================== DUA ITEMS ====================

  /// Get all Dua items
  Future<List<FsDuaItem>> getDuaItems() async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc.collection('dua').get();
      return snapshot.docs.map((doc) => FsDuaItem.fromMap(doc.data())).toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Dua items updated after timestamp
  Future<List<FsDuaItem>> getDuaItemsUpdatedAfter(int timestamp) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('dua')
          .where('ua', isGreaterThan: timestamp)
          .get();
      return snapshot.docs.map((doc) => FsDuaItem.fromMap(doc.data())).toList();
    } catch (e) {
      return [];
    }
  }

  /// Get Dua items by type
  Future<List<FsDuaItem>> getDuaItemsByType(String type) async {
    if (!hasUser) return [];
    try {
      final snapshot = await _userDoc
          .collection('dua')
          .where('t', isEqualTo: type)
          .get();
      return snapshot.docs.map((doc) => FsDuaItem.fromMap(doc.data())).toList();
    } catch (e) {
      return [];
    }
  }

  /// Save a Dua item
  Future<void> saveDuaItem(FsDuaItem item) async {
    if (!hasUser) return;
    await _userDoc.collection('dua').doc(item.docId).set(item.toMap());
  }

  /// Save multiple Dua items in batch
  Future<void> saveDuaItems(List<FsDuaItem> items) async {
    if (!hasUser || items.isEmpty) return;
    final batch = _firestore.batch();
    for (final item in items) {
      batch.set(_userDoc.collection('dua').doc(item.docId), item.toMap());
    }
    await batch.commit();
  }

  /// Delete a Dua item
  Future<void> deleteDuaItem(int duaId, String type) async {
    if (!hasUser) return;
    final docId = '${duaId}_$type';
    await _userDoc.collection('dua').doc(docId).delete();
  }

  // ==================== SYNC METADATA ====================

  /// Get sync metadata
  Future<FsSyncMeta> getSyncMeta() async {
    if (!hasUser) return FsSyncMeta.initial();
    try {
      final doc = await _userDoc.collection('meta').doc('sync').get();
      if (!doc.exists) return FsSyncMeta.initial();
      return FsSyncMeta.fromMap(doc.data()!);
    } catch (e) {
      return FsSyncMeta.initial();
    }
  }

  /// Update sync metadata
  Future<void> updateSyncMeta(FsSyncMeta meta) async {
    if (!hasUser) return;
    await _userDoc.collection('meta').doc('sync').set(meta.toMap());
  }

  /// Update single sync timestamp
  Future<void> updateSyncTimestamp(ContentType type, int timestamp) async {
    if (!hasUser) return;
    final field = switch (type) {
      ContentType.quran => 'lq',
      ContentType.hadith => 'lh',
      ContentType.dua => 'ld',
    };
    await _userDoc.collection('meta').doc('sync').set({
      field: timestamp,
    }, SetOptions(merge: true));
  }

  // ==================== BATCH OPERATIONS ====================

  /// Delete all user data (for account deletion)
  Future<void> deleteAllUserData() async {
    if (!hasUser) return;

    // Delete all subcollections
    final collections = ['folders', 'quran', 'hadith', 'dua', 'meta'];
    for (final collectionName in collections) {
      final snapshot = await _userDoc.collection(collectionName).get();
      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    }

    // Delete user document
    await _userDoc.delete();
  }

  /// Export all user data as JSON
  Future<Map<String, dynamic>> exportAllData() async {
    if (!hasUser) return {};

    final folders = await getFolders();
    final quranItems = await getQuranItems();
    final hadithItems = await getHadithItems();
    final duaItems = await getDuaItems();
    final syncMeta = await getSyncMeta();

    return {
      'folders': folders.map((f) => f.toMap()).toList(),
      'quran': quranItems.map((i) => i.toMap()).toList(),
      'hadith': hadithItems.map((i) => i.toMap()).toList(),
      'dua': duaItems.map((i) => i.toMap()).toList(),
      'sync': syncMeta.toMap(),
      'exported_at': DateTime.now().millisecondsSinceEpoch,
    };
  }

  // ==================== APP UPDATE INFO ====================

  /// Fetches app update info from Firestore
  /// Collection: remote-notice, Document: app-update
  Future<Map<String, dynamic>> getAppUpdateInfo() async {
    try {
      final docSnapshot = await _firestore
          .collection('remote-notice')
          .doc('app-update')
          .get();
      return docSnapshot.data() ?? {};
    } catch (e) {
      return {};
    }
  }
}
