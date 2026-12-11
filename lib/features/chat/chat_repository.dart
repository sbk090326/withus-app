import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';

class ChatMessageDto {
  const ChatMessageDto({
    required this.content,
    required this.senderNickname,
    required this.isMe,
  });

  final String content;
  final String senderNickname;
  final bool isMe;

  factory ChatMessageDto.fromJson(Map<String, dynamic> json, {int? myMemberId}) {
    final senderId = (json['senderId'] as num?)?.toInt();
    return ChatMessageDto(
      content: (json['content'] as String?) ?? '',
      senderNickname: (json['senderNickname'] as String?) ?? '동행자',
      isMe: myMemberId != null && senderId == myMemberId,
    );
  }
}

class ChatRepository {
  ChatRepository(this._client);

  final ApiClient _client;

  Future<List<ChatMessageDto>> getMessages(int roomId, {int? myMemberId}) async {
    final res = await _client.dio.get<List<dynamic>>('/api/v1/chat/rooms/$roomId/messages');
    return (res.data ?? [])
        .whereType<Map<String, dynamic>>()
        .map((j) => ChatMessageDto.fromJson(j, myMemberId: myMemberId))
        .toList();
  }
}

final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepository(ref.watch(apiClientProvider)),
);
