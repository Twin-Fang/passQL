/// 한 줄 SQL > 절 단위 줄바꿈 표시용 SQL (#1233)
/// 규칙 2개 (괄호 밖·문자열 밖만): 절 키워드(FROM·WHERE·GROUP BY 등) 앞 줄바꿈, SELECT 항목 쉼표 뒤 줄바꿈 + `SELECT ` 폭 정렬
/// 이미 여러 줄이면 작성자 모양을 그대로 둠. 공백만 바꾸므로 실행 결과는 같지만 실행용 SQL 에는 쓰지 않음
String breakSqlIntoClauseLines(String sql) {
  final trimmedSql = sql.trim();
  if (trimmedSql.isEmpty || trimmedSql.contains('\n')) return sql;
  final buffer = StringBuffer();
  var parenthesisDepth = 0;
  var isInStringLiteral = false;
  // 지금 괄호 밖 SELECT 항목 안인지 (FROM 등 다음 절에서 끝남)
  var isInSelectList = false;
  var index = 0;
  while (index < trimmedSql.length) {
    final character = trimmedSql[index];
    // 문자열 리터럴 안은 그대로 ('' 이스케이프는 따옴표 두 번 토글로 자연히 처리)
    if (character == "'") isInStringLiteral = !isInStringLiteral;
    if (isInStringLiteral || character == "'") {
      buffer.write(character);
      index++;
      continue;
    }
    if (character == '(') parenthesisDepth++;
    if (character == ')' && parenthesisDepth > 0) parenthesisDepth--;
    if (parenthesisDepth == 0) {
      // SELECT 항목 쉼표: 다음 항목을 새 줄 `SELECT ` 폭 칸에서
      if (character == ',' && isInSelectList) {
        buffer.write(',\n$_selectListIndent');
        index = _skipBlanks(trimmedSql, index + 1);
        continue;
      }
      final clauseKeyword = _clauseKeywordAt(trimmedSql, index);
      if (clauseKeyword != null) {
        if (buffer.isNotEmpty) {
          _trimTrailingBlanks(buffer);
          buffer.write('\n');
        }
        buffer.write(trimmedSql.substring(index, index + clauseKeyword.length));
        isInSelectList = clauseKeyword == 'SELECT';
        index += clauseKeyword.length;
        continue;
      }
    }
    buffer.write(character);
    index++;
  }
  return buffer.toString();
}

/// SELECT 항목 둘째 줄부터 앞 칸 (`SELECT ` 와 같은 7칸)
const String _selectListIndent = '       ';

/// 줄을 새로 여는 절 키워드 (긴 것 먼저: LEFT OUTER JOIN 이 JOIN 보다 앞)
const List<String> _clauseKeywords = [
  'LEFT OUTER JOIN',
  'RIGHT OUTER JOIN',
  'FULL OUTER JOIN',
  'LEFT JOIN',
  'RIGHT JOIN',
  'FULL JOIN',
  'INNER JOIN',
  'CROSS JOIN',
  'NATURAL JOIN',
  'UNION ALL',
  'GROUP BY',
  'ORDER BY',
  'START WITH',
  'CONNECT BY',
  'SELECT',
  'FROM',
  'WHERE',
  'HAVING',
  'JOIN',
  'UNION',
  'INTERSECT',
  'MINUS',
];

/// [index] 에서 시작하는 절 키워드 (단어 경계, 대소문자 무시, 키워드 사이 공백 1칸 기준), 없으면 null
String? _clauseKeywordAt(String sql, int index) {
  if (index > 0 && _isWordCharacter(sql[index - 1])) return null;
  for (final keyword in _clauseKeywords) {
    final end = index + keyword.length;
    if (end > sql.length) continue;
    if (sql.substring(index, end).toUpperCase() != keyword) continue;
    if (end < sql.length && _isWordCharacter(sql[end])) continue;
    return keyword;
  }
  return null;
}

bool _isWordCharacter(String character) =>
    RegExp(r'[A-Za-z0-9_$#]').hasMatch(character);

int _skipBlanks(String text, int index) {
  var cursor = index;
  while (cursor < text.length && text[cursor] == ' ') {
    cursor++;
  }
  return cursor;
}

void _trimTrailingBlanks(StringBuffer buffer) {
  final trimmed = buffer.toString().trimRight();
  buffer
    ..clear()
    ..write(trimmed);
}
