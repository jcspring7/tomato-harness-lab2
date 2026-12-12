# tasks 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

할 일 저장 · 상태 변경(`TaskService`) · 마감일 판정(`Due`) · 목록 응답(`TaskView`) · `TasksController` 를 맡는다. 상태는 `todo` · `doing` · `done` 3개뿐이다. — `tasks/TaskService.java` · `tasks/Due.java`

## 의존

tasks → notify — 순환

근거: `src/main/java/tomato/tasks/TaskService.java:5`

## 의존받음

comments → tasks

근거: `src/main/java/tomato/comments/CommentService.java:5`

notify → tasks — 순환

근거: `src/main/java/tomato/notify/NotifyController.java:12`, `src/main/java/tomato/notify/NotifyController.java:13`, `src/main/java/tomato/notify/NotifyController.java:14`, `src/main/java/tomato/notify/NotifyService.java:6`, `src/main/java/tomato/notify/NotifyService.java:7`, `src/main/java/tomato/notify/NotifyService.java:8`

## 규칙

- 순환 1(notify → tasks → notify)에 들어 있다.
- 날짜 문자열 변환은 `Due` 한 곳에서만 하고, 다른 패키지는 `Due.toDateString` 을 쓴다 (`docs/conventions/structure.md` 규칙 1).
- `Due` 판정을 바꾸면 화면 표시와 알림 메일이 함께 바뀐다.
