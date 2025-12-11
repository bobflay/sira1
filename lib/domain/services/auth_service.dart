import 'package:shared_preferences/shared_preferences.dart';
import 'package:sira/core/constants/app_constants.dart';
import 'package:sira/data/models/user_model.dart';
import 'package:uuid/uuid.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _isLoggedInKey = 'is_logged_in';

  final SharedPreferences _prefs;

  AuthService(this._prefs);

  // Mock login - in production this would call an API
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    // Mock user data
    final mockUser = UserModel(
      id: const Uuid().v4(),
      email: email,
      name: _getNameFromEmail(email),
      role: _getRoleFromEmail(email),
      phone: '+212 6 12 34 56 78',
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _saveUser(mockUser);
    await _prefs.setBool(_isLoggedInKey, true);

    return mockUser;
  }

  Future<void> logout() async {
    await _prefs.remove(_userKey);
    await _prefs.setBool(_isLoggedInKey, false);
  }

  Future<UserModel?> getCurrentUser() async {
    final userData = _prefs.getString(_userKey);
    if (userData == null) return null;

    // In production, parse JSON
    // For now, fetch from mock
    return _getMockUser();
  }

  Future<bool> isLoggedIn() async {
    return _prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> _saveUser(UserModel user) async {
    // In production, save as JSON
    await _prefs.setString(_userKey, user.id);
  }

  UserRole _getRoleFromEmail(String email) {
    if (email.contains('commercial')) {
      return UserRole.commercialTerrain;
    } else if (email.contains('responsable')) {
      return UserRole.responsableBase;
    } else if (email.contains('direction.commercial')) {
      return UserRole.directionCommerciale;
    } else if (email.contains('direction.finance')) {
      return UserRole.directionFinanciere;
    }
    return UserRole.commercialTerrain; // Default
  }

  String _getNameFromEmail(String email) {
    final name = email.split('@').first;
    return name
        .split('.')
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }

  UserModel _getMockUser() {
    return UserModel(
      id: '1',
      email: 'commercial@sira.ma',
      name: 'Ahmed Benali',
      role: UserRole.commercialTerrain,
      zone: 'Abidjan Nord',
      phone: '+212 6 12 34 56 78',
      avatar: null,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  // Mock users for testing
  static List<UserModel> getMockUsers() {
    final now = DateTime.now();
    return [
      UserModel(
        id: '1',
        email: 'commercial@sira.ma',
        name: 'Ahmed Benali',
        role: UserRole.commercialTerrain,
        zone: 'Abidjan Nord',
        phone: '+212 6 12 34 56 78',
        isActive: true,
        createdAt: now,
        updatedAt: now,
      ),
      UserModel(
        id: '2',
        email: 'responsable@sira.ma',
        name: 'Fatima Zahra',
        role: UserRole.responsableBase,
        zone: null,
        phone: '+212 6 23 45 67 89',
        isActive: true,
        createdAt: now,
        updatedAt: now,
      ),
      UserModel(
        id: '3',
        email: 'direction.commercial@sira.ma',
        name: 'Youssef Alami',
        role: UserRole.directionCommerciale,
        zone: null,
        phone: '+212 6 34 56 78 90',
        isActive: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
