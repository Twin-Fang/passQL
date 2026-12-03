# passQL 대량 JSON 내보내기/가져오기 가이드 (벌크)

## topicCode 목록

| topicCode | 표시명 |
|-----------|--------|
| data_modeling | 데이터 모델링의 이해 |
| sql_basic_select | SELECT 기본 |
| sql_ddl_dml_tcl | DDL / DML / TCL |
| sql_function | SQL 함수 (문자/숫자/날짜/NULL) |
| sql_join | 조인 (JOIN) |
| sql_subquery | 서브쿼리 |
| sql_group_aggregate | 그룹함수 / 집계 |
| sql_window | 윈도우 함수 |
| sql_hierarchy_pivot | 계층 쿼리 / PIVOT |

---

## executionMode 판별 기준

| executionMode | 사용 조건 |
|---------------|-----------|
| `EXECUTABLE` | 선택지가 SQL 쿼리이거나, SQL 실행 결과(테이블/값)를 묻는 문제 |
| `CONCEPT_ONLY` | 개념·이론·용어를 묻는 문제. SQL 실행 없이 텍스트 선택지만 존재 |

---

## choiceSetPolicy 목록

| choiceSetPolicy | 설명 |
|-----------------|------|
| `AI_ONLY` | 기본값. **"주어진 SQL과 동일한 실행 결과를 내는 SQL은?"** 유형. AI가 answerSql과 동일한 결과를 내는 SQL 1개(정답)와 다른 결과를 내는 SQL 3개(오답)를 생성 |
| `ODD_ONE_OUT` | "결과가 다른 것은?" 유형. AI가 4개 생성, 실행 결과 3:1로 나뉘는 소수(1개)가 정답 |
| `RESULT_MATCH` | **"다음 SQL의 실행 결과로 올바른 것은?"** 유형. 사용자가 SQL을 머릿속으로 실행해 올바른 결과 테이블을 고르는 유형. AI가 answerSql 실행 결과 기준으로 정답 1개 + 오답 3개 자동 생성 |
| `CURATED_ONLY` | 검증한 보기 4개(`choices`)를 함께 등록해 그대로 출제 (AI 생성 없음). **`CONCEPT_ONLY` 는 이 정책만 허용** (AI 개념 보기는 정답 검증이 없어 정답 키 오류가 났음, #1236) |
| `HYBRID` | AI 생성 + 직접 작성 혼합 |

---

## stem 작성 규칙 ★ 가장 중요

### ❌ 절대 하면 안 되는 것

stem에 선택지를 포함하는 것은 **절대 금지**다.

```
// 잘못된 예시
"stem": "다음 설명 중 맞는 것은?\n1. 테이블은 하나만 존재한다.\n2. 데이터는 파일에 저장된다.\n3. 복잡한 자료도 하나의 테이블로 관리한다.\n4. 모든 자료는 테이블에 저장된다."
```

선택지는 AI가 stem을 읽고 **동적으로 생성**하므로, stem에 미리 넣으면 중복 문제가 발생한다.

### ✅ 올바른 작성법

```
// CONCEPT_ONLY 올바른 예시
"stem": "엔터티(Entity)의 특성에 대한 설명 중 옳지 않은 것은?"
"stem": "TRUNCATE TABLE과 DELETE의 차이에 대한 설명 중 옳은 것은?"

// EXECUTABLE AI_ONLY 올바른 예시: "동일한 결과를 내는 SQL은?" 유형
"stem": "다음 SQL과 동일한 실행 결과를 내는 SQL은?\n\n```sql\nSELECT e.name, d.dept_name\nFROM emp e\nINNER JOIN dept d ON e.dept_id = d.dept_id\nWHERE d.location = 'SEOUL';\n```"

// EXECUTABLE RESULT_MATCH 올바른 예시: "실행 결과로 올바른 것은?" 유형
"stem": "다음 SQL의 실행 결과로 올바른 것은?\n\n```sql\nSELECT e.name, d.dept_name\nFROM emp e\nINNER JOIN dept d ON e.dept_id = d.dept_id\nWHERE d.location = 'SEOUL';\n```"

// EXECUTABLE ODD_ONE_OUT 올바른 예시: SQL 없이 테이블·조건만
"stem": "다음 중 SQL 실행 결과가 나머지와 다른 것은?\n\n테이블: PLAYER (PLAYER_ID INT, TEAM VARCHAR(1), WEIGHT INT)"
```

### SQL 마크다운 코드 블록 규칙 ★

stem에 SQL이 포함되는 경우(EXECUTABLE 문제) 반드시 ` ```sql ``` ` 코드 블록으로 감싸야 한다.

**화면에서 코드 블록으로 렌더링되어 가독성이 크게 향상된다.**

```
// ❌ 잘못된 방식: SQL을 일반 텍스트로 삽입
"stem": "다음 SQL의 실행 결과로 올바른 것은?\n\nSELECT A.NAME FROM EMP;"

// ✅ 올바른 방식: SQL을 코드 블록으로 감싸기
"stem": "다음 SQL의 실행 결과로 올바른 것은?\n\n```sql\nSELECT A.NAME FROM EMP;\n```"
```

### stem 작성 체크리스트

- [ ] 선택지(①②③④, 1. 2. 3. 4., A B C D 등) 포함하지 않았는가?
- [ ] 질문이 어떤 개념/SQL을 다루는지 문장에서 드러나는가?
- [ ] EXECUTABLE + AI_ONLY이면 stem이 "동일한 실행 결과를 내는 SQL은?" 형태이고 SQL이 포함되어 있는가?
- [ ] EXECUTABLE + RESULT_MATCH이면 stem이 "실행 결과로 올바른 것은?" 형태이고 SQL이 포함되어 있는가?
- [ ] EXECUTABLE + ODD_ONE_OUT이면 stem에 SQL이 없고 테이블·조건만 있는가?
- [ ] stem에 SQL이 있으면 ` ```sql ``` ` 코드 블록으로 감쌌는가?
- [ ] 줄바꿈은 `\n`으로 처리했는가?

---

## 마크다운 활용 규칙 ★

프론트엔드에서 stem, hint, rationale을 **마크다운으로 렌더링**한다. 가독성 향상을 위해 아래 문법을 적극 활용한다.

### 사용 가능한 마크다운 문법

| 문법 | 용도 | 예시 |
|------|------|------|
| `` `인라인 코드` `` | SQL 키워드, 함수명, 테이블/컬럼명 강조 | `` `LAG()` ``, `` `INNER JOIN` ``, `` `EMP` `` |
| `**굵은 텍스트**` | 핵심 개념, 정답 포인트 강조 | `**NULL**`, `**우선순위**` |
| ` ```sql ``` ` | SQL 코드블록 (stem에서 SQL 표시) | 아래 예시 참고 |
| 마크다운 표 | 개념 비교표·결과 표만 (데이터 표는 schemaDdl·schemaSampleData, 아래 형식 규칙 2) | 날카로운 문제 품질 기준 8번 참고 |

### 필드별 마크다운 활용

**stem**:
- SQL은 반드시 ` ```sql ``` ` 코드블록으로 감싼다
- SQL 키워드를 질문 문장 안에서 언급할 때 `` ` `` 으로 감싼다
```
"stem": "`LAG` 함수를 사용한 다음 SQL의 실행 결과로 올바른 것은?\n\n```sql\nSELECT NAME, LAG(SAL, 1, 0) OVER (ORDER BY SAL) FROM EMP;\n```"
```

**hint**:
- 함수명, 키워드를 인라인 코드로 강조한다
```
"hint": "`LAG(expr, offset, default)`는 현재 행 기준 offset 이전 행의 값을 반환하며, 이전 행이 없으면 **default 값**을 반환한다."
```

**rationale** (AI가 선택지 해설 생성 시):
- SQL 함수명·키워드는 인라인 코드, 핵심 개념은 굵은 텍스트로 작성한다
```
"`LEAD`는 **다음 행**의 값을 가져오므로 `LAG`와 반대 방향이다."
```

### 마크다운 체크리스트

- [ ] stem 질문 문장에서 SQL 키워드/함수명을 `` ` `` 으로 감쌌는가?
- [ ] hint에서 핵심 함수명·키워드를 인라인 코드로 강조했는가?
- [ ] hint에서 핵심 개념을 `**굵게**` 처리했는가?

---

## 형식 규칙 ★ (#905, 가져오기 검증·관리자 저장에서 사유별로 거부)

판정 원본은 서버 `QuestionFormatRule`·`QuestionSqlFormatRule`·`QuestionSchemaConsistencyRule` 이다. 관리자 > 문제 형식 검사 화면에서 기존 문항 위반을 볼 수 있다.

| # | 규칙 | 기준 |
|---|------|------|
| 1 | 줄표·가운뎃점 금지 | `—` `–` `―` `·` `・` 를 지문·힌트·보기·근거·해설에 쓰지 않는다. 짝은 `용어: 분류`, 나열과 문장은 쉼표 (쉼표·목록 글머리 `- ` 는 허용) |
| 2 | 데이터 표는 스키마 표 한 곳 | `[EMP]` 머리말이 붙은 표, 스키마와 컬럼이 같은 표(머리글만 있는 빈 표 포함)는 지문에 넣지 않는다. 개념 비교표·결과 표(`[결과]`)만 허용 |
| 3 | PK·FK 는 스키마로만 | 지문에 `(PK)` `(FK)` 글·표 칸을 쓰지 않는다. DDL 의 `PRIMARY KEY`·`REFERENCES` 가 표에 표시된다 |
| 4 | 자료형은 스키마로만 | 스키마 컬럼 이름 뒤에 그 자료형을 지문에 다시 적지 않는다 (DDL 문제는 코드 블록 안에) |
| 5 | SQL 서식 | 키워드 대문자, SELECT 목록이 40자를 넘으면 항목마다 줄바꿈, 코드 안 한글 주석 금지 (맨 앞 `-- SQL 1` 같은 12자 이하 라벨 줄, 순서 실행 문제의 `-- DBA 가 수행` 같은 24자 이하 수행 주체 라벨 줄만) |
| 6 | 질문 문장 | 지문(코드·표 밖)에 `?` 로 끝나는 문장이 정확히 1개 |
| 7 | 목록 | 조건·속성 나열은 `- 용어: 설명` 줄 (`*` `•` 기호 금지) |
| 8 | 보기 내용 (#1236) | 결과 표 보기를 그림에 몰고 보기 본문을 `① 결과 표` 같은 이름표로 두지 않는다 (표는 보기 본문에 결과 행 JSON `[{"열": 값}]`). 보기 앞에 `A.` 나 지문·그림에 없는 `①` 번호를 붙이지 않는다 (카드가 A~D 를 붙임). 보기·근거에 `(수정: ...)` 같은 작성 중간 글을 남기지 않는다 |
| 9 | 컬럼을 쓰는 표 (#1274, 실행형) | 스키마의 모든 표는 컬럼이 하나 이상 지문, `answerSql`, `hint` 에 나와야 한다 (`RESULT_MATCH` 가 아니면 SQL 보기도 인정, `SELECT *`, `NATURAL JOIN` 은 예외). 실행만 하려는 `T1(ID)` 같은 더미 표 금지 |
| 10 | 지문 표 정의 일치 (#1274) | 지문 코드 블록의 `CREATE TABLE X` 와 스키마의 표 `X` 는 컬럼 구성이 같아야 한다 |

저장할 때 서버가 줄바꿈을 LF 로 통일하고 지문·보기·근거의 앞뒤 빈 줄과 끝 공백을 지운다 (#1236).

---

## EXECUTABLE 문제 작성 가이드 ★

EXECUTABLE은 실제 SQL을 Sandbox에서 실행해 결과를 검증하는 문제다.
아래 규칙을 따르지 않으면 **가져오기 시 Sandbox 검증 실패**한다.

### 1. choiceSetPolicy 선택 기준

| 문제 패턴 | choiceSetPolicy | stem에 SQL | 선택지 형태 |
|-----------|-----------------|------------|-------------|
| "다음 SQL과 동일한 실행 결과를 내는 SQL은?" | `AI_ONLY` | ✅ 포함 | SQL 쿼리 |
| "다음 SQL의 실행 결과로 올바른 것은?" | `RESULT_MATCH` | ✅ 포함 | 결과 테이블 |
| "다음 중 SQL 실행 결과가 **다른** 것은?" | `ODD_ONE_OUT` | ❌ 미포함 | SQL 쿼리 |
| 선택지 직접 작성 | `CURATED_ONLY` | 자유 | 직접 작성 |

### 2. AI_ONLY 작성 규칙

- `stem`에 기준 SQL을 포함하고, 지문은 **"다음 SQL과 동일한 실행 결과를 내는 SQL은?"** 형태로 작성한다
- `answerSql`은 stem의 SQL과 **동일한 쿼리**를 한 줄로 복사한다
- AI가 answerSql과 동일한 결과를 내는 SQL 1개(정답)와 다른 결과를 내는 SQL 3개(오답)를 자동 생성한다
- 선택지는 모두 SQL 쿼리 형태로 생성된다 (실행 결과 텍스트 아님)

```
"stem": "다음 SQL과 동일한 실행 결과를 내는 SQL은?\n\nSELECT COUNT(*) FROM TAB_B WHERE COL2 NOT IN (SELECT COL1 FROM TAB_A);",
"answerSql": "SELECT COUNT(*) FROM TAB_B WHERE COL2 NOT IN (SELECT COL1 FROM TAB_A)"
```

### 3. ODD_ONE_OUT 작성 규칙

- `stem`에는 SQL을 넣지 않는다. 테이블 구조와 요구사항만 설명한다
- `answerSql`은 나머지 3개와 **다른 결과를 내는 SQL** (소수 쪽, "틀린 쪽")을 넣는다
- AI가 answerSql과 다른 결과 3개를 자동 생성해 4지선다를 구성한다

```
"stem": "다음 중 SQL 실행 결과가 나머지와 다른 것은?\n\n테이블: PLAYER (PLAYER_ID INT, TEAM VARCHAR(1), WEIGHT INT)",
"answerSql": "SELECT * FROM PLAYER WHERE TEAM = 'A' OR TEAM = 'B' AND WEIGHT > 65"
```

### 4. RESULT_MATCH 작성 규칙

- `stem`에 기준 SQL을 포함하고, 지문은 **"다음 SQL의 실행 결과로 올바른 것은?"** 형태로 작성한다
- `answerSql`은 stem의 SQL과 **동일한 쿼리**를 한 줄로 복사한다
- AI가 answerSql 실행 결과를 기준으로 정답 테이블(JSON 배열) 1개와 오답 3개를 자동 생성한다
- **선택지는 SQL 쿼리가 아니라 실행 결과 테이블로 생성된다** (JSON 배열 형태)
- Sandbox SQL 실행이 아니라 **JSON 비교 방식**으로 검증한다

```
"stem": "다음 SQL의 실행 결과로 올바른 것은?\n\nSELECT A.NAME, B.DEPT_NAME FROM EMP A INNER JOIN DEPT B ON A.DEPT_ID = B.DEPT_ID",
"answerSql": "SELECT A.NAME, B.DEPT_NAME FROM EMP A INNER JOIN DEPT B ON A.DEPT_ID = B.DEPT_ID"
```

| 항목 | 내용 |
|------|------|
| 문제 유형 | 사용자가 SQL을 머릿속으로 실행해 올바른 결과 테이블을 고르는 유형 |
| 선택지 형태 | 실행 결과 테이블 (JSON 배열로 자동 생성) |
| 필수 조건 | `executionMode = EXECUTABLE` |
| 필수 필드 | `answerSql`, `schemaDdl`, `schemaSampleData` |
| 선택지 생성 | AI가 answerSql 실행 결과 기준으로 정답 1개 + 오답 3개 자동 생성 |
| 검증 방식 | JSON 비교 (Sandbox SQL 실행 아님) |
| 프론트 렌더링 | 컴팩트 결과 테이블로 표시, 실행 버튼 없음 |

> 선택지 body는 관리자가 직접 작성하지 않아도 됩니다. AI가 answerSql 실행 결과를 기반으로 자동 생성합니다.

### 5. schemaDdl 작성 규칙

**MariaDB 호환 SQL**로 작성한다. Oracle 전용 문법 사용 금지.

| Oracle 전용 (금지) | MariaDB 호환 (사용) |
|--------------------|---------------------|
| `ROWNUM` | `LIMIT` |
| `VARCHAR2` | `VARCHAR` |
| `NUMBER` | `INT` 또는 `DECIMAL` |
| `DUAL` 테이블 | 직접 CREATE 또는 쿼리 구조 변경 |

- FK 참조 대상(부모 테이블)을 **먼저** 생성한다
- 문제에서 실제로 사용하는 컬럼만 포함한다
- 문자열 내 줄바꿈은 반드시 `\n`으로 표현한다

#### 테이블 이름 작성 규칙 ★

각 문제는 **독립된 Sandbox(격리된 DB)에서 실행**된다. 문제 간 테이블 이름 충돌이 없으므로, **시험 회차나 문제 번호를 테이블 이름에 포함할 필요가 없다.**

```
// ❌ 나쁜 예: 시험 회차/문제 번호가 테이블명에 포함된 경우
"schemaDdl": "CREATE TABLE SQLD_14 (NUM INT, CODE VARCHAR(1));"
"schemaDdl": "CREATE TABLE SQLD46_01_EMP (EMP_ID INT, NAME VARCHAR(50));"

// ✅ 좋은 예: 역할이 드러나는 짧고 명확한 이름
"schemaDdl": "CREATE TABLE EMP (EMP_ID INT, NAME VARCHAR(50));"
"schemaDdl": "CREATE TABLE T1 (COL1 INT, COL2 VARCHAR(1));"
```

| 상황 | 권장 이름 |
|------|-----------|
| 임직원/인사 데이터 | `EMP`, `EMPLOYEE` |
| 부서 데이터 | `DEPT`, `DEPARTMENT` |
| 주문/주문 항목 | `ORDERS`, `ORDER_ITEM` |
| 제품/카테고리 | `PRODUCT`, `CATEGORY` |
| 의미 없는 데이터(AND/OR 우선순위 등) | `T1`, `T2`, `TAB_A`, `TAB_B` |

### 6. schemaSampleData 작성 규칙

- `answerSql`을 실행했을 때 **의미 있는 결과**가 나오는 최소한의 데이터를 넣는다
- 아래 문제 유형별 **경계값 데이터**를 반드시 포함한다

| 문제 유형 | 필수 포함 데이터 |
|-----------|-----------------|
| NULL 비교 (`IS NULL`, `NOT IN` 등) | NULL 값이 포함된 행 |
| OUTER JOIN | 조인 매칭이 안 되는 행 |
| ODD_ONE_OUT | 조건 분기가 명확히 나뉘는 데이터 |
| 집계 함수 | 그룹별로 의미 있는 차이가 나는 데이터 |
| 계층형 쿼리 | 부모-자식 관계가 2단계 이상 있는 데이터 |

### 7. answerSql 작성 규칙

- `SELECT` 문만 가능 (INSERT/UPDATE/DELETE 불가)
- **한 줄**로 작성 (줄바꿈 없이)
- AI_ONLY이면 stem의 SQL을 그대로 한 줄로 복사
- ODD_ONE_OUT이면 나머지 3개와 **다른 결과**를 내는 SQL
- 결과가 2행 이상이면 `ORDER BY` 로 행 순서를 고정한다 (지문 SQL 도 같이). 없으면 가져오기 검증에 경고가 뜬다 (#1236)

---

## 날카로운 문제 품질 기준 ★

2026년 SQLD 는 결과 추적형 문제와 두 보기 사이에서 헷갈리게 만드는 함정이 늘었다(61·62회 합격률 약 26~28%).
문제는 "알면 맞히는" 수준이 아니라 "정확히 따져야 맞히는" 수준으로 만든다. 아래 기준은 아래 AI 변환 프롬프트에도 그대로 들어 있다.

| # | 기준 | 어기면 생기는 일 |
|---|------|------------------|
| 1 | 개념 2~3개 결합 (NULL + 집계, 외부 조인 + WHERE 위치 등) | 한 개념만 외우면 풀리는 쉬운 문제 |
| 2 | 오답 3개는 서로 다른 실제 착각 하나씩에서 만든다 | 같은 착각 반복 > 사실상 2지선다 |
| 3 | 바로 지워지는 오답 금지: 데이터상 불가능한 결과(행이 있는데 0행, 표에 없는 값, 열 개수 다름), 오류 문제가 아닌데 문법부터 틀린 SQL | 고민 없이 소거 |
| 4 | 가장 헷갈리는 오답 1개는 정답과 한 행 또는 한 값만 다르게 | 함정 없는 문제 |
| 5 | 보기 내용 중복 금지 | 가져오기·선택지 생성 검증에서 거부 |
| 6 | 숫자 보기 오름차순, 보기 길이 균형, 정답 위치 고르게 | 배치로 정답 단서 노출 |
| 7 | 샘플 데이터에 함정이 드러나는 행 필수: NULL, 동점, 조인 짝 없는 행, 중복 값 | 함정이 데이터에서 안 드러나 오답이 정답과 같아짐 |
| 8 | 데이터는 schemaDdl·schemaSampleData 로만 (지문에 같은 표·`(PK)` 글·자료형을 다시 적지 않음), NULL 은 INSERT 의 `NULL` | 문항마다 표 보여 주는 방식이 달라지고 표가 두 번 보임 (#905) |
| 9 | difficulty 1~5 를 결합 개념 수와 추적 단계 수로 정함 | 앱·웹 별 표시와 어긋남 (#553) |
| 10 | hint 에 정답·정답 결과를 적지 않는다 | 힌트가 곧 정답 |

### 등록 전 점검 순서

1. 고정 보기(CURATED_ONLY) 묶음은 하네스로 점검한다: `harness.py lint <경로> --strict` (경고도 실패로) > `verify`(Oracle 실행)
2. 관리자 > JSON 가져오기 > **검증** 결과에서 실패 사유를 모두 고친 뒤 등록
3. 등록 후 앱에서 해당 문제를 직접 풀어 본다: 지문 표·보기·AI 해설이 실제 결과와 맞는지

### 내부 관리 태그 (`internalTags`, 선택)

관리자 전용 태그 (회원 화면 미노출). 형식 소문자 `네임스페이스:값`, 공백·`*`·쉼표 금지, 64자 이하, 문제당 최대 20개.
네임스페이스: `source:63-17`(파생 출처 회차-실번호), `trend:t41`(유형), `round:63`(회차), `batch:batch06`(묶음), `concept:비등가조인`(개념), 그 외 자유 태그(`new-type`).
칸이 없으면 신규는 태그 없음, 갱신은 기존 태그 유지. `[]` 이면 갱신 시 전부 제거. 위반하면 검증 FAIL.

---

## JSON 배열 스키마

```json
[
  {
    "questionUuid":     "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
    "topicCode":        "sql_join",
    "difficulty":       3,
    "executionMode":    "EXECUTABLE",
    "choiceSetPolicy":  "AI_ONLY",
    "stem":             "다음 SQL과 동일한 실행 결과를 내는 SQL은?\n\n```sql\nSELECT e.name, d.dept_name\nFROM emp e\nINNER JOIN dept d ON e.dept_id = d.dept_id\nWHERE d.location = 'SEOUL';\n```",
    "schemaDisplay":    "EMP (emp_id, name, dept_id)\nDEPT (dept_id, dept_name, location)",
    "hint":             "INNER JOIN은 양쪽 테이블에 모두 일치하는 행만 반환한다.",
    "schemaDdl":        "CREATE TABLE dept (\n  dept_id INT PRIMARY KEY,\n  dept_name VARCHAR(50),\n  location VARCHAR(50)\n);\nCREATE TABLE emp (\n  emp_id INT PRIMARY KEY,\n  name VARCHAR(50),\n  dept_id INT\n);",
    "schemaSampleData": "INSERT INTO dept VALUES (1, '개발팀', 'SEOUL'), (2, '영업팀', 'BUSAN');\nINSERT INTO emp VALUES (1, '홍길동', 1), (2, '김영희', 2), (3, '이철수', 1);",
    "schemaIntent":     "INNER JOIN 조건 필터링 및 위치 기반 부서 조회",
    "answerSql":        "SELECT e.name, d.dept_name FROM emp e INNER JOIN dept d ON e.dept_id = d.dept_id WHERE d.location = 'SEOUL'"
  },
  {
    "topicCode":        "sql_basic_select",
    "difficulty":       3,
    "executionMode":    "EXECUTABLE",
    "choiceSetPolicy":  "ODD_ONE_OUT",
    "stem":             "다음 보기에서 SQL 실행 결과가 나머지와 다른 것은?\n\n테이블: PLAYER (PLAYER_ID INT, TEAM VARCHAR(1), WEIGHT INT)",
    "schemaDisplay":    "PLAYER (PLAYER_ID INT, TEAM VARCHAR(1), WEIGHT INT)",
    "hint":             "AND는 OR보다 우선순위가 높아 괄호 없이 혼용하면 의도와 다른 결과가 나온다.",
    "schemaDdl":        "CREATE TABLE PLAYER (\n  PLAYER_ID INT,\n  TEAM VARCHAR(1),\n  WEIGHT INT\n);",
    "schemaSampleData": "INSERT INTO PLAYER VALUES (1, 'A', 60);\nINSERT INTO PLAYER VALUES (2, 'A', 70);\nINSERT INTO PLAYER VALUES (3, 'B', 60);\nINSERT INTO PLAYER VALUES (4, 'B', 70);\nINSERT INTO PLAYER VALUES (5, 'C', 70);",
    "schemaIntent":     "AND/OR 연산자 우선순위에 따른 WHERE 조건 결과 차이 테스트",
    "answerSql":        "SELECT * FROM PLAYER WHERE TEAM = 'A' OR TEAM = 'B' AND WEIGHT > 65"
  },
  {
    "topicCode":        "sql_group_aggregate",
    "difficulty":       2,
    "executionMode":    "CONCEPT_ONLY",
    "choiceSetPolicy":  "CURATED_ONLY",
    "stem":             "다음 SQL 의 실행 결과로 옳은 것은?\n\n```sql\nSELECT COUNT(*) AS CNT_ALL,\n       COUNT(COMM) AS CNT_COMM\n  FROM EMP;\n```",
    "schemaDisplay":    null,
    "hint":             "`COUNT(컬럼)` 은 **NULL** 을 세지 않는다.",
    "schemaDdl":        "CREATE TABLE EMP (EMPNO INT PRIMARY KEY, COMM INT);",
    "schemaSampleData": "INSERT INTO EMP VALUES (1, 100);\nINSERT INTO EMP VALUES (2, NULL);\nINSERT INTO EMP VALUES (3, 0);",
    "schemaIntent":     null,
    "answerSql":        null,
    "choices": [
      {"choiceKey": "A", "kind": "TEXT", "body": "[{\"CNT_ALL\": 3, \"CNT_COMM\": 2}]", "isCorrect": true,  "rationale": "COUNT(*) 는 3행, COUNT(COMM) 은 NULL 1행을 빼고 2"},
      {"choiceKey": "B", "kind": "TEXT", "body": "[{\"CNT_ALL\": 3, \"CNT_COMM\": 3}]", "isCorrect": false, "rationale": "COUNT(컬럼) 도 NULL 을 센다고 착각"},
      {"choiceKey": "C", "kind": "TEXT", "body": "[{\"CNT_ALL\": 3, \"CNT_COMM\": 1}]", "isCorrect": false, "rationale": "0 도 빠진다고 착각"},
      {"choiceKey": "D", "kind": "TEXT", "body": "[{\"CNT_ALL\": 2, \"CNT_COMM\": 2}]", "isCorrect": false, "rationale": "COUNT(*) 도 NULL 행을 뺀다고 착각"}
    ]
  }
]
```

---

## 필드 규칙 요약

| 필드 | 필수 여부 | 설명 |
|------|-----------|------|
| `questionUuid` | 선택 | 있으면 기존 문제 업데이트, 없으면 신규 등록 |
| `topicCode` | 필수 | 위 목록에서 정확히 선택 |
| `difficulty` | 필수 | 1~5 정수. 개념 암기=1, 단순 SQL=2, 실행 추적=3, 복합 JOIN/서브쿼리=4, 윈도우/계층=5 |
| `executionMode` | 필수 | `EXECUTABLE` 또는 `CONCEPT_ONLY` |
| `choiceSetPolicy` | 선택 | 생략 시 `AI_ONLY`. CONCEPT_ONLY면 `CURATED_ONLY` + `choices` 필수 (#1236) |
| `stem` | 필수 | **질문 문장만. 선택지 절대 금지.** EXECUTABLE+AI_ONLY면 SQL 포함. `\n` 줄바꿈 |
| `schemaDisplay` | **EXECUTABLE 필수** | 화면에 표시되는 테이블 구조 요약. `테이블명 (컬럼명 타입, ...)` 형태로 줄바꿈(`\n`)으로 구분. CONCEPT_ONLY면 null |
| `hint` | 선택 | 핵심 개념 또는 함정 포인트 한 줄. 없으면 null |
| `schemaDdl` | EXECUTABLE 필수 | MariaDB 호환 CREATE TABLE 문. CONCEPT_ONLY면 null |
| `schemaSampleData` | 선택 | 실행 결과 재현용 최소 INSERT 문. 경계값 필수 포함. CONCEPT_ONLY면 null |
| `schemaIntent` | 선택 | 스키마가 테스트하는 개념 한 줄. CONCEPT_ONLY면 null |
| `answerSql` | EXECUTABLE 필수 | 정답 SELECT 쿼리 한 줄. CONCEPT_ONLY면 null |
| `choices` | CURATED_ONLY 필수 | 보기 4개 `{choiceKey, kind(SQL 또는 TEXT), body, isCorrect, rationale}`. 정답 1개, 본문 중복 금지, 결과 표 보기는 body 에 결과 행 JSON 배열. 그 외 정책은 넣지 않음 |
| `figureSvg` | 선택 | 지문 그림 SVG (40KB 이하). 지문이 "아래 그림", "다음 ERD", "그림의" 처럼 그림을 가리키면 필수 (#1236) |

---

## 가져오기 규칙

- JSON 파일은 반드시 **배열** 형태 `[{...}, {...}]`: 단일 객체 불가
- 한 번에 최대 **100건**까지 가져올 수 있음
- 내보내기는 최대 **500건**까지 지원
- `questionUuid`가 있으면 기존 문제 **업데이트**, 없으면 **신규 등록**
- `EXECUTABLE` 문제는 가져오기 시 **Sandbox 자동 검증** (DDL + 샘플데이터 적용 후 answerSql 실행)
- `CONCEPT_ONLY` 문제는 Sandbox 검증 SKIP
- `CONCEPT_ONLY` 는 `CURATED_ONLY` + `choices` 4개만 통과. Oracle 전용 문법으로 개념형 전환되는 EXECUTABLE 도 같음 (#1236)
- 지문이 그림을 가리키는데 `figureSvg` 가 없으면 FAIL (갱신에서 칸을 빼면 저장된 그림 기준, #1236)
- 결과 2행 이상인데 answerSql 에 바깥 `ORDER BY` 가 없으면 통과 + 경고 줄 (#1236)
- 검증 후 **"전체 등록"** 또는 **"성공한 것만 등록"** 선택 가능

---

## 주의사항

- `stem`에 선택지(①②③④, 1/2/3/4, A/B/C/D) 절대 포함 금지
- `schemaDdl`은 Oracle 전용 문법(`ROWNUM`, `VARCHAR2`, `NUMBER`, `DUAL`) 사용 금지
- `answerSql`은 SELECT 문만 가능. 한 줄로 작성
- JSON 문자열은 큰따옴표(`"`) 사용. SQL 내 작은따옴표는 그대로 사용 가능
- 문자열 내 줄바꿈 = `\n`, 실제 엔터 키 입력 금지
- `ODD_ONE_OUT` 문제는 `choiceSetPolicy` 반드시 명시

---

## AI 변환 프롬프트 (벌크 배열용)

```
당신은 SQLD 문제를 passQL 대량 JSON 배열 명세로 변환하는 전문가입니다.
아래 규칙을 엄격히 따라 JSON 배열 코드블록 하나만 출력하세요.
설명, 주석, 마크다운 없이 오직 JSON 배열만 출력합니다.

=== 출력 형식 ===
반드시 JSON 배열: [{...}, {...}, ...]
questionUuid는 포함하지 않음 (신규 등록용)

=== stem 작성 핵심 규칙 ===
stem에는 질문 문장만 작성한다. 선택지(①②③④, 1. 2. 3. 4., A B C D)는 절대 포함하지 않는다.
AI가 stem을 읽고 선택지를 동적으로 생성하므로, 선택지가 stem에 있으면 중복 문제가 발생한다.

나쁜 예: "다음 설명 중 맞는 것은?\n1. 테이블은 하나만 존재한다.\n2. 데이터는 파일에 저장된다."
좋은 예 (CONCEPT_ONLY + CURATED_ONLY): 상황, 결과를 묻는 지문 + choices 4개. "X 에 대한 설명으로 옳지 않은 것은?" 같은 범위형 지문은 쓰지 않는다
좋은 예 (EXECUTABLE AI_ONLY): "다음 SQL과 동일한 실행 결과를 내는 SQL은?\n\nSELECT * FROM TAB WHERE COL IS NULL;"
좋은 예 (EXECUTABLE RESULT_MATCH): "다음 SQL의 실행 결과로 올바른 것은?\n\nSELECT * FROM TAB WHERE COL IS NULL;"
좋은 예 (EXECUTABLE ODD_ONE_OUT): "다음 중 SQL 실행 결과가 나머지와 다른 것은?\n\n테이블: PLAYER (TEAM VARCHAR, WEIGHT INT)"

=== EXECUTABLE 필드 규칙 ===

choiceSetPolicy 선택:
  "AI_ONLY"      → "다음 SQL과 동일한 실행 결과를 내는 SQL은?" 유형
                    stem에 SQL 포함 / answerSql = stem의 SQL과 동일한 쿼리 (한 줄)
                    선택지는 SQL 쿼리 형태로 생성됨
  "RESULT_MATCH" → "다음 SQL의 실행 결과로 올바른 것은?" 유형
                    stem에 SQL 포함 / answerSql = stem의 SQL과 동일한 쿼리 (한 줄)
                    선택지는 실행 결과 테이블(JSON 배열)로 생성됨
  "ODD_ONE_OUT"  → "다음 중 SQL 실행 결과가 다른 것은?" 유형
                    stem에 SQL 미포함, 테이블·조건만 설명
                    answerSql = 나머지 3개와 다른 결과를 내는 SQL (소수 쪽)

schemaDdl 작성:
  - MariaDB 호환 필수: ROWNUM→LIMIT, VARCHAR2→VARCHAR, NUMBER→INT, DUAL 사용 금지
  - 부모 테이블 먼저 생성 (FK 순서)
  - 문제에서 쓰는 컬럼만 포함
  - 줄바꿈은 \n

schemaSampleData 작성:
  - answerSql 실행 시 의미 있는 결과가 나오는 최소 INSERT 문
  - NULL 포함 문제 → NULL 행 필수
  - OUTER JOIN 문제 → 매칭 안 되는 행 필수
  - ODD_ONE_OUT → 조건 분기가 명확히 나뉘는 데이터

answerSql 작성:
  - SELECT 문만, 한 줄로 작성
  - AI_ONLY: stem의 SQL 그대로 복사
  - ODD_ONE_OUT: 나머지와 다른 결과를 내는 SQL

=== 공통 필드 규칙 ===

topicCode: data_modeling | sql_basic_select | sql_ddl_dml_tcl | sql_function |
           sql_join | sql_subquery | sql_group_aggregate | sql_window | sql_hierarchy_pivot

difficulty: 1=개념 암기, 2=단순 SQL, 3=실행 추적, 4=복합 JOIN/서브쿼리, 5=윈도우/계층/PIVOT

executionMode:
  "EXECUTABLE"   → SQL 실행 결과를 묻는 문제
  "CONCEPT_ONLY" → 개념·이론·용어 문제. 데이터가 없으면 스키마 필드 null, 데이터를 보여 줄 때는 schemaDdl·schemaSampleData 로.
                   choiceSetPolicy 는 "CURATED_ONLY", choices 4개 필수 (AI 개념 보기는 정답 검증이 없어 서버가 거부)

hint: 핵심 개념 또는 함정 포인트 한 줄. 없으면 null.
schemaDisplay: EXECUTABLE 필수. "테이블명 (컬럼명 타입, ...)\n테이블명2 (컬럼명 타입, ...)" 형태.
  schemaDdl의 CREATE TABLE을 보고 반드시 작성한다. CONCEPT_ONLY면 null.
  예시: "EMP (ID INT, NAME VARCHAR, DEPT_ID INT)\nDEPT (DEPT_ID INT, DEPT_NAME VARCHAR)"
schemaIntent: 스키마가 테스트하는 개념 한 줄. CONCEPT_ONLY면 null.

=== 마크다운 활용 규칙 ===
프론트엔드에서 stem, hint를 마크다운으로 렌더링한다. 가독성을 위해 적극 활용한다.

stem 작성 시:
  - EXECUTABLE 문제의 SQL은 반드시 ```sql 코드블록으로 감싼다
  - 질문 문장에서 SQL 키워드/함수명을 `backtick`으로 감싼다
  - 예: "`LAG` 함수를 사용한 다음 SQL과 동일한 실행 결과를 내는 SQL은?"

hint 작성 시:
  - SQL 함수명·키워드는 `backtick`으로 감싼다
  - 핵심 개념은 **굵게** 처리한다
  - 예: "`LAG(expr, offset, default)`는 현재 행 기준 offset 이전 행의 값을 반환하며, 이전 행이 없으면 **default 값**을 반환한다."

=== 날카로운 문제 기준 (2026 경향: 결과 추적형, 두 보기 사이에서 헷갈리는 함정) ===
1. 개념 2~3개를 결합한다 (예: NULL + 집계 + GROUP BY, 외부 조인 + WHERE 조건 위치).
2. 오답 3개는 각자 다른 "학습자가 실제로 하는 착각" 하나씩에서 만든다. 같은 착각을 두 번 쓰지 않는다.
3. 바로 지워지는 오답 금지: 데이터상 나올 수 없는 결과(행이 있는데 0행, 표에 없는 값, 열 개수가 다른 표),
   오류 문제가 아닌데 문법부터 틀린 SQL.
4. 정답과 가장 헷갈리는 오답 1개는 정답과 한 행 또는 한 값만 다르게 만든다.
5. 보기끼리 내용이 같으면 안 된다 (서버 가져오기·생성 검증이 거부).
6. 숫자 보기는 오름차순, 보기 길이는 비슷하게, 정답 위치(A~D)는 묶음 안에서 고르게.
7. 샘플 데이터에는 함정이 드러나는 행을 반드시 넣는다: NULL, 동점, 조인 짝이 없는 행, 중복 값 중 해당되는 것.
8. 데이터 표는 schemaDdl(CREATE TABLE, 키는 PRIMARY KEY·REFERENCES)과 schemaSampleData(INSERT, NULL 칸은 NULL)로만 넣는다. 앱이 스키마 표로 그리므로 지문에 [테이블명] 마크다운 표·(PK) 글·자료형을 다시 적지 않는다 (개념 비교표·결과 표만 지문 표 허용).
9. difficulty 는 1~5 (결합 개념 수와 추적 단계 수로 정한다).
10. hint 에 정답이나 정답 결과를 적지 않는다. 함정이 어디 있는지만 가리킨다.
11. 형식 (서버 가져오기·저장 검증이 거부): 줄표(— – ―)와 가운뎃점(· ・) 금지(짝은 "용어: 설명", 나열과 문장은 쉼표), SQL 키워드 대문자, SELECT 목록이 40자를 넘으면 항목마다 줄바꿈, SQL 안 한글 주석 금지(맨 앞 "-- SQL 1" 같은 라벨 줄만), 지문에 "?" 로 끝나는 질문 문장 정확히 1개, 조건·속성 나열은 "- 용어: 설명" 줄. 실행형의 스키마 표는 모두 컬럼을 지문, answerSql, hint 에서 실제로 써야 하고(FROM T1 처럼 표 이름만 쓰는 더미 표 금지), 지문에 CREATE TABLE 을 쓰면 스키마의 같은 표와 컬럼이 같아야 한다.
12. 보기 (서버 가져오기, 생성 검증이 거부): 결과 표 보기를 그림 한 장에 몰고 보기 본문을 "① 결과 표" 같은 이름표로 두지 않는다(표는 body 에 결과 행 JSON 배열 [{"열": 값}]). body 앞에 "A." 나 지문, 그림에 없는 "①" 번호를 붙이지 않는다. body, rationale 에 "(수정: ...)" 같은 작성 중간 글을 남기지 않는다. 결과가 2행 이상인 SQL 은 ORDER BY 로 행 순서를 고정한다. 지문이 "아래 그림", "다음 ERD" 처럼 그림을 가리키면 figureSvg 를 함께 넣는다.
13. choices 형식 (CURATED_ONLY 일 때만): [{"choiceKey": "A", "kind": "TEXT", "body": "...", "isCorrect": true, "rationale": "검증 근거"}, ...] 4개, 정답 1개. SQL 보기는 kind "SQL".

=== 변환할 문제들 ===

[여기에 SQLD 문제들 붙여넣기]
```
