// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FriendsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsEvent()';
}


}

/// @nodoc
class $FriendsEventCopyWith<$Res>  {
$FriendsEventCopyWith(FriendsEvent _, $Res Function(FriendsEvent) __);
}


/// Adds pattern-matching-related methods to [FriendsEvent].
extension FriendsEventPatterns on FriendsEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FriendsStarted value)?  started,TResult Function( FriendsAdded value)?  added,TResult Function( FriendsDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FriendsStarted() when started != null:
return started(_that);case FriendsAdded() when added != null:
return added(_that);case FriendsDeleted() when deleted != null:
return deleted(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FriendsStarted value)  started,required TResult Function( FriendsAdded value)  added,required TResult Function( FriendsDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case FriendsStarted():
return started(_that);case FriendsAdded():
return added(_that);case FriendsDeleted():
return deleted(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FriendsStarted value)?  started,TResult? Function( FriendsAdded value)?  added,TResult? Function( FriendsDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case FriendsStarted() when started != null:
return started(_that);case FriendsAdded() when added != null:
return added(_that);case FriendsDeleted() when deleted != null:
return deleted(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( FriendName name,  NonEmptyList<TravelDocument> documents)?  added,TResult Function( UniqueId id)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FriendsStarted() when started != null:
return started();case FriendsAdded() when added != null:
return added(_that.name,_that.documents);case FriendsDeleted() when deleted != null:
return deleted(_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( FriendName name,  NonEmptyList<TravelDocument> documents)  added,required TResult Function( UniqueId id)  deleted,}) {final _that = this;
switch (_that) {
case FriendsStarted():
return started();case FriendsAdded():
return added(_that.name,_that.documents);case FriendsDeleted():
return deleted(_that.id);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( FriendName name,  NonEmptyList<TravelDocument> documents)?  added,TResult? Function( UniqueId id)?  deleted,}) {final _that = this;
switch (_that) {
case FriendsStarted() when started != null:
return started();case FriendsAdded() when added != null:
return added(_that.name,_that.documents);case FriendsDeleted() when deleted != null:
return deleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class FriendsStarted implements FriendsEvent {
  const FriendsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsEvent.started()';
}


}




/// @nodoc


class FriendsAdded implements FriendsEvent {
  const FriendsAdded(this.name, this.documents);
  

 final  FriendName name;
 final  NonEmptyList<TravelDocument> documents;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendsAddedCopyWith<FriendsAdded> get copyWith => _$FriendsAddedCopyWithImpl<FriendsAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsAdded&&(identical(other.name, name) || other.name == name)&&(identical(other.documents, documents) || other.documents == documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,documents);
}

@override
String toString() {
    return 'FriendsEvent.added(name: $name, documents: $documents)';
}


}

/// @nodoc
abstract mixin class $FriendsAddedCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $FriendsAddedCopyWith(FriendsAdded value, $Res Function(FriendsAdded) _then) = _$FriendsAddedCopyWithImpl;
@useResult
$Res call({
 FriendName name, NonEmptyList<TravelDocument> documents
});




}
/// @nodoc
class _$FriendsAddedCopyWithImpl<$Res>
    implements $FriendsAddedCopyWith<$Res> {
  _$FriendsAddedCopyWithImpl(this._self, this._then);

  final FriendsAdded _self;
  final $Res Function(FriendsAdded) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? documents = null,}) {
  return _then(FriendsAdded(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as FriendName,null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as NonEmptyList<TravelDocument>,
  ));
}


}

/// @nodoc


class FriendsDeleted implements FriendsEvent {
  const FriendsDeleted(this.id);
  

