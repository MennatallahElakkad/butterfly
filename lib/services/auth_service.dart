class AuthService {
  // هنا ممكن تستخدمي Firebase Auth أو تعملي أي logic
  static bool login(String pass) {
    return pass.toLowerCase() == "n"; // أول حرف من الاسم
  }
}
