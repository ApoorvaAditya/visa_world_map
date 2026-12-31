// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminders_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemindersFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemindersFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemindersFailure()';
}


}

/// @nodoc
class $RemindersFailureCopyWith<$Res>  {
$RemindersFailureCopyWith(RemindersFailure _, $Res Function(RemindersFailure) __);
}


/// Adds pattern-matching-related methods to [RemindersFailure].
extension RemindersFailurePatterns on RemindersFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemindersDenied value)?  denied,TResult Function( RemindersUnavailable value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemindersDenied() when denied != null:
return denied(_that);case RemindersUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemindersDenied value)  denied,required TResult Function( RemindersUnavailable value)  unavailable,}){
final _that = this;
switch (_that) {
case RemindersDenied():
return denied(_that);case RemindersUnavailable():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemindersDenied value)?  denied,TResult? Function( RemindersUnavailable value)?  unavailable,}){
final _that = this;
switch (_that) {
case RemindersDenied() when denied != null:
return denied(_that);case RemindersUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  denied,TResult Function()?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemindersDenied() when denied != null:
return denied();case RemindersUnavailable() when unavailable != null:
return unavailable();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  denied,required TResult Function()  unavailable,}) {final _that = this;
switch (_that) {
case RemindersDenied():
return denied();case RemindersUnavailable():
return unavailable();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  denied,TResult? Function()?  unavailable,}) {final _that = this;
switch (_that) {
case RemindersDenied() when denied != null:
return denied();case RemindersUnavailable() when unavailable != null:
return unavailable();case _:
  return null;

}
}

}

/// @nodoc


class RemindersDenied implements RemindersFailure {
  const RemindersDenied();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemindersDenied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemindersFailure.denied()';
}


}




/// @nodoc


class RemindersUnavailable implements RemindersFailure {
  const RemindersUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemindersUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemindersFailure.unavailable()';
}


}




// dart format on
