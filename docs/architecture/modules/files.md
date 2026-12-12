# files 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

base64 JSON 본문을 받아 `data/uploads/` 에 파일을 쓰고 첨부 목록을 관리한다. `/api/tasks/{id}/files` 경로를 쓴다. — `files/UploadService.java` · `files/FilesController.java`

## 의존

files → (없음)

## 의존받음

(없음)

## 규칙

- 다른 모듈을 import 할 때는 `import tomato.<패키지>.<클래스>;` 줄로 가져온다 (`docs/conventions/structure.md` 규칙 2).
