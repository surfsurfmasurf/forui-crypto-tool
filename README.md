# Crypto Tool — forui Edition

[forui](https://github.com/duobaseio/forui) Flutter UI 라이브러리로 만든 암호화 도구 데스크톱 앱입니다.

## 스크린샷 구성

```
┌──────────┬──────────────────────────────────────────────────┐
│          │                                                  │
│  Shield  │  Dashboard                                       │
│  Crypto  │  ┌────────┬────────┬────────┬────────┐           │
│  Tool    │  │ # Hash │ Cipher │ Key    │ Secure │           │
│          │  │ 5      │ 2      │ 4      │ High   │           │
│ ─────── │  └────────┴────────┴────────┴────────┘           │
│          │                                                  │
│ Overview │  Tools                                           │
│ Hash     │  ┌──────────┬──────────┬──────────┐              │
│ Encrypt  │  │ Hash     │ Encrypt  │ Key Gen  │              │
│ Key Gen  │  │ 5 algos  │ AES-like │ CSPRNG   │              │
│ Base64   │  ├──────────┼──────────┤          │              │
│ Password │  │ Base64   │ Password │          │              │
│          │  │ Encode   │ Secure   │          │              │
│ ─────── │  └──────────┴──────────┘          │              │
│ Dark [*] │                                                  │
└──────────┴──────────────────────────────────────────────────┘
```

## 사용된 forui 위젯 (20+)

| 위젯 | 사용처 |
|---|---|
| `FTheme` / `FThemes.zinc` | 앱 전체 테마 (다크/라이트 전환) |
| `FScaffold` | 앱 레이아웃 셸 |
| `FHeader` | 각 페이지 제목 |
| `FCard` / `FCard.raw` | 모든 콘텐츠 카드, 통계 카드, 도구 카드 |
| `FButton` | Primary, Secondary, Outline, Ghost, Destructive 버튼 |
| `FButton.icon` | 복사, 설정 아이콘 버튼 |
| `FTextField` | 해시 입력, 암호화 입력, 키 입력 |
| `FTabs` | 해시 알고리즘 선택 (MD5~SHA-512) |
| `FSwitch` | 다크모드 토글, HMAC 토글, URL-safe 토글 |
| `FCheckbox` | 패스워드 문자 유형 선택 |
| `FBadge` | 알고리즘 태그, 비트 수, 포맷 표시 |
| `FAlert` | 에러 표시, 성공 결과, 정보 안내 |
| `FDivider` | 섹션 구분선 |
| `FSlider` | 패스워드 길이 조절 (4~64) |
| `FTooltip` | URL-safe Base64 설명 |
| `FTappable` | 사이드바 메뉴 아이템, 도구 카드 클릭 |
| `FToaster` | 토스트 알림 지원 |
| `FTooltipGroup` | 툴팁 그룹 관리 |
| `FProgress` | 패스워드 강도 시각화 |

## 페이지 구조

```
lib/
├── main.dart              ← FTheme 설정, 다크/라이트 전환
├── app.dart               ← FSidebar + 콘텐츠 라우팅
├── crypto/
│   └── crypto_engine.dart ← 순수 암호 로직 (UI 무관)
└── pages/
    ├── overview_page.dart  ← 대시보드 (FCard 그리드, 통계)
    ├── hash_page.dart      ← 해시 (FTabs, FTextField, FBadge)
    ├── encrypt_page.dart   ← 암복호화 (FAlert, 좌우 레이아웃)
    ├── keygen_page.dart    ← 키 생성 (FButton 그룹, 히스토리)
    ├── base64_page.dart    ← Base64 (FTooltip, FSwitch)
    └── password_page.dart  ← 패스워드 (FSlider, FCheckbox, 강도 미터)
```

## 실행

```bash
flutter pub get
flutter run -d windows    # 또는 -d macos, -d linux, -d chrome
```

**요구사항**: Flutter 3.41.0+, Dart 3.11.0+

## 아키텍처

OpenSSL Rust 앱과 동일한 패턴:
- `crypto/` = 순수 로직 (UI 모름)
- `pages/` = forui 위젯으로 화면 구성
- `app.dart` = 라우터 (사이드바 선택 → 페이지 전환)

## 라이선스

MIT
