import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';
import 'package:withus_app/features/auth/auth_repository.dart';

class AuthState {
  const AuthState({
    this.member,
    this.isLoading = false,
    this.error,
  });

  final MemberProfile? member;
  final bool isLoading;
  final String? error;

  bool get isAuthenticated => member != null;

  AuthState copyWith({
    MemberProfile? member,
    bool clearMember = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return AuthState(
      member: clearMember ? null : (member ?? this.member),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repo, this._tokenStorage) : super(const AuthState()) {
    restoreSession();
  }

  final AuthRepository _repo;
  final TokenStorage _tokenStorage;

  Future<void> restoreSession() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      if (token == null || token.isEmpty) return;
      state = state.copyWith(isLoading: true, clearError: true);
      final me = await _repo.fetchMe();
      state = state.copyWith(member: me, isLoading: false);
    } catch (_) {
      state = state.copyWith(isLoading: false, clearMember: true);
    }
  }

  Future<bool> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final me = await _repo.login(email: email, password: password);
      state = state.copyWith(member: me, isLoading: false);
      return true;
    } on DioException catch (e) {
      final msg = _extractError(e, '이메일 또는 비밀번호를 확인해주세요.');
      state = state.copyWith(isLoading: false, error: msg);
      return false;
    } catch (_) {
      state = state.copyWith(isLoading: false, error: '로그인 중 오류가 발생했습니다.');
      return false;
    }
  }

  Future<bool> signup({
    required String email,
    required String password,
    required String nickname,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final me = await _repo.signup(
        email: email,
        password: password,
        nickname: nickname,
      );
      state = state.copyWith(member: me, isLoading: false);
      return true;
    } on DioException catch (e) {
      final msg = _extractError(e, '회원가입에 실패했습니다. 입력 내용을 확인해주세요.');
      state = state.copyWith(isLoading: false, error: msg);
      return false;
    } catch (_) {
      state = state.copyWith(isLoading: false, error: '회원가입 중 오류가 발생했습니다.');
      return false;
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    state = const AuthState();
  }

  String _extractError(DioException e, String fallback) {
    final data = e.response?.data;
    if (data is Map<String, dynamic> && data['message'] is String) {
      return data['message'] as String;
    }
    return fallback;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(tokenStorageProvider),
  ),
);
