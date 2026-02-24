class AuthService {
  static final Map<String, String> _users = {};
  static String? _currentUser;


  static Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_users.containsKey(email)) {
      return false; 
    }
    
    if (email.isEmpty || password.isEmpty) {
      return false; 
    }
    
    if (password.length < 6) {
      return false;
    }
    
    _users[email] = password;
    return true;
  }

  // Iniciar sesión
  static Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_users.containsKey(email) && _users[email] == password) {
      _currentUser = email;
      return true;
    }
    
    return false;
  }

  static void logout() {
    _currentUser = null;
  }

  static bool isLoggedIn() => _currentUser != null;
  static String? getCurrentUser() => _currentUser;
}
