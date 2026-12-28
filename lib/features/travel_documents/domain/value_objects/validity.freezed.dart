// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Validity {

/// The day it was issued, when known.
 Option<CalendarDate> get issued;/// Its last day, when known.
 Option<CalendarDate> get expiry;



@override
bool operator ==(Object other) {
  final _this = this as Validity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Validity&&(identical(other.issued, _this.issued) || other.issued == _this.issued)&&(identical(other.expiry, _this.expiry) || other.expiry == _this.expiry));
}


@override
int get hashCode {
  final _this = this as Validity;
  return Object.hash(runtimeType,_this.issued,_this.expiry);
}

@override
String toString() {
  final _this = this as Validity;
  return 'Validity(issued: ${_this.issued}, expiry: ${_this.expiry})';
}


}





/// @nodoc


class _Validity extends Validity {
  const _Validity({required this.issued, required this.expiry}): super._();
  

/// The day it was issued, when known.
@override final  Option<CalendarDate> issued;
/// Its last day, when known.
@override final  Option<CalendarDate> expiry;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Validity&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.expiry, expiry) || other.expiry == expiry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,issued,expiry);
}

@override
String toString() {
    return 'Validity._internal(issued: $issued, expiry: $expiry)';
}


}




// dart format on
