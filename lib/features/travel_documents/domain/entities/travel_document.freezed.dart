// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TravelDocument {

 UniqueId get id; PlaceCode get issuer;
/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<TravelDocument> get copyWith => _$TravelDocumentCopyWithImpl<TravelDocument>(this as TravelDocument, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TravelDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocument&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.issuer, _this.issuer) || other.issuer == _this.issuer));
}


@override
int get hashCode {
  final _this = this as TravelDocument;
  return Object.hash(runtimeType,_this.id,_this.issuer);
}

@override
String toString() {
  final _this = this as TravelDocument;
  return 'TravelDocument(id: ${_this.id}, issuer: ${_this.issuer})';
}


}

/// @nodoc
abstract mixin class $TravelDocumentCopyWith<$Res>  {
  factory $TravelDocumentCopyWith(TravelDocument value, $Res Function(TravelDocument) _then) = _$TravelDocumentCopyWithImpl;
@useResult
$Res call({
 UniqueId id, PlaceCode issuer
});




}
/// @nodoc
class _$TravelDocumentCopyWithImpl<$Res>
    implements $TravelDocumentCopyWith<$Res> {
  _$TravelDocumentCopyWithImpl(this._self, this._then);

  final TravelDocument _self;
  final $Res Function(TravelDocument) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? issuer = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelDocument].
extension TravelDocumentPatterns on TravelDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Passport value)?  passport,TResult Function( Visa value)?  visa,TResult Function( TransitVisa value)?  transitVisa,TResult Function( ResidencePermit value)?  residencePermit,TResult Function( PermanentResidence value)?  permanentResidence,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Passport() when passport != null:
return passport(_that);case Visa() when visa != null:
return visa(_that);case TransitVisa() when transitVisa != null:
return transitVisa(_that);case ResidencePermit() when residencePermit != null:
return residencePermit(_that);case PermanentResidence() when permanentResidence != null:
return permanentResidence(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Passport value)  passport,required TResult Function( Visa value)  visa,required TResult Function( TransitVisa value)  transitVisa,required TResult Function( ResidencePermit value)  residencePermit,required TResult Function( PermanentResidence value)  permanentResidence,}){
final _that = this;
switch (_that) {
case Passport():
return passport(_that);case Visa():
return visa(_that);case TransitVisa():
return transitVisa(_that);case ResidencePermit():
return residencePermit(_that);case PermanentResidence():
return permanentResidence(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Passport value)?  passport,TResult? Function( Visa value)?  visa,TResult? Function( TransitVisa value)?  transitVisa,TResult? Function( ResidencePermit value)?  residencePermit,TResult? Function( PermanentResidence value)?  permanentResidence,}){
final _that = this;
switch (_that) {
case Passport() when passport != null:
return passport(_that);case Visa() when visa != null:
return visa(_that);case TransitVisa() when transitVisa != null:
return transitVisa(_that);case ResidencePermit() when residencePermit != null:
return residencePermit(_that);case PermanentResidence() when permanentResidence != null:
return permanentResidence(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  passport,TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity,  VisaEntries entries)?  visa,TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  transitVisa,TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  residencePermit,TResult Function( UniqueId id,  PlaceCode issuer,  CalendarDate since)?  permanentResidence,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Passport() when passport != null:
return passport(_that.id,_that.issuer,_that.validity);case Visa() when visa != null:
return visa(_that.id,_that.issuer,_that.validity,_that.entries);case TransitVisa() when transitVisa != null:
return transitVisa(_that.id,_that.issuer,_that.validity);case ResidencePermit() when residencePermit != null:
return residencePermit(_that.id,_that.issuer,_that.validity);case PermanentResidence() when permanentResidence != null:
return permanentResidence(_that.id,_that.issuer,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)  passport,required TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity,  VisaEntries entries)  visa,required TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)  transitVisa,required TResult Function( UniqueId id,  PlaceCode issuer,  Validity validity)  residencePermit,required TResult Function( UniqueId id,  PlaceCode issuer,  CalendarDate since)  permanentResidence,}) {final _that = this;
switch (_that) {
case Passport():
return passport(_that.id,_that.issuer,_that.validity);case Visa():
return visa(_that.id,_that.issuer,_that.validity,_that.entries);case TransitVisa():
return transitVisa(_that.id,_that.issuer,_that.validity);case ResidencePermit():
return residencePermit(_that.id,_that.issuer,_that.validity);case PermanentResidence():
return permanentResidence(_that.id,_that.issuer,_that.since);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  passport,TResult? Function( UniqueId id,  PlaceCode issuer,  Validity validity,  VisaEntries entries)?  visa,TResult? Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  transitVisa,TResult? Function( UniqueId id,  PlaceCode issuer,  Validity validity)?  residencePermit,TResult? Function( UniqueId id,  PlaceCode issuer,  CalendarDate since)?  permanentResidence,}) {final _that = this;
switch (_that) {
case Passport() when passport != null:
return passport(_that.id,_that.issuer,_that.validity);case Visa() when visa != null:
return visa(_that.id,_that.issuer,_that.validity,_that.entries);case TransitVisa() when transitVisa != null:
return transitVisa(_that.id,_that.issuer,_that.validity);case ResidencePermit() when residencePermit != null:
return residencePermit(_that.id,_that.issuer,_that.validity);case PermanentResidence() when permanentResidence != null:
return permanentResidence(_that.id,_that.issuer,_that.since);case _:
  return null;

}
}

}

