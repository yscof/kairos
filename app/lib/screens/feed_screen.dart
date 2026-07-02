import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/event_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 영향도 높은 순, 같으면 최신 순 (추천 스코어링의 목업 버전)
    final events = [...mockEvents]..sort((a, b) {
        final byImportance = b.importance.compareTo(a.importance);
        if (byImportance != 0) return byImportance;
        return b.publishedAt.compareTo(a.publishedAt);
      });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // 웹에서도 모바일 피드 폭 유지 (앱 전환 대비)
            constraints: const BoxConstraints(maxWidth: 480),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _FeedHeader(portfolio: mockPortfolio)),
                SliverList.builder(
                  itemCount: events.length,
                  itemBuilder: (context, index) => EventCard(
                    event: events[index],
                    portfolio: mockPortfolio,
                  ),
                ),
                const SliverToBoxAdapter(child: _Disclaimer()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeedHeader extends StatelessWidget {
  const _FeedHeader({required this.portfolio});

  final List<String> portfolio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final now = DateTime.now();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'KAIROS',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                  color: colors.primary,
                ),
              ),
              const Spacer(),
              Text(
                '${now.month}월 ${now.day}일 브리핑',
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '내 포트폴리오에 오늘 중요한 것만',
            style: theme.textTheme.bodySmall
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            children: [
              for (final ticker in portfolio)
                Chip(
                  label: Text(ticker),
                  labelStyle: theme.textTheme.labelSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: BorderSide(color: colors.outlineVariant),
                ),
              ActionChip(
                label: const Text('+ 종목 추가'),
                labelStyle: theme.textTheme.labelSmall
                    ?.copyWith(color: colors.primary),
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                side: BorderSide(color: colors.primary.withValues(alpha: 0.4)),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('포트폴리오 편집은 Phase 3에서 제공됩니다')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Text(
        '본 서비스는 정보 제공 목적이며 투자 자문이 아닙니다.\n'
        '모든 콘텐츠는 출처 원문을 기반으로 AI가 요약한 것으로, 투자 판단의 책임은 이용자 본인에게 있습니다.',
        textAlign: TextAlign.center,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
          height: 1.6,
        ),
      ),
    );
  }
}
