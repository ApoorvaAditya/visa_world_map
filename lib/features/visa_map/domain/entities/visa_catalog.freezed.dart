// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visa_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Issuer {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Issuer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Issuer()';
}


}

/// @nodoc
class $IssuerCopyWith<$Res>  {
$IssuerCopyWith(Issuer _, $Res Function(Issuer) __);
}


/// Adds pattern-matching-related methods to [Issuer].
extension IssuerPatterns on Issuer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( IssuerCountry value)?  country,TResult Function( IssuerZone value)?  zone,required TResult orElse(),}){
final _that = this;
switch (_that) {
case IssuerCountry() when country != null:
return country(_that);case IssuerZone() when zone != null:
return zone(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( IssuerCountry value)  country,required TResult Function( IssuerZone value)  zone,}){
final _that = this;
switch (_that) {
case IssuerCountry():
return country(_that);case IssuerZone():
return zone(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( IssuerCountry value)?  country,TResult? Function( IssuerZone value)?  zone,}){
final _that = this;
switch (_that) {
case IssuerCountry() when country != null:
return country(_that);case IssuerZone() when zone != null:
return zone(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PlaceCode code)?  country,TResult Function( Zone zone)?  zone,required TResult orElse(),}) {final _that = this;
switch (_that) {
case IssuerCountry() when country != null:
return country(_that.code);case IssuerZone() when zone != null:
return zone(_that.zone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PlaceCode code)  country,required TResult Function( Zone zone)  zone,}) {final _that = this;
switch (_that) {
case IssuerCountry():
return country(_that.code);case IssuerZone():
return zone(_that.zone);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PlaceCode code)?  country,TResult? Function( Zone zone)?  zone,}) {final _that = this;
switch (_that) {
case IssuerCountry() when country != null:
return country(_that.code);case IssuerZone() when zone != null:
return zone(_that.zone);case _:
  return null;

}
}

}

/// @nodoc


class IssuerCountry implements Issuer {
  const IssuerCountry(this.code);
  

 final  PlaceCode code;

/// Create a copy of Issuer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuerCountryCopyWith<IssuerCountry> get copyWith => _$IssuerCountryCopyWithImpl<IssuerCountry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuerCountry&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'Issuer.country(code: $code)';
}


}

/// @nodoc
abstract mixin class $IssuerCountryCopyWith<$Res> implements $IssuerCopyWith<$Res> {
  factory $IssuerCountryCopyWith(IssuerCountry value, $Res Function(IssuerCountry) _then) = _$IssuerCountryCopyWithImpl;
@useResult
$Res call({
 PlaceCode code
});




}
/// @nodoc
class _$IssuerCountryCopyWithImpl<$Res>
    implements $IssuerCountryCopyWith<$Res> {
  _$IssuerCountryCopyWithImpl(this._self, this._then);

  final IssuerCountry _self;
  final $Res Function(IssuerCountry) _then;

/// Create a copy of Issuer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(IssuerCountry(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PlaceCode,
  ));
}


}

/// @nodoc


class IssuerZone implements Issuer {
  const IssuerZone(this.zone);
  

 final  Zone zone;

/// Create a copy of Issuer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuerZoneCopyWith<IssuerZone> get copyWith => _$IssuerZoneCopyWithImpl<IssuerZone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuerZone&&(identical(other.zone, zone) || other.zone == zone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,zone);
}

@override
String toString() {
    return 'Issuer.zone(zone: $zone)';
}


}

/// @nodoc
abstract mixin class $IssuerZoneCopyWith<$Res> implements $IssuerCopyWith<$Res> {
  factory $IssuerZoneCopyWith(IssuerZone value, $Res Function(IssuerZone) _then) = _$IssuerZoneCopyWithImpl;
@useResult
$Res call({
 Zone zone
});




}
/// @nodoc
class _$IssuerZoneCopyWithImpl<$Res>
    implements $IssuerZoneCopyWith<$Res> {
  _$IssuerZoneCopyWithImpl(this._self, this._then);

  final IssuerZone _self;
  final $Res Function(IssuerZone) _then;

/// Create a copy of Issuer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? zone = null,}) {
  return _then(IssuerZone(
null == zone ? _self.zone : zone // ignore: cast_nullable_to_non_nullable
as Zone,
  ));
}


}

/// @nodoc
mixin _$EntryOption {

 VisaType get type; Option<Stay> get stay;
/// Create a copy of EntryOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryOptionCopyWith<EntryOption> get copyWith => _$EntryOptionCopyWithImpl<EntryOption>(this as EntryOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EntryOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryOption&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.stay, _this.stay) || other.stay == _this.stay));
}


@override
int get hashCode {
  final _this = this as EntryOption;
  return Object.hash(runtimeType,_this.type,_this.stay);
}

