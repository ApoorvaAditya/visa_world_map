// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_note.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReminderNote {

 CalendarDate get day; String get title; String get body;
/// Create a copy of ReminderNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderNoteCopyWith<ReminderNote> get copyWith => _$ReminderNoteCopyWithImpl<ReminderNote>(this as ReminderNote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReminderNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderNote&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body));
}


@override
int get hashCode {
  final _this = this as ReminderNote;
  return Object.hash(runtimeType,_this.day,_this.title,_this.body);
}

@override
String toString() {
  final _this = this as ReminderNote;
  return 'ReminderNote(day: ${_this.day}, title: ${_this.title}, body: ${_this.body})';
}


}

/// @nodoc
abstract mixin class $ReminderNoteCopyWith<$Res>  {
  factory $ReminderNoteCopyWith(ReminderNote value, $Res Function(ReminderNote) _then) = _$ReminderNoteCopyWithImpl;
@useResult
$Res call({
 CalendarDate day, String title, String body
});




}
/// @nodoc
class _$ReminderNoteCopyWithImpl<$Res>
    implements $ReminderNoteCopyWith<$Res> {
  _$ReminderNoteCopyWithImpl(this._self, this._then);

  final ReminderNote _self;
  final $Res Function(ReminderNote) _then;

/// Create a copy of ReminderNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? title = null,Object? body = null,}) {
  return _then(ReminderNote(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as CalendarDate,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderNote].
extension ReminderNotePatterns on ReminderNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderNote value)  $default,){
final _that = this;
switch (_that) {
case _ReminderNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderNote value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarDate day,  String title,  String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderNote() when $default != null:
return $default(_that.day,_that.title,_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarDate day,  String title,  String body)  $default,) {final _that = this;
switch (_that) {
case _ReminderNote():
return $default(_that.day,_that.title,_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarDate day,  String title,  String body)?  $default,) {final _that = this;
switch (_that) {
case _ReminderNote() when $default != null:
return $default(_that.day,_that.title,_that.body);case _:
  return null;

}
}

}

/// @nodoc


class _ReminderNote implements ReminderNote {
  const _ReminderNote({required this.day, required this.title, required this.body});
  

@override final  CalendarDate day;
@override final  String title;
@override final  String body;

/// Create a copy of ReminderNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderNoteCopyWith<_ReminderNote> get copyWith => __$ReminderNoteCopyWithImpl<_ReminderNote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderNote&&(identical(other.day, day) || other.day == day)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,title,body);
}

@override
String toString() {
    return 'ReminderNote(day: $day, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class _$ReminderNoteCopyWith<$Res> implements $ReminderNoteCopyWith<$Res> {
  factory _$ReminderNoteCopyWith(_ReminderNote value, $Res Function(_ReminderNote) _then) = __$ReminderNoteCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate day, String title, String body
});




}
/// @nodoc
class __$ReminderNoteCopyWithImpl<$Res>
    implements _$ReminderNoteCopyWith<$Res> {
  __$ReminderNoteCopyWithImpl(this._self, this._then);

  final _ReminderNote _self;
  final $Res Function(_ReminderNote) _then;

/// Create a copy of ReminderNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? title = null,Object? body = null,}) {
  return _then(_ReminderNote(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as CalendarDate,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
