# 문서 ↔ 코드 불일치

> 2026-12-10 기준. 아래 문서를 `docs/architecture/`(구조 문서)와 `src/main/java/tomato/` 실제 코드에 대조한 결과다.
> **기준 열은 비워 뒀다** — 문서가 맞는지 코드가 맞는지는 사람이 정한다. 조치 열은 기준이 정해진 뒤 할 일의 후보일 뿐이다.

대조한 문서

- `docs/design/아키텍처설계서.md` (DE-01) · `docs/design/기능정의서.md` (DE-02)
- `README.md` 「설계」 절의 「의존 방향」
- `docs/conventions/structure.md` (팀 규칙 2개)

유형: 문서에만 있음 · 코드에만 있음 · 내용이 다름 · 규칙 위반

## 1. 불일치

| 번호 | 유형 | 문서 근거 | 코드 근거 | 기준 | 조치 |
|---|---|---|---|---|---|
| M-01 | 문서에만 있음 | `README.md:57` — 「comments → notify (댓글 알림)」 | `comments/CommentService.java:3-5` — import 는 `tasks.TaskService` 하나뿐이고 `notify` 를 부르는 곳이 없다. 구조 문서도 `comments → tasks` 만 센다(`docs/architecture/graph.txt`) | | 기준이 코드면 README 의 줄을 지운다. 기준이 문서면 댓글 알림을 구현한다(설계서에는 댓글 알림이 없고 `comments` 의존도 `tasks` · 데이터베이스 접근뿐 — 아키텍처설계서 §3) |
| M-02 | 내용이 다름 | `README.md:60` — 「notify 는 tasks 를 import 하지 않는다」. 반대로 아키텍처설계서 §3 은 `notify` 의 의존에 `tasks` 를 적었다(README 와 설계서가 서로 다름) | `notify/NotifyService.java:6-8` · `notify/NotifyController.java:12-14` 가 `Due` · `Task` · `TaskService` 를 import 한다. `tasks/TaskService.java:5` 가 `notify` 를 import 해 순환 1(notify → tasks → notify)이 생긴다(`docs/architecture/overview.md`) | | 기준 확정 후 README · 설계서 중 한쪽을 맞춘다. README 가 맞다면 `notify` 가 `tasks` 를 import 하지 않도록 구조를 바꿔야 한다(코드 변경 범위가 크다) |
| M-03 | 내용이 다름 | `README.md:60` — 「알림에 필요한 할 일 정보는 tasks 가 넘겨준다」 | 상태 변경 메일만 그렇다 — `tasks/TaskService.java:40` 이 `Task` 를 넘긴다. 마감 알림 · 기한 지남은 `notify` 가 직접 가져온다 — `notify/NotifyService.java:60`, `notify/NotifyController.java:25` 의 `TaskService.listTasks()` | | M-02 와 함께 정한다 |
| M-04 | 내용이 다름 | `README.md:5` — 「마감 하루 전에 팀 메일로 알림」. 기능정의서 FN-012 — 코드(마감 당일)와 주석(하루 전)이 달라 미결(Q-11) | `notify/NotifyService.java:12` 주석은 「하루 전」, 상수 `REMIND_BEFORE_DAYS = 1`(`:13`) 이지만 판정 `left < 1 && left >= 0`(`:28`)은 남은 날 0 — 마감 당일만 대상이다 | | Q-11 이 풀리면 코드(`:28`) 또는 README · 주석을 맞춘다. 문서에 이미 미결로 올라 있다 |
| M-05 | 코드에만 있음 | 아키텍처설계서 §3 모듈 표에 `files` 행이 없다(§1 현행 구조에만 한 줄). 기능정의서에 첨부 기능이 없다. 요구사항 추적표 T-05 · 미결 Q-22 로 알려진 상태 | `files/FilesController.java:20` (POST `/api/tasks/{id}/files`) · `:32` (GET) · `files/UploadService.java:29,38` | | 기준 확정 후 설계서 §3 에 모듈 행과 기능 ID 를 더하거나, 코드를 범위 밖으로 둔다는 결정을 문서에 남긴다 |
| M-06 | 코드에만 있음 | 기능정의서 FN-012 ~ FN-014 에 알림 미리 보기가 없다(T-05 · Q-22) | `notify/NotifyController.java:21-30` — `GET /api/notify/preview?date=` | | M-05 와 같은 방식으로 정한다 |
| M-07 | 코드에만 있음 | 아키텍처설계서 §3 `server` 행은 「서버 시작 · 요청 로그 · 500 처리」(+ 시드는 미결 Q-10)만 적었다 | `server/EnvLoader.java:18`(.env 읽기) · `server/ServerLog.java:29`(파일 로그) · `server/Dates.java:11`(날짜 문자열) 은 역할 설명에 없다. `server/Seed.java:13` 도 미결 상태 | | `server` 행에 역할을 더할지 정한다(`Dates` 는 M-08 과 함께) |
| M-08 | 규칙 위반 | `docs/conventions/structure.md` 규칙 1 — 날짜 문자열 변환은 `tomato.tasks.Due` 한 곳에서만, 다른 패키지(`server` 포함)는 `Due.toDateString` 사용. `docs/architecture/modules/tasks.md` 「규칙」도 이를 지킨다고 적었다 | `server/Dates.java:13` 이 `String.format("%04d-%02d-%02d", …)` 로 `YYYY-MM-DD` 를 직접 만든다(`Due.java:17` 과 같은 식). 호출처 `server/Seed.java:14,16,17,18,19` | | structure.md 는 위반 시 「이 문서를 기준으로 코드를 고친다」고 정했다. 기준 확정 후 `Dates.addDaysString` 이 `Due.toDateString` 을 쓰게 하거나 `Dates` 를 없앤다. 구조 문서 `tasks.md` 의 규칙 문장도 코드와 맞는지 다시 확인한다 |
| M-09 | 규칙 위반(판단 필요) | `docs/conventions/structure.md` 규칙 1 (같은 문장) | `server/ServerLog.java:20` — `DateTimeFormatter.ofPattern("uuuu-MM-dd'T'HH:mm:ss.SSS'Z'")`. 마감일이 아니라 UTC 로그 시각이지만 `YYYY-MM-DD` 형식을 `server` 에서 직접 만든다 | | 규칙 1 이 로그 시각까지 가리키는지 정한다. 가리키면 예외 조항을 structure.md 에 더하거나 코드를 바꾼다 |

