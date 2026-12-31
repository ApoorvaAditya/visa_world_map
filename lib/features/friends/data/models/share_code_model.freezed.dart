// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_code_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShareCodeModel {

@JsonKey(name: 'd') List<SharedDocumentModel> get documents;
/// Create a copy of ShareCodeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareCodeModelCopyWith<ShareCodeModel> get copyWith => _$ShareCodeModelCopyWithImpl<ShareCodeModel>(this as ShareCodeModel, _$identity);

  /// Serializes this ShareCodeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShareCodeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareCodeModel&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShareCodeModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as ShareCodeModel;
  return 'ShareCodeModel(documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $ShareCodeModelCopyWith<$Res>  {
  factory $ShareCodeModelCopyWith(ShareCodeModel value, $Res Function(ShareCodeModel) _then) = _$ShareCodeModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'd') List<SharedDocumentModel> documents
});




}
/// @nodoc
class _$ShareCodeModelCopyWithImpl<$Res>
    implements $ShareCodeModelCopyWith<$Res> {
  _$ShareCodeModelCopyWithImpl(this._self, this._then);

  final ShareCodeModel _self;
  final $Res Function(ShareCodeModel) _then;

/// Create a copy of ShareCodeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documents = null,}) {
  return _then(ShareCodeModel(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<SharedDocumentModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShareCodeModel].
extension ShareCodeModelPatterns on ShareCodeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShareCodeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShareCodeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShareCodeModel value)  $default,){
final _that = this;
switch (_that) {
case _ShareCodeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShareCodeModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShareCodeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'd')  List<SharedDocumentModel> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShareCodeModel() when $default != null:
return $default(_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'd')  List<SharedDocumentModel> documents)  $default,) {final _that = this;
switch (_that) {
case _ShareCodeModel():
return $default(_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'd')  List<SharedDocumentModel> documents)?  $default,) {final _that = this;
switch (_that) {
case _ShareCodeModel() when $default != null:
return $default(_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShareCodeModel implements ShareCodeModel {
  const _ShareCodeModel({@JsonKey(name: 'd') required  List<SharedDocumentModel> documents}): _documents = documents;
  factory _ShareCodeModel.fromJson(Map<String, dynamic> json) => _$ShareCodeModelFromJson(json);

 final  List<SharedDocumentModel> _documents;
@override@JsonKey(name: 'd') List<SharedDocumentModel> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of ShareCodeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareCodeModelCopyWith<_ShareCodeModel> get copyWith => __$ShareCodeModelCopyWithImpl<_ShareCodeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareCodeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareCodeModel&&const DeepCollectionEquality().equals(other.documents, _documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'ShareCodeModel(documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$ShareCodeModelCopyWith<$Res> implements $ShareCodeModelCopyWith<$Res> {
  factory _$ShareCodeModelCopyWith(_ShareCodeModel value, $Res Function(_ShareCodeModel) _then) = __$ShareCodeModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'd') List<SharedDocumentModel> documents
});




}
/// @nodoc
class __$ShareCodeModelCopyWithImpl<$Res>
    implements _$ShareCodeModelCopyWith<$Res> {
  __$ShareCodeModelCopyWithImpl(this._self, this._then);

  final _ShareCodeModel _self;
  final $Res Function(_ShareCodeModel) _then;

/// Create a copy of ShareCodeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documents = null,}) {
  return _then(_ShareCodeModel(
documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<SharedDocumentModel>,
  ));
}


}


/// @nodoc
mixin _$SharedDocumentModel {

/// `p` passport, `v` visa, `t` transit visa, `r` residence permit,
/// `g` permanent residence.
@JsonKey(name: 'k') String get kind;@JsonKey(name: 'c') String get country;@JsonKey(name: 'i') String get issued;@JsonKey(name: 'e', includeIfNull: false) String? get expiry;/// Of a visa: `s` single, `m` multiple.
@JsonKey(name: 'n', includeIfNull: false) String? get entries;
/// Create a copy of SharedDocumentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedDocumentModelCopyWith<SharedDocumentModel> get copyWith => _$SharedDocumentModelCopyWithImpl<SharedDocumentModel>(this as SharedDocumentModel, _$identity);

  /// Serializes this SharedDocumentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedDocumentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedDocumentModel&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.issued, _this.issued) || other.issued == _this.issued)&&(identical(other.expiry, _this.expiry) || other.expiry == _this.expiry)&&(identical(other.entries, _this.entries) || other.entries == _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedDocumentModel;
  return Object.hash(runtimeType,_this.kind,_this.country,_this.issued,_this.expiry,_this.entries);
}

