import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';

enum CompanionType { partial, full }

class CompanionItem {
  const CompanionItem({
    required this.id,
    required this.type,
    required this.timeSlot,
    required this.title,
    required this.location,
    required this.hostName,
    required this.hostTemp,
    required this.hostAvatar,
    required this.thumbnail,
    required this.currentPeople,
    required this.maxPeople,
    this.description = '',
  });

  final int id;
  final CompanionType type;
  final String timeSlot;
  final String title;
  final String location;
  final String hostName;
  final double hostTemp;
  final String hostAvatar;
  final String thumbnail;
  final int currentPeople;
  final int maxPeople;
  final String description;

  factory CompanionItem.fromDto(Map<String, dynamic> json) {
    final rawTags = (json['tags'] as List<dynamic>? ?? []).map((e) => e.toString()).toList();
    final isPartial = rawTags.any((t) => t.contains('부분동행'));
    return CompanionItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      type: isPartial ? CompanionType.partial : CompanionType.full,
      timeSlot: (json['dateRange'] as String?) ?? '일정 협의',
      title: (json['title'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      hostName: (json['authorNickname'] as String?) ?? '여행자',
      hostTemp: (json['authorMannerTemp'] as num?)?.toDouble() ?? 36.5,
      hostAvatar: (json['authorProfileImage'] as String?) ??
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
      thumbnail: (json['thumbnail'] as String?) ??
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=600&q=80',
      currentPeople: (json['currentPeople'] as num?)?.toInt() ?? 1,
      maxPeople: (json['maxPeople'] as num?)?.toInt() ?? 4,
      description: (json['description'] as String?) ?? '',
    );
  }
}

class CompanionRepository {
  CompanionRepository(this._client);

  final ApiClient _client;

  Future<List<CompanionItem>> list({String? keyword}) async {
    final res = await _client.dio.get<Map<String, dynamic>>(
      '/api/v1/companions',
      queryParameters: {
        'page': 0,
        'size': 20,
        if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      },
    );
    final content = res.data?['content'] as List<dynamic>? ?? [];
    return content
        .whereType<Map<String, dynamic>>()
        .map(CompanionItem.fromDto)
        .toList();
  }

  Future<CompanionItem> create({
    required CompanionType type,
    required String title,
    required String location,
    required String dateRange,
    String? description,
    int maxPeople = 4,
  }) async {
    final res = await _client.dio.post<Map<String, dynamic>>(
      '/api/v1/companions',
      data: {
        'title': title,
        'location': location,
        'dateRange': dateRange,
        'description': description?.isNotEmpty == true ? description : '$location 동행을 모집합니다.',
        'targetGender': '전체',
        'targetAge': '전체',
        'isSmoker': '상관없음',
        'budget': '미정',
        'maxPeople': maxPeople,
        'tags': type == CompanionType.partial ? ['#부분동행'] : ['#전일정'],
        'route': <String>[],
      },
    );
    return CompanionItem.fromDto(res.data ?? {});
  }

  Future<void> apply(int postId, {required String message}) async {
    await _client.dio.post<void>(
      '/api/v1/companions/$postId/apply',
      data: {'message': message},
    );
  }
}

final companionRepositoryProvider = Provider<CompanionRepository>(
  (ref) => CompanionRepository(ref.watch(apiClientProvider)),
);
