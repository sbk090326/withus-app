import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

class _ChecklistItem {
  _ChecklistItem({
    required this.title,
    required this.done,
    this.affiliateLabel,
    this.affiliateUrl,
  });

  final String title;
  bool done;
  final String? affiliateLabel;
  final String? affiliateUrl;
}

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  final _currency = NumberFormat('#,###', 'ko_KR');
  final int _memberCount = 3;
  final int _totalExpense = 420000;

  final List<_ChecklistItem> _checklists = [
    _ChecklistItem(title: '페스타나 호텔 예약 (Agoda)', done: true),
    _ChecklistItem(
      title: '포르투갈 eSIM 10GB 구매',
      done: false,
      affiliateLabel: 'Airalo →',
      affiliateUrl: 'https://www.airalo.com',
    ),
    _ChecklistItem(
      title: '해외 여행자 보험 가입',
      done: false,
      affiliateLabel: '비교 →',
      affiliateUrl: 'https://www.agoda.com',
    ),
    _ChecklistItem(title: '마토지뉴슈 서핑 레슨 예약', done: true),
  ];

  double get _progress {
    if (_checklists.isEmpty) return 0;
    final completed = _checklists.where((e) => e.done).length;
    return completed / _checklists.length;
  }

  Future<void> _shareInvite() async {
    await SharePlus.instance.share(
      ShareParams(
        text: '포르투 서핑 여행 함께 준비해요! https://withus.kr/prepare?trip=1',
      ),
    );
  }

  Future<void> _openAffiliate(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final perPerson = (_totalExpense / _memberCount).round();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            // Trip Summary Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: WithusColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: WithusColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '포르투 서핑 여행',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: WithusColors.ink,
                                letterSpacing: -0.3,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '2026.05.02 - 05.10 · 3명 참여중',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: WithusColors.inkSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: WithusColors.ink,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          minimumSize: Size.zero,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: _shareInvite,
                        icon: const Icon(LucideIcons.link2, size: 14),
                        label: const Text(
                          '친구 초대',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        '준비율 ${(_progress * 100).round()}%',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: WithusColors.inkSecondary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            height: 7,
                            color: WithusColors.surfaceMuted,
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: _progress,
                              child: Container(
                                decoration: const BoxDecoration(
                                  gradient: WithusColors.sunsetGradient,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              '여행 N빵 정산',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: WithusColors.inkSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: WithusColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: WithusColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '1인당 정산 금액',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: WithusColors.inkSecondary,
                        ),
                      ),
                      Text(
                        '${_currency.format(perPerson)}원',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: WithusColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '총 지출 ${_currency.format(_totalExpense)}원',
                        style: const TextStyle(fontSize: 12.5, color: WithusColors.inkSecondary),
                      ),
                      const Text(
                        '받을 금액 +70,000원',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: WithusColors.sunsetMid,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              '공동 체크리스트',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: WithusColors.inkSecondary,
              ),
            ),
            const SizedBox(height: 8),
            for (final item in _checklists) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: item.done ? WithusColors.surfaceMuted : WithusColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: WithusColors.border),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => item.done = !item.done),
                      child: Icon(
                        item.done ? LucideIcons.squareCheck : LucideIcons.square,
                        size: 20,
                        color: item.done ? WithusColors.sunsetMid : WithusColors.inkMuted,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: item.done ? WithusColors.inkMuted : WithusColors.ink,
                          decoration: item.done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    if (!item.done && item.affiliateLabel != null && item.affiliateUrl != null)
                      GestureDetector(
                        onTap: () => _openAffiliate(item.affiliateUrl!),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: WithusColors.roseSoft,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            item.affiliateLabel!,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: WithusColors.sunsetMid,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