 final  UniqueId id;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendsDeletedCopyWith<FriendsDeleted> get copyWith => _$FriendsDeletedCopyWithImpl<FriendsDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'FriendsEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $FriendsDeletedCopyWith<$Res> implements $FriendsEventCopyWith<$Res> {
  factory $FriendsDeletedCopyWith(FriendsDeleted value, $Res Function(FriendsDeleted) _then) = _$FriendsDeletedCopyWithImpl;
@useResult
$Res call({
 UniqueId id
});




}
/// @nodoc
class _$FriendsDeletedCopyWithImpl<$Res>
    implements $FriendsDeletedCopyWith<$Res> {
  _$FriendsDeletedCopyWithImpl(this._self, this._then);

  final FriendsDeleted _self;
  final $Res Function(FriendsDeleted) _then;

/// Create a copy of FriendsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(FriendsDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,
  ));
}


}

/// @nodoc
mixin _$FriendsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsState()';
}


}

/// @nodoc
class $FriendsStateCopyWith<$Res>  {
$FriendsStateCopyWith(FriendsState _, $Res Function(FriendsState) __);
}


/// Adds pattern-matching-related methods to [FriendsState].
extension FriendsStatePatterns on FriendsState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FriendsInitial value)?  initial,TResult Function( FriendsReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FriendsInitial() when initial != null:
return initial(_that);case FriendsReady() when ready != null:
return ready(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FriendsInitial value)  initial,required TResult Function( FriendsReady value)  ready,}){
final _that = this;
switch (_that) {
case FriendsInitial():
return initial(_that);case FriendsReady():
return ready(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FriendsInitial value)?  initial,TResult? Function( FriendsReady value)?  ready,}){
final _that = this;
switch (_that) {
case FriendsInitial() when initial != null:
return initial(_that);case FriendsReady() when ready != null:
return ready(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( Friends friends,  Option<FriendsFailure> failure,  Option<UniqueId> added)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FriendsInitial() when initial != null:
return initial();case FriendsReady() when ready != null:
return ready(_that.friends,_that.failure,_that.added);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( Friends friends,  Option<FriendsFailure> failure,  Option<UniqueId> added)  ready,}) {final _that = this;
switch (_that) {
case FriendsInitial():
return initial();case FriendsReady():
return ready(_that.friends,_that.failure,_that.added);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( Friends friends,  Option<FriendsFailure> failure,  Option<UniqueId> added)?  ready,}) {final _that = this;
switch (_that) {
case FriendsInitial() when initial != null:
return initial();case FriendsReady() when ready != null:
return ready(_that.friends,_that.failure,_that.added);case _:
  return null;

}
}

}

/// @nodoc


class FriendsInitial extends FriendsState {
  const FriendsInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsState.initial()';
}


}




/// @nodoc


class FriendsReady extends FriendsState {
  const FriendsReady(this.friends, {this.failure = const None(), this.added = const None()}): super._();
  

 final  Friends friends;
@JsonKey() final  Option<FriendsFailure> failure;
@JsonKey() final  Option<UniqueId> added;

/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendsReadyCopyWith<FriendsReady> get copyWith => _$FriendsReadyCopyWithImpl<FriendsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsReady&&(identical(other.friends, friends) || other.friends == friends)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.added, added) || other.added == added));
}


@override
int get hashCode {
    return Object.hash(runtimeType,friends,failure,added);
}

@override
String toString() {
    return 'FriendsState.ready(friends: $friends, failure: $failure, added: $added)';
}


}

/// @nodoc
abstract mixin class $FriendsReadyCopyWith<$Res> implements $FriendsStateCopyWith<$Res> {
  factory $FriendsReadyCopyWith(FriendsReady value, $Res Function(FriendsReady) _then) = _$FriendsReadyCopyWithImpl;
@useResult
$Res call({
 Friends friends, Option<FriendsFailure> failure, Option<UniqueId> added
});




}
/// @nodoc
class _$FriendsReadyCopyWithImpl<$Res>
    implements $FriendsReadyCopyWith<$Res> {
  _$FriendsReadyCopyWithImpl(this._self, this._then);

  final FriendsReady _self;
  final $Res Function(FriendsReady) _then;

/// Create a copy of FriendsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? friends = null,Object? failure = null,Object? added = null,}) {
  return _then(FriendsReady(
null == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as Friends,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<FriendsFailure>,added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as Option<UniqueId>,
  ));
}


}

// dart format on
