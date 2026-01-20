import 'package:final2/views/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final Rx<User?> _user = Rx<User?>(null);

  User? get user => _user.value;

  @override
  void onInit() {
    super.onInit();
    _user.bindStream(_auth.authStateChanges());
  }

  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar('نجاح', 'تم تسجيل الدخول بنجاح',
          snackPosition: SnackPosition.BOTTOM);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('خطأ', e.message ?? 'حدث خطأ أثناء تسجيل الدخول',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar('نجاح', 'تم إنشاء الحساب بنجاح',
          snackPosition: SnackPosition.BOTTOM);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('خطأ', e.message ?? 'حدث خطأ أثناء إنشاء الحساب',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> logout() async {
    try {
      await _auth.signOut();
      Get.offAll(() => Login());
      Get.snackbar('نجاح', 'تم تسجيل الخروج بنجاح',
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء تسجيل الخروج',
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}