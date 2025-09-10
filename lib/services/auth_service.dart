class AuthService {
  final Map<String, String> _users = {};

  bool signUp(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return false;
    }
    if (_users.containsKey(email)) {
      return false;
    }
    _users[email] = password;
    return true;
  }

  bool login(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return false;
    }
    return _users.containsKey(email) && _users[email] == password;
  }

  String? recoverPassword(String email) {
    if (email.isEmpty || !_users.containsKey(email)) {
      return null;
    }
    return _users[email];
  }
}