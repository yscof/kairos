import 'package:flutter/material.dart';

import '../models/news_event.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, required this.portfolio});

  final NewsEvent event;
  final List<String> portfolio;

  String get _timeAgo {
    final diff = DateTime.now().difference(event.publishedAt);
    if (diff.inHours < 1) return '${diff.inMinutes}분 전';
    if (diff.inHours < 24) return '${diff.inHours}시간 전';
    return '${diff.inDays}일 전';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MetaRow(event: event, timeAgo: _timeAgo),
            const SizedBox(height: 10),
            Text(
              event.title,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700, height: 1.35),
            ),
            const SizedBox(height: 8),
            Text(
              event.summary,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            _BriefingBox(briefing: event.briefing),
            const SizedBox(height: 12),
            Row(
              children: [
                _ImportanceStars(importance: event.importance),
                const Spacer(),
                Text(
                  event.sourceName,
                  style: theme.textTheme.labelSmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
                Icon(Icons.open_in_new,
                    size: 12, color: colors.onSurfaceVariant),
              ],
            ),
            if (event.relatedTickers.isNotEmpty ||
                event.industries.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final ticker in event.relatedTickers)
                    _TickerChip(
                      label: ticker,
                      held: portfolio.contains(ticker),
                    ),
                  for (final industry in event.industries)
                    _IndustryChip(label: industry),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.event, required this.timeAgo});

  final NewsEvent event;
  final String timeAgo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: event.isMacro
                ? colors.tertiaryContainer
                : colors.secondaryContainer,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            event.isMacro ? '글로벌 · ${event.eventType.label}' : event.eventType.label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: event.isMacro
                  ? colors.onTertiaryContainer
                  : colors.onSecondaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '기사 ${event.articleCount}건 통합',
          style: theme.textTheme.labelSmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        const Spacer(),
        Text(
          timeAgo,
          style: theme.textTheme.labelSmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _BriefingBox extends StatelessWidget {
  const _BriefingBox({required this.briefing});

  final String briefing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.primary.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, size: 14, color: colors.primary),
              const SizedBox(width: 4),
              Text(
                '왜 중요한가',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            briefing,
            style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _ImportanceStars extends StatelessWidget {
  const _ImportanceStars({required this.importance});

  final int importance;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Text(
          '영향도 ',
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        for (var i = 0; i < 5; i++)
          Icon(
            i < importance ? Icons.star_rounded : Icons.star_outline_rounded,
            size: 15,
            color: i < importance ? const Color(0xFFFFC24B) : colors.outline,
          ),
      ],
    );
  }
}

class _TickerChip extends StatelessWidget {
  const _TickerChip({required this.label, required this.held});

  final String label;

  /// 사용자 포트폴리오 보유 종목이면 강조 표시
  final bool held;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: held ? colors.primaryContainer : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: held ? colors.primary : colors.outlineVariant,
        ),
      ),
      child: Text(
        held ? '$label · 보유' : label,
        style: theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: held ? colors.onPrimaryContainer : colors.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _IndustryChip extends StatelessWidget {
  const _IndustryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '#$label',
        style: theme.textTheme.labelSmall
            ?.copyWith(color: colors.onSurfaceVariant),
      ),
    );
  }
}