@override
String toString() {
  final _this = this as EntryOption;
  return 'EntryOption(type: ${_this.type}, stay: ${_this.stay})';
}


}

/// @nodoc
abstract mixin class $EntryOptionCopyWith<$Res>  {
  factory $EntryOptionCopyWith(EntryOption value, $Res Function(EntryOption) _then) = _$EntryOptionCopyWithImpl;
@useResult
$Res call({
 VisaType type, Option<Stay> stay
});




}
/// @nodoc
class _$EntryOptionCopyWithImpl<$Res>
    implements $EntryOptionCopyWith<$Res> {
  _$EntryOptionCopyWithImpl(this._self, this._then);

  final EntryOption _self;
  final $Res Function(EntryOption) _then;

/// Create a copy of EntryOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? stay = null,}) {
  return _then(EntryOption(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VisaType,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryOption].
extension EntryOptionPatterns on EntryOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryOption value)  $default,){
final _that = this;
switch (_that) {
case _EntryOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryOption value)?  $default,){
final _that = this;
switch (_that) {
case _EntryOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VisaType type,  Option<Stay> stay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryOption() when $default != null:
return $default(_that.type,_that.stay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VisaType type,  Option<Stay> stay)  $default,) {final _that = this;
switch (_that) {
case _EntryOption():
return $default(_that.type,_that.stay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VisaType type,  Option<Stay> stay)?  $default,) {final _that = this;
switch (_that) {
case _EntryOption() when $default != null:
return $default(_that.type,_that.stay);case _:
  return null;

}
}

}

/// @nodoc


class _EntryOption implements EntryOption {
  const _EntryOption({required this.type, required this.stay});
  

@override final  VisaType type;
@override final  Option<Stay> stay;

/// Create a copy of EntryOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryOptionCopyWith<_EntryOption> get copyWith => __$EntryOptionCopyWithImpl<_EntryOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryOption&&(identical(other.type, type) || other.type == type)&&(identical(other.stay, stay) || other.stay == stay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,stay);
}

@override
String toString() {
    return 'EntryOption(type: $type, stay: $stay)';
}


}

/// @nodoc
abstract mixin class _$EntryOptionCopyWith<$Res> implements $EntryOptionCopyWith<$Res> {
  factory _$EntryOptionCopyWith(_EntryOption value, $Res Function(_EntryOption) _then) = __$EntryOptionCopyWithImpl;
@override @useResult
$Res call({
 VisaType type, Option<Stay> stay
});




}
/// @nodoc
class __$EntryOptionCopyWithImpl<$Res>
    implements _$EntryOptionCopyWith<$Res> {
  __$EntryOptionCopyWithImpl(this._self, this._then);

  final _EntryOption _self;
  final $Res Function(_EntryOption) _then;

/// Create a copy of EntryOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? stay = null,}) {
  return _then(_EntryOption(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VisaType,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,
  ));
}


}

/// @nodoc
mixin _$Requirement {

/// First day it applies; `None` when it already does.
 Option<CalendarDate> get from;/// The ways in, easiest first.
 NonEmptyList<EntryOption> get options;/// Remarks from the source, in English.
 List<String> get notes;
/// Create a copy of Requirement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequirementCopyWith<Requirement> get copyWith => _$RequirementCopyWithImpl<Requirement>(this as Requirement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Requirement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Requirement&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.options, _this.options) || other.options == _this.options)&&const DeepCollectionEquality().equals(other.notes, _this.notes));
}


@override
int get hashCode {
  final _this = this as Requirement;
  return Object.hash(runtimeType,_this.from,_this.options,const DeepCollectionEquality().hash(_this.notes));
}

