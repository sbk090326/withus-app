import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';

class MemberProfile {
  const MemberProfile({
    required this.id,
    required this.email,
    required this.nickname,
    required this.mannerTemp,
    required this.role,
    this.profileImage,
  });

  final int id;
  final String email;
  final String nickname;
  final double mannerTemp;
  final String role;
  final String? profileImage;

  factory MemberProfile.fromJson(Map<String, dynamic> json) {
    return MemberProfile(
      id: (json['id'] as num?)?.toInt() ?? 0,
      email: (json['email'] as String?) ?? '',
      nickname: (json['nickname'] as String?) ?? '여행자',
      mannerTemp: (json['mannerTemp'] as num?)?.toDouble() ?? 36.5,
      role: (json['role'] as String?) ?? 'USER',
      profileImage: json['profileImage'] as String?,
    );
  }
}

class AuthRepository {
  AuthRepository(this._client);

  final ApiClient _client;

  Future<MemberProfile> login({
    required String email,
    required String password,
  }) async {
    final res = await _client.dio.post<Map<String, dynamic>>(
      '/api/v1/auth/login',
      data: {'email': email, 'password': password},
    );
    final data = res.data ?? {};
    final accessToken = data['accessToken'] as String?;
    final refreshToken = data['refreshToken'] as String?;
    if (accessToken != null && accessToken.isNotEmpty) {
      await _client.tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken ?? '',
      );
    }
    return fetchMe();
  }

  Future<MemberProfile> signup({
    required String email,
    required String password,
    required String nickname,
  }) async {
    await _client.dio.post<Map<String, dynamic>>(
      '/api/v1/auth/signup',
      data: {
        'email': email,
        'password': password,
        'nickname': nickname,
      },
    );
    return login(email: email, password: password);
  }

  Future<MemberProfile> fetchMe() async {
    final res = await _client.dio.get<Map<String, dynamic>>('/api/v1/members/me');
    return MemberProfile.fromJson(res.data ?? {});
  }

  Future<void> logout() async {
    try {
      final refreshToken = await _client.tokenStorage.getRefreshToken();
      if (refreshToken != null && refreshToken.isNotEmpty) {
        await _client.dio.post<void>(
          '/api/v1/auth/logout',
          data: {'refreshToken': refreshToken},
        );
      }
    } on DioException {
      // Ignore network failure on logout and clear local tokens
    } finally {
      await _client.tokenStorage.clear();
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(apiClientProvider)),
);
