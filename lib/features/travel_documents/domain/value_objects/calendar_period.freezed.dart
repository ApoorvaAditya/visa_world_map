// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarPeriod {

 int get count; PeriodUnit get unit;



@override
bool operator ==(Object other) {
  final _this = this as CalendarPeriod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarPeriod&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}


@override
int get hashCode {
  final _this = this as CalendarPeriod;
  return Object.hash(runtimeType,_this.count,_this.unit);
}

@override
String toString() {
  final _this = this as CalendarPeriod;
  return 'CalendarPeriod(count: ${_this.count}, unit: ${_this.unit})';
}


}





/// @nodoc


class _CalendarPeriod extends CalendarPeriod {
  const _CalendarPeriod(this.count, this.unit): super._();
  

@override final  int count;
@override final  PeriodUnit unit;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarPeriod&&(identical(other.count, count) || other.count == count)&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,unit);
}

@override
String toString() {
    return 'CalendarPeriod._internal(count: $count, unit: $unit)';
}


}




// dart format on
