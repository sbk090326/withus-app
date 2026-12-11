import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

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
}

const _initialCompanions = <CompanionItem>[
  CompanionItem(
    id: 1,
    type: CompanionType.partial,
    timeSlot: '4.14 저녁 · 2시간',
    title: '에펠탑 야경 + 샹드마르스 피크닉 같이 하실 분',
    location: '프랑스, 파리',
    hostName: '지니',
    hostTemp: 38.6,
    hostAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
    thumbnail: 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=600&q=80',
    currentPeople: 3,
    maxPeople: 4,
  ),
  CompanionItem(
    id: 2,
    type: CompanionType.partial,
    timeSlot: '4.16 오후 · 3시간',
    title: '오르세 미술관 보고 카페 같이 가실 분 구해요',
    location: '프랑스, 파리',
    hostName: '미나',
    hostTemp: 38.1,
    hostAvatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
    thumbnail: 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?auto=format&fit=crop&w=600&q=80',
    currentPeople: 2,
    maxPeople: 4,
  ),
  CompanionItem(
    id: 3,
    type: CompanionType.full,
    timeSlot: '4.18 - 4.21',
    title: '몽생미셸 근교 차량 투어 N빵 3박 4일',
    location: '프랑스, 파리',
    hostName: '로키',
    hostTemp: 37.9,
    hostAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=200&q=80',
    thumbnail: 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?auto=format&fit=crop&w=600&q=80',
    currentPeople: 2,
    maxPeople: 4,
  ),
  CompanionItem(
    id: 4,
    type: CompanionType.partial,
    timeSlot: '5.03 밤 · 2시간',
    title: '방콕 티츄카 루프탑 바 칵테일 한 잔 같이 하실 분',
    location: '태국, 방콕',
    hostName: '카이',
    hostTemp: 38.2,
    hostAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=200&q=80',
    thumbnail: 'https://images.unsplash.com/photo-1508009603885-50cf7c579365?auto=format&fit=crop&w=600&q=80',
    currentPeople: 3,
    maxPeople: 5,
  ),
];

class CompanionScreen extends StatefulWidget {
  const CompanionScreen({super.key});

  @override
  State<CompanionScreen> createState() => _CompanionScreenState();
}

class _CompanionScreenState extends State<CompanionScreen> {
  String _filter = 'all'; // all | partial | full
  final List<CompanionItem> _items = List<CompanionItem>.from(_initialCompanions);

  List<CompanionItem> get _filteredItems {
    if (_filter == 'partial') {
      return _items.where((e) => e.type == CompanionType.partial).toList();
    }
    if (_filter == 'full') {
      return _items.where((e) => e.type == CompanionType.full).toList();
    }
    return _items;
  }

