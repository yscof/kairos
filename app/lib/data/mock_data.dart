import '../models/news_event.dart';

/// Phase 1: 포트폴리오는 하드코딩 (PLAN_v2 §8)
const mockPortfolio = ['NVDA', 'TSLA', 'QQQ'];

final mockEvents = <NewsEvent>[
  NewsEvent(
    id: 'evt-001',
    title: 'FOMC, 기준금리 동결… 파월 "연내 인하 여지 열려 있다"',
    summary:
        '연준이 기준금리를 4.25~4.50%로 동결했다. 파월 의장은 기자회견에서 인플레이션 둔화 추세가 확인되면 '
        '연내 인하가 가능하다고 언급했다. 점도표상 연내 2회 인하 전망이 유지됐다.',
    briefing:
        '금리 인하 기대는 QQQ 등 성장주 중심 지수에 우호적. 포트폴리오 전체(성장주 비중 100%)에 긍정적 환경.',
    importance: 5,
    eventType: EventType.macro,
    relatedTickers: [],
    industries: ['시장 전체'],
    sourceName: 'Federal Reserve',
    sourceUrl: 'https://www.federalreserve.gov',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
    articleCount: 47,
    isMacro: true,
  ),
  NewsEvent(
    id: 'evt-002',
    title: 'TSMC, CoWoS 패키징 생산능력 2배 증설 발표',
    summary:
        'TSMC가 AI 칩 병목의 핵심인 CoWoS 첨단 패키징 생산능력을 내년 말까지 2배로 늘린다고 발표했다. '
        '주요 고객사인 NVIDIA의 차세대 GPU 공급 확대에 직접적인 영향을 줄 전망이다.',
    briefing:
        'NVDA 보유 중 — CoWoS 증설은 NVDA의 최대 공급 병목 완화 신호. AI 칩 출하량 증가로 이어질 수 있는 직접 호재.',
    importance: 5,
    eventType: EventType.supplyChain,
    relatedTickers: ['NVDA', 'TSM'],
    industries: ['반도체', 'AI'],
    sourceName: 'TSMC IR',
    sourceUrl: 'https://investor.tsmc.com',
    publishedAt: DateTime.now().subtract(const Duration(hours: 4)),
    articleCount: 23,
  ),
  NewsEvent(
    id: 'evt-003',
    title: '테슬라, 2분기 인도량 44.4만 대… 시장 예상 상회',
    summary:
        '테슬라가 2분기 차량 인도량 44만 4천 대를 기록해 컨센서스(43만 대)를 상회했다. '
        '모델 Y 리프레시 효과와 중국 시장 회복이 주요 요인으로 분석된다.',
    briefing:
        'TSLA 보유 중 — 인도량 서프라이즈는 2분기 실적 발표(7월 말) 기대감으로 연결. 단기 주가 모멘텀 요인.',
    importance: 4,
    eventType: EventType.earnings,
    relatedTickers: ['TSLA'],
    industries: ['전기차'],
    sourceName: 'Tesla IR',
    sourceUrl: 'https://ir.tesla.com',
    publishedAt: DateTime.now().subtract(const Duration(hours: 7)),
    articleCount: 31,
  ),
  NewsEvent(
    id: 'evt-004',
    title: '미 상무부, 대중국 AI 칩 수출 규제 추가 강화 검토',
    summary:
        '미 상무부가 중국향 AI 가속기 수출 규제를 추가로 강화하는 방안을 검토 중이라고 로이터가 보도했다. '
        '저사양 우회 칩까지 규제 대상에 포함될 가능성이 거론된다.',
    briefing:
        'NVDA 보유 중 — 중국 매출 비중 축소 리스크. 과거 규제 발표 때 단기 변동성이 컸던 이슈로 주시 필요.',
    importance: 4,
    eventType: EventType.regulation,
    relatedTickers: ['NVDA', 'AMD'],
    industries: ['반도체', 'AI'],
    sourceName: 'Reuters',
    sourceUrl: 'https://www.reuters.com',
    publishedAt: DateTime.now().subtract(const Duration(hours: 9)),
    articleCount: 18,
  ),
  NewsEvent(
    id: 'evt-005',
    title: '6월 CPI 전년 대비 2.6% 상승… 예상치 부합',
    summary:
        '6월 소비자물가지수가 전년 동월 대비 2.6% 상승해 시장 예상치에 부합했다. '
        '근원 CPI는 2.9%로 소폭 둔화하며 인플레이션 안정 흐름을 이어갔다.',
    briefing: '인플레 둔화 지속은 금리 인하 시나리오를 지지. QQQ 및 성장주 전반에 중립~긍정적.',
    importance: 4,
    eventType: EventType.macro,
    relatedTickers: [],
    industries: ['시장 전체'],
    sourceName: 'BLS',
    sourceUrl: 'https://www.bls.gov',
    publishedAt: DateTime.now().subtract(const Duration(hours: 12)),
    articleCount: 39,
    isMacro: true,
  ),
  NewsEvent(
    id: 'evt-006',
    title: 'NVIDIA, 차세대 로보틱스 플랫폼 "Jetson Thor" 출시 일정 공개',
    summary:
        'NVIDIA가 휴머노이드 로봇용 컴퓨팅 플랫폼 Jetson Thor의 출시 일정을 공개했다. '
        '로보틱스를 AI 다음 성장 동력으로 키우겠다는 전략의 일환이다.',
    briefing: 'NVDA 보유 중 — 데이터센터 외 신규 성장 스토리. 단기 실적 영향은 제한적이나 장기 밸류에이션 요인.',
    importance: 3,
    eventType: EventType.product,
    relatedTickers: ['NVDA'],
    industries: ['AI', '로보틱스'],
    sourceName: 'NVIDIA Newsroom',
    sourceUrl: 'https://nvidianews.nvidia.com',
    publishedAt: DateTime.now().subtract(const Duration(hours: 18)),
    articleCount: 12,
  ),
  NewsEvent(
    id: 'evt-007',
    title: '유럽, 자율주행 규제 완화안 초안 공개… FSD 승인 절차 간소화',
    summary:
        'EU 집행위가 자율주행 소프트웨어 승인 절차를 간소화하는 규제 완화안 초안을 공개했다. '
        '테슬라 FSD의 유럽 출시 시점이 앞당겨질 수 있다는 관측이 나온다.',
    briefing: 'TSLA 보유 중 — FSD 유럽 확장은 소프트웨어 매출 성장 시나리오의 핵심 트리거 중 하나.',
    importance: 3,
    eventType: EventType.regulation,
    relatedTickers: ['TSLA'],
    industries: ['전기차', '자율주행'],
    sourceName: 'European Commission',
    sourceUrl: 'https://ec.europa.eu',
    publishedAt: DateTime.now().subtract(const Duration(hours: 22)),
    articleCount: 9,
  ),
  NewsEvent(
    id: 'evt-008',
    title: '마이크로소프트, 데이터센터 투자 계획 상향… AI 수요 지속 신호',
    summary:
        '마이크로소프트가 다음 회계연도 데이터센터 설비투자 계획을 상향했다. '
        '하이퍼스케일러의 AI 인프라 투자가 꺾이지 않았다는 신호로 해석된다.',
    briefing:
        'NVDA·QQQ 보유 중 — 하이퍼스케일러 CapEx 상향은 NVDA GPU 수요의 선행 지표. AI 투자 사이클 지속 신호.',
    importance: 3,
    eventType: EventType.earnings,
    relatedTickers: ['MSFT', 'NVDA'],
    industries: ['AI', '클라우드'],
    sourceName: 'Microsoft IR',
    sourceUrl: 'https://www.microsoft.com/investor',
    publishedAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    articleCount: 15,
  ),
];
