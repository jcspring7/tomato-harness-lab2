# 구조 개요

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다. (기록: [graph.txt](graph.txt))

## 구성도

모듈은 `src/main/java/tomato/` 아래 패키지이며 `server` 는 조립 모듈이라 제외했다.

```mermaid
flowchart LR
  comments --> tasks
  notify --> tasks
  tasks --> notify
  files
  linkStyle 1,2 stroke:red
```

텍스트 표기(graph.sh 출력 그대로):

```
comments → tasks
files → (없음)
notify → tasks
tasks → notify
```

## 모듈 목록

| 모듈 | 맡는 일 | 명세서 |
|---|---|---|
| comments | 할 일 댓글 추가 · 조회 (컨트롤러 없음) | [comments](modules/comments.md) |
| files | 첨부파일 업로드 · 목록 | [files](modules/files.md) |
| notify | 마감 · 기한 지남 · 상태 변경 알림 메일 | [notify](modules/notify.md) |
| tasks | 할 일 저장 · 상태 변경 · 마감일 판정 | [tasks](modules/tasks.md) |

## 순환 의존

순환 1: notify → tasks → notify

- notify → tasks: `NotifyController.java:12-14`, `NotifyService.java:6-8`
- tasks → notify: `TaskService.java:5` (상태 변경 시 `NotifyService.notifyStatusChange` 호출)