대조했으나 불일치가 없는 것

- structure.md 규칙 2(와일드카드 · 전체 이름 직접 호출 금지): `src/main` 에서 `import …*;` 와 import 줄 밖의 `tomato.<패키지>.<클래스>` 사용이 없다. (`src/test` 는 훑지 않았다)
- README 의 `tasks → notify`(`tasks/TaskService.java:5`) · `comments → tasks`(`comments/CommentService.java:5`)는 코드와 같다.
- 아키텍처설계서 §3 의 `server → tasks · notify`(`server/Seed.java:4-5`, `server/TomatoApplication.java:7`) · `tasks → notify` · `notify → tasks` · `comments → tasks` 는 코드와 같다.
- 기능정의서 FN-001(`TaskService.java:20-21`) · FN-002(`TasksController.java:21-25`) · FN-003(`TaskService.java:29-43`) · FN-004(`Due.java:45-47`, `TaskView.java:18`, `NotifyService.java:49`) · FN-012 ~ FN-014(`NotifyService.java:58-76`)의 처리 규칙은 코드와 같다. 마감일 형식 검사 없음(Q-14)도 문서의 설명 그대로다.
- README 「설계」 절의 「모듈은 3개다」 표에는 `files` · `server` 가 없다. 이 절은 의존 방향 밖이라 표에 넣지 않았다 — M-05 와 함께 보면 된다.

## 2. 미구현 — (신규) 표시가 붙은 2차 계획

설계 문서에 (신규)로 적힌 것 중 코드가 없거나 일부만 있는 항목이다. 위 표(M-)에는 넣지 않았다.

| 번호 | 항목 | 문서 근거 | 설계가 정한 모듈 | 현재 코드 | 관련 요구사항 | 미결 |
|---|---|---|---|---|---|---|
| U-01 | 담당자 지정 | 기능정의서 FN-005 | `tasks` · `web` | 담당자 필드가 없다 — `tasks/Task.java:8-20`. 등록 입력에도 없다 — `tasks/TasksController.java:27-33` | REQ-F-001, REQ-F-003 | Q-02 · Q-03 |
| U-02 | 담당자별 목록 거르기 | 기능정의서 FN-006 | `tasks` · `web` | 목록이 조건 없이 전체를 준다 — `tasks/TasksController.java:21-25` | REQ-F-002, REQ-N-004 | |
| U-03 | 사원 목록 조회 · 모듈 | 기능정의서 FN-007, 아키텍처설계서 §3 「사원 목록(신규)」 | 사원 목록(신규) — 패키지는 미결 | 코드 없음 | REQ-F-003 | Q-04 · Q-19 |
| U-04 | 사원 목록 등록(약 40명) | 기능정의서 FN-008 | 사원 목록(신규) | 코드 없음 | REQ-F-004 | Q-04 |
| U-05 | 댓글 작성 API · 사용자 이름 헤더 | 기능정의서 FN-009 | `comments` · `server` · `web` | `CommentService.addComment`(`comments/CommentService.java:15-22`) 메서드만 있다. 컨트롤러 · 헤더 처리가 없고 `author` 를 인자로 받는다 | REQ-F-005, REQ-N-005 | Q-01 · Q-05 · Q-13 · Q-15 |
| U-06 | 댓글 조회 API | 기능정의서 FN-010 | `comments` · `web` | `CommentService.listComments`(`comments/CommentService.java:24-26`) 메서드만 있다 | REQ-F-006 | Q-06 |
| U-07 | 댓글 삭제(삭제 표시) | 기능정의서 FN-011, 아키텍처설계서 §4 | `comments` · `web` | 삭제 메서드가 없고 `Comment` 에 삭제 표시 필드가 없다 — `comments/Comment.java:7` | REQ-F-007, REQ-F-008, REQ-N-005 | Q-21 |
| U-08 | 데이터베이스 접근(SQLite) | 아키텍처설계서 §3 · §4, 아키텍처구조도 | 데이터베이스 접근(신규) | `build.gradle` 에 JDBC · SQLite 의존성이 없다. 저장은 static 목록이다 — `tasks/TaskService.java:12`, `comments/CommentService.java:9` | REQ-N-001, REQ-N-002 | Q-18 · Q-19 |
| U-09 | PostgreSQL 이전 대비 | 아키텍처설계서 §3 · §4 | 데이터베이스 접근(신규) | 코드 없음 | REQ-N-003 | Q-09 |
| U-10 | 화면의 담당자 선택 · 담당자별 거르기 · 댓글 보기 · 쓰기 · 지우기 | 아키텍처설계서 §3 `web` 행 | `web` | `web/src/App.tsx` 는 목록 · 등록 · 상태 변경(`:23`, `:34`, `:49`)뿐이다 | REQ-F-001 ~ REQ-F-003, REQ-F-005 ~ REQ-F-007 | |
