import 'package:flutter/material.dart';
import '../model/user_model.dart';

// All the logic of login and sign up is here.
// The screens only show the values and call the functions.
class AuthViewModel extends ChangeNotifier {
  // for now the users are saved in memory only (they disappear when the app closes)
  final List<UserModel> _users = [];
  UserModel? currentUser;

  bool isLoading = false;
  bool hidePassword = true;

  // an error message under each field (null = no error)
  String? nameError;
  String? emailError;
  String? passwordError;

  void togglePassword() {
    hidePassword = !hidePassword;
    notifyListeners();
  }

  void clearErrors() {
    nameError = null;
    emailError = null;
    passwordError = null;
    notifyListeners();
  }

  bool _isEmailValid(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
  }

  UserModel? _findUser(String email) {
    for (var user in _users) {
      if (user.email.toLowerCase() == email.toLowerCase()) return user;
    }
    return null;
  }

  // returns true if the login worked
  Future<bool> login(String email, String password) async {
    nameError = null;
    emailError = null;
    passwordError = null;
    email = email.trim();

    bool valid = true;
    if (!_isEmailValid(email)) {
      emailError = "Please enter a valid email";
      valid = false;
    }
    if (password.isEmpty) {
      passwordError = "Password is required";
      valid = false;
    }
    if (!valid) {
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();
    // fake waiting, like a real server
    await Future.delayed(const Duration(seconds: 1));
    isLoading = false;

    UserModel? user = _findUser(email);
    if (user == null) {
      emailError = "No account found with this email";
      notifyListeners();
      return false;
    }
    if (user.password != password) {
      passwordError = "Wrong password";
      notifyListeners();
      return false;
    }

    currentUser = user;
    notifyListeners();
    return true;
  }

  // returns true if the account was created
  Future<bool> signup(String name, String email, String password) async {
    nameError = null;
    emailError = null;
    passwordError = null;
    name = name.trim();
    email = email.trim();

    bool valid = true;
    if (name.length < 2) {
      nameError = "Please enter your full name";
      valid = false;
    }
    if (!_isEmailValid(email)) {
      emailError = "Please enter a valid email";
      valid = false;
    }
    if (password.length < 6) {
      passwordError = "Password must be at least 6 characters";
      valid = false;
    }
    if (!valid) {
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    isLoading = false;

    if (_findUser(email) != null) {
      emailError = "This email is already used";
      notifyListeners();
      return false;
    }

    _users.add(UserModel(name: name, email: email, password: password));
    notifyListeners();
    return true;
  }
}