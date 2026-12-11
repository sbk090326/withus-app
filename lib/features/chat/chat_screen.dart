import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/network/api_client.dart';
import 'package:withus_app/core/network/stomp_service.dart';
import 'package:withus_app/core/theme/withus_theme.dart';
import 'package:withus_app/features/auth/auth_provider.dart';
import 'package:withus_app/features/chat/chat_repository.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  static const _defaultRoomId = 1;
  final _ctrl = TextEditingController();
  final _stomp = WithusStompService();

  List<ChatMessageDto> _messages = const [
    ChatMessageDto(
      content: '안녕하세요! 7시에 트로카데로 계단 앞에서 뵐까요?',
      senderNickname: '지니',
      isMe: false,
    ),
    ChatMessageDto(
      content: '좋아요! 저는 바게트랑 치즈 챙겨갈게요.',
      senderNickname: '나',
      isMe: true,
    ),
    ChatMessageDto(
      content: '저도 와인 사서 10분 일찍 도착할게요!',
      senderNickname: '미나',
      isMe: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initChat();
  }

  Future<void> _initChat() async {
    final member = ref.read(authProvider).member;
    try {
      final history = await ref
          .read(chatRepositoryProvider)
          .getMessages(_defaultRoomId, myMemberId: member?.id);
      if (mounted && history.isNotEmpty) {
        setState(() => _messages = history);
      }
    } catch (_) {
      // Offline fallback keeps sample chat messages
    }

    final token = await ref.read(tokenStorageProvider).getAccessToken();
    if (token != null && token.isNotEmpty) {
      const wsUrl = String.fromEnvironment(
        'WS_BASE_URL',
        defaultValue: 'ws://10.0.2.2:8080/ws-chat',
      );
      _stomp.connect(
        wsUrl: wsUrl,
        accessToken: token,
        roomId: _defaultRoomId,
        onMessage: (json) {
          if (!mounted) return;
          setState(() {
            _messages = [
              ..._messages,
              ChatMessageDto.fromJson(json, myMemberId: member?.id),
            ];
          });
        },
      );
    }
  }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    _ctrl.clear();

    if (_stomp.isConnected) {
      _stomp.sendMessage(roomId: _defaultRoomId, content: text);
    } else {
      setState(() {
        _messages = [
          ..._messages,
          ChatMessageDto(content: text, senderNickname: '나', isMe: true),
        ];
      });
    }
  }

  @override
  void dispose() {
    _stomp.disconnect();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '에펠탑 야경 부분 동행 (3)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('안전 센터 · 신고/차단 메뉴')),
              );
            },
            child: const Text(
              '안전 · 신고',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: WithusColors.inkSecondary,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: WithusColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: WithusColors.border),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '4/14 (화) 19:00 · 트로카데로 광장',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: WithusColors.ink,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '부분 동행 · 예상 N빵 3만원',
                          style: TextStyle(fontSize: 11.5, color: WithusColors.inkSecondary),
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: WithusColors.ink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      minimumSize: Size.zero,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('약속 30분 전 임시 위치 공유가 활성화됩니다.')),
                      );
                    },
                    child: const Text(
                      '위치 공유',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _messages.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final m = _messages[index];
                return Align(
                  alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.76,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: m.isMe ? WithusColors.ink : WithusColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(m.isMe ? 16 : 4),
                        bottomRight: Radius.circular(m.isMe ? 4 : 16),
                      ),
                      border: m.isMe ? null : Border.all(color: WithusColors.border),
                    ),
                    child: Text(
                      m.content,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: m.isMe ? Colors.white : WithusColors.ink,
                        height: 1.4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 4, 6, 4),
                decoration: BoxDecoration(
                  color: WithusColors.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: WithusColors.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        onSubmitted: (_) => _send(),
                        decoration: const InputDecoration(
                          hintText: '메시지 입력...',
                          filled: false,
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    SunsetButton(
                      label: '전송',
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                      onPressed: _send,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