@override
String toString() {
  final _this = this as Requirement;
  return 'Requirement(from: ${_this.from}, options: ${_this.options}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $RequirementCopyWith<$Res>  {
  factory $RequirementCopyWith(Requirement value, $Res Function(Requirement) _then) = _$RequirementCopyWithImpl;
@useResult
$Res call({
 Option<CalendarDate> from, NonEmptyList<EntryOption> options, List<String> notes
});




}
/// @nodoc
class _$RequirementCopyWithImpl<$Res>
    implements $RequirementCopyWith<$Res> {
  _$RequirementCopyWithImpl(this._self, this._then);

  final Requirement _self;
  final $Res Function(Requirement) _then;

/// Create a copy of Requirement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? options = null,Object? notes = null,}) {
  return _then(Requirement(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as NonEmptyList<EntryOption>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Requirement].
extension RequirementPatterns on Requirement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Requirement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Requirement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Requirement value)  $default,){
final _that = this;
switch (_that) {
case _Requirement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Requirement value)?  $default,){
final _that = this;
switch (_that) {
case _Requirement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Option<CalendarDate> from,  NonEmptyList<EntryOption> options,  List<String> notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Requirement() when $default != null:
return $default(_that.from,_that.options,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Option<CalendarDate> from,  NonEmptyList<EntryOption> options,  List<String> notes)  $default,) {final _that = this;
switch (_that) {
case _Requirement():
return $default(_that.from,_that.options,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Option<CalendarDate> from,  NonEmptyList<EntryOption> options,  List<String> notes)?  $default,) {final _that = this;
switch (_that) {
case _Requirement() when $default != null:
return $default(_that.from,_that.options,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _Requirement implements Requirement {
  const _Requirement({required this.from, required this.options, required  List<String> notes}): _notes = notes;
  

/// First day it applies; `None` when it already does.
@override final  Option<CalendarDate> from;
/// The ways in, easiest first.
@override final  NonEmptyList<EntryOption> options;
/// Remarks from the source, in English.
 final  List<String> _notes;
/// Remarks from the source, in English.
@override List<String> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}


/// Create a copy of Requirement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequirementCopyWith<_Requirement> get copyWith => __$RequirementCopyWithImpl<_Requirement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Requirement&&(identical(other.from, from) || other.from == from)&&(identical(other.options, options) || other.options == options)&&const DeepCollectionEquality().equals(other.notes, _notes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,options,const DeepCollectionEquality().hash(_notes));
}

@override
String toString() {
    return 'Requirement(from: $from, options: $options, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$RequirementCopyWith<$Res> implements $RequirementCopyWith<$Res> {
  factory _$RequirementCopyWith(_Requirement value, $Res Function(_Requirement) _then) = __$RequirementCopyWithImpl;
@override @useResult
$Res call({
 Option<CalendarDate> from, NonEmptyList<EntryOption> options, List<String> notes
});




}
/// @nodoc
class __$RequirementCopyWithImpl<$Res>
    implements _$RequirementCopyWith<$Res> {
  __$RequirementCopyWithImpl(this._self, this._then);

  final _Requirement _self;
  final $Res Function(_Requirement) _then;

/// Create a copy of Requirement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? options = null,Object? notes = null,}) {
  return _then(_Requirement(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as NonEmptyList<EntryOption>,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$Perk {

/// Whose documents count.
 List<Issuer> get issuers;/// Which documents count.
 Set<AcceptedDocument> get accepts;/// The way in it opens.
 EntryOption get option;/// How long the document must still be valid on the day of entry.
 Option<CalendarPeriod> get minValidity;/// A condition the app cannot check.
 Option<LocalizedText> get condition;
/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerkCopyWith<Perk> get copyWith => _$PerkCopyWithImpl<Perk>(this as Perk, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Perk;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Perk&&const DeepCollectionEquality().equals(other.issuers, _this.issuers)&&const DeepCollectionEquality().equals(other.accepts, _this.accepts)&&(identical(other.option, _this.option) || other.option == _this.option)&&(identical(other.minValidity, _this.minValidity) || other.minValidity == _this.minValidity)&&(identical(other.condition, _this.condition) || other.condition == _this.condition));
}


@override
int get hashCode {
  final _this = this as Perk;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.issuers),const DeepCollectionEquality().hash(_this.accepts),_this.option,_this.minValidity,_this.condition);
}

@override
String toString() {
  final _this = this as Perk;
  return 'Perk(issuers: ${_this.issuers}, accepts: ${_this.accepts}, option: ${_this.option}, minValidity: ${_this.minValidity}, condition: ${_this.condition})';
}


}

/// @nodoc
abstract mixin class $PerkCopyWith<$Res>  {
  factory $PerkCopyWith(Perk value, $Res Function(Perk) _then) = _$PerkCopyWithImpl;
@useResult
$Res call({
 List<Issuer> issuers, Set<AcceptedDocument> accepts, EntryOption option, Option<CalendarPeriod> minValidity, Option<LocalizedText> condition
});


$EntryOptionCopyWith<$Res> get option;

}
/// @nodoc
class _$PerkCopyWithImpl<$Res>
    implements $PerkCopyWith<$Res> {
  _$PerkCopyWithImpl(this._self, this._then);

  final Perk _self;
  final $Res Function(Perk) _then;

/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issuers = null,Object? accepts = null,Object? option = null,Object? minValidity = null,Object? condition = null,}) {
  return _then(Perk(
issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as Set<AcceptedDocument>,option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as EntryOption,minValidity: null == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as Option<CalendarPeriod>,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,
  ));
}
/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryOptionCopyWith<$Res> get option {
  
  return $EntryOptionCopyWith<$Res>(_self.option, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}


/// Adds pattern-matching-related methods to [Perk].
extension PerkPatterns on Perk {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Perk value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Perk() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Perk value)  $default,){
final _that = this;
switch (_that) {
case _Perk():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Perk value)?  $default,){
final _that = this;
switch (_that) {
case _Perk() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Issuer> issuers,  Set<AcceptedDocument> accepts,  EntryOption option,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Perk() when $default != null:
return $default(_that.issuers,_that.accepts,_that.option,_that.minValidity,_that.condition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Issuer> issuers,  Set<AcceptedDocument> accepts,  EntryOption option,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)  $default,) {final _that = this;
switch (_that) {
case _Perk():
return $default(_that.issuers,_that.accepts,_that.option,_that.minValidity,_that.condition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Issuer> issuers,  Set<AcceptedDocument> accepts,  EntryOption option,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)?  $default,) {final _that = this;
switch (_that) {
case _Perk() when $default != null:
return $default(_that.issuers,_that.accepts,_that.option,_that.minValidity,_that.condition);case _:
  return null;

}
}

}

/// @nodoc


class _Perk implements Perk {
  const _Perk({required  List<Issuer> issuers, required  Set<AcceptedDocument> accepts, required this.option, required this.minValidity, required this.condition}): _issuers = issuers,_accepts = accepts;
  

/// Whose documents count.
 final  List<Issuer> _issuers;
/// Whose documents count.
@override List<Issuer> get issuers {
  if (_issuers is EqualUnmodifiableListView) return _issuers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issuers);
}

/// Which documents count.
 final  Set<AcceptedDocument> _accepts;
/// Which documents count.
@override Set<AcceptedDocument> get accepts {
  if (_accepts is EqualUnmodifiableSetView) return _accepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_accepts);
}

/// The way in it opens.
@override final  EntryOption option;
/// How long the document must still be valid on the day of entry.
@override final  Option<CalendarPeriod> minValidity;
/// A condition the app cannot check.
@override final  Option<LocalizedText> condition;

/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerkCopyWith<_Perk> get copyWith => __$PerkCopyWithImpl<_Perk>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Perk&&const DeepCollectionEquality().equals(other.issuers, _issuers)&&const DeepCollectionEquality().equals(other.accepts, _accepts)&&(identical(other.option, option) || other.option == option)&&(identical(other.minValidity, minValidity) || other.minValidity == minValidity)&&(identical(other.condition, condition) || other.condition == condition));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issuers),const DeepCollectionEquality().hash(_accepts),option,minValidity,condition);
}

