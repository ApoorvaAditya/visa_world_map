// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FriendsFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsFailure()';
}


}

/// @nodoc
class $FriendsFailureCopyWith<$Res>  {
$FriendsFailureCopyWith(FriendsFailure _, $Res Function(FriendsFailure) __);
}


/// Adds pattern-matching-related methods to [FriendsFailure].
extension FriendsFailurePatterns on FriendsFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FriendsStorageFailure value)?  storage,TResult Function( FriendsCorruptedDataFailure value)?  corruptedData,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FriendsStorageFailure() when storage != null:
return storage(_that);case FriendsCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FriendsStorageFailure value)  storage,required TResult Function( FriendsCorruptedDataFailure value)  corruptedData,}){
final _that = this;
switch (_that) {
case FriendsStorageFailure():
return storage(_that);case FriendsCorruptedDataFailure():
return corruptedData(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FriendsStorageFailure value)?  storage,TResult? Function( FriendsCorruptedDataFailure value)?  corruptedData,}){
final _that = this;
switch (_that) {
case FriendsStorageFailure() when storage != null:
return storage(_that);case FriendsCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storage,TResult Function()?  corruptedData,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FriendsStorageFailure() when storage != null:
return storage();case FriendsCorruptedDataFailure() when corruptedData != null:
return corruptedData();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storage,required TResult Function()  corruptedData,}) {final _that = this;
switch (_that) {
case FriendsStorageFailure():
return storage();case FriendsCorruptedDataFailure():
return corruptedData();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storage,TResult? Function()?  corruptedData,}) {final _that = this;
switch (_that) {
case FriendsStorageFailure() when storage != null:
return storage();case FriendsCorruptedDataFailure() when corruptedData != null:
return corruptedData();case _:
  return null;

}
}

}

/// @nodoc


class FriendsStorageFailure implements FriendsFailure {
  const FriendsStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsFailure.storage()';
}


}




/// @nodoc


class FriendsCorruptedDataFailure implements FriendsFailure {
  const FriendsCorruptedDataFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendsCorruptedDataFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FriendsFailure.corruptedData()';
}


}




// dart format on
