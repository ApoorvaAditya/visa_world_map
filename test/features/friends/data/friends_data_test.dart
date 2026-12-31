import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:share_plus/share_plus.dart';
import 'package:visa_world_map/features/friends/data/datasources/friends_local_data_source_impl.dart';
import 'package:visa_world_map/features/friends/data/repositories/friends_repository_impl.dart';
import 'package:visa_world_map/features/friends/data/repositories/system_pasteboard.dart';
import 'package:visa_world_map/features/friends/data/repositories/system_text_sharer.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

class _MockShare extends Mock implements SharePlus;

void main() {
  late FakeStorage storage;
  late FriendsRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    repository = FriendsRepositoryImpl(
      FriendsLocalDataSourceImpl(storage),
      SilentLogger(),
    );
  });

  final friends = friendsOf([
    friendOf('Amy', [
      passportOf('IND'),
      visaOf('USA'),
      transitVisaOf('CAN'),
      permitOf('DEU'),
      permanentPermitOf('NZL'),
    ]),
    friendOf('Bo', [passportOf('USA')]),
  ]);

  Future<Either<FriendsFailure, Friends>> stored(String raw) async {
    final _ = await storage.write(FriendsLocalDataSourceImpl.key, raw);
    return await repository.getFriends();
  }

  test('has no friends at first', () async {
    expect(
      await repository.getFriends(),
      right<FriendsFailure, Friends>(Friends.none),
    );
  });

  test('keeps what was saved', () async {
    expect(
      await repository.saveFriends(friends),
      right<FriendsFailure, Unit>(unit),
    );
    expect(
      await repository.getFriends(),
      right<FriendsFailure, Friends>(friends),
    );
  });

  String friend(String name, {String documents = '', String id = '1'}) =>
      '{"id":"00000000-0000-4000-8000-00000000000$id","name":"$name",'
      '"documents":{"documents":[$documents]}}';
  const passport =
      '{"id":"00000000-0000-4000-8000-000000000009","kind":"passport",'
      '"issuer":"IND","issued":"2023-01-01","expiry":"2033-01-01"}';

  for (final (name, raw) in [
    ('no JSON', 'nonsense'),
    ('another shape', '{"friends":1}'),
    ('a friend without documents', '{"friends":[${friend('Amy')}]}'),
    ('a blank name', '{"friends":[${friend(' ', documents: passport)}]}'),
    (
      'a name twice',
      '{"friends":[${friend('Amy', documents: passport)},'
          '${friend('amy', documents: passport, id: '2')}]}',
    ),
  ]) {
    test('says that $name is corrupted', () async {
      expect(
        await stored(raw),
        left<FriendsFailure, Friends>(const FriendsFailure.corruptedData()),
      );
    });
  }

  test('reports storage that fails', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    expect(
      await repository.getFriends(),
      left<FriendsFailure, Friends>(const FriendsFailure.storage()),
    );
    expect(
      await repository.saveFriends(friends),
      left<FriendsFailure, Unit>(const FriendsFailure.storage()),
    );
  });

  group('SystemTextSharer', () {
    late _MockShare share;
    late SystemTextSharer sharer;

    setUpAll(() => registerFallbackValue(ShareParams(text: 'x')));
    setUp(() {
      share = _MockShare();
      sharer = SystemTextSharer(share, SilentLogger());
    });

    ShareParams sent() =>
        verify(() => share.share(captureAny())).captured.single as ShareParams;

    test('opens the share sheet where it was asked for', () async {
      when(() => share.share(any())).thenAnswer(
        (_) async => const ShareResult('', ShareResultStatus.dismissed),
      );
      expect(
        await sharer.share(
          'code',
          from: const Some((left: 1, top: 2, width: 3, height: 4)),
        ),
        right<ExchangeFailure, Unit>(unit),
      );
      final params = sent();
      expect(params.text, 'code');
      expect(params.sharePositionOrigin, const Rect.fromLTWH(1, 2, 3, 4));
    });

    test('does without a place', () async {
      when(() => share.share(any())).thenAnswer(
        (_) async => const ShareResult('', ShareResultStatus.success),
      );
      final _ = await sharer.share('code', from: const None());
      expect(sent().sharePositionOrigin, isNull);
    });

    test('reports a failure', () async {
      when(() => share.share(any())).thenThrow(PlatformException(code: 'no'));
      expect(
        await sharer.share('code', from: const None()),
        left<ExchangeFailure, Unit>(const ExchangeFailure.sharing()),
      );
    });
  });

  group('SystemPasteboard', () {
    final pasteboard = SystemPasteboard(SilentLogger());

    void answer(Future<Object?> Function() data) {
      final messenger =
          TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
            ..setMockMethodCallHandler(SystemChannels.platform, (_) => data());
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
    }

    test('reads what was copied', () async {
      answer(() async => {'text': 'hi'});
      final read = await pasteboard.read();
      expect(read.toNullable(), const Some('hi'));
    });

    test('has nothing when nothing was copied', () async {
      answer(() async => null);
      final read = await pasteboard.read();
      expect(read.toNullable(), const None());
    });

    test('reports a clipboard that says no', () async {
      answer(() => throw PlatformException(code: 'denied'));
      final read = await pasteboard.read();
      expect(read.getLeft(), const Some(ExchangeFailure.clipboard()));
    });
  });
}