@override
String toString() {
    return 'Perk(issuers: $issuers, accepts: $accepts, option: $option, minValidity: $minValidity, condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$PerkCopyWith<$Res> implements $PerkCopyWith<$Res> {
  factory _$PerkCopyWith(_Perk value, $Res Function(_Perk) _then) = __$PerkCopyWithImpl;
@override @useResult
$Res call({
 List<Issuer> issuers, Set<AcceptedDocument> accepts, EntryOption option, Option<CalendarPeriod> minValidity, Option<LocalizedText> condition
});


@override $EntryOptionCopyWith<$Res> get option;

}
/// @nodoc
class __$PerkCopyWithImpl<$Res>
    implements _$PerkCopyWith<$Res> {
  __$PerkCopyWithImpl(this._self, this._then);

  final _Perk _self;
  final $Res Function(_Perk) _then;

/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issuers = null,Object? accepts = null,Object? option = null,Object? minValidity = null,Object? condition = null,}) {
  return _then(_Perk(
issuers: null == issuers ? _self._issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,accepts: null == accepts ? _self._accepts : accepts // ignore: cast_nullable_to_non_nullable
as Set<AcceptedDocument>,option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as EntryOption,minValidity: null == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as Option<CalendarPeriod>,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,
  ));
}

/// Create a copy of Perk
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryOptionCopyWith<$Res> get option {
  
  return $EntryOptionCopyWith<$Res>(_self.option, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}

/// @nodoc
mixin _$RulesSource {

 HttpUrl get url; CalendarDate get date;
/// Create a copy of RulesSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RulesSourceCopyWith<RulesSource> get copyWith => _$RulesSourceCopyWithImpl<RulesSource>(this as RulesSource, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RulesSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RulesSource&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.date, _this.date) || other.date == _this.date));
}


@override
int get hashCode {
  final _this = this as RulesSource;
  return Object.hash(runtimeType,_this.url,_this.date);
}

@override
String toString() {
  final _this = this as RulesSource;
  return 'RulesSource(url: ${_this.url}, date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $RulesSourceCopyWith<$Res>  {
  factory $RulesSourceCopyWith(RulesSource value, $Res Function(RulesSource) _then) = _$RulesSourceCopyWithImpl;
@useResult
$Res call({
 HttpUrl url, CalendarDate date
});




}
/// @nodoc
class _$RulesSourceCopyWithImpl<$Res>
    implements $RulesSourceCopyWith<$Res> {
  _$RulesSourceCopyWithImpl(this._self, this._then);

  final RulesSource _self;
  final $Res Function(RulesSource) _then;

/// Create a copy of RulesSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? date = null,}) {
  return _then(RulesSource(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}

}


/// Adds pattern-matching-related methods to [RulesSource].
extension RulesSourcePatterns on RulesSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RulesSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RulesSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RulesSource value)  $default,){
final _that = this;
switch (_that) {
case _RulesSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RulesSource value)?  $default,){
final _that = this;
switch (_that) {
case _RulesSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HttpUrl url,  CalendarDate date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RulesSource() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HttpUrl url,  CalendarDate date)  $default,) {final _that = this;
switch (_that) {
case _RulesSource():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HttpUrl url,  CalendarDate date)?  $default,) {final _that = this;
switch (_that) {
case _RulesSource() when $default != null:
return $default(_that.url,_that.date);case _:
  return null;

}
}

}

