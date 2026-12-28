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

 Issuer get issuer; VisaApplication get application; NonEmptyList<PlaceChange> get changes;/// How many places are new with a visa for a single entry.
 int get newWithSingleEntry; List<PlaceCode> get lessFrom;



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
  

@override final  Issuer issuer;
@override final  VisaApplication application;
@override final  NonEmptyList<PlaceChange> changes;
/// How many places are new with a visa for a single entry.
@override final  int newWithSingleEntry;
 final  List<PlaceCode> _lessFrom;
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
mixin _$PermitIdea {

 Issuer get issuer; NonEmptyList<PlaceChange> get changes;/// How many places are new with permanent residence.
 int get newWhenPermanent; List<PlaceCode> get lessFrom;



@override
bool operator ==(Object other) {
  final _this = this as PermitIdea;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermitIdea&&(identical(other.issuer, _this.issuer) || other.issuer == _this.issuer)&&(identical(other.changes, _this.changes) || other.changes == _this.changes)&&(identical(other.newWhenPermanent, _this.newWhenPermanent) || other.newWhenPermanent == _this.newWhenPermanent)&&const DeepCollectionEquality().equals(other.lessFrom, _this.lessFrom));
}


@override
int get hashCode {
  final _this = this as PermitIdea;
  return Object.hash(runtimeType,_this.issuer,_this.changes,_this.newWhenPermanent,const DeepCollectionEquality().hash(_this.lessFrom));
}

@override
String toString() {
  final _this = this as PermitIdea;
  return 'PermitIdea(issuer: ${_this.issuer}, changes: ${_this.changes}, newWhenPermanent: ${_this.newWhenPermanent}, lessFrom: ${_this.lessFrom})';
}


}





/// @nodoc


class _PermitIdea extends PermitIdea {
  const _PermitIdea({required this.issuer, required this.changes, required this.newWhenPermanent, required  List<PlaceCode> lessFrom}): _lessFrom = lessFrom,super._();
  

@override final  Issuer issuer;
@override final  NonEmptyList<PlaceChange> changes;
/// How many places are new with permanent residence.
@override final  int newWhenPermanent;
 final  List<PlaceCode> _lessFrom;
@override List<PlaceCode> get lessFrom {
  if (_lessFrom is EqualUnmodifiableListView) return _lessFrom;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessFrom);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermitIdea&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.newWhenPermanent, newWhenPermanent) || other.newWhenPermanent == newWhenPermanent)&&const DeepCollectionEquality().equals(other.lessFrom, _lessFrom));
}


@override
int get hashCode {
    return Object.hash(runtimeType,issuer,changes,newWhenPermanent,const DeepCollectionEquality().hash(_lessFrom));
}

@override
String toString() {
    return 'PermitIdea._internal(issuer: $issuer, changes: $changes, newWhenPermanent: $newWhenPermanent, lessFrom: $lessFrom)';
}


}




/// @nodoc
mixin _$VisaComparison {

 PlaceCode get place;/// The visa of the place itself. `None` when it issues none, such as a
/// territory of another country.
 Option<VisaIdea> get own;/// Other visas that make it easier, the easiest way in first.
 List<VisaIdea> get others;



@override
bool operator ==(Object other) {
  final _this = this as VisaComparison;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaComparison&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.own, _this.own) || other.own == _this.own)&&const DeepCollectionEquality().equals(other.others, _this.others));
}


@override
int get hashCode {
  final _this = this as VisaComparison;
  return Object.hash(runtimeType,_this.place,_this.own,const DeepCollectionEquality().hash(_this.others));
}

@override
String toString() {
  final _this = this as VisaComparison;
  return 'VisaComparison(place: ${_this.place}, own: ${_this.own}, others: ${_this.others})';
}


}





/// @nodoc


class _VisaComparison extends VisaComparison {
  const _VisaComparison({required this.place, required this.own, required  List<VisaIdea> others}): _others = others,super._();
  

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





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisaComparison&&(identical(other.place, place) || other.place == place)&&(identical(other.own, own) || other.own == own)&&const DeepCollectionEquality().equals(other.others, _others));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,own,const DeepCollectionEquality().hash(_others));
}

@override
String toString() {
    return 'VisaComparison._internal(place: $place, own: $own, others: $others)';
}


}




// dart format on
