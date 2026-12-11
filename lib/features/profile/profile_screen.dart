import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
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
                      imageUrl:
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
                            const Text(
                              '김여행',
                              style: TextStyle(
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
                        const Text(
                          'ENFP · 완료한 여행 5회',
                          style: TextStyle(fontSize: 12.5, color: WithusColors.inkSecondary),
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
                          child: const Text(
                            '38.6°C',
                            style: TextStyle(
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
