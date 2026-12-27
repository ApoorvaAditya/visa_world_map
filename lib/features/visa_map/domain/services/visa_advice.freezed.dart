// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visa_advice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisaIdea {

/// Whose visa: a country, or a zone that shares one.
 Issuer get issuer; VisaApplication get application;/// Every place that gets easier with a multiple-entry visa.
 NonEmptyList<PlaceChange> get changes;/// How many places are new with a visa for a single entry.
 int get newWithSingleEntry;/// Members of the zone whose visas open fewer new places than this.
 List<PlaceCode> get lessFrom;



@override
bool operator ==(Object other) {
  final _this = this as VisaIdea;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaIdea&&(identical(other.issuer, _this.issuer) || other.issuer == _this.issuer)&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.changes, _this.changes) || other.changes == _this.changes)&&(identical(other.newWithSingleEntry, _this.newWithSingleEntry) || other.newWithSingleEntry == _this.newWithSingleEntry)&&const DeepCollectionEquality().equals(other.lessFrom, _this.lessFrom));
}


@override
int get hashCode {
  final _this = this as VisaIdea;
  return Object.hash(runtimeType,_this.issuer,_this.application,_this.changes,_this.newWithSingleEntry,const DeepCollectionEquality().hash(_this.lessFrom));
}

@override
String toString() {
  final _this = this as VisaIdea;
  return 'VisaIdea(issuer: ${_this.issuer}, application: ${_this.application}, changes: ${_this.changes}, newWithSingleEntry: ${_this.newWithSingleEntry}, lessFrom: ${_this.lessFrom})';
}


}





/// @nodoc


class _VisaIdea extends VisaIdea {
  const _VisaIdea({required this.issuer, required this.application, required this.changes, required this.newWithSingleEntry, required  List<PlaceCode> lessFrom}): _lessFrom = lessFrom,super._();
  

/// Whose visa: a country, or a zone that shares one.
@override final  Issuer issuer;
@override final  VisaApplication application;
/// Every place that gets easier with a multiple-entry visa.
@override final  NonEmptyList<PlaceChange> changes;
/// How many places are new with a visa for a single entry.
@override final  int newWithSingleEntry;
/// Members of the zone whose visas open fewer new places than this.
 final  List<PlaceCode> _lessFrom;
/// Members of the zone whose visas open fewer new places than this.
@override List<PlaceCode> get lessFrom {
  if (_lessFrom is EqualUnmodifiableListView) return _lessFrom;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessFrom);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisaIdea&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.application, application) || other.application == application)&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.newWithSingleEntry, newWithSingleEntry) || other.newWithSingleEntry == newWithSingleEntry)&&const DeepCollectionEquality().equals(other.lessFrom, _lessFrom));
}


@override
int get hashCode {
    return Object.hash(runtimeType,issuer,application,changes,newWithSingleEntry,const DeepCollectionEquality().hash(_lessFrom));
}

@override
String toString() {
    return 'VisaIdea._internal(issuer: $issuer, application: $application, changes: $changes, newWithSingleEntry: $newWithSingleEntry, lessFrom: $lessFrom)';
}


}




/// @nodoc
mixin _$VisaVerdict {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaVerdict);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaVerdict()';
}


}

/// @nodoc
class $VisaVerdictCopyWith<$Res>  {
$VisaVerdictCopyWith(VisaVerdict _, $Res Function(VisaVerdict) __);
}


/// Adds pattern-matching-related methods to [VisaVerdict].
extension VisaVerdictPatterns on VisaVerdict {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OwnVisaOnline value)?  ownOnline,TResult Function( OwnVisa value)?  own,TResult Function( OtherVisa value)?  other,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OwnVisaOnline() when ownOnline != null:
return ownOnline(_that);case OwnVisa() when own != null:
return own(_that);case OtherVisa() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OwnVisaOnline value)  ownOnline,required TResult Function( OwnVisa value)  own,required TResult Function( OtherVisa value)  other,}){
final _that = this;
switch (_that) {
case OwnVisaOnline():
return ownOnline(_that);case OwnVisa():
return own(_that);case OtherVisa():
return other(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OwnVisaOnline value)?  ownOnline,TResult? Function( OwnVisa value)?  own,TResult? Function( OtherVisa value)?  other,}){
final _that = this;
switch (_that) {
case OwnVisaOnline() when ownOnline != null:
return ownOnline(_that);case OwnVisa() when own != null:
return own(_that);case OtherVisa() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ownOnline,TResult Function()?  own,TResult Function( VisaIdea idea)?  other,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OwnVisaOnline() when ownOnline != null:
return ownOnline();case OwnVisa() when own != null:
return own();case OtherVisa() when other != null:
return other(_that.idea);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ownOnline,required TResult Function()  own,required TResult Function( VisaIdea idea)  other,}) {final _that = this;
switch (_that) {
case OwnVisaOnline():
return ownOnline();case OwnVisa():
return own();case OtherVisa():
return other(_that.idea);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ownOnline,TResult? Function()?  own,TResult? Function( VisaIdea idea)?  other,}) {final _that = this;
switch (_that) {
case OwnVisaOnline() when ownOnline != null:
return ownOnline();case OwnVisa() when own != null:
return own();case OtherVisa() when other != null:
return other(_that.idea);case _:
  return null;

}
}

}