/// @nodoc


class Passport extends TravelDocument {
  const Passport({required this.id, required this.issuer, required this.validity}): super._();
  

@override final  UniqueId id;
@override final  PlaceCode issuer;
 final  Validity validity;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassportCopyWith<Passport> get copyWith => _$PassportCopyWithImpl<Passport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Passport&&(identical(other.id, id) || other.id == id)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.validity, validity) || other.validity == validity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,issuer,validity);
}

@override
String toString() {
    return 'TravelDocument.passport(id: $id, issuer: $issuer, validity: $validity)';
}


}

/// @nodoc
abstract mixin class $PassportCopyWith<$Res> implements $TravelDocumentCopyWith<$Res> {
  factory $PassportCopyWith(Passport value, $Res Function(Passport) _then) = _$PassportCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceCode issuer, Validity validity
});




}
/// @nodoc
class _$PassportCopyWithImpl<$Res>
    implements $PassportCopyWith<$Res> {
  _$PassportCopyWithImpl(this._self, this._then);

  final Passport _self;
  final $Res Function(Passport) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? issuer = null,Object? validity = null,}) {
  return _then(Passport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as Validity,
  ));
}


}

/// @nodoc


class Visa extends TravelDocument implements EntryDocument {
  const Visa({required this.id, required this.issuer, required this.validity, required this.entries}): super._();
  

@override final  UniqueId id;
@override final  PlaceCode issuer;
 final  Validity validity;
 final  VisaEntries entries;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaCopyWith<Visa> get copyWith => _$VisaCopyWithImpl<Visa>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Visa&&(identical(other.id, id) || other.id == id)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.validity, validity) || other.validity == validity)&&(identical(other.entries, entries) || other.entries == entries));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,issuer,validity,entries);
}

@override
String toString() {
    return 'TravelDocument.visa(id: $id, issuer: $issuer, validity: $validity, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $VisaCopyWith<$Res> implements $TravelDocumentCopyWith<$Res> {
  factory $VisaCopyWith(Visa value, $Res Function(Visa) _then) = _$VisaCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceCode issuer, Validity validity, VisaEntries entries
});




}
/// @nodoc
class _$VisaCopyWithImpl<$Res>
    implements $VisaCopyWith<$Res> {
  _$VisaCopyWithImpl(this._self, this._then);

  final Visa _self;
  final $Res Function(Visa) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? issuer = null,Object? validity = null,Object? entries = null,}) {
  return _then(Visa(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as Validity,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as VisaEntries,
  ));
}


}

/// @nodoc


