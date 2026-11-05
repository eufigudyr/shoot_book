import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Реєстрація
  Future<void> signUp({required String name, required String email, required String password}) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(), 
        password: password.trim(),
      );
      
      await userCredential.user?.updateDisplayName(name.trim());
      await userCredential.user?.reload();
    } 
    on FirebaseAuthException catch (e) 
    {
      if (e.code == 'unknown-error' || e.code == 'unknown') {
        throw Exception('Перевірте введені дані. Можливо, пошта вже зайнята або пароль занадто слабкий.');
      }
      throw Exception('Помилка реєстрації. Спробуйте пізніше.');
    } catch (e) {
      throw Exception('Помилка реєстрації. Спробуйте пізніше.');
    }
  }

  // Вхід
  Future<void> signIn({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(), 
        password: password.trim(),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'unknown-error' || e.code == 'unknown') {
        throw Exception('Перевірте введені дані. Можливо, email або пароль неправильні.');
      }
      throw Exception('Помилка входу. Спробуйте пізніше.');
    } catch (e) {
      throw Exception('Помилка входу. Перевірте підключення до інтернету.');
    }
  }

  // Вихід
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Відновлення пароля
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'unknown-error' || e.code == 'unknown') {
        throw Exception('Неможливо надіслати посилання на відновлення паролю на цю пошту.');
      }
      throw Exception('Помилка відновлення пароля. Спробуйте пізніше.');
    }
  }

  // Зміна пароля
  Future<void> changePasswordWithReauth({
    required String oldPassword, 
    required String newPassword
  }) async {
    final user = _auth.currentUser;
    
    if (user == null || user.email == null) {
      throw Exception('Користувач не знайдений. Увійдіть знову.');
    }

    try {
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: oldPassword,
      );

      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);

    } on FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password' || e.code == 'unknown-error' || e.code == 'unknown') {
        throw Exception('Перевірте попередній пароль.');
      }
      throw Exception('Помилка зміни пароля. Спробуйте пізніше.');
    }
  }

  // Оновлення профілю
  Future<void> updateProfile({String? newName, String? newPhotoUrl}) async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        if (newName != null && newName.trim().isNotEmpty) {
          await user.updateDisplayName(newName.trim());
        }
        
        if (newPhotoUrl != null) {
          final urlToSave = newPhotoUrl.isEmpty 
              ? 'https://upload.wikimedia.org/wikipedia/commons/c/ca/1x1.png' 
              : newPhotoUrl;
          await user.updatePhotoURL(urlToSave);
        }
        await user.reload(); 
      } catch (e) {
        throw Exception('Не вдалося оновити профіль. Перевірте введені дані.');
      }
    }
  }
}