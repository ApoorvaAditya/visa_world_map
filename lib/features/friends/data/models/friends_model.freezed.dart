// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FriendsModel {

 List<FriendModel> get friends;
/// Create a copy of FriendsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendsModelCopyWith<FriendsModel> get copyWith => _$FriendsModelCopyWithImpl<FriendsModel>(this as FriendsModel, _$identity);

  /// Serializes this FriendsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FriendsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsModel&&const DeepCollectionEquality().equals(other.friends, _this.friends));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FriendsModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.friends));
}

@override
String toString() {
  final _this = this as FriendsModel;
  return 'FriendsModel(friends: ${_this.friends})';
}


}

/// @nodoc
abstract mixin class $FriendsModelCopyWith<$Res>  {
  factory $FriendsModelCopyWith(FriendsModel value, $Res Function(FriendsModel) _then) = _$FriendsModelCopyWithImpl;
@useResult
$Res call({
 List<FriendModel> friends
});




}
/// @nodoc
class _$FriendsModelCopyWithImpl<$Res>
    implements $FriendsModelCopyWith<$Res> {
  _$FriendsModelCopyWithImpl(this._self, this._then);

  final FriendsModel _self;
  final $Res Function(FriendsModel) _then;

/// Create a copy of FriendsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? friends = null,}) {
  return _then(FriendsModel(
friends: null == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as List<FriendModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [FriendsModel].
extension FriendsModelPatterns on FriendsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendsModel value)  $default,){
final _that = this;
switch (_that) {
case _FriendsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendsModel value)?  $default,){
final _that = this;
switch (_that) {
case _FriendsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FriendModel> friends)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendsModel() when $default != null:
return $default(_that.friends);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FriendModel> friends)  $default,) {final _that = this;
switch (_that) {
case _FriendsModel():
return $default(_that.friends);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FriendModel> friends)?  $default,) {final _that = this;
switch (_that) {
case _FriendsModel() when $default != null:
return $default(_that.friends);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendsModel extends FriendsModel {
  const _FriendsModel({required  List<FriendModel> friends}): _friends = friends,super._();
  factory _FriendsModel.fromJson(Map<String, dynamic> json) => _$FriendsModelFromJson(json);

 final  List<FriendModel> _friends;
@override List<FriendModel> get friends {
  if (_friends is EqualUnmodifiableListView) return _friends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_friends);
}


/// Create a copy of FriendsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendsModelCopyWith<_FriendsModel> get copyWith => __$FriendsModelCopyWithImpl<_FriendsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendsModel&&const DeepCollectionEquality().equals(other.friends, _friends));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_friends));
}

@override
String toString() {
    return 'FriendsModel(friends: $friends)';
}


}

/// @nodoc
abstract mixin class _$FriendsModelCopyWith<$Res> implements $FriendsModelCopyWith<$Res> {
  factory _$FriendsModelCopyWith(_FriendsModel value, $Res Function(_FriendsModel) _then) = __$FriendsModelCopyWithImpl;
@override @useResult
$Res call({
 List<FriendModel> friends
});




}
/// @nodoc
class __$FriendsModelCopyWithImpl<$Res>
    implements _$FriendsModelCopyWith<$Res> {
  __$FriendsModelCopyWithImpl(this._self, this._then);

  final _FriendsModel _self;
  final $Res Function(_FriendsModel) _then;

/// Create a copy of FriendsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? friends = null,}) {
  return _then(_FriendsModel(
friends: null == friends ? _self._friends : friends // ignore: cast_nullable_to_non_nullable
as List<FriendModel>,
  ));
}


}


/// @nodoc
mixin _$FriendModel {

 String get id; String get name; TravelDocumentsModel get documents;
/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendModelCopyWith<FriendModel> get copyWith => _$FriendModelCopyWithImpl<FriendModel>(this as FriendModel, _$identity);

  /// Serializes this FriendModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FriendModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.documents, _this.documents) || other.documents == _this.documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FriendModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.documents);
}

@override
String toString() {
  final _this = this as FriendModel;
  return 'FriendModel(id: ${_this.id}, name: ${_this.name}, documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $FriendModelCopyWith<$Res>  {
  factory $FriendModelCopyWith(FriendModel value, $Res Function(FriendModel) _then) = _$FriendModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, TravelDocumentsModel documents
});


$TravelDocumentsModelCopyWith<$Res> get documents;

}
/// @nodoc
class _$FriendModelCopyWithImpl<$Res>
    implements $FriendModelCopyWith<$Res> {
  _$FriendModelCopyWithImpl(this._self, this._then);

  final FriendModel _self;
  final $Res Function(FriendModel) _then;

/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? documents = null,}) {
  return _then(FriendModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as TravelDocumentsModel,
  ));
}
/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentsModelCopyWith<$Res> get documents {
  
  return $TravelDocumentsModelCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}


/// Adds pattern-matching-related methods to [FriendModel].
extension FriendModelPatterns on FriendModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendModel value)  $default,){
final _that = this;
switch (_that) {
case _FriendModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendModel value)?  $default,){
final _that = this;
switch (_that) {
case _FriendModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  TravelDocumentsModel documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendModel() when $default != null:
return $default(_that.id,_that.name,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  TravelDocumentsModel documents)  $default,) {final _that = this;
switch (_that) {
case _FriendModel():
return $default(_that.id,_that.name,_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  TravelDocumentsModel documents)?  $default,) {final _that = this;
switch (_that) {
case _FriendModel() when $default != null:
return $default(_that.id,_that.name,_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendModel extends FriendModel {
  const _FriendModel({required this.id, required this.name, required this.documents}): super._();
  factory _FriendModel.fromJson(Map<String, dynamic> json) => _$FriendModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  TravelDocumentsModel documents;

/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendModelCopyWith<_FriendModel> get copyWith => __$FriendModelCopyWithImpl<_FriendModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.documents, documents) || other.documents == documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,documents);
}

@override
String toString() {
    return 'FriendModel(id: $id, name: $name, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$FriendModelCopyWith<$Res> implements $FriendModelCopyWith<$Res> {
  factory _$FriendModelCopyWith(_FriendModel value, $Res Function(_FriendModel) _then) = __$FriendModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, TravelDocumentsModel documents
});


@override $TravelDocumentsModelCopyWith<$Res> get documents;

}
/// @nodoc
class __$FriendModelCopyWithImpl<$Res>
    implements _$FriendModelCopyWith<$Res> {
  __$FriendModelCopyWithImpl(this._self, this._then);

  final _FriendModel _self;
  final $Res Function(_FriendModel) _then;

/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? documents = null,}) {
  return _then(_FriendModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as TravelDocumentsModel,
  ));
}

/// Create a copy of FriendModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentsModelCopyWith<$Res> get documents {
  
  return $TravelDocumentsModelCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}

// dart format on
