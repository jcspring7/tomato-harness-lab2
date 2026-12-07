# 설정

우선순위 (`EnvLoader.get`): 환경 변수 → `.env`(시스템 속성으로 적재, 이미 있는 값은 덮지 않음) → 기본값.

키: `MAIL_HOST` `MAIL_USER` `MAIL_PASSWORD` `TEAM_MAIL` `NOTIFY_ENABLED` `PORT`(기본 3000).

`NOTIFY_ENABLED` 를 바꾸면 서버를 다시 띄워야 한다.
