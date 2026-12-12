# notify 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

마감 알림 · 기한 지남 · 상태 변경 메일을 만들고 outbox 에 쌓는다(실제 발송 없음). `POST /api/notify/run` · `GET /api/notify/preview` 를 제공한다. — `notify/NotifyService.java` · `notify/Mailer.java` · `notify/NotifyController.java`

## 의존

notify → tasks — 순환

근거: `src/main/java/tomato/notify/NotifyController.java:12`, `src/main/java/tomato/notify/NotifyController.java:13`, `src/main/java/tomato/notify/NotifyController.java:14`, `src/main/java/tomato/notify/NotifyService.java:6`, `src/main/java/tomato/notify/NotifyService.java:7`, `src/main/java/tomato/notify/NotifyService.java:8`

## 의존받음

tasks → notify — 순환

근거: `src/main/java/tomato/tasks/TaskService.java:5`

## 규칙

- 순환 1(notify → tasks → notify)에 들어 있다. 두 모듈 중 한쪽을 고칠 때 반대쪽 호출을 함께 확인한다.
- 날짜 문자열 변환은 `tasks/Due` 한 곳에서만 한다 (`docs/conventions/structure.md` 규칙 1).