/// @nodoc


class _RulesSource implements RulesSource {
  const _RulesSource({required this.url, required this.date});
  

@override final  HttpUrl url;
@override final  CalendarDate date;

/// Create a copy of RulesSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RulesSourceCopyWith<_RulesSource> get copyWith => __$RulesSourceCopyWithImpl<_RulesSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RulesSource&&(identical(other.url, url) || other.url == url)&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url,date);
}

@override
String toString() {
    return 'RulesSource(url: $url, date: $date)';
}


}

/// @nodoc
abstract mixin class _$RulesSourceCopyWith<$Res> implements $RulesSourceCopyWith<$Res> {
  factory _$RulesSourceCopyWith(_RulesSource value, $Res Function(_RulesSource) _then) = __$RulesSourceCopyWithImpl;
@override @useResult
$Res call({
 HttpUrl url, CalendarDate date
});




}
/// @nodoc
class __$RulesSourceCopyWithImpl<$Res>
    implements _$RulesSourceCopyWith<$Res> {
  __$RulesSourceCopyWithImpl(this._self, this._then);

  final _RulesSource _self;
  final $Res Function(_RulesSource) _then;

/// Create a copy of RulesSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? date = null,}) {
  return _then(_RulesSource(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}


}

/// @nodoc
mixin _$PassportRules {

 RulesSource get source;/// Per place, in the order in which they apply.
 Map<PlaceCode, NonEmptyList<Requirement>> get requirements;/// Per place.
 Map<PlaceCode, List<Perk>> get perks;
/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassportRulesCopyWith<PassportRules> get copyWith => _$PassportRulesCopyWithImpl<PassportRules>(this as PassportRules, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PassportRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassportRules&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.requirements, _this.requirements)&&const DeepCollectionEquality().equals(other.perks, _this.perks));
}


@override
int get hashCode {
  final _this = this as PassportRules;
  return Object.hash(runtimeType,_this.source,const DeepCollectionEquality().hash(_this.requirements),const DeepCollectionEquality().hash(_this.perks));
}

@override
String toString() {
  final _this = this as PassportRules;
  return 'PassportRules(source: ${_this.source}, requirements: ${_this.requirements}, perks: ${_this.perks})';
}


}

/// @nodoc
abstract mixin class $PassportRulesCopyWith<$Res>  {
  factory $PassportRulesCopyWith(PassportRules value, $Res Function(PassportRules) _then) = _$PassportRulesCopyWithImpl;
@useResult
$Res call({
 RulesSource source, Map<PlaceCode, NonEmptyList<Requirement>> requirements, Map<PlaceCode, List<Perk>> perks
});


$RulesSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$PassportRulesCopyWithImpl<$Res>
    implements $PassportRulesCopyWith<$Res> {
  _$PassportRulesCopyWithImpl(this._self, this._then);

  final PassportRules _self;
  final $Res Function(PassportRules) _then;

/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? requirements = null,Object? perks = null,}) {
  return _then(PassportRules(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as RulesSource,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, NonEmptyList<Requirement>>,perks: null == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, List<Perk>>,
  ));
}
/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RulesSourceCopyWith<$Res> get source {
  
  return $RulesSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [PassportRules].
extension PassportRulesPatterns on PassportRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassportRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassportRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassportRules value)  $default,){
final _that = this;
switch (_that) {
case _PassportRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassportRules value)?  $default,){
final _that = this;
switch (_that) {
case _PassportRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RulesSource source,  Map<PlaceCode, NonEmptyList<Requirement>> requirements,  Map<PlaceCode, List<Perk>> perks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassportRules() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RulesSource source,  Map<PlaceCode, NonEmptyList<Requirement>> requirements,  Map<PlaceCode, List<Perk>> perks)  $default,) {final _that = this;
switch (_that) {
case _PassportRules():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RulesSource source,  Map<PlaceCode, NonEmptyList<Requirement>> requirements,  Map<PlaceCode, List<Perk>> perks)?  $default,) {final _that = this;
switch (_that) {
case _PassportRules() when $default != null:
return $default(_that.source,_that.requirements,_that.perks);case _:
  return null;

}
}

}

