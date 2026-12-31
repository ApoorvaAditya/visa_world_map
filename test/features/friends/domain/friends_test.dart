import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';

void main() {
  group('FriendName', () {
    test('is trimmed', () {
      expect(friendNameOf('  Amy \n').value, 'Amy');
    });

    test('is not empty', () {
      expect(FriendName.create('   ').isLeft(), isTrue);
    });

    test('has at most 40 characters, counting an emoji once', () {
      expect(FriendName.create('a' * 40).isRight(), isTrue);
      expect(FriendName.create('a' * 41).isLeft(), isTrue);
      expect(FriendName.create('🌍' * 40).isRight(), isTrue);
    });

    test('matches whatever the case', () {
      expect(friendNameOf('Amy').matches(friendNameOf('aMY')), isTrue);
      expect(friendNameOf('Amy').matches(friendNameOf('Bo')), isFalse);
    });
  });

  group('Friends', () {
    final amy = friendOf('Amy', [passportOf('IND')]);
    final bo = friendOf('Bo', [passportOf('USA')]);

    test('cannot hold a name or an id twice', () {
      expect(Friends.fromList([amy, bo]).isSome(), isTrue);
      final shouting = amy.copyWith(
        id: idOf('other'),
        name: friendNameOf('AMY'),
      );
      expect(Friends.fromList([amy, shouting]), const None());
      expect(Friends.fromList([amy, bo.copyWith(id: amy.id)]), const None());
    });

    test('adding a new name puts the friend last', () {
      expect(Friends.none.adding(amy).adding(bo).all, [amy, bo]);
    });

    test('adding a known name replaces the documents in place', () {
      final again = friendOf('amy', [
        passportOf('MEX'),
      ]).copyWith(id: idOf('another'));
      final friends = friendsOf([amy, bo]).adding(again);
      expect(friends.all, [again.copyWith(id: amy.id), bo]);
    });

    test('are found by id and name, and removed by id', () {
      final friends = friendsOf([amy, bo]);
      expect(friends.withId(bo.id), Some(bo));
      expect(friends.withId(idOf('nobody')), const None());
      expect(friends.named(friendNameOf('AMY')), Some(amy));
      expect(friends.without(amy.id).all, [bo]);
    });

    test('gives those of some ids, in their own order', () {
      final friends = friendsOf([amy, bo]);
      expect(friends.withIds({bo.id, amy.id, idOf('nobody')}.lock), [amy, bo]);
    });

    test('takes a list of its own', () {
      final list = [amy];
      final friends = friendsOf(list);
      list.add(bo);
      expect(friends.all, [amy]);
    });

    test('ids are unique ids', () => expect(amy.id, isA<UniqueId>()));
  });
}
