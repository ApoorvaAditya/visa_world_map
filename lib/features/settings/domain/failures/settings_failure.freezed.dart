// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsFailure()';
}


}

/// @nodoc
class $SettingsFailureCopyWith<$Res>  {
$SettingsFailureCopyWith(SettingsFailure _, $Res Function(SettingsFailure) __);
}


/// Adds pattern-matching-related methods to [SettingsFailure].
extension SettingsFailurePatterns on SettingsFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsStorageFailure value)?  storage,TResult Function( SettingsCorruptedDataFailure value)?  corruptedData,TResult Function( SettingsNoNotificationsFailure value)?  noNotifications,TResult Function( SettingsRemindersNotStoppedFailure value)?  remindersNotStopped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsStorageFailure() when storage != null:
return storage(_that);case SettingsCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case SettingsNoNotificationsFailure() when noNotifications != null:
return noNotifications(_that);case SettingsRemindersNotStoppedFailure() when remindersNotStopped != null:
return remindersNotStopped(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsStorageFailure value)  storage,required TResult Function( SettingsCorruptedDataFailure value)  corruptedData,required TResult Function( SettingsNoNotificationsFailure value)  noNotifications,required TResult Function( SettingsRemindersNotStoppedFailure value)  remindersNotStopped,}){
final _that = this;
switch (_that) {
case SettingsStorageFailure():
return storage(_that);case SettingsCorruptedDataFailure():
return corruptedData(_that);case SettingsNoNotificationsFailure():
return noNotifications(_that);case SettingsRemindersNotStoppedFailure():
return remindersNotStopped(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsStorageFailure value)?  storage,TResult? Function( SettingsCorruptedDataFailure value)?  corruptedData,TResult? Function( SettingsNoNotificationsFailure value)?  noNotifications,TResult? Function( SettingsRemindersNotStoppedFailure value)?  remindersNotStopped,}){
final _that = this;
switch (_that) {
case SettingsStorageFailure() when storage != null:
return storage(_that);case SettingsCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case SettingsNoNotificationsFailure() when noNotifications != null:
return noNotifications(_that);case SettingsRemindersNotStoppedFailure() when remindersNotStopped != null:
return remindersNotStopped(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storage,TResult Function()?  corruptedData,TResult Function()?  noNotifications,TResult Function()?  remindersNotStopped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsStorageFailure() when storage != null:
return storage();case SettingsCorruptedDataFailure() when corruptedData != null:
return corruptedData();case SettingsNoNotificationsFailure() when noNotifications != null:
return noNotifications();case SettingsRemindersNotStoppedFailure() when remindersNotStopped != null:
return remindersNotStopped();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storage,required TResult Function()  corruptedData,required TResult Function()  noNotifications,required TResult Function()  remindersNotStopped,}) {final _that = this;
switch (_that) {
case SettingsStorageFailure():
return storage();case SettingsCorruptedDataFailure():
return corruptedData();case SettingsNoNotificationsFailure():
return noNotifications();case SettingsRemindersNotStoppedFailure():
return remindersNotStopped();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storage,TResult? Function()?  corruptedData,TResult? Function()?  noNotifications,TResult? Function()?  remindersNotStopped,}) {final _that = this;
switch (_that) {
case SettingsStorageFailure() when storage != null:
return storage();case SettingsCorruptedDataFailure() when corruptedData != null:
return corruptedData();case SettingsNoNotificationsFailure() when noNotifications != null:
return noNotifications();case SettingsRemindersNotStoppedFailure() when remindersNotStopped != null:
return remindersNotStopped();case _:
  return null;

}
}

}

/// @nodoc


class SettingsStorageFailure implements SettingsFailure {
  const SettingsStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsFailure.storage()';
}


}




/// @nodoc


class SettingsCorruptedDataFailure implements SettingsFailure {
  const SettingsCorruptedDataFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsCorruptedDataFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsFailure.corruptedData()';
}


}




/// @nodoc


class SettingsNoNotificationsFailure implements SettingsFailure {
  const SettingsNoNotificationsFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsNoNotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsFailure.noNotifications()';
}


}




/// @nodoc


class SettingsRemindersNotStoppedFailure implements SettingsFailure {
  const SettingsRemindersNotStoppedFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsRemindersNotStoppedFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsFailure.remindersNotStopped()';
}


}




// dart format on
