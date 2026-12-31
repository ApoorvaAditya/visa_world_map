// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Trip {

/// The day you enter.
 CalendarDate get arrival;/// The day you leave.
 CalendarDate get departure;



@override
bool operator ==(Object other) {
  final _this = this as Trip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Trip&&(identical(other.arrival, _this.arrival) || other.arrival == _this.arrival)&&(identical(other.departure, _this.departure) || other.departure == _this.departure));
}


@override
int get hashCode {
  final _this = this as Trip;
  return Object.hash(runtimeType,_this.arrival,_this.departure);
}

@override
String toString() {
  final _this = this as Trip;
  return 'Trip(arrival: ${_this.arrival}, departure: ${_this.departure})';
}


}





/// @nodoc


class _Trip extends Trip {
  const _Trip({required this.arrival, required this.departure}): super._();
  

/// The day you enter.
@override final  CalendarDate arrival;
/// The day you leave.
@override final  CalendarDate departure;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Trip&&(identical(other.arrival, arrival) || other.arrival == arrival)&&(identical(other.departure, departure) || other.departure == departure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,arrival,departure);
}

@override
String toString() {
    return 'Trip._internal(arrival: $arrival, departure: $departure)';
}


}




// dart format on