/// @nodoc


class OwnVisaOnline implements VisaVerdict {
  const OwnVisaOnline();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnVisaOnline);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaVerdict.ownOnline()';
}


}




/// @nodoc


class OwnVisa implements VisaVerdict {
  const OwnVisa();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnVisa);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaVerdict.own()';
}


}




/// @nodoc


class OtherVisa implements VisaVerdict {
  const OtherVisa(this.idea);
  

 final  VisaIdea idea;

/// Create a copy of VisaVerdict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtherVisaCopyWith<OtherVisa> get copyWith => _$OtherVisaCopyWithImpl<OtherVisa>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OtherVisa&&(identical(other.idea, idea) || other.idea == idea));
}


@override
int get hashCode {
    return Object.hash(runtimeType,idea);
}

@override
String toString() {
    return 'VisaVerdict.other(idea: $idea)';
}


}

/// @nodoc
abstract mixin class $OtherVisaCopyWith<$Res> implements $VisaVerdictCopyWith<$Res> {
  factory $OtherVisaCopyWith(OtherVisa value, $Res Function(OtherVisa) _then) = _$OtherVisaCopyWithImpl;
@useResult
$Res call({
 VisaIdea idea
});




}
/// @nodoc
class _$OtherVisaCopyWithImpl<$Res>
    implements $OtherVisaCopyWith<$Res> {
  _$OtherVisaCopyWithImpl(this._self, this._then);

  final OtherVisa _self;
  final $Res Function(OtherVisa) _then;

/// Create a copy of VisaVerdict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? idea = null,}) {
  return _then(OtherVisa(
null == idea ? _self.idea : idea // ignore: cast_nullable_to_non_nullable
as VisaIdea,
  ));
}


}

/// @nodoc
mixin _$VisaComparison {

 PlaceCode get place;/// The visa of the place itself. `None` when it issues none, such as a
/// territory of another country.
 Option<VisaIdea> get own;/// Other visas that make it easier, the easiest way in first.
 List<VisaIdea> get others; VisaVerdict get verdict;



@override
bool operator ==(Object other) {
  final _this = this as VisaComparison;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaComparison&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.own, _this.own) || other.own == _this.own)&&const DeepCollectionEquality().equals(other.others, _this.others)&&(identical(other.verdict, _this.verdict) || other.verdict == _this.verdict));
}


@override
int get hashCode {
  final _this = this as VisaComparison;
  return Object.hash(runtimeType,_this.place,_this.own,const DeepCollectionEquality().hash(_this.others),_this.verdict);
}

@override
String toString() {
  final _this = this as VisaComparison;
  return 'VisaComparison(place: ${_this.place}, own: ${_this.own}, others: ${_this.others}, verdict: ${_this.verdict})';
}


}





/// @nodoc


class _VisaComparison extends VisaComparison {
  const _VisaComparison({required this.place, required this.own, required  List<VisaIdea> others, required this.verdict}): _others = others,super._();
  

@override final  PlaceCode place;
/// The visa of the place itself. `None` when it issues none, such as a
/// territory of another country.
@override final  Option<VisaIdea> own;
/// Other visas that make it easier, the easiest way in first.
 final  List<VisaIdea> _others;
/// Other visas that make it easier, the easiest way in first.
@override List<VisaIdea> get others {
  if (_others is EqualUnmodifiableListView) return _others;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_others);
}

@override final  VisaVerdict verdict;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisaComparison&&(identical(other.place, place) || other.place == place)&&(identical(other.own, own) || other.own == own)&&const DeepCollectionEquality().equals(other.others, _others)&&(identical(other.verdict, verdict) || other.verdict == verdict));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,own,const DeepCollectionEquality().hash(_others),verdict);
}

@override
String toString() {
    return 'VisaComparison._internal(place: $place, own: $own, others: $others, verdict: $verdict)';
}


}




// dart format on
