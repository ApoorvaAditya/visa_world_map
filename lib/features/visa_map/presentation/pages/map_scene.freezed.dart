// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_scene.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MapScene {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MapScene);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapScene()';
}


}

/// @nodoc
class $MapSceneCopyWith<$Res>  {
$MapSceneCopyWith(MapScene _, $Res Function(MapScene) __);
}


/// Adds pattern-matching-related methods to [MapScene].
extension MapScenePatterns on MapScene {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SceneToday value)?  today,TResult Function( SceneCountry value)?  country,TResult Function( SceneLater value)?  later,TResult Function( SceneWithIdea value)?  withIdea,TResult Function( SceneDocument value)?  document,TResult Function( SceneFriends value)?  friends,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today(_that);case SceneCountry() when country != null:
return country(_that);case SceneLater() when later != null:
return later(_that);case SceneWithIdea() when withIdea != null:
return withIdea(_that);case SceneDocument() when document != null:
return document(_that);case SceneFriends() when friends != null:
return friends(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SceneToday value)  today,required TResult Function( SceneCountry value)  country,required TResult Function( SceneLater value)  later,required TResult Function( SceneWithIdea value)  withIdea,required TResult Function( SceneDocument value)  document,required TResult Function( SceneFriends value)  friends,}){
final _that = this;
switch (_that) {
case SceneToday():
return today(_that);case SceneCountry():
return country(_that);case SceneLater():
return later(_that);case SceneWithIdea():
return withIdea(_that);case SceneDocument():
return document(_that);case SceneFriends():
return friends(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SceneToday value)?  today,TResult? Function( SceneCountry value)?  country,TResult? Function( SceneLater value)?  later,TResult? Function( SceneWithIdea value)?  withIdea,TResult? Function( SceneDocument value)?  document,TResult? Function( SceneFriends value)?  friends,}){
final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today(_that);case SceneCountry() when country != null:
return country(_that);case SceneLater() when later != null:
return later(_that);case SceneWithIdea() when withIdea != null:
return withIdea(_that);case SceneDocument() when document != null:
return document(_that);case SceneFriends() when friends != null:
return friends(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  today,TResult Function( PlaceCode code)?  country,TResult Function( CalendarDate date)?  later,TResult Function( IdeaKind kind,  Issuer issuer)?  withIdea,TResult Function( UniqueId id)?  document,TResult Function( ISet<UniqueId> ids)?  friends,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today();case SceneCountry() when country != null:
return country(_that.code);case SceneLater() when later != null:
return later(_that.date);case SceneWithIdea() when withIdea != null:
return withIdea(_that.kind,_that.issuer);case SceneDocument() when document != null:
return document(_that.id);case SceneFriends() when friends != null:
return friends(_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  today,required TResult Function( PlaceCode code)  country,required TResult Function( CalendarDate date)  later,required TResult Function( IdeaKind kind,  Issuer issuer)  withIdea,required TResult Function( UniqueId id)  document,required TResult Function( ISet<UniqueId> ids)  friends,}) {final _that = this;
switch (_that) {
case SceneToday():
return today();case SceneCountry():
return country(_that.code);case SceneLater():
return later(_that.date);case SceneWithIdea():
return withIdea(_that.kind,_that.issuer);case SceneDocument():
return document(_that.id);case SceneFriends():
return friends(_that.ids);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  today,TResult? Function( PlaceCode code)?  country,TResult? Function( CalendarDate date)?  later,TResult? Function( IdeaKind kind,  Issuer issuer)?  withIdea,TResult? Function( UniqueId id)?  document,TResult? Function( ISet<UniqueId> ids)?  friends,}) {final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today();case SceneCountry() when country != null:
return country(_that.code);case SceneLater() when later != null:
return later(_that.date);case SceneWithIdea() when withIdea != null:
return withIdea(_that.kind,_that.issuer);case SceneDocument() when document != null:
return document(_that.id);case SceneFriends() when friends != null:
return friends(_that.ids);case _:
  return null;

}
}

}

/// @nodoc


class SceneToday implements MapScene {
  const SceneToday();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneToday);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapScene.today()';
}


}




/// @nodoc


class SceneCountry implements MapScene {
  const SceneCountry(this.code);
  

 final  PlaceCode code;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SceneCountryCopyWith<SceneCountry> get copyWith => _$SceneCountryCopyWithImpl<SceneCountry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneCountry&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'MapScene.country(code: $code)';
}


}

/// @nodoc
abstract mixin class $SceneCountryCopyWith<$Res> implements $MapSceneCopyWith<$Res> {
  factory $SceneCountryCopyWith(SceneCountry value, $Res Function(SceneCountry) _then) = _$SceneCountryCopyWithImpl;
@useResult
$Res call({
 PlaceCode code
});




}
/// @nodoc
class _$SceneCountryCopyWithImpl<$Res>
    implements $SceneCountryCopyWith<$Res> {
  _$SceneCountryCopyWithImpl(this._self, this._then);

  final SceneCountry _self;
  final $Res Function(SceneCountry) _then;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(SceneCountry(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PlaceCode,
  ));
}


}

