import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const _routes = [
    (
      title: '포르투 서핑 & 야경 4박 5일',
      subtitle: '실제 여행자 1,240명이 저장한 검증 코스',
      spots: '마토지뉴슈 · 리베이라 · 펠리구에이라',
      rating: '4.9',
      image: 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?auto=format&fit=crop&w=900&q=80',
    ),
    (
      title: '파리 로맨틱 야경 & 미술관 5박 6일',
      subtitle: '에펠탑 피크닉부터 오르세까지 완벽 동선',
      spots: '에펠탑 · 루브르 · 몽마르트',
      rating: '4.9',
      image: 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=900&q=80',
    ),
    (
      title: '제주 동쪽 해안 드라이브 3박 4일',
      subtitle: '성산일출봉 · 우도 · 함덕 힐링 루트',
      spots: '성산일출봉 · 우도 · 함덕해수욕장',
      rating: '4.8',
      image: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=900&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            const Text(
              '검증 루트 탐색',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: WithusColors.ink,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '마음에 드는 여행 코스를 클릭 한 번으로 내 여행에 담아보세요.',
              style: TextStyle(fontSize: 13.5, color: WithusColors.inkSecondary),
            ),
            const SizedBox(height: 18),
            for (final route in _routes) ...[
              Container(
                decoration: BoxDecoration(
                  color: WithusColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: WithusColors.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CachedNetworkImage(
                          imageUrl: route.image,
                          height: 170,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => Container(height: 170, color: WithusColors.surfaceMuted),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: WithusColors.ink.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(LucideIcons.star, size: 12, color: Colors.amber),
                                const SizedBox(width: 4),
                                Text(
                                  route.rating,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            route.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: WithusColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            route.subtitle,
                            style: const TextStyle(fontSize: 12.5, color: WithusColors.inkSecondary),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  route.spots,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: WithusColors.inkMuted,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: WithusColors.ink,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  minimumSize: Size.zero,
                                  shape: const StadiumBorder(),
                                ),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('"${route.title}" 루트를 내 여행에 담았습니다.')),
                                  );
                                },
                                child: const Text(
                                  '+ 내 여행 담기',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}
