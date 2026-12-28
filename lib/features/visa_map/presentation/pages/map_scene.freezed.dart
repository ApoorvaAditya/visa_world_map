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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SceneToday value)?  today,TResult Function( SceneCountry value)?  country,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today(_that);case SceneCountry() when country != null:
return country(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SceneToday value)  today,required TResult Function( SceneCountry value)  country,}){
final _that = this;
switch (_that) {
case SceneToday():
return today(_that);case SceneCountry():
return country(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SceneToday value)?  today,TResult? Function( SceneCountry value)?  country,}){
final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today(_that);case SceneCountry() when country != null:
return country(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  today,TResult Function( PlaceCode code)?  country,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today();case SceneCountry() when country != null:
return country(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  today,required TResult Function( PlaceCode code)  country,}) {final _that = this;
switch (_that) {
case SceneToday():
return today();case SceneCountry():
return country(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  today,TResult? Function( PlaceCode code)?  country,}) {final _that = this;
switch (_that) {
case SceneToday() when today != null:
return today();case SceneCountry() when country != null:
return country(_that.code);case _:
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

// dart format on
