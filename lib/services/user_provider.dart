import 'package:flutter/foundation.dart';
import 'storage_service.dart';
import '../api_service.dart';

class UserProvider extends ChangeNotifier {
  String? _accessToken;
  String? _refreshToken;
  String? _userId;
  String? _userName;
  String? _userRole;
  bool _isLoading = false;
  String? _error;

  // Getters
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  String? get userId => _userId;
  String? get userName => _userName;
  String? get userRole => _userRole;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _accessToken != null;

  // Initialiser depuis le stockage au démarrage
  Future<void> initializeFromStorage() async {
    _accessToken = await StorageService.getAccessToken();
    _refreshToken = await StorageService.getRefreshToken();
    _userId = await StorageService.getUserId();
    _userName = await StorageService.getUserName();
    _userRole = await StorageService.getUserRole();
    notifyListeners();
  }

  // Enregistrer l'utilisateur
  Future<bool> register({
    required String phone,
    required String password,
    required String fullName,
    required String language,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await ApiService().register(
        phone: phone,
        password: password,
        fullName: fullName,
        role: 'patient',
        language: language,
      );

      _accessToken = result['access_token'];
      _refreshToken = result['refresh_token'];
      _userId = result['user_id'];
      _userName = result['full_name'];
      _userRole = result['role'] ?? 'patient';

      await StorageService.saveTokens(
        accessToken: _accessToken!,
        refreshToken: _refreshToken!,
        userId: _userId!,
        userName: _userName!,
        userRole: _userRole!,
      );

      notifyListeners();
      return true;
    } catch (e) {
      if (_canUseDemoSession(e)) {
        await _activateDemoSession(fullName: fullName);
        return true;
      }
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Connexion
  Future<bool> login({
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await ApiService().login(
        phone: phone,
        password: password,
      );

      _accessToken = result['access_token'];
      _refreshToken = result['refresh_token'];
      _userId = result['user_id'];
      _userName = result['full_name'];
      _userRole = result['role'] ?? 'patient';

      await StorageService.saveTokens(
        accessToken: _accessToken!,
        refreshToken: _refreshToken!,
        userId: _userId!,
        userName: _userName!,
        userRole: _userRole!,
      );

      notifyListeners();
      return true;
    } catch (e) {
      if (_canUseDemoSession(e)) {
        await _activateDemoSession(fullName: 'Patient Demo');
        return true;
      }
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Rafraîchir le token
  Future<bool> refreshAccessToken() async {
    if (_refreshToken == null) return false;

    try {
      final result = await ApiService().refreshToken(_refreshToken!);
      _accessToken = result['access_token'];
      _refreshToken = result['refresh_token'];

      await StorageService.updateAccessToken(_accessToken!);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Token refresh failed';
      await logout();
      return false;
    }
  }

  // Déconnexion
  Future<void> logout() async {
    if (_refreshToken != null) {
      try {
        await ApiService().logout(refreshToken: _refreshToken!);
      } catch (_) {
        // Si le serveur ne répond pas, on déconnecte quand même localement
      }
    }

    _accessToken = null;
    _refreshToken = null;
    _userId = null;
    _userName = null;
    _userRole = null;
    _error = null;
    await StorageService.clearAll();
    notifyListeners();
  }

  bool _canUseDemoSession(Object error) {
    final message = error.toString().toLowerCase();
    return message.contains('failed to fetch') ||
        message.contains('clientexception') ||
        message.contains('socketexception') ||
        message.contains('xmlhttprequest') ||
        message.contains('502') ||
        message.contains('application failed to respond');
  }

  Future<void> _activateDemoSession({required String fullName}) async {
    final suffix = DateTime.now().millisecondsSinceEpoch.toString();
    _accessToken = 'demo-access-token-$suffix';
    _refreshToken = 'demo-refresh-token-$suffix';
    _userId = 'demo-user-$suffix';
    _userName = fullName.trim().isEmpty ? 'Patient Demo' : fullName.trim();
    _userRole = 'patient';
    _error = null;

    await StorageService.saveTokens(
      accessToken: _accessToken!,
      refreshToken: _refreshToken!,
      userId: _userId!,
      userName: _userName!,
      userRole: _userRole!,
    );

    notifyListeners();
  }
}
