/// 사건(Event) 단위 뉴스 모델.
/// 같은 사건을 다룬 여러 기사를 클러스터링해 하나의 카드로 보여준다.
enum EventType {
  earnings('실적'),
  supplyChain('공급망'),
  regulation('규제'),
  product('신제품'),
  macro('매크로'),
  mna('M&A'),
  legal('소송');

  const EventType(this.label);
  final String label;
}

class NewsEvent {
  const NewsEvent({
    required this.id,
    required this.title,
    required this.summary,
    required this.briefing,
    required this.importance,
    required this.eventType,
    required this.relatedTickers,
    required this.industries,
    required this.sourceName,
    required this.sourceUrl,
    required this.publishedAt,
    required this.articleCount,
    this.isMacro = false,
  });

  final String id;
  final String title;

  /// 30초 요약
  final String summary;

  /// "왜 중요한가" — 사용자 포트폴리오 기준 개인화 브리핑
  final String briefing;

  /// 영향도 1~5
  final int importance;

  final EventType eventType;
  final List<String> relatedTickers;
  final List<String> industries;
  final String sourceName;
  final String sourceUrl;
  final DateTime publishedAt;

  /// 이 사건으로 통합된 기사 수 (중복 제거 가치를 보여줌)
  final int articleCount;

  /// 시장 전체에 영향을 주는 매크로 뉴스 여부 (전체 사용자 공통 노출)
  final bool isMacro;
}