@override
String toString() {
  final _this = this as SharedDocumentModel;
  return 'SharedDocumentModel(kind: ${_this.kind}, country: ${_this.country}, issued: ${_this.issued}, expiry: ${_this.expiry}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $SharedDocumentModelCopyWith<$Res>  {
  factory $SharedDocumentModelCopyWith(SharedDocumentModel value, $Res Function(SharedDocumentModel) _then) = _$SharedDocumentModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'k') String kind,@JsonKey(name: 'c') String country,@JsonKey(name: 'i') String issued,@JsonKey(name: 'e', includeIfNull: false) String? expiry,@JsonKey(name: 'n', includeIfNull: false) String? entries
});




}
/// @nodoc
class _$SharedDocumentModelCopyWithImpl<$Res>
    implements $SharedDocumentModelCopyWith<$Res> {
  _$SharedDocumentModelCopyWithImpl(this._self, this._then);

  final SharedDocumentModel _self;
  final $Res Function(SharedDocumentModel) _then;

/// Create a copy of SharedDocumentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? country = null,Object? issued = null,Object? expiry = freezed,Object? entries = freezed,}) {
  return _then(SharedDocumentModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,issued: null == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedDocumentModel].
extension SharedDocumentModelPatterns on SharedDocumentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedDocumentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedDocumentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedDocumentModel value)  $default,){
final _that = this;
switch (_that) {
case _SharedDocumentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedDocumentModel value)?  $default,){
final _that = this;
switch (_that) {
case _SharedDocumentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'k')  String kind, @JsonKey(name: 'c')  String country, @JsonKey(name: 'i')  String issued, @JsonKey(name: 'e', includeIfNull: false)  String? expiry, @JsonKey(name: 'n', includeIfNull: false)  String? entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedDocumentModel() when $default != null:
return $default(_that.kind,_that.country,_that.issued,_that.expiry,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'k')  String kind, @JsonKey(name: 'c')  String country, @JsonKey(name: 'i')  String issued, @JsonKey(name: 'e', includeIfNull: false)  String? expiry, @JsonKey(name: 'n', includeIfNull: false)  String? entries)  $default,) {final _that = this;
switch (_that) {
case _SharedDocumentModel():
return $default(_that.kind,_that.country,_that.issued,_that.expiry,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'k')  String kind, @JsonKey(name: 'c')  String country, @JsonKey(name: 'i')  String issued, @JsonKey(name: 'e', includeIfNull: false)  String? expiry, @JsonKey(name: 'n', includeIfNull: false)  String? entries)?  $default,) {final _that = this;
switch (_that) {
case _SharedDocumentModel() when $default != null:
return $default(_that.kind,_that.country,_that.issued,_that.expiry,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedDocumentModel extends SharedDocumentModel {
  const _SharedDocumentModel({@JsonKey(name: 'k') required this.kind, @JsonKey(name: 'c') required this.country, @JsonKey(name: 'i') required this.issued, @JsonKey(name: 'e', includeIfNull: false) this.expiry, @JsonKey(name: 'n', includeIfNull: false) this.entries}): super._();
  factory _SharedDocumentModel.fromJson(Map<String, dynamic> json) => _$SharedDocumentModelFromJson(json);

/// `p` passport, `v` visa, `t` transit visa, `r` residence permit,
/// `g` permanent residence.
@override@JsonKey(name: 'k') final  String kind;
@override@JsonKey(name: 'c') final  String country;
@override@JsonKey(name: 'i') final  String issued;
@override@JsonKey(name: 'e', includeIfNull: false) final  String? expiry;
/// Of a visa: `s` single, `m` multiple.
@override@JsonKey(name: 'n', includeIfNull: false) final  String? entries;

/// Create a copy of SharedDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedDocumentModelCopyWith<_SharedDocumentModel> get copyWith => __$SharedDocumentModelCopyWithImpl<_SharedDocumentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedDocumentModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedDocumentModel&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.country, country) || other.country == country)&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.expiry, expiry) || other.expiry == expiry)&&(identical(other.entries, entries) || other.entries == entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,country,issued,expiry,entries);
}

@override
String toString() {
    return 'SharedDocumentModel(kind: $kind, country: $country, issued: $issued, expiry: $expiry, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$SharedDocumentModelCopyWith<$Res> implements $SharedDocumentModelCopyWith<$Res> {
  factory _$SharedDocumentModelCopyWith(_SharedDocumentModel value, $Res Function(_SharedDocumentModel) _then) = __$SharedDocumentModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'k') String kind,@JsonKey(name: 'c') String country,@JsonKey(name: 'i') String issued,@JsonKey(name: 'e', includeIfNull: false) String? expiry,@JsonKey(name: 'n', includeIfNull: false) String? entries
});




}
/// @nodoc
class __$SharedDocumentModelCopyWithImpl<$Res>
    implements _$SharedDocumentModelCopyWith<$Res> {
  __$SharedDocumentModelCopyWithImpl(this._self, this._then);

  final _SharedDocumentModel _self;
  final $Res Function(_SharedDocumentModel) _then;

/// Create a copy of SharedDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? country = null,Object? issued = null,Object? expiry = freezed,Object? entries = freezed,}) {
  return _then(_SharedDocumentModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,issued: null == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
