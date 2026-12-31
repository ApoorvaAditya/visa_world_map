// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exchange_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExchangeFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExchangeFailure()';
}


}

/// @nodoc
class $ExchangeFailureCopyWith<$Res>  {
$ExchangeFailureCopyWith(ExchangeFailure _, $Res Function(ExchangeFailure) __);
}


/// Adds pattern-matching-related methods to [ExchangeFailure].
extension ExchangeFailurePatterns on ExchangeFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExchangeSharingFailure value)?  sharing,TResult Function( ExchangeClipboardFailure value)?  clipboard,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExchangeSharingFailure() when sharing != null:
return sharing(_that);case ExchangeClipboardFailure() when clipboard != null:
return clipboard(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExchangeSharingFailure value)  sharing,required TResult Function( ExchangeClipboardFailure value)  clipboard,}){
final _that = this;
switch (_that) {
case ExchangeSharingFailure():
return sharing(_that);case ExchangeClipboardFailure():
return clipboard(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExchangeSharingFailure value)?  sharing,TResult? Function( ExchangeClipboardFailure value)?  clipboard,}){
final _that = this;
switch (_that) {
case ExchangeSharingFailure() when sharing != null:
return sharing(_that);case ExchangeClipboardFailure() when clipboard != null:
return clipboard(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  sharing,TResult Function()?  clipboard,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExchangeSharingFailure() when sharing != null:
return sharing();case ExchangeClipboardFailure() when clipboard != null:
return clipboard();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  sharing,required TResult Function()  clipboard,}) {final _that = this;
switch (_that) {
case ExchangeSharingFailure():
return sharing();case ExchangeClipboardFailure():
return clipboard();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  sharing,TResult? Function()?  clipboard,}) {final _that = this;
switch (_that) {
case ExchangeSharingFailure() when sharing != null:
return sharing();case ExchangeClipboardFailure() when clipboard != null:
return clipboard();case _:
  return null;

}
}

}

/// @nodoc


class ExchangeSharingFailure implements ExchangeFailure {
  const ExchangeSharingFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeSharingFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExchangeFailure.sharing()';
}


}




/// @nodoc


class ExchangeClipboardFailure implements ExchangeFailure {
  const ExchangeClipboardFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeClipboardFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExchangeFailure.clipboard()';
}


}




// dart format on
