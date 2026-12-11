import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';
import 'package:withus_app/features/auth/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final member = auth.member;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            if (member == null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: WithusColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: WithusColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '로그인하고 동행을 시작해보세요',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: WithusColors.ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '부분 동행 신청, 실시간 채팅, 친구 초대 기능을 모두 이용할 수 있어요.',
                      style: TextStyle(fontSize: 13, color: WithusColors.inkSecondary),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: SunsetButton(
                            label: '로그인',
                            onPressed: () => context.push('/login'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: WithusColors.ink,
                              side: const BorderSide(color: WithusColors.border),
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => context.push('/signup'),
                            child: const Text(
                              '회원가입',
                              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: WithusColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: WithusColors.border),
                ),
                child: Row(
                  children: [
                    ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: member.profileImage ??
                            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
                        width: 58,
                        height: 58,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => Container(color: WithusColors.surfaceMuted),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                member.nickname,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: WithusColors.ink,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  gradient: WithusColors.sunsetGradient,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  '인증됨',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            member.email,
                            style: const TextStyle(fontSize: 12.5, color: WithusColors.inkSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: WithusColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: WithusColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '매너 온도',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: WithusColors.inkMuted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ShaderMask(
                          shaderCallback: (b) => WithusColors.sunsetGradient.createShader(b),
                          child: Text(
                            '${(member?.mannerTemp ?? 38.6).toStringAsFixed(1)}°C',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: WithusColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: WithusColors.border),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '동행 후기',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: WithusColors.inkMuted,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '12건',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: WithusColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const _ProfileMenuRow(label: '내 동행 신청 현황', trailing: '2건'),
            const SizedBox(height: 8),
            const _ProfileMenuRow(label: '저장한 검증 루트'),
            const SizedBox(height: 8),
            const _ProfileMenuRow(label: '본인인증 · 알림 설정'),
            if (member != null) ...[
              const SizedBox(height: 18),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: WithusColors.inkSecondary,
                  side: const BorderSide(color: WithusColors.border),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () async {
                  await ref.read(authProvider.notifier).logout();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('로그아웃되었습니다.')),
                    );
                  }
                },
                child: const Text('로그아웃', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({required this.label, this.trailing});

  final String label;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: WithusColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: WithusColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: WithusColors.ink,
              ),
            ),
          ),
          if (trailing != null) ...[
            Text(
              trailing!,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: WithusColors.sunsetMid,
              ),
            ),
            const SizedBox(width: 6),
          ],
          const Icon(LucideIcons.chevronRight, size: 17, color: WithusColors.inkMuted),
        ],
      ),
    );
  }
}
