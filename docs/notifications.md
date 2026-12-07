# 알림 규칙 (`NotifyService`)

- 마감 알림: 마감 하루 전(`REMIND_BEFORE_DAYS`)에 팀 메일로 보낸다.
- 「기한 지남」 메일: 목록 화면의 「기한 지남」 표시와 같은 `Due.isOverdue` 판정을 쓴다. 마감일 다음 날부터 해당한다.
- `done` 이거나 마감일이 없거나 날짜 형식이 아닌 할 일은 두 메일 모두에서 제외한다.
- 상태가 바뀌면(이전 값과 다를 때만) `TaskService` 가 `notifyStatusChange` 를 불러 팀에 알린다.
- 미리 보기 `GET /api/notify/preview?date=YYYY-MM-DD`, 지금 보내기 `POST /api/notify/run`.
- `NOTIFY_ENABLED=false` 면 위 알림이 모두 꺼진다(설정 방법은 @docs/config.md).
