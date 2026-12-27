// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stay.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Stay {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Stay);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Stay()';
}


}

/// @nodoc
class $StayCopyWith<$Res>  {
$StayCopyWith(Stay _, $Res Function(Stay) __);
}


/// Adds pattern-matching-related methods to [Stay].
extension StayPatterns on Stay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StayUpTo value)?  upTo,TResult Function( StayUnlimited value)?  unlimited,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StayUpTo() when upTo != null:
return upTo(_that);case StayUnlimited() when unlimited != null:
return unlimited(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StayUpTo value)  upTo,required TResult Function( StayUnlimited value)  unlimited,}){
final _that = this;
switch (_that) {
case StayUpTo():
return upTo(_that);case StayUnlimited():
return unlimited(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StayUpTo value)?  upTo,TResult? Function( StayUnlimited value)?  unlimited,}){
final _that = this;
switch (_that) {
case StayUpTo() when upTo != null:
return upTo(_that);case StayUnlimited() when unlimited != null:
return unlimited(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CalendarPeriod period)?  upTo,TResult Function()?  unlimited,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StayUpTo() when upTo != null:
return upTo(_that.period);case StayUnlimited() when unlimited != null:
return unlimited();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CalendarPeriod period)  upTo,required TResult Function()  unlimited,}) {final _that = this;
switch (_that) {
case StayUpTo():
return upTo(_that.period);case StayUnlimited():
return unlimited();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CalendarPeriod period)?  upTo,TResult? Function()?  unlimited,}) {final _that = this;
switch (_that) {
case StayUpTo() when upTo != null:
return upTo(_that.period);case StayUnlimited() when unlimited != null:
return unlimited();case _:
  return null;

}
}

}

/// @nodoc


class StayUpTo extends Stay {
  const StayUpTo(this.period): super._();
  

 final  CalendarPeriod period;

/// Create a copy of Stay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StayUpToCopyWith<StayUpTo> get copyWith => _$StayUpToCopyWithImpl<StayUpTo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StayUpTo&&(identical(other.period, period) || other.period == period));
}


@override
int get hashCode {
    return Object.hash(runtimeType,period);
}

@override
String toString() {
    return 'Stay.upTo(period: $period)';
}


}

/// @nodoc
abstract mixin class $StayUpToCopyWith<$Res> implements $StayCopyWith<$Res> {
  factory $StayUpToCopyWith(StayUpTo value, $Res Function(StayUpTo) _then) = _$StayUpToCopyWithImpl;
@useResult
$Res call({
 CalendarPeriod period
});




}
/// @nodoc
class _$StayUpToCopyWithImpl<$Res>
    implements $StayUpToCopyWith<$Res> {
  _$StayUpToCopyWithImpl(this._self, this._then);

  final StayUpTo _self;
  final $Res Function(StayUpTo) _then;

/// Create a copy of Stay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? period = null,}) {
  return _then(StayUpTo(
null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CalendarPeriod,
  ));
}


}

/// @nodoc


class StayUnlimited extends Stay {
  const StayUnlimited(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StayUnlimited);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Stay.unlimited()';
}


}




// dart format on
