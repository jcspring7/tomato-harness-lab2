---
문서명: ERD(엔티티 관계도)
문서ID: DE-06
단계: 설계
방법론: 객체지향(CBD)
버전: 0.1
작성일: 2026-12-07
작성자: spec-writer
근거 문서: docs/analysis/요구사항정의서.md, docs/analysis/총괄테스트계획서.md, docs/request/착수회의록-1203.md, src/main/java/tomato/tasks/Task.java, src/main/java/tomato/comments/Comment.java
---

# ERD (엔티티 관계도)

![ERD](../diagrams/out/ERD.png)

원본: `docs/diagrams/ERD.mmd` — 그림은 `npm run diagrams` 로 만든다

## 엔티티

데이터베이스는 SQLite 기준이다(회의록 결정 3, REQ-N-002). 테이블 ID(TB-nnn)는 테이블 목록 · 정의서 단계에서 붙인다.

| 엔티티 | 설명 | 관련 요구사항 |
|---|---|---|
| EMPLOYEES(신규) | 경영지원팀이 넘긴 약 40명의 사원 목록으로, 담당자는 여기서 고른다. | REQ-F-002, REQ-F-003 |
| TASKS | 할 일(제목 · 마감일 · 상태)이며 담당자 컬럼(신규)을 더한다. | REQ-F-001, REQ-F-009, REQ-F-011 |
| COMMENTS | 할 일에 달린 댓글이며 삭제 표시 컬럼(신규)을 더한다. | REQ-F-005, REQ-F-006, REQ-F-007, REQ-F-008, REQ-F-009 |

## 관계

| 관계 | 카디널리티 | 규칙 |
|---|---|---|
| EMPLOYEES - TASKS (담당) | 1 : 0..N | 담당자는 사원 목록의 사원이다. 할 일의 담당자 없음 허용은 정해지지 않았다(Q-09). |
| TASKS - COMMENTS (댓글) | 1 : 0..N | 댓글은 한 할 일에 속하고, 지워도 행은 남는다. |

## 미결 사항

| 번호 | 내용 | 관련 요구사항 | 확인할 사람 |
|---|---|---|---|
| Q-09 | 담당자 없음을 허용하는지(`assignee_id` 의 NULL 허용), 기존 할 일(시드 6개 포함)의 담당자는 어떻게 하는지. 그림은 임시로 「없음 허용(0..1)」으로 그렸다. | REQ-F-001, REQ-F-004 | 경영지원팀 |
| Q-11 | 사원 목록 엑셀의 열(사번 · 이름 등)과 헤더 사용자 이름을 사원과 맞추는 기준이 정해지지 않았다. `EMPLOYEES` 의 `id` · `name` 은 임시이고, 그래서 `COMMENTS.author` 는 사원과 연결하지 않고 이름 문자열로 두었다. | REQ-F-002, REQ-F-003, REQ-F-010 | 경영지원팀 |
| Q-13 | 첨부 목록 · 메일 outbox 를 DB 테이블로 둘지 정해지지 않아 ERD 에 넣지 않았다. | REQ-F-009, REQ-F-017 | 개발팀 |
| Q-14 | 댓글 본문 길이 · 빈 본문 규칙이 없어 `body` 에 제약을 적지 않았다. | REQ-F-005 | 경영지원팀 |
| Q-12 | PostgreSQL 이전을 위해 SQLite 에서 지킬 타입 · 제약이 정해지지 않았다. | REQ-N-002, REQ-N-003 | 개발팀 |
| E-Q-01 | 삭제 표시 컬럼의 이름 · 타입(SQLite 는 불리언이 없다)과 삭제한 시각 · 삭제한 사람을 남길지 근거가 없다. 그림의 `deleted INTEGER` 는 임시이다. | REQ-F-008 | 개발팀 |
| E-Q-02 | `TASKS` · `COMMENTS` 의 키 방식(기존 `id` 를 그대로 쓰는지)과 외래 키 삭제 규칙 · 인덱스(1,000건 목록 1초)가 정해지지 않았다. 그림의 `id` 는 지금 코드의 `int id` 를 따랐다. | REQ-F-009, REQ-N-001 | 개발팀 |
