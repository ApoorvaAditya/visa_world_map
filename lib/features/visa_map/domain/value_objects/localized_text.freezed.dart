// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'localized_text.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalizedText {

 String get english; IMap<String, String> get others;



@override
bool operator ==(Object other) {
  final _this = this as LocalizedText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizedText&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.others, _this.others) || other.others == _this.others));
}


@override
int get hashCode {
  final _this = this as LocalizedText;
  return Object.hash(runtimeType,_this.english,_this.others);
}

@override
String toString() {
  final _this = this as LocalizedText;
  return 'LocalizedText(english: ${_this.english}, others: ${_this.others})';
}


}





/// @nodoc


class _LocalizedText extends LocalizedText {
  const _LocalizedText(this.english, this.others): super._();
  

@override final  String english;
@override final  IMap<String, String> others;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizedText&&(identical(other.english, english) || other.english == english)&&(identical(other.others, others) || other.others == others));
}


@override
int get hashCode {
    return Object.hash(runtimeType,english,others);
}

@override
String toString() {
    return 'LocalizedText._internal(english: $english, others: $others)';
}


}




// dart format on