/// @nodoc


class _PassportRules extends PassportRules {
  const _PassportRules({required this.source, required  Map<PlaceCode, NonEmptyList<Requirement>> requirements, required  Map<PlaceCode, List<Perk>> perks}): _requirements = requirements,_perks = perks,super._();
  

@override final  RulesSource source;
/// Per place, in the order in which they apply.
 final  Map<PlaceCode, NonEmptyList<Requirement>> _requirements;
/// Per place, in the order in which they apply.
@override Map<PlaceCode, NonEmptyList<Requirement>> get requirements {
  if (_requirements is EqualUnmodifiableMapView) return _requirements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_requirements);
}

/// Per place.
 final  Map<PlaceCode, List<Perk>> _perks;
/// Per place.
@override Map<PlaceCode, List<Perk>> get perks {
  if (_perks is EqualUnmodifiableMapView) return _perks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_perks);
}


/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassportRulesCopyWith<_PassportRules> get copyWith => __$PassportRulesCopyWithImpl<_PassportRules>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassportRules&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.requirements, _requirements)&&const DeepCollectionEquality().equals(other.perks, _perks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,const DeepCollectionEquality().hash(_requirements),const DeepCollectionEquality().hash(_perks));
}

@override
String toString() {
    return 'PassportRules(source: $source, requirements: $requirements, perks: $perks)';
}


}

/// @nodoc
abstract mixin class _$PassportRulesCopyWith<$Res> implements $PassportRulesCopyWith<$Res> {
  factory _$PassportRulesCopyWith(_PassportRules value, $Res Function(_PassportRules) _then) = __$PassportRulesCopyWithImpl;
@override @useResult
$Res call({
 RulesSource source, Map<PlaceCode, NonEmptyList<Requirement>> requirements, Map<PlaceCode, List<Perk>> perks
});


@override $RulesSourceCopyWith<$Res> get source;

}
/// @nodoc
class __$PassportRulesCopyWithImpl<$Res>
    implements _$PassportRulesCopyWith<$Res> {
  __$PassportRulesCopyWithImpl(this._self, this._then);

  final _PassportRules _self;
  final $Res Function(_PassportRules) _then;

/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? requirements = null,Object? perks = null,}) {
  return _then(_PassportRules(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as RulesSource,requirements: null == requirements ? _self._requirements : requirements // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, NonEmptyList<Requirement>>,perks: null == perks ? _self._perks : perks // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, List<Perk>>,
  ));
}

/// Create a copy of PassportRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RulesSourceCopyWith<$Res> get source {
  
  return $RulesSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc
mixin _$Coverage {

 List<Issuer> get issuers; Set<PlaceCode> get covers;
/// Create a copy of Coverage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverageCopyWith<Coverage> get copyWith => _$CoverageCopyWithImpl<Coverage>(this as Coverage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Coverage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Coverage&&const DeepCollectionEquality().equals(other.issuers, _this.issuers)&&const DeepCollectionEquality().equals(other.covers, _this.covers));
}


@override
int get hashCode {
  final _this = this as Coverage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.issuers),const DeepCollectionEquality().hash(_this.covers));
}

@override
String toString() {
  final _this = this as Coverage;
  return 'Coverage(issuers: ${_this.issuers}, covers: ${_this.covers})';
}


}

/// @nodoc
abstract mixin class $CoverageCopyWith<$Res>  {
  factory $CoverageCopyWith(Coverage value, $Res Function(Coverage) _then) = _$CoverageCopyWithImpl;
@useResult
$Res call({
 List<Issuer> issuers, Set<PlaceCode> covers
});




}
/// @nodoc
class _$CoverageCopyWithImpl<$Res>
    implements $CoverageCopyWith<$Res> {
  _$CoverageCopyWithImpl(this._self, this._then);

  final Coverage _self;
  final $Res Function(Coverage) _then;

/// Create a copy of Coverage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issuers = null,Object? covers = null,}) {
  return _then(Coverage(
issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,covers: null == covers ? _self.covers : covers // ignore: cast_nullable_to_non_nullable
as Set<PlaceCode>,
  ));
}

}


