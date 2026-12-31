// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_friend.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddFriendParams {

 FriendName get name; NonEmptyList<TravelDocument> get documents;
/// Create a copy of AddFriendParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddFriendParamsCopyWith<AddFriendParams> get copyWith => _$AddFriendParamsCopyWithImpl<AddFriendParams>(this as AddFriendParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddFriendParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddFriendParams&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.documents, _this.documents) || other.documents == _this.documents));
}


@override
int get hashCode {
  final _this = this as AddFriendParams;
  return Object.hash(runtimeType,_this.name,_this.documents);
}

@override
String toString() {
  final _this = this as AddFriendParams;
  return 'AddFriendParams(name: ${_this.name}, documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $AddFriendParamsCopyWith<$Res>  {
  factory $AddFriendParamsCopyWith(AddFriendParams value, $Res Function(AddFriendParams) _then) = _$AddFriendParamsCopyWithImpl;
@useResult
$Res call({
 FriendName name, NonEmptyList<TravelDocument> documents
});




}
/// @nodoc
class _$AddFriendParamsCopyWithImpl<$Res>
    implements $AddFriendParamsCopyWith<$Res> {
  _$AddFriendParamsCopyWithImpl(this._self, this._then);

  final AddFriendParams _self;
  final $Res Function(AddFriendParams) _then;

/// Create a copy of AddFriendParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? documents = null,}) {
  return _then(AddFriendParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as FriendName,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as NonEmptyList<TravelDocument>,
  ));
}

}


/// Adds pattern-matching-related methods to [AddFriendParams].
extension AddFriendParamsPatterns on AddFriendParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddFriendParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddFriendParams() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddFriendParams value)  $default,){
final _that = this;
switch (_that) {
case _AddFriendParams():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddFriendParams value)?  $default,){
final _that = this;
switch (_that) {
case _AddFriendParams() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FriendName name,  NonEmptyList<TravelDocument> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddFriendParams() when $default != null:
return $default(_that.name,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FriendName name,  NonEmptyList<TravelDocument> documents)  $default,) {final _that = this;
switch (_that) {
case _AddFriendParams():
return $default(_that.name,_that.documents);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FriendName name,  NonEmptyList<TravelDocument> documents)?  $default,) {final _that = this;
switch (_that) {
case _AddFriendParams() when $default != null:
return $default(_that.name,_that.documents);case _:
  return null;

}
}

}

/// @nodoc


class _AddFriendParams implements AddFriendParams {
  const _AddFriendParams({required this.name, required this.documents});
  

@override final  FriendName name;
@override final  NonEmptyList<TravelDocument> documents;

/// Create a copy of AddFriendParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddFriendParamsCopyWith<_AddFriendParams> get copyWith => __$AddFriendParamsCopyWithImpl<_AddFriendParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddFriendParams&&(identical(other.name, name) || other.name == name)&&(identical(other.documents, documents) || other.documents == documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,documents);
}

@override
String toString() {
    return 'AddFriendParams(name: $name, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$AddFriendParamsCopyWith<$Res> implements $AddFriendParamsCopyWith<$Res> {
  factory _$AddFriendParamsCopyWith(_AddFriendParams value, $Res Function(_AddFriendParams) _then) = __$AddFriendParamsCopyWithImpl;
@override @useResult
$Res call({
 FriendName name, NonEmptyList<TravelDocument> documents
});




}
/// @nodoc
class __$AddFriendParamsCopyWithImpl<$Res>
    implements _$AddFriendParamsCopyWith<$Res> {
  __$AddFriendParamsCopyWithImpl(this._self, this._then);

  final _AddFriendParams _self;
  final $Res Function(_AddFriendParams) _then;

/// Create a copy of AddFriendParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? documents = null,}) {
  return _then(_AddFriendParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as FriendName,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as NonEmptyList<TravelDocument>,
  ));
}


}

// dart format on
