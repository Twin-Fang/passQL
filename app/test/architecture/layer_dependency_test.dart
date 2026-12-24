import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

/// 계층 의존 방향 규칙: 바깥(presentation·router) > data > core 한 방향만 허용
/// 세션 만료처럼 안쪽이 바깥에 알려야 하면 core 의 신호(SessionExpirySignal)를 바깥이 구독한다.
/// core 가 data 기능이 필요하면 core 에 포트를 두고 data 가 구현한다 (TokenReissueClient <- AuthApi).

/// 계층별 import 금지 대상 3종 {검사할 폴더: [가져오면 안 되는 폴더 접두사]}
const Map<String, List<String>> _forbiddenImportsByLayer = {
  // 공통·인프라는 화면도 데이터 계층도 모른다 (core <-> data 순환 방지)
  'lib/core': ['lib/presentation/', 'lib/router/', 'lib/data/'],
  // 데이터 계층도 화면을 모른다
  'lib/data': ['lib/presentation/', 'lib/router/'],
  // 디자인 시스템은 가장 아래 UI 계층: 상태·화면·라우터를 모른다
  'lib/presentation/design': [
    'lib/presentation/providers/',
    'lib/presentation/pages/',
    'lib/presentation/widgets/',
    'lib/presentation/flows/',
    'lib/router/',
  ],
};

/// 명시적 예외: {파일 경로: 이유}. 비어 있는 것이 정상
const Map<String, String> _allowedReverseImports = {};

void main() {
  test('안쪽 계층(core·data·design)은 바깥 계층을 import 하지 않는다 (core 는 data 도 금지)', () {
    final violations = <String>[];
    _forbiddenImportsByLayer.forEach((layerDirectory, forbiddenPrefixes) {
      for (final file in handWrittenDartFiles(layerDirectory)) {
        final path = normalizedPath(file);
        if (_allowedReverseImports.containsKey(path)) continue;
        for (final (lineNumber, importedPath) in internalImportsOf(file)) {
          if (forbiddenPrefixes.any(importedPath.startsWith)) {
            violations.add('$path:$lineNumber > $importedPath');
          }
        }
      }
    });
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('화면(pages·widgets)은 API 클라이언트를 직접 부르지 않고 provider 를 거친다', () {
    final violations = <String>[];
    for (final directory in const [
      'lib/presentation/pages',
      'lib/presentation/widgets',
      'lib/presentation/flows',
    ]) {
      for (final file in handWrittenDartFiles(directory)) {
        for (final (lineNumber, importedPath) in internalImportsOf(file)) {
          if (importedPath.startsWith('lib/data/sources/')) {
            violations.add(
              '${normalizedPath(file)}:$lineNumber > $importedPath',
            );
          }
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  // 저장소 규칙 원본(docs/architecture/rules)의 app- 규칙 판정. 형식은 그 폴더의 README
  test('동결 규칙(app-*.rule): 새 위반 없음, 고친 파일은 .allow 에서 제거', () {
    final problems = <String>[];
    final ruleFiles = Directory('../docs/architecture/rules')
        .listSync()
        .whereType<File>()
        .map((file) => normalizedPath(file))
        .where((path) => path.split('/').last.startsWith('app-'))
        .where((path) => path.endsWith('.rule'))
        .toList();
    expect(ruleFiles, isNotEmpty);
    for (final rulePath in ruleFiles) {
      final rule = _keyValuesOf(File(rulePath));
      final pattern = RegExp(rule['pattern']!, multiLine: true);
      final excludedPrefixes = _listOf(rule['exclude']);
      final extensions = _listOf(rule['extensions']);
      final violating = <String>{
        for (final directory in _listOf(rule['paths']))
          for (final file
              in Directory('../$directory')
                  .listSync(recursive: true)
                  .whereType<File>())
            if (extensions.any(file.path.endsWith))
              if (normalizedPath(file).substring(3) case final path
                  when !excludedPrefixes.any(path.startsWith) &&
                      pattern.hasMatch(file.readAsStringSync()))
                path,
      };
      final allowFile = File(rulePath.replaceFirst(RegExp(r'rule$'), 'allow'));
      final allowed = <String>{
        if (allowFile.existsSync())
          for (final line in allowFile.readAsLinesSync())
            if (line.trim().isNotEmpty && !line.startsWith('#')) line.trim(),
      };
      problems.addAll([
        for (final path in violating.difference(allowed))
          '$rulePath 새 위반: $path',
        for (final path in allowed.difference(violating))
          '$rulePath 고쳐진 항목, .allow 에서 제거: $path',
      ]);
    }
    expect(problems, isEmpty, reason: problems.join('\n'));
  });
}

/// .rule 파일의 key=value 줄 (첫 = 기준, # 주석 제외)
Map<String, String> _keyValuesOf(File ruleFile) => {
  for (final line in ruleFile.readAsLinesSync())
    if (!line.startsWith('#') && line.contains('='))
      line.substring(0, line.indexOf('=')): line.substring(
        line.indexOf('=') + 1,
      ),
};

/// 쉼표 구분 값 > 목록
List<String> _listOf(String? value) =>
    (value ?? '').split(',').where((item) => item.isNotEmpty).toList();
