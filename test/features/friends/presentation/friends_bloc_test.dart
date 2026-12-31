import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';

void main() {
  final amy = friendOf('Amy', [passportOf('IND')]);
  const storage = FriendsFailure.storage();
  final name = friendNameOf('Amy');
  final documents = NonEmptyList.of<TravelDocument>(passportOf('IND'));

  late MemoryFriendsRepository repository;
  setUp(() => repository = MemoryFriendsRepository(Friends.none));

  FriendsBloc build() => friendsBlocOn(repository);

  blocTest<FriendsBloc, FriendsState>(
    'loads the friends',
    setUp: () => repository.friends = friendsOf([amy]),
    build: build,
    act: (bloc) => bloc.add(const FriendsEvent.started()),
    expect: () => [
      FriendsState.ready(friendsOf([amy])),
    ],
  );

  blocTest<FriendsBloc, FriendsState>(
    'says when they cannot be loaded',
    setUp: () => repository.readFailure = const Some(storage),
    build: build,
    act: (bloc) => bloc.add(const FriendsEvent.started()),
    expect: () => [
      const FriendsState.ready(Friends.none, failure: Some(storage)),
    ],
  );

  blocTest<FriendsBloc, FriendsState>(
    'adds a friend and says who',
    build: build,
    act: (bloc) => bloc.add(FriendsEvent.added(name, documents)),
    skip: 1,
    verify: (bloc) {
      final added = repository.friends.all.single;
      expect(
        bloc.state,
        FriendsState.ready(repository.friends, added: Some(added.id)),
      );
    },
  );

  blocTest<FriendsBloc, FriendsState>(
    'keeps what it had when adding fails',
    setUp: () => repository.saveFailure = const Some(storage),
    build: build,
    act: (bloc) => bloc.add(FriendsEvent.added(name, documents)),
    expect: () => [
      const FriendsState.ready(Friends.none),
      const FriendsState.ready(Friends.none, failure: Some(storage)),
    ],
  );

  blocTest<FriendsBloc, FriendsState>(
    'removes a friend at once, and puts them back if that fails',
    setUp: () => repository
      ..friends = friendsOf([amy])
      ..saveFailure = const Some(storage),
    build: build,
    seed: () => FriendsState.ready(friendsOf([amy])),
    act: (bloc) => bloc.add(FriendsEvent.deleted(amy.id)),
    expect: () => [
      const FriendsState.ready(Friends.none),
      FriendsState.ready(friendsOf([amy]), failure: const Some(storage)),
    ],
  );

  blocTest<FriendsBloc, FriendsState>(
    'removes a friend',
    setUp: () => repository.friends = friendsOf([amy]),
    build: build,
    seed: () => FriendsState.ready(friendsOf([amy])),
    act: (bloc) => bloc.add(FriendsEvent.deleted(amy.id)),
    expect: () => [const FriendsState.ready(Friends.none)],
  );
}
