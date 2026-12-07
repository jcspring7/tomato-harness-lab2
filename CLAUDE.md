# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

팀 할 일 게시판: Java 21 · Spring Boot(Gradle) API + React/Vite 화면(`web/`). 문서 · 주석 · 메일 문구는 한국어다.

## 명령

```bash
npm install                                          # 화면 패키지 (최초 1회)
npm run dev                                          # API :3000 + 화면 :5173 (/api 는 3000 으로 프록시)
./gradlew bootRun                                    # API 만 (Windows: gradlew.bat)
./gradlew test                                       # 전체 테스트
./gradlew test --tests tomato.NotifyTest             # 클래스 하나
./gradlew test --tests tomato.NotifyTest.someMethod  # 메서드 하나
npm run build:web                                    # 화면 빌드 → web/dist
```

린트 설정은 없다. API 명세는 `openapi.yaml`, 변경 이력은 `CHANGELOG.md`.

## 매번 지킬 규칙

- 마감일은 `YYYY-MM-DD` 문자열로 저장한다. 날짜 계산은 `tasks/Due` 를 거친다(화면과 알림이 같은 판정을 쓴다).
- 할 일 상태는 `todo` · `doing` · `done` 3개뿐이다(「보류」는 0.2 에서 제거).
- 서비스는 정적 클래스 + 메모리 저장소다. 테스트는 리셋 메서드로 상태를 비운다.
- `.env` 값(메일 계정)을 출력 · 복사하지 않는다.

## 상세 문서

- @docs/architecture.md — 모듈 구성 · 의존 방향(README 와 다른 순환 의존 포함) · 기동 흐름 · 업로드
- @docs/notifications.md — 마감 알림 · 기한 지남 · 상태 변경 메일 규칙
- @docs/config.md — `.env` · 환경 변수 우선순위와 키
