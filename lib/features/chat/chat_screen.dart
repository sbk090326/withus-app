import 'package:flutter/material.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

class _ChatMsg {
  const _ChatMsg({required this.text, required this.isMe});

  final String text;
  final bool isMe;
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _ctrl = TextEditingController();
  final List<_ChatMsg> _messages = [
    const _ChatMsg(text: '안녕하세요! 7시에 트로카데로 계단 앞에서 뵐까요?', isMe: false),
    const _ChatMsg(text: '좋아요! 저는 바게트랑 치즈 챙겨갈게요.', isMe: true),
    const _ChatMsg(text: '저도 와인 사서 10분 일찍 도착할게요!', isMe: false),
  ];

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMsg(text: text, isMe: true));
      _ctrl.clear();
    });
  }

  @override
  void dispose() {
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
                      m.text,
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
