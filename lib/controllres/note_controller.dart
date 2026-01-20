import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class NotesController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final RxList<Map<String, dynamic>> notes = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    try {
      _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .collection('notes')
          .snapshots()
          .listen((snapshot) {
        notes.value = snapshot.docs.map((doc) {
          return {
            'id': doc.id,
            'title': doc.data()['title'],
            'content': doc.data()['content'],
            'createdAt': doc.data()['createdAt'],
            'important': doc.data()['important'] ?? false,
          };
        }).toList();
      });
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في جلب الملاحظات');
    }
  }

  Future<void> addNote(String title, String content, bool important) async {
    try {
      await _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .collection('notes')
          .add({
        'title': title,
        'content': content,
        'createdAt': DateTime.now(),
        'important': important,
      });
      Get.snackbar('نجاح', 'تم إضافة الملاحظة بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في إضافة الملاحظة');
    }
  }

  Future<void> updateNote(String id, String title, String content, bool important) async {
    try {
      await _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .collection('notes')
          .doc(id)
          .update({
        'title': title,
        'content': content,
        'important': important,
      });
      Get.snackbar('نجاح', 'تم تعديل الملاحظة بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تعديل الملاحظة');
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _firestore
          .collection('users')
          .doc(_auth.currentUser?.uid)
          .collection('notes')
          .doc(id)
          .delete();
      Get.snackbar('نجاح', 'تم حذف الملاحظة بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في حذف الملاحظة');
    }
  }
}