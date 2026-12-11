import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:withus_app/core/theme/withus_theme.dart';
import 'package:withus_app/features/trip/trip_repository.dart';

class TripScreen extends ConsumerStatefulWidget {
  const TripScreen({super.key});

  @override
  ConsumerState<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends ConsumerState<TripScreen> {
  final _currency = NumberFormat('#,###', 'ko_KR');
  bool _isPersisted = false;
  int _totalExpense = 420000;

  TripDto _trip = TripDto(
    id: 1,
    title: '포르투 서핑 여행',
    location: '포르투갈, 포르투',
    dateRange: '2026.05.02 - 05.10',
    companionsCount: 3,
    checklists: [
      TripChecklistDto(id: 1, title: '페스타나 호텔 예약 (Agoda)', completed: true),
      TripChecklistDto(
        id: 2,
        title: '포르투갈 eSIM 10GB 구매',
        completed: false,
        affiliateLabel: 'Airalo →',
        affiliateUrl: 'https://www.airalo.com',
      ),
      TripChecklistDto(
        id: 3,
        title: '해외 여행자 보험 가입',
        completed: false,
        affiliateLabel: '비교 →',
        affiliateUrl: 'https://www.agoda.com',
      ),
      TripChecklistDto(id: 4, title: '마토지뉴슈 서핑 레슨 예약', completed: true),
    ],
  );

  @override
  void initState() {
    super.initState();
    _loadTrips();
  }

  Future<void> _loadTrips() async {
    try {
      final list = await ref.read(tripRepositoryProvider).list();
      if (!mounted || list.isEmpty) return;
      setState(() {
        _trip = list.first;
        _isPersisted = true;
      });
    } catch (_) {
      // Backend/DB offline fallback
    }
  }

  double get _progress {
    if (_trip.checklists.isEmpty) return 0;
    final completed = _trip.checklists.where((e) => e.completed).length;
    return completed / _trip.checklists.length;
  }

  Future<void> _toggleItem(TripChecklistDto item) async {
    final nextVal = !item.completed;
    setState(() => item.completed = nextVal);
    if (_isPersisted) {
      try {
        await ref.read(tripRepositoryProvider).toggleChecklist(
              tripId: _trip.id,
              itemId: item.id,
              completed: nextVal,
            );
      } catch (_) {
        // Keep optimistic local state
      }
    }
  }

  Future<void> _addExpenseDialog() async {
    final ctrl = TextEditingController();
    final amount = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('지출 추가 (N빵)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: '금액 입력 (원, 예: 60000)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('취소')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: WithusColors.ink),
            onPressed: () => Navigator.of(ctx).pop(int.tryParse(ctrl.text.trim())),
            child: const Text('추가'),
          ),
        ],
      ),
    );
    if (amount != null && amount > 0 && mounted) {
      setState(() => _totalExpense += amount);
    }
  }

  Future<void> _shareInvite() async {
    await SharePlus.instance.share(
      ShareParams(
        text: '${_trip.title} 함께 준비해요! https://withus.kr/prepare?trip=${_trip.id}',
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
    final members = _trip.companionsCount > 0 ? _trip.companionsCount : 1;
    final perPerson = (_totalExpense / members).round();
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: WithusColors.sunsetMid,
          onRefresh: _loadTrips,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _trip.title,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: WithusColors.ink,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_trip.dateRange} · $members명 참여중',
                                style: const TextStyle(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '여행 N빵 정산',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: WithusColors.inkSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: _addExpenseDialog,
                    child: const Text(
                      '+ 지출 추가',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: WithusColors.sunsetMid,
                      ),
                    ),
                  ),
                ],
              ),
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
                        Text(
                          '참여 인원 $members명',
                          style: const TextStyle(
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
              for (final item in _trip.checklists) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: item.completed ? WithusColors.surfaceMuted : WithusColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: WithusColors.border),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => _toggleItem(item),
                        child: Icon(
                          item.completed ? LucideIcons.squareCheck : LucideIcons.square,
                          size: 20,
                          color: item.completed ? WithusColors.sunsetMid : WithusColors.inkMuted,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: item.completed ? WithusColors.inkMuted : WithusColors.ink,
                            decoration: item.completed ? TextDecoration.lineThrough : null,
                          ),
                        ),
                      ),
                      if (!item.completed &&
                          item.affiliateLabel != null &&
                          item.affiliateUrl != null)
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
      ),
    );
  }
}
