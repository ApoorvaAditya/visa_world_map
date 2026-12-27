// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visa_map_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisaMapFailure {

 String get asset;
/// Create a copy of VisaMapFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapFailureCopyWith<VisaMapFailure> get copyWith => _$VisaMapFailureCopyWithImpl<VisaMapFailure>(this as VisaMapFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisaMapFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapFailure&&(identical(other.asset, _this.asset) || other.asset == _this.asset));
}


@override
int get hashCode {
  final _this = this as VisaMapFailure;
  return Object.hash(runtimeType,_this.asset);
}

@override
String toString() {
  final _this = this as VisaMapFailure;
  return 'VisaMapFailure(asset: ${_this.asset})';
}


}

/// @nodoc
abstract mixin class $VisaMapFailureCopyWith<$Res>  {
  factory $VisaMapFailureCopyWith(VisaMapFailure value, $Res Function(VisaMapFailure) _then) = _$VisaMapFailureCopyWithImpl;
@useResult
$Res call({
 String asset
});




}
/// @nodoc
class _$VisaMapFailureCopyWithImpl<$Res>
    implements $VisaMapFailureCopyWith<$Res> {
  _$VisaMapFailureCopyWithImpl(this._self, this._then);

  final VisaMapFailure _self;
  final $Res Function(VisaMapFailure) _then;

/// Create a copy of VisaMapFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asset = null,}) {
  return _then(VisaMapFailure.unreadableAsset(
null == asset ? _self.asset : asset // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VisaMapFailure].
extension VisaMapFailurePatterns on VisaMapFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisaMapUnreadableAsset value)?  unreadableAsset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisaMapUnreadableAsset() when unreadableAsset != null:
return unreadableAsset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisaMapUnreadableAsset value)  unreadableAsset,}){
final _that = this;
switch (_that) {
case VisaMapUnreadableAsset():
return unreadableAsset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisaMapUnreadableAsset value)?  unreadableAsset,}){
final _that = this;
switch (_that) {
case VisaMapUnreadableAsset() when unreadableAsset != null:
return unreadableAsset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String asset)?  unreadableAsset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisaMapUnreadableAsset() when unreadableAsset != null:
return unreadableAsset(_that.asset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String asset)  unreadableAsset,}) {final _that = this;
switch (_that) {
case VisaMapUnreadableAsset():
return unreadableAsset(_that.asset);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String asset)?  unreadableAsset,}) {final _that = this;
switch (_that) {
case VisaMapUnreadableAsset() when unreadableAsset != null:
return unreadableAsset(_that.asset);case _:
  return null;

}
}

}

/// @nodoc


class VisaMapUnreadableAsset implements VisaMapFailure {
  const VisaMapUnreadableAsset(this.asset);
  

@override final  String asset;

/// Create a copy of VisaMapFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapUnreadableAssetCopyWith<VisaMapUnreadableAsset> get copyWith => _$VisaMapUnreadableAssetCopyWithImpl<VisaMapUnreadableAsset>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapUnreadableAsset&&(identical(other.asset, asset) || other.asset == asset));
}


@override
int get hashCode {
    return Object.hash(runtimeType,asset);
}

@override
String toString() {
    return 'VisaMapFailure.unreadableAsset(asset: $asset)';
}


}

/// @nodoc
abstract mixin class $VisaMapUnreadableAssetCopyWith<$Res> implements $VisaMapFailureCopyWith<$Res> {
  factory $VisaMapUnreadableAssetCopyWith(VisaMapUnreadableAsset value, $Res Function(VisaMapUnreadableAsset) _then) = _$VisaMapUnreadableAssetCopyWithImpl;
@override @useResult
$Res call({
 String asset
});




}
/// @nodoc
class _$VisaMapUnreadableAssetCopyWithImpl<$Res>
    implements $VisaMapUnreadableAssetCopyWith<$Res> {
  _$VisaMapUnreadableAssetCopyWithImpl(this._self, this._then);

  final VisaMapUnreadableAsset _self;
  final $Res Function(VisaMapUnreadableAsset) _then;

/// Create a copy of VisaMapFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asset = null,}) {
  return _then(VisaMapUnreadableAsset(
null == asset ? _self.asset : asset // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
