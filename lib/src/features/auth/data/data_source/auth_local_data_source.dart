abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();

  Future<void> deleteToken();

  // Future<void> saveUserData(Map<String, dynamic> userData);
  // Future<Map<String, dynamic>?> getUserData();
  // Future<void> clearUserData();
}