class TransitVisa extends TravelDocument {
  const TransitVisa({required this.id, required this.issuer, required this.validity}): super._();
  

@override final  UniqueId id;
@override final  PlaceCode issuer;
 final  Validity validity;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransitVisaCopyWith<TransitVisa> get copyWith => _$TransitVisaCopyWithImpl<TransitVisa>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransitVisa&&(identical(other.id, id) || other.id == id)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.validity, validity) || other.validity == validity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,issuer,validity);
}

@override
String toString() {
    return 'TravelDocument.transitVisa(id: $id, issuer: $issuer, validity: $validity)';
}


}

/// @nodoc
abstract mixin class $TransitVisaCopyWith<$Res> implements $TravelDocumentCopyWith<$Res> {
  factory $TransitVisaCopyWith(TransitVisa value, $Res Function(TransitVisa) _then) = _$TransitVisaCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceCode issuer, Validity validity
});




}
/// @nodoc
class _$TransitVisaCopyWithImpl<$Res>
    implements $TransitVisaCopyWith<$Res> {
  _$TransitVisaCopyWithImpl(this._self, this._then);

  final TransitVisa _self;
  final $Res Function(TransitVisa) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? issuer = null,Object? validity = null,}) {
  return _then(TransitVisa(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as Validity,
  ));
}


}

/// @nodoc


class ResidencePermit extends TravelDocument implements EntryDocument {
  const ResidencePermit({required this.id, required this.issuer, required this.validity}): super._();
  

@override final  UniqueId id;
@override final  PlaceCode issuer;
 final  Validity validity;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResidencePermitCopyWith<ResidencePermit> get copyWith => _$ResidencePermitCopyWithImpl<ResidencePermit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidencePermit&&(identical(other.id, id) || other.id == id)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.validity, validity) || other.validity == validity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,issuer,validity);
}

@override
String toString() {
    return 'TravelDocument.residencePermit(id: $id, issuer: $issuer, validity: $validity)';
}


}

/// @nodoc
abstract mixin class $ResidencePermitCopyWith<$Res> implements $TravelDocumentCopyWith<$Res> {
  factory $ResidencePermitCopyWith(ResidencePermit value, $Res Function(ResidencePermit) _then) = _$ResidencePermitCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceCode issuer, Validity validity
});




}
/// @nodoc
class _$ResidencePermitCopyWithImpl<$Res>
    implements $ResidencePermitCopyWith<$Res> {
  _$ResidencePermitCopyWithImpl(this._self, this._then);

  final ResidencePermit _self;
  final $Res Function(ResidencePermit) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? issuer = null,Object? validity = null,}) {
  return _then(ResidencePermit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as Validity,
  ));
}


}

/// @nodoc


class PermanentResidence extends TravelDocument implements EntryDocument {
  const PermanentResidence({required this.id, required this.issuer, required this.since}): super._();
  

@override final  UniqueId id;
@override final  PlaceCode issuer;
/// The day it was issued.
 final  CalendarDate since;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermanentResidenceCopyWith<PermanentResidence> get copyWith => _$PermanentResidenceCopyWithImpl<PermanentResidence>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermanentResidence&&(identical(other.id, id) || other.id == id)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.since, since) || other.since == since));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,issuer,since);
}

@override
String toString() {
    return 'TravelDocument.permanentResidence(id: $id, issuer: $issuer, since: $since)';
}


}

/// @nodoc
abstract mixin class $PermanentResidenceCopyWith<$Res> implements $TravelDocumentCopyWith<$Res> {
  factory $PermanentResidenceCopyWith(PermanentResidence value, $Res Function(PermanentResidence) _then) = _$PermanentResidenceCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceCode issuer, CalendarDate since
});




}
/// @nodoc
class _$PermanentResidenceCopyWithImpl<$Res>
    implements $PermanentResidenceCopyWith<$Res> {
  _$PermanentResidenceCopyWithImpl(this._self, this._then);

  final PermanentResidence _self;
  final $Res Function(PermanentResidence) _then;

/// Create a copy of TravelDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? issuer = null,Object? since = null,}) {
  return _then(PermanentResidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,issuer: null == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as PlaceCode,since: null == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}


}

// dart format on
