# comments 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

할 일에 달리는 댓글을 메모리 목록에 추가 · 조회한다. 컨트롤러가 없어 HTTP 로 노출되지 않는다. — `comments/CommentService.java`

## 의존

comments → tasks

근거: `src/main/java/tomato/comments/CommentService.java:5`

## 의존받음

(없음)

## 규칙

- 다른 모듈은 `import tomato.<패키지>.<클래스>;` 줄로 가져온다 (`docs/conventions/structure.md` 규칙 2).
