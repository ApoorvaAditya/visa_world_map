// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoritesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FavoritesEvent()';
}


}

/// @nodoc
class $FavoritesEventCopyWith<$Res>  {
$FavoritesEventCopyWith(FavoritesEvent _, $Res Function(FavoritesEvent) __);
}


/// Adds pattern-matching-related methods to [FavoritesEvent].
extension FavoritesEventPatterns on FavoritesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FavoritesStarted value)?  started,TResult Function( FavoritesToggled value)?  toggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FavoritesStarted() when started != null:
return started(_that);case FavoritesToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FavoritesStarted value)  started,required TResult Function( FavoritesToggled value)  toggled,}){
final _that = this;
switch (_that) {
case FavoritesStarted():
return started(_that);case FavoritesToggled():
return toggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FavoritesStarted value)?  started,TResult? Function( FavoritesToggled value)?  toggled,}){
final _that = this;
switch (_that) {
case FavoritesStarted() when started != null:
return started(_that);case FavoritesToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( PlaceCode code)?  toggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FavoritesStarted() when started != null:
return started();case FavoritesToggled() when toggled != null:
return toggled(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( PlaceCode code)  toggled,}) {final _that = this;
switch (_that) {
case FavoritesStarted():
return started();case FavoritesToggled():
return toggled(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( PlaceCode code)?  toggled,}) {final _that = this;
switch (_that) {
case FavoritesStarted() when started != null:
return started();case FavoritesToggled() when toggled != null:
return toggled(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class FavoritesStarted implements FavoritesEvent {
  const FavoritesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FavoritesEvent.started()';
}


}




/// @nodoc


class FavoritesToggled implements FavoritesEvent {
  const FavoritesToggled(this.code);
  

 final  PlaceCode code;

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesToggledCopyWith<FavoritesToggled> get copyWith => _$FavoritesToggledCopyWithImpl<FavoritesToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesToggled&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'FavoritesEvent.toggled(code: $code)';
}


}

/// @nodoc
abstract mixin class $FavoritesToggledCopyWith<$Res> implements $FavoritesEventCopyWith<$Res> {
  factory $FavoritesToggledCopyWith(FavoritesToggled value, $Res Function(FavoritesToggled) _then) = _$FavoritesToggledCopyWithImpl;
@useResult
$Res call({
 PlaceCode code
});




}
/// @nodoc
class _$FavoritesToggledCopyWithImpl<$Res>
    implements $FavoritesToggledCopyWith<$Res> {
  _$FavoritesToggledCopyWithImpl(this._self, this._then);

  final FavoritesToggled _self;
  final $Res Function(FavoritesToggled) _then;

/// Create a copy of FavoritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(FavoritesToggled(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PlaceCode,
  ));
}


}

/// @nodoc
mixin _$FavoritesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FavoritesState()';
}


}

/// @nodoc
class $FavoritesStateCopyWith<$Res>  {
$FavoritesStateCopyWith(FavoritesState _, $Res Function(FavoritesState) __);
}


/// Adds pattern-matching-related methods to [FavoritesState].
extension FavoritesStatePatterns on FavoritesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FavoritesInitial value)?  initial,TResult Function( FavoritesReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FavoritesInitial() when initial != null:
return initial(_that);case FavoritesReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FavoritesInitial value)  initial,required TResult Function( FavoritesReady value)  ready,}){
final _that = this;
switch (_that) {
case FavoritesInitial():
return initial(_that);case FavoritesReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FavoritesInitial value)?  initial,TResult? Function( FavoritesReady value)?  ready,}){
final _that = this;
switch (_that) {
case FavoritesInitial() when initial != null:
return initial(_that);case FavoritesReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( Favorites favorites,  Option<FavoritesFailure> failure)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FavoritesInitial() when initial != null:
return initial();case FavoritesReady() when ready != null:
return ready(_that.favorites,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( Favorites favorites,  Option<FavoritesFailure> failure)  ready,}) {final _that = this;
switch (_that) {
case FavoritesInitial():
return initial();case FavoritesReady():
return ready(_that.favorites,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( Favorites favorites,  Option<FavoritesFailure> failure)?  ready,}) {final _that = this;
switch (_that) {
case FavoritesInitial() when initial != null:
return initial();case FavoritesReady() when ready != null:
return ready(_that.favorites,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class FavoritesInitial extends FavoritesState {
  const FavoritesInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FavoritesState.initial()';
}


}




/// @nodoc


class FavoritesReady extends FavoritesState {
  const FavoritesReady(this.favorites, {this.failure = const None()}): super._();
  

 final  Favorites favorites;
@JsonKey() final  Option<FavoritesFailure> failure;

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesReadyCopyWith<FavoritesReady> get copyWith => _$FavoritesReadyCopyWithImpl<FavoritesReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesReady&&(identical(other.favorites, favorites) || other.favorites == favorites)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,favorites,failure);
}

@override
String toString() {
    return 'FavoritesState.ready(favorites: $favorites, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $FavoritesReadyCopyWith<$Res> implements $FavoritesStateCopyWith<$Res> {
  factory $FavoritesReadyCopyWith(FavoritesReady value, $Res Function(FavoritesReady) _then) = _$FavoritesReadyCopyWithImpl;
@useResult
$Res call({
 Favorites favorites, Option<FavoritesFailure> failure
});


$FavoritesCopyWith<$Res> get favorites;

}
/// @nodoc
class _$FavoritesReadyCopyWithImpl<$Res>
    implements $FavoritesReadyCopyWith<$Res> {
  _$FavoritesReadyCopyWithImpl(this._self, this._then);

  final FavoritesReady _self;
  final $Res Function(FavoritesReady) _then;

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? favorites = null,Object? failure = null,}) {
  return _then(FavoritesReady(
null == favorites ? _self.favorites : favorites // ignore: cast_nullable_to_non_nullable
as Favorites,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<FavoritesFailure>,
  ));
}

/// Create a copy of FavoritesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FavoritesCopyWith<$Res> get favorites {
  
  return $FavoritesCopyWith<$Res>(_self.favorites, (value) {
    return _then(_self.copyWith(favorites: value));
  });
}
}

// dart format on