/// Adds pattern-matching-related methods to [Coverage].
extension CoveragePatterns on Coverage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Coverage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Coverage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Coverage value)  $default,){
final _that = this;
switch (_that) {
case _Coverage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Coverage value)?  $default,){
final _that = this;
switch (_that) {
case _Coverage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Issuer> issuers,  Set<PlaceCode> covers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Coverage() when $default != null:
return $default(_that.issuers,_that.covers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Issuer> issuers,  Set<PlaceCode> covers)  $default,) {final _that = this;
switch (_that) {
case _Coverage():
return $default(_that.issuers,_that.covers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Issuer> issuers,  Set<PlaceCode> covers)?  $default,) {final _that = this;
switch (_that) {
case _Coverage() when $default != null:
return $default(_that.issuers,_that.covers);case _:
  return null;

}
}

}

/// @nodoc


class _Coverage implements Coverage {
  const _Coverage({required  List<Issuer> issuers, required  Set<PlaceCode> covers}): _issuers = issuers,_covers = covers;
  

 final  List<Issuer> _issuers;
@override List<Issuer> get issuers {
  if (_issuers is EqualUnmodifiableListView) return _issuers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issuers);
}

 final  Set<PlaceCode> _covers;
@override Set<PlaceCode> get covers {
  if (_covers is EqualUnmodifiableSetView) return _covers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_covers);
}


/// Create a copy of Coverage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverageCopyWith<_Coverage> get copyWith => __$CoverageCopyWithImpl<_Coverage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Coverage&&const DeepCollectionEquality().equals(other.issuers, _issuers)&&const DeepCollectionEquality().equals(other.covers, _covers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issuers),const DeepCollectionEquality().hash(_covers));
}

@override
String toString() {
    return 'Coverage(issuers: $issuers, covers: $covers)';
}


}

/// @nodoc
abstract mixin class _$CoverageCopyWith<$Res> implements $CoverageCopyWith<$Res> {
  factory _$CoverageCopyWith(_Coverage value, $Res Function(_Coverage) _then) = __$CoverageCopyWithImpl;
@override @useResult
$Res call({
 List<Issuer> issuers, Set<PlaceCode> covers
});




}
/// @nodoc
class __$CoverageCopyWithImpl<$Res>
    implements _$CoverageCopyWith<$Res> {
  __$CoverageCopyWithImpl(this._self, this._then);

  final _Coverage _self;
  final $Res Function(_Coverage) _then;

/// Create a copy of Coverage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issuers = null,Object? covers = null,}) {
  return _then(_Coverage(
issuers: null == issuers ? _self._issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,covers: null == covers ? _self._covers : covers // ignore: cast_nullable_to_non_nullable
as Set<PlaceCode>,
  ));
}


}

/// @nodoc
mixin _$VisaCatalog {

 Map<PlaceCode, Place> get places; Map<Zone, Set<PlaceCode>> get zones; List<Coverage> get coverage;/// Rules per passport. Passports without rules are missing.
 Map<PlaceCode, PassportRules> get passports;
/// Create a copy of VisaCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaCatalogCopyWith<VisaCatalog> get copyWith => _$VisaCatalogCopyWithImpl<VisaCatalog>(this as VisaCatalog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisaCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaCatalog&&const DeepCollectionEquality().equals(other.places, _this.places)&&const DeepCollectionEquality().equals(other.zones, _this.zones)&&const DeepCollectionEquality().equals(other.coverage, _this.coverage)&&const DeepCollectionEquality().equals(other.passports, _this.passports));
}


@override
int get hashCode {
  final _this = this as VisaCatalog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places),const DeepCollectionEquality().hash(_this.zones),const DeepCollectionEquality().hash(_this.coverage),const DeepCollectionEquality().hash(_this.passports));
}

@override
String toString() {
  final _this = this as VisaCatalog;
  return 'VisaCatalog(places: ${_this.places}, zones: ${_this.zones}, coverage: ${_this.coverage}, passports: ${_this.passports})';
}


}

/// @nodoc
abstract mixin class $VisaCatalogCopyWith<$Res>  {
  factory $VisaCatalogCopyWith(VisaCatalog value, $Res Function(VisaCatalog) _then) = _$VisaCatalogCopyWithImpl;
@useResult
$Res call({
 Map<PlaceCode, Place> places, Map<Zone, Set<PlaceCode>> zones, List<Coverage> coverage, Map<PlaceCode, PassportRules> passports
});




}
/// @nodoc
class _$VisaCatalogCopyWithImpl<$Res>
    implements $VisaCatalogCopyWith<$Res> {
  _$VisaCatalogCopyWithImpl(this._self, this._then);

  final VisaCatalog _self;
  final $Res Function(VisaCatalog) _then;

/// Create a copy of VisaCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,Object? zones = null,Object? coverage = null,Object? passports = null,}) {
  return _then(VisaCatalog(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, Place>,zones: null == zones ? _self.zones : zones // ignore: cast_nullable_to_non_nullable
as Map<Zone, Set<PlaceCode>>,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as List<Coverage>,passports: null == passports ? _self.passports : passports // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, PassportRules>,
  ));
}

}


