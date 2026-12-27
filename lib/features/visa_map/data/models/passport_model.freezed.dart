// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'passport_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PassportIndexModel {

 List<String> get passports;
/// Create a copy of PassportIndexModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassportIndexModelCopyWith<PassportIndexModel> get copyWith => _$PassportIndexModelCopyWithImpl<PassportIndexModel>(this as PassportIndexModel, _$identity);

  /// Serializes this PassportIndexModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassportIndexModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassportIndexModel&&const DeepCollectionEquality().equals(other.passports, _this.passports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassportIndexModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.passports));
}

@override
String toString() {
  final _this = this as PassportIndexModel;
  return 'PassportIndexModel(passports: ${_this.passports})';
}


}

/// @nodoc
abstract mixin class $PassportIndexModelCopyWith<$Res>  {
  factory $PassportIndexModelCopyWith(PassportIndexModel value, $Res Function(PassportIndexModel) _then) = _$PassportIndexModelCopyWithImpl;
@useResult
$Res call({
 List<String> passports
});




}
/// @nodoc
class _$PassportIndexModelCopyWithImpl<$Res>
    implements $PassportIndexModelCopyWith<$Res> {
  _$PassportIndexModelCopyWithImpl(this._self, this._then);

  final PassportIndexModel _self;
  final $Res Function(PassportIndexModel) _then;

/// Create a copy of PassportIndexModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? passports = null,}) {
  return _then(PassportIndexModel(
passports: null == passports ? _self.passports : passports // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PassportIndexModel].
extension PassportIndexModelPatterns on PassportIndexModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassportIndexModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassportIndexModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassportIndexModel value)  $default,){
final _that = this;
switch (_that) {
case _PassportIndexModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassportIndexModel value)?  $default,){
final _that = this;
switch (_that) {
case _PassportIndexModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> passports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassportIndexModel() when $default != null:
return $default(_that.passports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> passports)  $default,) {final _that = this;
switch (_that) {
case _PassportIndexModel():
return $default(_that.passports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> passports)?  $default,) {final _that = this;
switch (_that) {
case _PassportIndexModel() when $default != null:
return $default(_that.passports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassportIndexModel implements PassportIndexModel {
  const _PassportIndexModel({required  List<String> passports}): _passports = passports;
  factory _PassportIndexModel.fromJson(Map<String, dynamic> json) => _$PassportIndexModelFromJson(json);

 final  List<String> _passports;
@override List<String> get passports {
  if (_passports is EqualUnmodifiableListView) return _passports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_passports);
}


/// Create a copy of PassportIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassportIndexModelCopyWith<_PassportIndexModel> get copyWith => __$PassportIndexModelCopyWithImpl<_PassportIndexModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassportIndexModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassportIndexModel&&const DeepCollectionEquality().equals(other.passports, _passports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_passports));
}

@override
String toString() {
    return 'PassportIndexModel(passports: $passports)';
}


}

/// @nodoc
abstract mixin class _$PassportIndexModelCopyWith<$Res> implements $PassportIndexModelCopyWith<$Res> {
  factory _$PassportIndexModelCopyWith(_PassportIndexModel value, $Res Function(_PassportIndexModel) _then) = __$PassportIndexModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> passports
});




}
/// @nodoc
class __$PassportIndexModelCopyWithImpl<$Res>
    implements _$PassportIndexModelCopyWith<$Res> {
  __$PassportIndexModelCopyWithImpl(this._self, this._then);

  final _PassportIndexModel _self;
  final $Res Function(_PassportIndexModel) _then;

/// Create a copy of PassportIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passports = null,}) {
  return _then(_PassportIndexModel(
passports: null == passports ? _self._passports : passports // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PassportModel {

 SourceModel get source; List<RequirementModel> get requirements; List<PerkModel> get perks;
/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassportModelCopyWith<PassportModel> get copyWith => _$PassportModelCopyWithImpl<PassportModel>(this as PassportModel, _$identity);

  /// Serializes this PassportModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassportModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassportModel&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.requirements, _this.requirements)&&const DeepCollectionEquality().equals(other.perks, _this.perks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassportModel;
  return Object.hash(runtimeType,_this.source,const DeepCollectionEquality().hash(_this.requirements),const DeepCollectionEquality().hash(_this.perks));
}

@override
String toString() {
  final _this = this as PassportModel;
  return 'PassportModel(source: ${_this.source}, requirements: ${_this.requirements}, perks: ${_this.perks})';
}


}

/// @nodoc
abstract mixin class $PassportModelCopyWith<$Res>  {
  factory $PassportModelCopyWith(PassportModel value, $Res Function(PassportModel) _then) = _$PassportModelCopyWithImpl;
@useResult
$Res call({
 SourceModel source, List<RequirementModel> requirements, List<PerkModel> perks
});


$SourceModelCopyWith<$Res> get source;

}
/// @nodoc
class _$PassportModelCopyWithImpl<$Res>
    implements $PassportModelCopyWith<$Res> {
  _$PassportModelCopyWithImpl(this._self, this._then);

  final PassportModel _self;
  final $Res Function(PassportModel) _then;

/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? requirements = null,Object? perks = null,}) {
  return _then(PassportModel(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceModel,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as List<RequirementModel>,perks: null == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as List<PerkModel>,
  ));
}
/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceModelCopyWith<$Res> get source {
  
  return $SourceModelCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [PassportModel].
extension PassportModelPatterns on PassportModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassportModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassportModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassportModel value)  $default,){
final _that = this;
switch (_that) {
case _PassportModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassportModel value)?  $default,){
final _that = this;
switch (_that) {
case _PassportModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceModel source,  List<RequirementModel> requirements,  List<PerkModel> perks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassportModel() when $default != null:
return $default(_that.source,_that.requirements,_that.perks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceModel source,  List<RequirementModel> requirements,  List<PerkModel> perks)  $default,) {final _that = this;
switch (_that) {
case _PassportModel():
return $default(_that.source,_that.requirements,_that.perks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceModel source,  List<RequirementModel> requirements,  List<PerkModel> perks)?  $default,) {final _that = this;
switch (_that) {
case _PassportModel() when $default != null:
return $default(_that.source,_that.requirements,_that.perks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassportModel extends PassportModel {
  const _PassportModel({required this.source, required  List<RequirementModel> requirements, required  List<PerkModel> perks}): _requirements = requirements,_perks = perks,super._();
  factory _PassportModel.fromJson(Map<String, dynamic> json) => _$PassportModelFromJson(json);

@override final  SourceModel source;
 final  List<RequirementModel> _requirements;
@override List<RequirementModel> get requirements {
  if (_requirements is EqualUnmodifiableListView) return _requirements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requirements);
}

 final  List<PerkModel> _perks;
@override List<PerkModel> get perks {
  if (_perks is EqualUnmodifiableListView) return _perks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perks);
}


/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassportModelCopyWith<_PassportModel> get copyWith => __$PassportModelCopyWithImpl<_PassportModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassportModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassportModel&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.requirements, _requirements)&&const DeepCollectionEquality().equals(other.perks, _perks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,const DeepCollectionEquality().hash(_requirements),const DeepCollectionEquality().hash(_perks));
}

@override
String toString() {
    return 'PassportModel(source: $source, requirements: $requirements, perks: $perks)';
}


}

/// @nodoc
abstract mixin class _$PassportModelCopyWith<$Res> implements $PassportModelCopyWith<$Res> {
  factory _$PassportModelCopyWith(_PassportModel value, $Res Function(_PassportModel) _then) = __$PassportModelCopyWithImpl;
@override @useResult
$Res call({
 SourceModel source, List<RequirementModel> requirements, List<PerkModel> perks
});


@override $SourceModelCopyWith<$Res> get source;

}
/// @nodoc
class __$PassportModelCopyWithImpl<$Res>
    implements _$PassportModelCopyWith<$Res> {
  __$PassportModelCopyWithImpl(this._self, this._then);

  final _PassportModel _self;
  final $Res Function(_PassportModel) _then;

/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? requirements = null,Object? perks = null,}) {
  return _then(_PassportModel(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceModel,requirements: null == requirements ? _self._requirements : requirements // ignore: cast_nullable_to_non_nullable
as List<RequirementModel>,perks: null == perks ? _self._perks : perks // ignore: cast_nullable_to_non_nullable
as List<PerkModel>,
  ));
}

/// Create a copy of PassportModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceModelCopyWith<$Res> get source {
  
  return $SourceModelCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// @nodoc
mixin _$SourceModel {

 String get url; String get date;
/// Create a copy of SourceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceModelCopyWith<SourceModel> get copyWith => _$SourceModelCopyWithImpl<SourceModel>(this as SourceModel, _$identity);

  /// Serializes this SourceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceModel&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.date, _this.date) || other.date == _this.date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceModel;
  return Object.hash(runtimeType,_this.url,_this.date);
}

@override
String toString() {
  final _this = this as SourceModel;
  return 'SourceModel(url: ${_this.url}, date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $SourceModelCopyWith<$Res>  {
  factory $SourceModelCopyWith(SourceModel value, $Res Function(SourceModel) _then) = _$SourceModelCopyWithImpl;
@useResult
$Res call({
 String url, String date
});




}
/// @nodoc
class _$SourceModelCopyWithImpl<$Res>
    implements $SourceModelCopyWith<$Res> {
  _$SourceModelCopyWithImpl(this._self, this._then);

  final SourceModel _self;
  final $Res Function(SourceModel) _then;

/// Create a copy of SourceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? date = null,}) {
  return _then(SourceModel(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceModel].
extension SourceModelPatterns on SourceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceModel value)  $default,){
final _that = this;
switch (_that) {
case _SourceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceModel value)?  $default,){
final _that = this;
switch (_that) {
case _SourceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceModel() when $default != null:
return $default(_that.url,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String date)  $default,) {final _that = this;
switch (_that) {
case _SourceModel():
return $default(_that.url,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String date)?  $default,) {final _that = this;
switch (_that) {
case _SourceModel() when $default != null:
return $default(_that.url,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SourceModel extends SourceModel {
  const _SourceModel({required this.url, required this.date}): super._();
  factory _SourceModel.fromJson(Map<String, dynamic> json) => _$SourceModelFromJson(json);

@override final  String url;
@override final  String date;

/// Create a copy of SourceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceModelCopyWith<_SourceModel> get copyWith => __$SourceModelCopyWithImpl<_SourceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceModel&&(identical(other.url, url) || other.url == url)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,date);
}

@override
String toString() {
    return 'SourceModel(url: $url, date: $date)';
}


}

/// @nodoc
abstract mixin class _$SourceModelCopyWith<$Res> implements $SourceModelCopyWith<$Res> {
  factory _$SourceModelCopyWith(_SourceModel value, $Res Function(_SourceModel) _then) = __$SourceModelCopyWithImpl;
@override @useResult
$Res call({
 String url, String date
});




}
/// @nodoc
class __$SourceModelCopyWithImpl<$Res>
    implements _$SourceModelCopyWith<$Res> {
  __$SourceModelCopyWithImpl(this._self, this._then);

  final _SourceModel _self;
  final $Res Function(_SourceModel) _then;

/// Create a copy of SourceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? date = null,}) {
  return _then(_SourceModel(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RequirementModel {

 String get code; List<EntryOptionModel> get options; String? get from; List<String> get notes;
/// Create a copy of RequirementModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequirementModelCopyWith<RequirementModel> get copyWith => _$RequirementModelCopyWithImpl<RequirementModel>(this as RequirementModel, _$identity);

  /// Serializes this RequirementModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RequirementModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequirementModel&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.options, _this.options)&&(identical(other.from, _this.from) || other.from == _this.from)&&const DeepCollectionEquality().equals(other.notes, _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RequirementModel;
  return Object.hash(runtimeType,_this.code,const DeepCollectionEquality().hash(_this.options),_this.from,const DeepCollectionEquality().hash(_this.notes));
}

@override
String toString() {
  final _this = this as RequirementModel;
  return 'RequirementModel(code: ${_this.code}, options: ${_this.options}, from: ${_this.from}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $RequirementModelCopyWith<$Res>  {
  factory $RequirementModelCopyWith(RequirementModel value, $Res Function(RequirementModel) _then) = _$RequirementModelCopyWithImpl;
@useResult
$Res call({
 String code, List<EntryOptionModel> options, String? from, List<String> notes
});




}
/// @nodoc
class _$RequirementModelCopyWithImpl<$Res>
    implements $RequirementModelCopyWith<$Res> {
  _$RequirementModelCopyWithImpl(this._self, this._then);

  final RequirementModel _self;
  final $Res Function(RequirementModel) _then;

/// Create a copy of RequirementModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? options = null,Object? from = freezed,Object? notes = null,}) {
  return _then(RequirementModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<EntryOptionModel>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RequirementModel].
extension RequirementModelPatterns on RequirementModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequirementModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequirementModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequirementModel value)  $default,){
final _that = this;
switch (_that) {
case _RequirementModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequirementModel value)?  $default,){
final _that = this;
switch (_that) {
case _RequirementModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  List<EntryOptionModel> options,  String? from,  List<String> notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequirementModel() when $default != null:
return $default(_that.code,_that.options,_that.from,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  List<EntryOptionModel> options,  String? from,  List<String> notes)  $default,) {final _that = this;
switch (_that) {
case _RequirementModel():
return $default(_that.code,_that.options,_that.from,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  List<EntryOptionModel> options,  String? from,  List<String> notes)?  $default,) {final _that = this;
switch (_that) {
case _RequirementModel() when $default != null:
return $default(_that.code,_that.options,_that.from,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequirementModel extends RequirementModel {
  const _RequirementModel({required this.code, required  List<EntryOptionModel> options, this.from,  List<String> notes = const []}): _options = options,_notes = notes,super._();
  factory _RequirementModel.fromJson(Map<String, dynamic> json) => _$RequirementModelFromJson(json);

@override final  String code;
 final  List<EntryOptionModel> _options;
@override List<EntryOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? from;
 final  List<String> _notes;
@override@JsonKey() List<String> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}


/// Create a copy of RequirementModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequirementModelCopyWith<_RequirementModel> get copyWith => __$RequirementModelCopyWithImpl<_RequirementModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequirementModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequirementModel&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.from, from) || other.from == from)&&const DeepCollectionEquality().equals(other.notes, _notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_options),from,const DeepCollectionEquality().hash(_notes));
}

@override
String toString() {
    return 'RequirementModel(code: $code, options: $options, from: $from, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$RequirementModelCopyWith<$Res> implements $RequirementModelCopyWith<$Res> {
  factory _$RequirementModelCopyWith(_RequirementModel value, $Res Function(_RequirementModel) _then) = __$RequirementModelCopyWithImpl;
@override @useResult
$Res call({
 String code, List<EntryOptionModel> options, String? from, List<String> notes
});




}
/// @nodoc
class __$RequirementModelCopyWithImpl<$Res>
    implements _$RequirementModelCopyWith<$Res> {
  __$RequirementModelCopyWithImpl(this._self, this._then);

  final _RequirementModel _self;
  final $Res Function(_RequirementModel) _then;

/// Create a copy of RequirementModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? options = null,Object? from = freezed,Object? notes = null,}) {
  return _then(_RequirementModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<EntryOptionModel>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$EntryOptionModel {

 String get type; String? get stay; Map<String, String>? get condition;
/// Create a copy of EntryOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryOptionModelCopyWith<EntryOptionModel> get copyWith => _$EntryOptionModelCopyWithImpl<EntryOptionModel>(this as EntryOptionModel, _$identity);

  /// Serializes this EntryOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EntryOptionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryOptionModel&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&const DeepCollectionEquality().equals(other.condition, _this.condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EntryOptionModel;
  return Object.hash(runtimeType,_this.type,_this.stay,const DeepCollectionEquality().hash(_this.condition));
}

@override
String toString() {
  final _this = this as EntryOptionModel;
  return 'EntryOptionModel(type: ${_this.type}, stay: ${_this.stay}, condition: ${_this.condition})';
}


}

/// @nodoc
abstract mixin class $EntryOptionModelCopyWith<$Res>  {
  factory $EntryOptionModelCopyWith(EntryOptionModel value, $Res Function(EntryOptionModel) _then) = _$EntryOptionModelCopyWithImpl;
@useResult
$Res call({
 String type, String? stay, Map<String, String>? condition
});




}
/// @nodoc
class _$EntryOptionModelCopyWithImpl<$Res>
    implements $EntryOptionModelCopyWith<$Res> {
  _$EntryOptionModelCopyWithImpl(this._self, this._then);

  final EntryOptionModel _self;
  final $Res Function(EntryOptionModel) _then;

/// Create a copy of EntryOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? stay = freezed,Object? condition = freezed,}) {
  return _then(EntryOptionModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,stay: freezed == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryOptionModel].
extension EntryOptionModelPatterns on EntryOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _EntryOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _EntryOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String? stay,  Map<String, String>? condition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryOptionModel() when $default != null:
return $default(_that.type,_that.stay,_that.condition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String? stay,  Map<String, String>? condition)  $default,) {final _that = this;
switch (_that) {
case _EntryOptionModel():
return $default(_that.type,_that.stay,_that.condition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String? stay,  Map<String, String>? condition)?  $default,) {final _that = this;
switch (_that) {
case _EntryOptionModel() when $default != null:
return $default(_that.type,_that.stay,_that.condition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EntryOptionModel extends EntryOptionModel {
  const _EntryOptionModel({required this.type, this.stay,  Map<String, String>? condition}): _condition = condition,super._();
  factory _EntryOptionModel.fromJson(Map<String, dynamic> json) => _$EntryOptionModelFromJson(json);

@override final  String type;
@override final  String? stay;
 final  Map<String, String>? _condition;
@override Map<String, String>? get condition {
  final value = _condition;
  if (value == null) return null;
  if (_condition is EqualUnmodifiableMapView) return _condition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of EntryOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryOptionModelCopyWith<_EntryOptionModel> get copyWith => __$EntryOptionModelCopyWithImpl<_EntryOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryOptionModel&&(identical(other.type, type) || other.type == type)&&(identical(other.stay, stay) || other.stay == stay)&&const DeepCollectionEquality().equals(other.condition, _condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,stay,const DeepCollectionEquality().hash(_condition));
}

@override
String toString() {
    return 'EntryOptionModel(type: $type, stay: $stay, condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$EntryOptionModelCopyWith<$Res> implements $EntryOptionModelCopyWith<$Res> {
  factory _$EntryOptionModelCopyWith(_EntryOptionModel value, $Res Function(_EntryOptionModel) _then) = __$EntryOptionModelCopyWithImpl;
@override @useResult
$Res call({
 String type, String? stay, Map<String, String>? condition
});




}
/// @nodoc
class __$EntryOptionModelCopyWithImpl<$Res>
    implements _$EntryOptionModelCopyWith<$Res> {
  __$EntryOptionModelCopyWithImpl(this._self, this._then);

  final _EntryOptionModel _self;
  final $Res Function(_EntryOptionModel) _then;

/// Create a copy of EntryOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? stay = freezed,Object? condition = freezed,}) {
  return _then(_EntryOptionModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,stay: freezed == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self._condition : condition // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}


/// @nodoc
mixin _$PerkModel {

 List<String> get places; List<String> get issuers; List<String> get accepts; String get type; String? get stay; String? get minValidity; String? get maxExpired; Map<String, String>? get condition;
/// Create a copy of PerkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerkModelCopyWith<PerkModel> get copyWith => _$PerkModelCopyWithImpl<PerkModel>(this as PerkModel, _$identity);

  /// Serializes this PerkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PerkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerkModel&&const DeepCollectionEquality().equals(other.places, _this.places)&&const DeepCollectionEquality().equals(other.issuers, _this.issuers)&&const DeepCollectionEquality().equals(other.accepts, _this.accepts)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&(identical(other.minValidity, _this.minValidity) || other.minValidity == _this.minValidity)&&(identical(other.maxExpired, _this.maxExpired) || other.maxExpired == _this.maxExpired)&&const DeepCollectionEquality().equals(other.condition, _this.condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PerkModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places),const DeepCollectionEquality().hash(_this.issuers),const DeepCollectionEquality().hash(_this.accepts),_this.type,_this.stay,_this.minValidity,_this.maxExpired,const DeepCollectionEquality().hash(_this.condition));
}

@override
String toString() {
  final _this = this as PerkModel;
  return 'PerkModel(places: ${_this.places}, issuers: ${_this.issuers}, accepts: ${_this.accepts}, type: ${_this.type}, stay: ${_this.stay}, minValidity: ${_this.minValidity}, maxExpired: ${_this.maxExpired}, condition: ${_this.condition})';
}


}

/// @nodoc
abstract mixin class $PerkModelCopyWith<$Res>  {
  factory $PerkModelCopyWith(PerkModel value, $Res Function(PerkModel) _then) = _$PerkModelCopyWithImpl;
@useResult
$Res call({
 List<String> places, List<String> issuers, List<String> accepts, String type, String? stay, String? minValidity, String? maxExpired, Map<String, String>? condition
});




}
/// @nodoc
class _$PerkModelCopyWithImpl<$Res>
    implements $PerkModelCopyWith<$Res> {
  _$PerkModelCopyWithImpl(this._self, this._then);

  final PerkModel _self;
  final $Res Function(PerkModel) _then;

/// Create a copy of PerkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,Object? issuers = null,Object? accepts = null,Object? type = null,Object? stay = freezed,Object? minValidity = freezed,Object? maxExpired = freezed,Object? condition = freezed,}) {
  return _then(PerkModel(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<String>,issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<String>,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,stay: freezed == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as String?,minValidity: freezed == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as String?,maxExpired: freezed == maxExpired ? _self.maxExpired : maxExpired // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PerkModel].
extension PerkModelPatterns on PerkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerkModel value)  $default,){
final _that = this;
switch (_that) {
case _PerkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerkModel value)?  $default,){
final _that = this;
switch (_that) {
case _PerkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> places,  List<String> issuers,  List<String> accepts,  String type,  String? stay,  String? minValidity,  String? maxExpired,  Map<String, String>? condition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerkModel() when $default != null:
return $default(_that.places,_that.issuers,_that.accepts,_that.type,_that.stay,_that.minValidity,_that.maxExpired,_that.condition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> places,  List<String> issuers,  List<String> accepts,  String type,  String? stay,  String? minValidity,  String? maxExpired,  Map<String, String>? condition)  $default,) {final _that = this;
switch (_that) {
case _PerkModel():
return $default(_that.places,_that.issuers,_that.accepts,_that.type,_that.stay,_that.minValidity,_that.maxExpired,_that.condition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> places,  List<String> issuers,  List<String> accepts,  String type,  String? stay,  String? minValidity,  String? maxExpired,  Map<String, String>? condition)?  $default,) {final _that = this;
switch (_that) {
case _PerkModel() when $default != null:
return $default(_that.places,_that.issuers,_that.accepts,_that.type,_that.stay,_that.minValidity,_that.maxExpired,_that.condition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PerkModel extends PerkModel {
  const _PerkModel({required  List<String> places, required  List<String> issuers, required  List<String> accepts, required this.type, this.stay, this.minValidity, this.maxExpired,  Map<String, String>? condition}): _places = places,_issuers = issuers,_accepts = accepts,_condition = condition,super._();
  factory _PerkModel.fromJson(Map<String, dynamic> json) => _$PerkModelFromJson(json);

 final  List<String> _places;
@override List<String> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}

 final  List<String> _issuers;
@override List<String> get issuers {
  if (_issuers is EqualUnmodifiableListView) return _issuers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issuers);
}

 final  List<String> _accepts;
@override List<String> get accepts {
  if (_accepts is EqualUnmodifiableListView) return _accepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accepts);
}

@override final  String type;
@override final  String? stay;
@override final  String? minValidity;
@override final  String? maxExpired;
 final  Map<String, String>? _condition;
@override Map<String, String>? get condition {
  final value = _condition;
  if (value == null) return null;
  if (_condition is EqualUnmodifiableMapView) return _condition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of PerkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerkModelCopyWith<_PerkModel> get copyWith => __$PerkModelCopyWithImpl<_PerkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerkModel&&const DeepCollectionEquality().equals(other.places, _places)&&const DeepCollectionEquality().equals(other.issuers, _issuers)&&const DeepCollectionEquality().equals(other.accepts, _accepts)&&(identical(other.type, type) || other.type == type)&&(identical(other.stay, stay) || other.stay == stay)&&(identical(other.minValidity, minValidity) || other.minValidity == minValidity)&&(identical(other.maxExpired, maxExpired) || other.maxExpired == maxExpired)&&const DeepCollectionEquality().equals(other.condition, _condition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_places),const DeepCollectionEquality().hash(_issuers),const DeepCollectionEquality().hash(_accepts),type,stay,minValidity,maxExpired,const DeepCollectionEquality().hash(_condition));
}

@override
String toString() {
    return 'PerkModel(places: $places, issuers: $issuers, accepts: $accepts, type: $type, stay: $stay, minValidity: $minValidity, maxExpired: $maxExpired, condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$PerkModelCopyWith<$Res> implements $PerkModelCopyWith<$Res> {
  factory _$PerkModelCopyWith(_PerkModel value, $Res Function(_PerkModel) _then) = __$PerkModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> places, List<String> issuers, List<String> accepts, String type, String? stay, String? minValidity, String? maxExpired, Map<String, String>? condition
});




}
/// @nodoc
class __$PerkModelCopyWithImpl<$Res>
    implements _$PerkModelCopyWith<$Res> {
  __$PerkModelCopyWithImpl(this._self, this._then);

  final _PerkModel _self;
  final $Res Function(_PerkModel) _then;

/// Create a copy of PerkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,Object? issuers = null,Object? accepts = null,Object? type = null,Object? stay = freezed,Object? minValidity = freezed,Object? maxExpired = freezed,Object? condition = freezed,}) {
  return _then(_PerkModel(
places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<String>,issuers: null == issuers ? _self._issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<String>,accepts: null == accepts ? _self._accepts : accepts // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,stay: freezed == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as String?,minValidity: freezed == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as String?,maxExpired: freezed == maxExpired ? _self.maxExpired : maxExpired // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self._condition : condition // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}

// dart format on
