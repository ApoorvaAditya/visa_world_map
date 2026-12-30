// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'non_empty_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NonEmptyList<T> {

 IList<T> get items;



@override
bool operator ==(Object other) {
  final _this = this as NonEmptyList<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NonEmptyList<T>&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as NonEmptyList<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as NonEmptyList<T>;
  return 'NonEmptyList<$T>(items: ${_this.items})';
}


}





/// @nodoc


class _NonEmptyList<T> extends NonEmptyList<T> {
  const _NonEmptyList(this.items): super._();
  

@override final  IList<T> items;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NonEmptyList<T>&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(items));
}

@override
String toString() {
    return 'NonEmptyList<$T>._internal(items: $items)';
}


}




// dart format on
