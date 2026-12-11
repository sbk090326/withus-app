import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';

class TripChecklistDto {
  TripChecklistDto({
    required this.id,
    required this.title,
    required this.completed,
    this.affiliateLabel,
    this.affiliateUrl,
  });

  final int id;
  final String title;
  bool completed;
  final String? affiliateLabel;
  final String? affiliateUrl;

  factory TripChecklistDto.fromJson(Map<String, dynamic> json) {
    final title = (json['content'] as String?) ?? (json['title'] as String?) ?? '';
    return TripChecklistDto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: title,
      completed: (json['completed'] as bool?) ?? false,
      affiliateLabel: title.contains('유심') || title.toLowerCase().contains('esim')
          ? 'Airalo →'
          : title.contains('보험')
              ? '비교 →'
              : null,
      affiliateUrl: title.contains('유심') || title.toLowerCase().contains('esim')
          ? 'https://www.airalo.com'
          : title.contains('보험')
              ? 'https://www.agoda.com'
              : null,
    );
  }
}

class TripDto {
  TripDto({
    required this.id,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.companionsCount,
    required this.checklists,
  });

  final int id;
  final String title;
  final String location;
  final String dateRange;
  final int companionsCount;
  final List<TripChecklistDto> checklists;

  factory TripDto.fromJson(Map<String, dynamic> json) {
    final rawList = json['checklists'] as List<dynamic>? ?? [];
    return TripDto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '내 여행',
      location: (json['location'] as String?) ?? '',
      dateRange: (json['dateRange'] as String?) ?? '',
      companionsCount: (json['companionsCount'] as num?)?.toInt() ?? 2,
      checklists: rawList
          .whereType<Map<String, dynamic>>()
          .map(TripChecklistDto.fromJson)
          .toList(),
    );
  }
}

class TripRepository {
  TripRepository(this._client);

  final ApiClient _client;

  Future<List<TripDto>> list() async {
    final res = await _client.dio.get<List<dynamic>>('/api/v1/trips');
    return (res.data ?? [])
        .whereType<Map<String, dynamic>>()
        .map(TripDto.fromJson)
        .toList();
  }

  Future<void> toggleChecklist({
    required int tripId,
    required int itemId,
    required bool completed,
  }) async {
    await _client.dio.patch<void>(
      '/api/v1/trips/$tripId/checklists/$itemId',
      data: {'completed': completed},
    );
  }

  Future<TripChecklistDto> addChecklist({
    required int tripId,
    required String content,
  }) async {
    final res = await _client.dio.post<Map<String, dynamic>>(
      '/api/v1/trips/$tripId/checklists',
      data: {'content': content},
    );
    return TripChecklistDto.fromJson(res.data ?? {'content': content});
  }
}

final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => TripRepository(ref.watch(apiClientProvider)),
);