/// @nodoc


class SceneLater implements MapScene {
  const SceneLater(this.date);
  

 final  CalendarDate date;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SceneLaterCopyWith<SceneLater> get copyWith => _$SceneLaterCopyWithImpl<SceneLater>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneLater&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'MapScene.later(date: $date)';
}


}

/// @nodoc
abstract mixin class $SceneLaterCopyWith<$Res> implements $MapSceneCopyWith<$Res> {
  factory $SceneLaterCopyWith(SceneLater value, $Res Function(SceneLater) _then) = _$SceneLaterCopyWithImpl;
@useResult
$Res call({
 CalendarDate date
});




}
/// @nodoc
class _$SceneLaterCopyWithImpl<$Res>
    implements $SceneLaterCopyWith<$Res> {
  _$SceneLaterCopyWithImpl(this._self, this._then);

  final SceneLater _self;
  final $Res Function(SceneLater) _then;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(SceneLater(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}


}

/// @nodoc


class SceneWithIdea implements MapScene {
  const SceneWithIdea(this.kind, this.issuer);
  

 final  IdeaKind kind;
 final  Issuer issuer;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SceneWithIdeaCopyWith<SceneWithIdea> get copyWith => _$SceneWithIdeaCopyWithImpl<SceneWithIdea>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneWithIdea&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.issuer, issuer) || other.issuer == issuer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,issuer);
}

@override
String toString() {
    return 'MapScene.withIdea(kind: $kind, issuer: $issuer)';
}


}

/// @nodoc
abstract mixin class $SceneWithIdeaCopyWith<$Res> implements $MapSceneCopyWith<$Res> {
  factory $SceneWithIdeaCopyWith(SceneWithIdea value, $Res Function(SceneWithIdea) _then) = _$SceneWithIdeaCopyWithImpl;
@useResult
$Res call({
 IdeaKind kind, Issuer issuer
});


$IssuerCopyWith<$Res> get issuer;

}
/// @nodoc
class _$SceneWithIdeaCopyWithImpl<$Res>
    implements $SceneWithIdeaCopyWith<$Res> {
  _$SceneWithIdeaCopyWithImpl(this._self, this._then);

  final SceneWithIdea _self;
  final $Res Function(SceneWithIdea) _then;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? issuer = null,}) {
  return _then(SceneWithIdea(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as IdeaKind,null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as Issuer,
  ));
}

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IssuerCopyWith<$Res> get issuer {
  
  return $IssuerCopyWith<$Res>(_self.issuer, (value) {
    return _then(_self.copyWith(issuer: value));
  });
}
}

/// @nodoc


class SceneDocument implements MapScene {
  const SceneDocument(this.id);
  

 final  UniqueId id;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SceneDocumentCopyWith<SceneDocument> get copyWith => _$SceneDocumentCopyWithImpl<SceneDocument>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneDocument&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MapScene.document(id: $id)';
}


}

/// @nodoc
abstract mixin class $SceneDocumentCopyWith<$Res> implements $MapSceneCopyWith<$Res> {
  factory $SceneDocumentCopyWith(SceneDocument value, $Res Function(SceneDocument) _then) = _$SceneDocumentCopyWithImpl;
@useResult
$Res call({
 UniqueId id
});




}
/// @nodoc
class _$SceneDocumentCopyWithImpl<$Res>
    implements $SceneDocumentCopyWith<$Res> {
  _$SceneDocumentCopyWithImpl(this._self, this._then);

  final SceneDocument _self;
  final $Res Function(SceneDocument) _then;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SceneDocument(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,
  ));
}


}

/// @nodoc


class SceneFriends implements MapScene {
  const SceneFriends(this.ids);
  

 final  ISet<UniqueId> ids;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SceneFriendsCopyWith<SceneFriends> get copyWith => _$SceneFriendsCopyWithImpl<SceneFriends>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SceneFriends&&const DeepCollectionEquality().equals(other.ids, ids));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(ids));
}

@override
String toString() {
    return 'MapScene.friends(ids: $ids)';
}


}

/// @nodoc
abstract mixin class $SceneFriendsCopyWith<$Res> implements $MapSceneCopyWith<$Res> {
  factory $SceneFriendsCopyWith(SceneFriends value, $Res Function(SceneFriends) _then) = _$SceneFriendsCopyWithImpl;
@useResult
$Res call({
 ISet<UniqueId> ids
});




}
/// @nodoc
class _$SceneFriendsCopyWithImpl<$Res>
    implements $SceneFriendsCopyWith<$Res> {
  _$SceneFriendsCopyWithImpl(this._self, this._then);

  final SceneFriends _self;
  final $Res Function(SceneFriends) _then;

/// Create a copy of MapScene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(SceneFriends(
null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as ISet<UniqueId>,
  ));
}


}

// dart format on