/// Adds pattern-matching-related methods to [VisaCatalog].
extension VisaCatalogPatterns on VisaCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisaCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisaCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisaCatalog value)  $default,){
final _that = this;
switch (_that) {
case _VisaCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisaCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _VisaCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<PlaceCode, Place> places,  Map<Zone, Set<PlaceCode>> zones,  List<Coverage> coverage,  Map<PlaceCode, PassportRules> passports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisaCatalog() when $default != null:
return $default(_that.places,_that.zones,_that.coverage,_that.passports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<PlaceCode, Place> places,  Map<Zone, Set<PlaceCode>> zones,  List<Coverage> coverage,  Map<PlaceCode, PassportRules> passports)  $default,) {final _that = this;
switch (_that) {
case _VisaCatalog():
return $default(_that.places,_that.zones,_that.coverage,_that.passports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<PlaceCode, Place> places,  Map<Zone, Set<PlaceCode>> zones,  List<Coverage> coverage,  Map<PlaceCode, PassportRules> passports)?  $default,) {final _that = this;
switch (_that) {
case _VisaCatalog() when $default != null:
return $default(_that.places,_that.zones,_that.coverage,_that.passports);case _:
  return null;

}
}

}

/// @nodoc


class _VisaCatalog extends VisaCatalog {
  const _VisaCatalog({required  Map<PlaceCode, Place> places, required  Map<Zone, Set<PlaceCode>> zones, required  List<Coverage> coverage, required  Map<PlaceCode, PassportRules> passports}): _places = places,_zones = zones,_coverage = coverage,_passports = passports,super._();
  

 final  Map<PlaceCode, Place> _places;
@override Map<PlaceCode, Place> get places {
  if (_places is EqualUnmodifiableMapView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_places);
}

 final  Map<Zone, Set<PlaceCode>> _zones;
@override Map<Zone, Set<PlaceCode>> get zones {
  if (_zones is EqualUnmodifiableMapView) return _zones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_zones);
}

 final  List<Coverage> _coverage;
@override List<Coverage> get coverage {
  if (_coverage is EqualUnmodifiableListView) return _coverage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coverage);
}

/// Rules per passport. Passports without rules are missing.
 final  Map<PlaceCode, PassportRules> _passports;
/// Rules per passport. Passports without rules are missing.
@override Map<PlaceCode, PassportRules> get passports {
  if (_passports is EqualUnmodifiableMapView) return _passports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_passports);
}


/// Create a copy of VisaCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisaCatalogCopyWith<_VisaCatalog> get copyWith => __$VisaCatalogCopyWithImpl<_VisaCatalog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisaCatalog&&const DeepCollectionEquality().equals(other.places, _places)&&const DeepCollectionEquality().equals(other.zones, _zones)&&const DeepCollectionEquality().equals(other.coverage, _coverage)&&const DeepCollectionEquality().equals(other.passports, _passports));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_places),const DeepCollectionEquality().hash(_zones),const DeepCollectionEquality().hash(_coverage),const DeepCollectionEquality().hash(_passports));
}

@override
String toString() {
    return 'VisaCatalog(places: $places, zones: $zones, coverage: $coverage, passports: $passports)';
}


}

/// @nodoc
abstract mixin class _$VisaCatalogCopyWith<$Res> implements $VisaCatalogCopyWith<$Res> {
  factory _$VisaCatalogCopyWith(_VisaCatalog value, $Res Function(_VisaCatalog) _then) = __$VisaCatalogCopyWithImpl;
@override @useResult
$Res call({
 Map<PlaceCode, Place> places, Map<Zone, Set<PlaceCode>> zones, List<Coverage> coverage, Map<PlaceCode, PassportRules> passports
});




}
/// @nodoc
class __$VisaCatalogCopyWithImpl<$Res>
    implements _$VisaCatalogCopyWith<$Res> {
  __$VisaCatalogCopyWithImpl(this._self, this._then);

  final _VisaCatalog _self;
  final $Res Function(_VisaCatalog) _then;

/// Create a copy of VisaCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,Object? zones = null,Object? coverage = null,Object? passports = null,}) {
  return _then(_VisaCatalog(
places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, Place>,zones: null == zones ? _self._zones : zones // ignore: cast_nullable_to_non_nullable
as Map<Zone, Set<PlaceCode>>,coverage: null == coverage ? _self._coverage : coverage // ignore: cast_nullable_to_non_nullable
as List<Coverage>,passports: null == passports ? _self._passports : passports // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, PassportRules>,
  ));
}


}

// dart format on
