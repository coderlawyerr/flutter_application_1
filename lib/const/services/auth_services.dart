import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // GİRİŞ
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // Başarılı
    } on FirebaseAuthException catch (e) {
      return _getErrorMessage(e);
    } catch (e) {
      return 'Beklenmeyen bir hata oluştu.';
    }
  }

  // KAYIT + Firestore users koleksiyonuna ekleme
  Future<String?> register(String email, String password, String name) async {
    try {
      // 1) Auth'ta hesap oluştur
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCred.user;
      if (user == null) return 'Kayıt sırasında beklenmeyen bir hata oluştu.';

      final uid = user.uid;
      print("Yeni kullanıcı oluşturuldu UID: $uid");
      // 2) Opsiyonel: displayName ayarla
      await user.updateDisplayName(name);

      // 3) Firestore'a users koleksiyonuna doküman ekle
      try {
        await _firestore.collection('users').doc(uid).set({
          'uid': uid,
          'name': name,
          'email': email,
          'photoUrl': user.photoURL ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
        print("Kullanıcı Firestore'a kaydedildi!");
      } catch (e) {
        print("Firestore yazma hatası: $e");
      }

      return null; // başarılı
    } on FirebaseAuthException catch (e) {
      return _getErrorMessage(e);
    } catch (e) {
      print('register hata: $e');
      return 'Beklenmeyen bir hata oluştu.';
    }
  }

  // Google ile Giriş (ve eğer yeni kullanıcıysa Firestore'a ekle)
  Future<String?> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn(
        clientId: "943278504595-8em7sj2afidcnmv2divjt5p437ihc0qj.apps.googleusercontent.com",
      ).signIn();
      if (googleUser == null) return 'İşlem iptal edildi.';

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCred = await _auth.signInWithCredential(credential);
      final user = userCred.user;
      if (user == null) return 'Google ile girişte kullanıcı alınamadı.';

      final uid = user.uid;

      // Firestore'da yoksa oluştur
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) {
        await _firestore.collection('users').doc(uid).set({
          'uid': uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'photoUrl': user.photoURL ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return null;
    } catch (e) {
      print('Google ile giriş başarısız: $e');
      return 'Google ile giriş başarısız: $e';
    }
  }

  // ÇIKIŞ
  Future<void> signOut() => _auth.signOut();

  // Şifre Sıfırlama
  Future<String?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return null;
    } on FirebaseAuthException catch (e) {
      return _getErrorMessage(e);
    }
  }

  // resim yukleme
  Future<String?> uploadImage(File image) async {
    try {
      final fileName = "ilan_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child("ilan_resimleri/$fileName");
      await ref.putFile(image);
      final imageUrl = await ref.getDownloadURL();
      return imageUrl;
    } catch (e) {
      print("Fotoğraf yükleme hatası: $e");
      return null;
    }
  }

  String _getErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Kullanıcı bulunamadı.';
      case 'wrong-password':
        return 'Hatalı şifre.';
      case 'email-already-in-use':
        return 'E-posta zaten kayıtlı.';
      case 'weak-password':
        return 'Şifre çok zayıf.';
      case 'invalid-email':
        return 'Geçersiz e-posta.';
      default:
        return 'Bir hata oluştu. Lütfen tekrar deneyin.';
    }
  }
}
