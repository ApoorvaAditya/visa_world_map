// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Place {

 PlaceCode get code;/// Two-letter code of its flag, when it has one of its own.
 Option<String> get flag;/// Extra names to find it by, besides its name in the app's language.
 List<String> get searchNames;/// Whether it issues passports, visas and residence permits.
 bool get issuesDocuments;
/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceCopyWith<Place> get copyWith => _$PlaceCopyWithImpl<Place>(this as Place, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Place;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Place&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.flag, _this.flag) || other.flag == _this.flag)&&const DeepCollectionEquality().equals(other.searchNames, _this.searchNames)&&(identical(other.issuesDocuments, _this.issuesDocuments) || other.issuesDocuments == _this.issuesDocuments));
}


@override
int get hashCode {
  final _this = this as Place;
  return Object.hash(runtimeType,_this.code,_this.flag,const DeepCollectionEquality().hash(_this.searchNames),_this.issuesDocuments);
}

@override
String toString() {
  final _this = this as Place;
  return 'Place(code: ${_this.code}, flag: ${_this.flag}, searchNames: ${_this.searchNames}, issuesDocuments: ${_this.issuesDocuments})';
}


}

/// @nodoc
abstract mixin class $PlaceCopyWith<$Res>  {
  factory $PlaceCopyWith(Place value, $Res Function(Place) _then) = _$PlaceCopyWithImpl;
@useResult
$Res call({
 PlaceCode code, Option<String> flag, List<String> searchNames, bool issuesDocuments
});




}
/// @nodoc
class _$PlaceCopyWithImpl<$Res>
    implements $PlaceCopyWith<$Res> {
  _$PlaceCopyWithImpl(this._self, this._then);

  final Place _self;
  final $Res Function(Place) _then;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? flag = null,Object? searchNames = null,Object? issuesDocuments = null,}) {
  return _then(Place(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PlaceCode,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as Option<String>,searchNames: null == searchNames ? _self.searchNames : searchNames // ignore: cast_nullable_to_non_nullable
as List<String>,issuesDocuments: null == issuesDocuments ? _self.issuesDocuments : issuesDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Place].
extension PlacePatterns on Place {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Place value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Place() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Place value)  $default,){
final _that = this;
switch (_that) {
case _Place():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Place value)?  $default,){
final _that = this;
switch (_that) {
case _Place() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceCode code,  Option<String> flag,  List<String> searchNames,  bool issuesDocuments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Place() when $default != null:
return $default(_that.code,_that.flag,_that.searchNames,_that.issuesDocuments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceCode code,  Option<String> flag,  List<String> searchNames,  bool issuesDocuments)  $default,) {final _that = this;
switch (_that) {
case _Place():
return $default(_that.code,_that.flag,_that.searchNames,_that.issuesDocuments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceCode code,  Option<String> flag,  List<String> searchNames,  bool issuesDocuments)?  $default,) {final _that = this;
switch (_that) {
case _Place() when $default != null:
return $default(_that.code,_that.flag,_that.searchNames,_that.issuesDocuments);case _:
  return null;

}
}

}

/// @nodoc


class _Place implements Place {
  const _Place({required this.code, required this.flag, required  List<String> searchNames, required this.issuesDocuments}): _searchNames = searchNames;
  

@override final  PlaceCode code;
/// Two-letter code of its flag, when it has one of its own.
@override final  Option<String> flag;
/// Extra names to find it by, besides its name in the app's language.
 final  List<String> _searchNames;
/// Extra names to find it by, besides its name in the app's language.
@override List<String> get searchNames {
  if (_searchNames is EqualUnmodifiableListView) return _searchNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchNames);
}

/// Whether it issues passports, visas and residence permits.
@override final  bool issuesDocuments;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceCopyWith<_Place> get copyWith => __$PlaceCopyWithImpl<_Place>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Place&&(identical(other.code, code) || other.code == code)&&(identical(other.flag, flag) || other.flag == flag)&&const DeepCollectionEquality().equals(other.searchNames, _searchNames)&&(identical(other.issuesDocuments, issuesDocuments) || other.issuesDocuments == issuesDocuments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,flag,const DeepCollectionEquality().hash(_searchNames),issuesDocuments);
}

@override
String toString() {
    return 'Place(code: $code, flag: $flag, searchNames: $searchNames, issuesDocuments: $issuesDocuments)';
}


}

/// @nodoc
abstract mixin class _$PlaceCopyWith<$Res> implements $PlaceCopyWith<$Res> {
  factory _$PlaceCopyWith(_Place value, $Res Function(_Place) _then) = __$PlaceCopyWithImpl;
@override @useResult
$Res call({
 PlaceCode code, Option<String> flag, List<String> searchNames, bool issuesDocuments
});




}
/// @nodoc
class __$PlaceCopyWithImpl<$Res>
    implements _$PlaceCopyWith<$Res> {
  __$PlaceCopyWithImpl(this._self, this._then);

  final _Place _self;
  final $Res Function(_Place) _then;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? flag = null,Object? searchNames = null,Object? issuesDocuments = null,}) {
  return _then(_Place(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PlaceCode,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as Option<String>,searchNames: null == searchNames ? _self._searchNames : searchNames // ignore: cast_nullable_to_non_nullable
as List<String>,issuesDocuments: null == issuesDocuments ? _self.issuesDocuments : issuesDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
