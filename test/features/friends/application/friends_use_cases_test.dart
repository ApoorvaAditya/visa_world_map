import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/friends/application/add_friend.dart';
import 'package:visa_world_map/features/friends/application/delete_friend.dart';
import 'package:visa_world_map/features/friends/application/friend_exchange.dart';
import 'package:visa_world_map/features/friends/application/get_friends.dart';
import 'package:visa_world_map/features/friends/data/repositories/share_codes_impl.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';

void main() {
  final amy = friendOf('Amy', [passportOf('IND')]);
  late MemoryFriendsRepository repository;
  late AddFriend add;

  setUp(() {
    repository = MemoryFriendsRepository(friendsOf([amy]));
    add = AddFriend(repository, SequentialIdGenerator());
  });

  AddFriendParams params(String name) => AddFriendParams(
    name: friendNameOf(name),
    documents: NonEmptyList.of<TravelDocument>(passportOf('USA')),
  );

  test('gets the friends', () async {
    final got = await GetFriends(repository)(const NoParams());
    expect(got.toNullable()?.all, [amy]);
  });

  test('adds a friend and says who that is', () async {
    final added = (await add(params('Bo'))).getOrElse((f) => fail('$f'));
    expect(added.friends.all.map((f) => f.name.value), ['Amy', 'Bo']);
    expect(added.id, added.friends.all.last.id);
    expect(repository.friends, added.friends);
  });

  test('keeps the id of a friend who is added again', () async {
    final added = (await add(params('AMY'))).getOrElse((f) => fail('$f'));
    expect(added.id, amy.id);
    expect(added.friends.all.single.documents.first, passportOf('USA'));
  });

  test('replaces friends that cannot be read', () async {
    repository.readFailure = const Some(FriendsFailure.corruptedData());
    final added = (await add(params('Bo'))).getOrElse((f) => fail('$f'));
    expect(added.friends.all.single.name.value, 'Bo');
  });

  test('does not overwrite friends it could not reach', () async {
    repository.readFailure = const Some(FriendsFailure.storage());
    expect((await add(params('Bo'))).isLeft(), isTrue);
    expect(repository.friends.all, [amy]);
  });

  test('deletes a friend', () async {
    final rest = await DeleteFriend(repository)(amy.id);
    expect(rest.toNullable(), Friends.none);
    repository.saveFailure = const Some(FriendsFailure.storage());
    expect((await DeleteFriend(repository)(amy.id)).isLeft(), isTrue);
  });

  test('shares a message with the code on a line of its own', () async {
    final sharer = RecordingSharer();
    final pasteboard = FakePasteboard()..content = right(const Some('copied'));
    final exchange = FriendExchange(
      ShareCodesImpl(SequentialIdGenerator()),
      sharer,
      pasteboard,
    );
    final documents = NonEmptyList.of<TravelDocument>(passportOf('IND'));
    final _ = await exchange.share(
      documents,
      message: 'Compare!',
      from: const None(),
    );
    final [message, code] = sharer.shared.single.split('\n');
    expect(message, 'Compare!');
    expect(exchange.read(code).isRight(), isTrue);
    expect((await exchange.paste()).toNullable(), const Some('copied'));
  });
}
