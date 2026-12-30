// Guards AGENTS.md rule 1 ("Value objects are always valid and never
// throw") for collections. A Dart `List`, `Set` or `Map` compares by
// identity and can be changed in place: a value object that keeps one can be
// changed behind its back by whoever still holds the list it was built from,
// stops being equal to an equal copy, or throws `UnsupportedError` when
// someone calls `add` on its unmodifiable view.
//
// So a value object, entity, state or other freezed or `@immutable` type
// keeps its collections as `IList`, `ISet` or `IMap`
// (fast_immutable_collections), or as a `NonEmptyList` (app_core). Those
// copy what they are built from, have no method that changes them (`add`
// returns a new list), and compare by their elements.
//
// What is flagged, in `lib/` and every `packages/*/lib/`:
// - a field of a freezed class typed `List`, `Set`, `Map` or `Iterable`
//   (JSON DTOs, which have `fromJson`, are exempt: their shape is the wire
//   format, and `toDomain` turns them into immutable types), and
// - a `final` field typed that way in a hand-written `@immutable` class or a
//   class with a private `_internal` constructor, and
// - turning off freezed's `makeCollectionsUnmodifiable`, anywhere.
//
// Self-contained on purpose (only dart:io and flutter_test), so an app built
// from this template can copy the file as is.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Classes that may keep a mutable collection type, and why.
const _allowed = <String, String>{};

final _mutableCollection = RegExp(r'\b(?:List|Set|Map|Iterable)<');

List<File> _sources() => [
  for (final root in [
    'lib',
    ...Directory('packages').listSync().map((d) => '${d.path}/lib'),
  ])
    if (Directory(root).existsSync())
      for (final f in Directory(root).listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            !RegExp(r'\.(g|freezed|config|module)\.dart$').hasMatch(f.path) &&
            !f.path.contains('/l10n/gen/') &&
            !f.path.contains('/build/') &&
            !f.path.contains('/.dart_tool/'))
          f,
];

/// [source] without `//` comments, so a pattern only matches code.
String _withoutComments(String source) => source
    .split('\n')
    .map((line) {
      final i = line.indexOf('//');
      return i == -1 ? line : line.substring(0, i);
    })
    .join('\n');

/// `(annotations, name, body)` for every class in [source].
Iterable<(String, String, String)> _classes(String source) sync* {
  final header = RegExp(
    r'^((?:@\w+(?:\([^)]*\))?\s*)*)'
    r'(?:abstract |sealed |final |base |interface )*class (\w+)[^{;]*\{',
    multiLine: true,
  );
  for (final m in header.allMatches(source)) {
    var depth = 1;
    var i = m.end;
    while (i < source.length && depth > 0) {
      final c = source[i++];
      if (c == '{') depth++;
      if (c == '}') depth--;
    }
    yield (m[1]!, m[2]!, source.substring(m.end, i - 1));
  }
}

/// The parameter lists of the redirecting factories in [body]: the fields of
/// a freezed class.
Iterable<String> _freezedFields(String body) sync* {
  final factory = RegExp(r'factory\b\s*[\w.]*\s*\(');
  for (final m in factory.allMatches(body)) {
    var depth = 1;
    var i = m.end;
    while (i < body.length && depth > 0) {
      final c = body[i++];
      if (c == '(') depth++;
      if (c == ')') depth--;
    }
    if (RegExp(r'^\s*=\s*\w').hasMatch(body.substring(i))) {
      yield body.substring(m.end, i - 1);
    }
  }
}

/// The names of the classes in [source] that keep a mutable collection.
List<String> _offenders(String source) {
  final code = _withoutComments(source);
  final found = <String>[];
  for (final (annotations, name, body) in _classes(code)) {
    if (_allowed.containsKey(name)) continue;
    final isFreezed = RegExp(r'@[Ff]reezed\b').hasMatch(annotations);
    final isDto = body.contains('fromJson(');
    final isValue =
        annotations.contains('@immutable') ||
        RegExp(r'(?:factory|new)\s+_internal\b').hasMatch(body);
    final mutable = isFreezed
        ? !isDto && _freezedFields(body).any(_mutableCollection.hasMatch)
        : isValue &&
              RegExp(
                r'^\s*final\s+(?:List|Set|Map|Iterable)<',
                multiLine: true,
              ).hasMatch(body);
    if (mutable) found.add(name);
  }
  return found;
}

void main() {
  final files = _sources();

  test('the scan finds the source tree (guards against a vacuous pass)', () {
    expect(files.length, greaterThan(150));
  });

  test('the scanner flags what it should, and nothing else', () {
    expect(
      _offenders(r'''
@Freezed(copyWith: false)
abstract class Tags with _$Tags {
  const factory _internal(List<String> tags) = _Tags;
}'''),
      ['Tags'],
    );
    // The unnamed factory of the newer syntax: `factory(` with no space.
    expect(
      _offenders(r'''
@freezed
abstract class Message with _$Message {
  const factory({required Map<String, String> data}) = _Message;
}'''),
      ['Message'],
    );
    expect(
      _offenders(r'''
@freezed
sealed class State with _$State {
  const factory loaded({required Map<String, int> counts}) = Loaded;
  const factory empty() = Empty;
}'''),
      ['State'],
    );
    expect(
      _offenders('''
@immutable
final class Palette {
  const Palette._internal(this.colors);
  final List<int> colors;
}'''),
      ['Palette'],
    );
    expect(
      _offenders(r'''
@Freezed(copyWith: false)
abstract class Tags with _$Tags {
  const factory _internal(IList<String> tags) = _Tags;
  static Either<F, Tags> create(List<String> input) => right(_internal(input.lock));
}'''),
      isEmpty,
      reason: 'a plain list may come in, as long as an IList is kept',
    );
    expect(
      _offenders(r'''
@freezed
abstract class PostDto with _$PostDto {
  const factory PostDto({required List<String> tags}) = _PostDto;
  factory PostDto.fromJson(Map<String, dynamic> json) => _$PostDtoFromJson(json);
}'''),
      isEmpty,
      reason: 'a DTO keeps the wire format',
    );
    expect(
      _offenders('''
class Picker extends StatelessWidget {
  const Picker({required this.values});
  final List<int> values;
}'''),
      isEmpty,
      reason: 'a widget is not a value',
    );
  });

  test('value types keep IList, ISet, IMap or NonEmptyList', () {
    final offenders = [
      for (final f in files)
        for (final name in _offenders(f.readAsStringSync()))
          '$name (${f.path})',
    ];
    expect(
      offenders,
      isEmpty,
      reason:
          'Keep the collection as an IList / ISet / IMap '
          '(fast_immutable_collections) or a NonEmptyList, built with '
          '`.lock` from what `create` was given: it is a copy, cannot be '
          'changed in place, and compares by its elements.\n'
          '${offenders.join('\n')}',
    );
  });

  test("freezed's unmodifiable collections are never turned off", () {
    final offenders = [
      for (final f in [
        ...files,
        for (final root in [
          '.',
          ...Directory('packages').listSync().map((d) => d.path),
        ])
          if (File('$root/build.yaml').existsSync()) File('$root/build.yaml'),
      ])
        if (RegExp(r'make_?[cC]ollections_?[uU]nmodifiable\s*:\s*false')
            .hasMatch(f.readAsStringSync()))
          f.path,
    ];
    expect(
      offenders,
      isEmpty,
      reason:
          'Without it a freezed List field is the very list the caller '
          'passed in, and changes when they change it.',
    );
  });
}
