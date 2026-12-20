import '../../../core/constants/app_constants.dart';
import '../../../core/services/local_storage_service.dart';
import 'models/user_model.dart';
class SessionManager {
  final LocalStorageService _localStorage;

  SessionManager({required LocalStorageService localStorage}) : _localStorage = localStorage;

  Future<UserModel?> loadUser() async {
    final userId = await _localStorage.getInt(AppConstants.userIdKey);
    final userName = await _localStorage.getString(AppConstants.userNameKey);
    final friendCode = await _localStorage.getString(AppConstants.friendCodeKey);

    if (userId == null || userName == null || friendCode == null) return null;

    return UserModel(
      id: userId,
      name: userName,
      friendCode: friendCode,
      guide: await _localStorage.getInt(AppConstants.guideKey),
      accumulatedBalance: await _localStorage.getDouble(AppConstants.accumulatedBalanceKey) ?? 0,
      migrated: await _localStorage.getBool(AppConstants.migratedKey) ?? false,
      authUserId: await _localStorage.getString(AppConstants.authUserIdKey),
      email: await _localStorage.getString(AppConstants.emailKey),
    );
  }

  Future<void> clear() async {
    await _localStorage.remove(AppConstants.userIdKey);
    await _localStorage.remove(AppConstants.userNameKey);
    await _localStorage.remove(AppConstants.friendCodeKey);
    await _localStorage.remove(AppConstants.partnerIdKey);
    await _localStorage.remove(AppConstants.partnerNameKey);
    await _localStorage.remove(AppConstants.guideKey);
    await _localStorage.remove(AppConstants.accumulatedBalanceKey);
    await _localStorage.remove(AppConstants.migratedKey);
    await _localStorage.remove(AppConstants.authUserIdKey);
    await _localStorage.remove(AppConstants.emailKey);
  }
}