  void _openQuickPostSheet() {
    var selectedType = CompanionType.partial;
    final titleCtrl = TextEditingController();
    final locationCtrl = TextEditingController(text: '프랑스, 파리');
    final dateCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: WithusColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: WithusColors.border,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '15초 동행 모집하기',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: WithusColors.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _TypeOptionButton(
                          title: '부분 동행',
                          subtitle: '몇 시간만 가볍게',
                          selected: selectedType == CompanionType.partial,
                          onTap: () => setSheetState(() => selectedType = CompanionType.partial),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _TypeOptionButton(
                          title: '전 일정',
                          subtitle: '출발부터 귀국까지',
                          selected: selectedType == CompanionType.full,
                          onTap: () => setSheetState(() => selectedType = CompanionType.full),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleCtrl,
                    decoration: InputDecoration(
                      hintText: selectedType == CompanionType.partial
                          ? '예) 4/14 저녁 에펠탑 야경 2시간 같이 보실 분!'
                          : '예) 4월 파리 4박 5일 동행 구합니다',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: locationCtrl,
                          decoration: const InputDecoration(hintText: '도시 / 장소'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: dateCtrl,
                          decoration: InputDecoration(
                            hintText: selectedType == CompanionType.partial
                                ? '4.14 저녁 · 2시간'
                                : '4.12 - 4.16',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SunsetButton(
                    label: '바로 등록하기',
                    onPressed: () {
                      if (titleCtrl.text.trim().isEmpty) return;
                      setState(() {
                        _items.insert(
                          0,
                          CompanionItem(
                            id: DateTime.now().millisecondsSinceEpoch,
                            type: selectedType,
                            timeSlot: dateCtrl.text.trim().isEmpty
                                ? (selectedType == CompanionType.partial ? '오늘 저녁 · 2시간' : '일정 협의')
                                : dateCtrl.text.trim(),
                            title: titleCtrl.text.trim(),
                            location: locationCtrl.text.trim().isEmpty ? '파리' : locationCtrl.text.trim(),
                            hostName: '나',
                            hostTemp: 38.6,
                            hostAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
                            thumbnail: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80',
                            currentPeople: 1,
                            maxPeople: 4,
                          ),
                        );
                      });
                      Navigator.of(ctx).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) => WithusColors.sunsetGradient.createShader(bounds),
                          child: const Text(
                            'WITHUS',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          '파리 · 4월 ▾',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: WithusColors.ink,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _CircleIconButton(
                          icon: LucideIcons.map,
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('지도 탐색은 Phase 2에서 연동됩니다.')),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        _CircleIconButton(
                          icon: LucideIcons.search,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                child: Row(
                  children: [
                    _FilterChipPill(
                      label: '전체',
                      selected: _filter == 'all',
                      onTap: () => setState(() => _filter = 'all'),
                    ),
                    const SizedBox(width: 8),
                    _FilterChipPill(
                      label: '부분 동행',
                      selected: _filter == 'partial',
                      onTap: () => setState(() => _filter = 'partial'),
                    ),
                    const SizedBox(width: 8),
                    _FilterChipPill(
                      label: '전 일정',
                      selected: _filter == 'full',
                      onTap: () => setState(() => _filter = 'full'),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 96),
              sliver: SliverList.separated(
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) => _CompanionHorizontalCard(item: items[index]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SunsetButton(
        label: '동행 글쓰기',
        icon: LucideIcons.plus,
        onPressed: _openQuickPostSheet,
      ),
    );
  }
}

class _CompanionHorizontalCard extends StatelessWidget {
  const _CompanionHorizontalCard({required this.item});

  final CompanionItem item;

  @override
  Widget build(BuildContext context) {
    final isPartial = item.type == CompanionType.partial;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: WithusColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: WithusColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: item.thumbnail,
              width: 84,
              height: 92,
              fit: BoxFit.cover,
              placeholder: (_, _) => Container(color: WithusColors.surfaceMuted),
              errorWidget: (_, _, _) => Container(
                color: WithusColors.surfaceMuted,
                child: const Icon(LucideIcons.image, size: 20, color: WithusColors.inkMuted),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isPartial ? WithusColors.roseSoft : WithusColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        isPartial ? '부분 동행' : '전 일정',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: isPartial ? WithusColors.sunsetMid : WithusColors.inkSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item.timeSlot,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: WithusColors.inkSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: WithusColors.ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: item.hostAvatar,
                            width: 22,
                            height: 22,
                            fit: BoxFit.cover,
                            placeholder: (_, _) => Container(color: WithusColors.surfaceMuted),
                            errorWidget: (_, _, _) => const CircleAvatar(radius: 11),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${item.hostName} · ${item.hostTemp}°C',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: WithusColors.inkSecondary,
                          ),
                        ),
                      ],
                    ),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: WithusColors.ink,
                        ),
                        children: [
                          TextSpan(
                            text: '${item.currentPeople}',
                            style: const TextStyle(color: WithusColors.sunsetMid),
                          ),
                          TextSpan(text: '/${item.maxPeople}명'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? WithusColors.ink : WithusColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? WithusColors.ink : WithusColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : WithusColors.inkSecondary,
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: WithusColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: WithusColors.border),
        ),
        child: Icon(icon, size: 17, color: WithusColors.ink),
      ),
    );
  }
}

class _TypeOptionButton extends StatelessWidget {
  const _TypeOptionButton({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? WithusColors.roseSoft : WithusColors.surfaceMuted,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? WithusColors.sunsetMid : WithusColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: WithusColors.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: WithusColors.inkSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
