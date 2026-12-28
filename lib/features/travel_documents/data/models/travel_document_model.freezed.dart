// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_document_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TravelDocumentsModel {

 List<TravelDocumentModel> get documents;
/// Create a copy of TravelDocumentsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentsModelCopyWith<TravelDocumentsModel> get copyWith => _$TravelDocumentsModelCopyWithImpl<TravelDocumentsModel>(this as TravelDocumentsModel, _$identity);

  /// Serializes this TravelDocumentsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TravelDocumentsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsModel&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TravelDocumentsModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as TravelDocumentsModel;
  return 'TravelDocumentsModel(documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $TravelDocumentsModelCopyWith<$Res>  {
  factory $TravelDocumentsModelCopyWith(TravelDocumentsModel value, $Res Function(TravelDocumentsModel) _then) = _$TravelDocumentsModelCopyWithImpl;
@useResult
$Res call({
 List<TravelDocumentModel> documents
});




}
/// @nodoc
class _$TravelDocumentsModelCopyWithImpl<$Res>
    implements $TravelDocumentsModelCopyWith<$Res> {
  _$TravelDocumentsModelCopyWithImpl(this._self, this._then);

  final TravelDocumentsModel _self;
  final $Res Function(TravelDocumentsModel) _then;

/// Create a copy of TravelDocumentsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documents = null,}) {
  return _then(TravelDocumentsModel(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocumentModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelDocumentsModel].
extension TravelDocumentsModelPatterns on TravelDocumentsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TravelDocumentsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TravelDocumentsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TravelDocumentsModel value)  $default,){
final _that = this;
switch (_that) {
case _TravelDocumentsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TravelDocumentsModel value)?  $default,){
final _that = this;
switch (_that) {
case _TravelDocumentsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TravelDocumentModel> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TravelDocumentsModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TravelDocumentModel> documents)  $default,) {final _that = this;
switch (_that) {
case _TravelDocumentsModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TravelDocumentModel> documents)?  $default,) {final _that = this;
switch (_that) {
case _TravelDocumentsModel() when $default != null:
return $default(_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TravelDocumentsModel extends TravelDocumentsModel {
  const _TravelDocumentsModel({required  List<TravelDocumentModel> documents}): _documents = documents,super._();
  factory _TravelDocumentsModel.fromJson(Map<String, dynamic> json) => _$TravelDocumentsModelFromJson(json);

 final  List<TravelDocumentModel> _documents;
@override List<TravelDocumentModel> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of TravelDocumentsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TravelDocumentsModelCopyWith<_TravelDocumentsModel> get copyWith => __$TravelDocumentsModelCopyWithImpl<_TravelDocumentsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TravelDocumentsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TravelDocumentsModel&&const DeepCollectionEquality().equals(other.documents, _documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'TravelDocumentsModel(documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$TravelDocumentsModelCopyWith<$Res> implements $TravelDocumentsModelCopyWith<$Res> {
  factory _$TravelDocumentsModelCopyWith(_TravelDocumentsModel value, $Res Function(_TravelDocumentsModel) _then) = __$TravelDocumentsModelCopyWithImpl;
@override @useResult
$Res call({
 List<TravelDocumentModel> documents
});




}
/// @nodoc
class __$TravelDocumentsModelCopyWithImpl<$Res>
    implements _$TravelDocumentsModelCopyWith<$Res> {
  __$TravelDocumentsModelCopyWithImpl(this._self, this._then);

  final _TravelDocumentsModel _self;
  final $Res Function(_TravelDocumentsModel) _then;

/// Create a copy of TravelDocumentsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documents = null,}) {
  return _then(_TravelDocumentsModel(
documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocumentModel>,
  ));
}


}


/// @nodoc
mixin _$TravelDocumentModel {

 String get id; String get kind; String get issuer; String? get issued; String? get expiry; String? get entries; String? get duration;
/// Create a copy of TravelDocumentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentModelCopyWith<TravelDocumentModel> get copyWith => _$TravelDocumentModelCopyWithImpl<TravelDocumentModel>(this as TravelDocumentModel, _$identity);

  /// Serializes this TravelDocumentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TravelDocumentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.issuer, _this.issuer) || other.issuer == _this.issuer)&&(identical(other.issued, _this.issued) || other.issued == _this.issued)&&(identical(other.expiry, _this.expiry) || other.expiry == _this.expiry)&&(identical(other.entries, _this.entries) || other.entries == _this.entries)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TravelDocumentModel;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.issuer,_this.issued,_this.expiry,_this.entries,_this.duration);
}

@override
String toString() {
  final _this = this as TravelDocumentModel;
  return 'TravelDocumentModel(id: ${_this.id}, kind: ${_this.kind}, issuer: ${_this.issuer}, issued: ${_this.issued}, expiry: ${_this.expiry}, entries: ${_this.entries}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $TravelDocumentModelCopyWith<$Res>  {
  factory $TravelDocumentModelCopyWith(TravelDocumentModel value, $Res Function(TravelDocumentModel) _then) = _$TravelDocumentModelCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String issuer, String? issued, String? expiry, String? entries, String? duration
});




}
/// @nodoc
class _$TravelDocumentModelCopyWithImpl<$Res>
    implements $TravelDocumentModelCopyWith<$Res> {
  _$TravelDocumentModelCopyWithImpl(this._self, this._then);

  final TravelDocumentModel _self;
  final $Res Function(TravelDocumentModel) _then;

/// Create a copy of TravelDocumentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? issuer = null,Object? issued = freezed,Object? expiry = freezed,Object? entries = freezed,Object? duration = freezed,}) {
  return _then(TravelDocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String,issued: freezed == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String?,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelDocumentModel].
extension TravelDocumentModelPatterns on TravelDocumentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TravelDocumentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TravelDocumentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TravelDocumentModel value)  $default,){
final _that = this;
switch (_that) {
case _TravelDocumentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TravelDocumentModel value)?  $default,){
final _that = this;
switch (_that) {
case _TravelDocumentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String issuer,  String? issued,  String? expiry,  String? entries,  String? duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TravelDocumentModel() when $default != null:
return $default(_that.id,_that.kind,_that.issuer,_that.issued,_that.expiry,_that.entries,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String issuer,  String? issued,  String? expiry,  String? entries,  String? duration)  $default,) {final _that = this;
switch (_that) {
case _TravelDocumentModel():
return $default(_that.id,_that.kind,_that.issuer,_that.issued,_that.expiry,_that.entries,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String issuer,  String? issued,  String? expiry,  String? entries,  String? duration)?  $default,) {final _that = this;
switch (_that) {
case _TravelDocumentModel() when $default != null:
return $default(_that.id,_that.kind,_that.issuer,_that.issued,_that.expiry,_that.entries,_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TravelDocumentModel extends TravelDocumentModel {
  const _TravelDocumentModel({required this.id, required this.kind, required this.issuer, this.issued, this.expiry, this.entries, this.duration}): super._();
  factory _TravelDocumentModel.fromJson(Map<String, dynamic> json) => _$TravelDocumentModelFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String issuer;
@override final  String? issued;
@override final  String? expiry;
@override final  String? entries;
@override final  String? duration;

/// Create a copy of TravelDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TravelDocumentModelCopyWith<_TravelDocumentModel> get copyWith => __$TravelDocumentModelCopyWithImpl<_TravelDocumentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TravelDocumentModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TravelDocumentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.expiry, expiry) || other.expiry == expiry)&&(identical(other.entries, entries) || other.entries == entries)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,issuer,issued,expiry,entries,duration);
}

@override
String toString() {
    return 'TravelDocumentModel(id: $id, kind: $kind, issuer: $issuer, issued: $issued, expiry: $expiry, entries: $entries, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$TravelDocumentModelCopyWith<$Res> implements $TravelDocumentModelCopyWith<$Res> {
  factory _$TravelDocumentModelCopyWith(_TravelDocumentModel value, $Res Function(_TravelDocumentModel) _then) = __$TravelDocumentModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String issuer, String? issued, String? expiry, String? entries, String? duration
});




}
/// @nodoc
class __$TravelDocumentModelCopyWithImpl<$Res>
    implements _$TravelDocumentModelCopyWith<$Res> {
  __$TravelDocumentModelCopyWithImpl(this._self, this._then);

  final _TravelDocumentModel _self;
  final $Res Function(_TravelDocumentModel) _then;

/// Create a copy of TravelDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? issuer = null,Object? issued = freezed,Object? expiry = freezed,Object? entries = freezed,Object? duration = freezed,}) {
  return _then(_TravelDocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String,issued: freezed == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String?,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as String?,entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
