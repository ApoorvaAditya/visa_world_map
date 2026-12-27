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

 String get english; Map<String, String> get byLanguage;



@override
bool operator ==(Object other) {
  final _this = this as LocalizedText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizedText&&(identical(other.english, _this.english) || other.english == _this.english)&&const DeepCollectionEquality().equals(other.byLanguage, _this.byLanguage));
}


@override
int get hashCode {
  final _this = this as LocalizedText;
  return Object.hash(runtimeType,_this.english,const DeepCollectionEquality().hash(_this.byLanguage));
}

@override
String toString() {
  final _this = this as LocalizedText;
  return 'LocalizedText(english: ${_this.english}, byLanguage: ${_this.byLanguage})';
}


}





/// @nodoc


class _LocalizedText extends LocalizedText {
  const _LocalizedText(this.english,  Map<String, String> byLanguage): _byLanguage = byLanguage,super._();
  

@override final  String english;
 final  Map<String, String> _byLanguage;
@override Map<String, String> get byLanguage {
  if (_byLanguage is EqualUnmodifiableMapView) return _byLanguage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_byLanguage);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizedText&&(identical(other.english, english) || other.english == english)&&const DeepCollectionEquality().equals(other.byLanguage, _byLanguage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,english,const DeepCollectionEquality().hash(_byLanguage));
}

@override
String toString() {
    return 'LocalizedText._internal(english: $english, byLanguage: $byLanguage)';
}


}




// dart format on
