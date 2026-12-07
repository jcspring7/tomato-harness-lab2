# 아키텍처

패키지 `tomato.*` 아래 모듈: `tasks`(할 일 저장 · 상태 · 마감 판정 `Due`), `notify`(메일), `comments`, `files`(첨부 업로드), `server`(부트스트랩 · 공통). `TomatoApplication` 이 `scanBasePackages = "tomato"` 로 전체를 훑는다.

## 서비스 패턴

서비스는 정적(static) 클래스 + 메모리 저장소다 (`TaskService`, `UploadService` 등). Spring 빈 주입이 아니다. 서버를 끄면 데이터가 사라진다. 테스트는 `resetTasks()` / `resetAttachments()` 로 상태를 비운다. 새 서비스도 이 패턴을 따르고, 테스트에서 리셋 메서드를 부른다.

## 모듈 의존 방향

README 는 "notify 는 tasks 를 import 하지 않는다"고 하지만 실제 코드는 다르다. `NotifyService` · `NotifyController` 가 `tasks.Due` · `Task` · `TaskService` 를 import 하고, `TaskService` 도 `NotifyService.notifyStatusChange` 를 호출한다(순환). 의존을 더하기 전에 이 불일치를 염두에 둘 것. `comments` 는 `TaskService` 를 import 한다.

## 기동 흐름

`TomatoApplication.main`: `EnvLoader.loadEnv(".env")` → `ServerLog.enabled` · `Mailer.consoleEnabled` 켜기 → `Seed.seed()`(오늘 기준 예시 할 일 6개) → Spring 기동. 로그 파일 · 메일 콘솔 출력 · 시드는 `main` 을 거칠 때만 켜지므로 테스트에는 적용되지 않는다.

## 기타

- 검증 실패는 `ValidationError` → `ErrorHandler` 가 응답으로 변환한다.
- 업로드 파일은 `data/uploads/` 에 `{taskId}-{파일명}` 으로 저장한다(본문은 base64). `data/`, `logs/`, `storage/` 는 git 무시 대상.
