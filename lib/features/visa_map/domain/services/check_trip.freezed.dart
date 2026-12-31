// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_trip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripProblem {

 CalendarDate get lastDay;
/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripProblemCopyWith<TripProblem> get copyWith => _$TripProblemCopyWithImpl<TripProblem>(this as TripProblem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TripProblem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripProblem&&(identical(other.lastDay, _this.lastDay) || other.lastDay == _this.lastDay));
}


@override
int get hashCode {
  final _this = this as TripProblem;
  return Object.hash(runtimeType,_this.lastDay);
}

@override
String toString() {
  final _this = this as TripProblem;
  return 'TripProblem(lastDay: ${_this.lastDay})';
}


}

/// @nodoc
abstract mixin class $TripProblemCopyWith<$Res>  {
  factory $TripProblemCopyWith(TripProblem value, $Res Function(TripProblem) _then) = _$TripProblemCopyWithImpl;
@useResult
$Res call({
 CalendarDate lastDay
});




}
/// @nodoc
class _$TripProblemCopyWithImpl<$Res>
    implements $TripProblemCopyWith<$Res> {
  _$TripProblemCopyWithImpl(this._self, this._then);

  final TripProblem _self;
  final $Res Function(TripProblem) _then;

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastDay = null,}) {
  return _then(_self.copyWith(
lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}

}


/// Adds pattern-matching-related methods to [TripProblem].
extension TripProblemPatterns on TripProblem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TripTooLong value)?  tooLong,TResult Function( TripDocumentEnds value)?  documentEnds,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TripTooLong() when tooLong != null:
return tooLong(_that);case TripDocumentEnds() when documentEnds != null:
return documentEnds(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TripTooLong value)  tooLong,required TResult Function( TripDocumentEnds value)  documentEnds,}){
final _that = this;
switch (_that) {
case TripTooLong():
return tooLong(_that);case TripDocumentEnds():
return documentEnds(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TripTooLong value)?  tooLong,TResult? Function( TripDocumentEnds value)?  documentEnds,}){
final _that = this;
switch (_that) {
case TripTooLong() when tooLong != null:
return tooLong(_that);case TripDocumentEnds() when documentEnds != null:
return documentEnds(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CalendarDate lastDay)?  tooLong,TResult Function( TravelDocument document,  CalendarDate lastDay)?  documentEnds,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TripTooLong() when tooLong != null:
return tooLong(_that.lastDay);case TripDocumentEnds() when documentEnds != null:
return documentEnds(_that.document,_that.lastDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CalendarDate lastDay)  tooLong,required TResult Function( TravelDocument document,  CalendarDate lastDay)  documentEnds,}) {final _that = this;
switch (_that) {
case TripTooLong():
return tooLong(_that.lastDay);case TripDocumentEnds():
return documentEnds(_that.document,_that.lastDay);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CalendarDate lastDay)?  tooLong,TResult? Function( TravelDocument document,  CalendarDate lastDay)?  documentEnds,}) {final _that = this;
switch (_that) {
case TripTooLong() when tooLong != null:
return tooLong(_that.lastDay);case TripDocumentEnds() when documentEnds != null:
return documentEnds(_that.document,_that.lastDay);case _:
  return null;

}
}

}

/// @nodoc


class TripTooLong implements TripProblem {
  const TripTooLong(this.lastDay);
  

@override final  CalendarDate lastDay;

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripTooLongCopyWith<TripTooLong> get copyWith => _$TripTooLongCopyWithImpl<TripTooLong>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripTooLong&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lastDay);
}

@override
String toString() {
    return 'TripProblem.tooLong(lastDay: $lastDay)';
}


}

/// @nodoc
abstract mixin class $TripTooLongCopyWith<$Res> implements $TripProblemCopyWith<$Res> {
  factory $TripTooLongCopyWith(TripTooLong value, $Res Function(TripTooLong) _then) = _$TripTooLongCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate lastDay
});




}
/// @nodoc
class _$TripTooLongCopyWithImpl<$Res>
    implements $TripTooLongCopyWith<$Res> {
  _$TripTooLongCopyWithImpl(this._self, this._then);

  final TripTooLong _self;
  final $Res Function(TripTooLong) _then;

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastDay = null,}) {
  return _then(TripTooLong(
null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}


}

/// @nodoc


class TripDocumentEnds implements TripProblem {
  const TripDocumentEnds(this.document, this.lastDay);
  

 final  TravelDocument document;
@override final  CalendarDate lastDay;

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripDocumentEndsCopyWith<TripDocumentEnds> get copyWith => _$TripDocumentEndsCopyWithImpl<TripDocumentEnds>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripDocumentEnds&&(identical(other.document, document) || other.document == document)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document,lastDay);
}

@override
String toString() {
    return 'TripProblem.documentEnds(document: $document, lastDay: $lastDay)';
}


}

/// @nodoc
abstract mixin class $TripDocumentEndsCopyWith<$Res> implements $TripProblemCopyWith<$Res> {
  factory $TripDocumentEndsCopyWith(TripDocumentEnds value, $Res Function(TripDocumentEnds) _then) = _$TripDocumentEndsCopyWithImpl;
@override @useResult
$Res call({
 TravelDocument document, CalendarDate lastDay
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$TripDocumentEndsCopyWithImpl<$Res>
    implements $TripDocumentEndsCopyWith<$Res> {
  _$TripDocumentEndsCopyWithImpl(this._self, this._then);

  final TripDocumentEnds _self;
  final $Res Function(TripDocumentEnds) _then;

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? document = null,Object? lastDay = null,}) {
  return _then(TripDocumentEnds(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as CalendarDate,
  ));
}

/// Create a copy of TripProblem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get document {
  
  return $TravelDocumentCopyWith<$Res>(_self.document, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}

/// @nodoc
mixin _$TripWay {

 AccessWay get way;/// Why it does not do. Empty when it does.
 IList<TripProblem> get problems;
/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripWayCopyWith<TripWay> get copyWith => _$TripWayCopyWithImpl<TripWay>(this as TripWay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TripWay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripWay&&(identical(other.way, _this.way) || other.way == _this.way)&&const DeepCollectionEquality().equals(other.problems, _this.problems));
}


@override
int get hashCode {
  final _this = this as TripWay;
  return Object.hash(runtimeType,_this.way,const DeepCollectionEquality().hash(_this.problems));
}

@override
String toString() {
  final _this = this as TripWay;
  return 'TripWay(way: ${_this.way}, problems: ${_this.problems})';
}


}

/// @nodoc
abstract mixin class $TripWayCopyWith<$Res>  {
  factory $TripWayCopyWith(TripWay value, $Res Function(TripWay) _then) = _$TripWayCopyWithImpl;
@useResult
$Res call({
 AccessWay way, IList<TripProblem> problems
});


$AccessWayCopyWith<$Res> get way;

}
/// @nodoc
class _$TripWayCopyWithImpl<$Res>
    implements $TripWayCopyWith<$Res> {
  _$TripWayCopyWithImpl(this._self, this._then);

  final TripWay _self;
  final $Res Function(TripWay) _then;

/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? way = null,Object? problems = null,}) {
  return _then(TripWay(
way: null == way ? _self.way : way // ignore: cast_nullable_to_non_nullable
as AccessWay,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as IList<TripProblem>,
  ));
}
/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccessWayCopyWith<$Res> get way {
  
  return $AccessWayCopyWith<$Res>(_self.way, (value) {
    return _then(_self.copyWith(way: value));
  });
}
}


/// Adds pattern-matching-related methods to [TripWay].
extension TripWayPatterns on TripWay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripWay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripWay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripWay value)  $default,){
final _that = this;
switch (_that) {
case _TripWay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripWay value)?  $default,){
final _that = this;
switch (_that) {
case _TripWay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccessWay way,  IList<TripProblem> problems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripWay() when $default != null:
return $default(_that.way,_that.problems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccessWay way,  IList<TripProblem> problems)  $default,) {final _that = this;
switch (_that) {
case _TripWay():
return $default(_that.way,_that.problems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccessWay way,  IList<TripProblem> problems)?  $default,) {final _that = this;
switch (_that) {
case _TripWay() when $default != null:
return $default(_that.way,_that.problems);case _:
  return null;

}
}

}

/// @nodoc


class _TripWay extends TripWay {
  const _TripWay({required this.way, required this.problems}): super._();
  

@override final  AccessWay way;
/// Why it does not do. Empty when it does.
@override final  IList<TripProblem> problems;

/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripWayCopyWith<_TripWay> get copyWith => __$TripWayCopyWithImpl<_TripWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripWay&&(identical(other.way, way) || other.way == way)&&const DeepCollectionEquality().equals(other.problems, problems));
}


@override
int get hashCode {
    return Object.hash(runtimeType,way,const DeepCollectionEquality().hash(problems));
}

@override
String toString() {
    return 'TripWay(way: $way, problems: $problems)';
}


}

/// @nodoc
abstract mixin class _$TripWayCopyWith<$Res> implements $TripWayCopyWith<$Res> {
  factory _$TripWayCopyWith(_TripWay value, $Res Function(_TripWay) _then) = __$TripWayCopyWithImpl;
@override @useResult
$Res call({
 AccessWay way, IList<TripProblem> problems
});


@override $AccessWayCopyWith<$Res> get way;

}
/// @nodoc
class __$TripWayCopyWithImpl<$Res>
    implements _$TripWayCopyWith<$Res> {
  __$TripWayCopyWithImpl(this._self, this._then);

  final _TripWay _self;
  final $Res Function(_TripWay) _then;

/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? way = null,Object? problems = null,}) {
  return _then(_TripWay(
way: null == way ? _self.way : way // ignore: cast_nullable_to_non_nullable
as AccessWay,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as IList<TripProblem>,
  ));
}

/// Create a copy of TripWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccessWayCopyWith<$Res> get way {
  
  return $AccessWayCopyWith<$Res>(_self.way, (value) {
    return _then(_self.copyWith(way: value));
  });
}
}

/// @nodoc
mixin _$TripCheck {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripCheck);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripCheck()';
}


}

/// @nodoc
class $TripCheckCopyWith<$Res>  {
$TripCheckCopyWith(TripCheck _, $Res Function(TripCheck) __);
}


/// Adds pattern-matching-related methods to [TripCheck].
extension TripCheckPatterns on TripCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TripWithoutPassport value)?  noPassport,TResult Function( TripUnknown value)?  unknown,TResult Function( TripAnswered value)?  answered,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TripWithoutPassport() when noPassport != null:
return noPassport(_that);case TripUnknown() when unknown != null:
return unknown(_that);case TripAnswered() when answered != null:
return answered(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TripWithoutPassport value)  noPassport,required TResult Function( TripUnknown value)  unknown,required TResult Function( TripAnswered value)  answered,}){
final _that = this;
switch (_that) {
case TripWithoutPassport():
return noPassport(_that);case TripUnknown():
return unknown(_that);case TripAnswered():
return answered(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TripWithoutPassport value)?  noPassport,TResult? Function( TripUnknown value)?  unknown,TResult? Function( TripAnswered value)?  answered,}){
final _that = this;
switch (_that) {
case TripWithoutPassport() when noPassport != null:
return noPassport(_that);case TripUnknown() when unknown != null:
return unknown(_that);case TripAnswered() when answered != null:
return answered(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noPassport,TResult Function()?  unknown,TResult Function( NonEmptyList<TripWay> ways,  Option<({Passport passport, CalendarDate lastDay})> endsSoon)?  answered,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TripWithoutPassport() when noPassport != null:
return noPassport();case TripUnknown() when unknown != null:
return unknown();case TripAnswered() when answered != null:
return answered(_that.ways,_that.endsSoon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noPassport,required TResult Function()  unknown,required TResult Function( NonEmptyList<TripWay> ways,  Option<({Passport passport, CalendarDate lastDay})> endsSoon)  answered,}) {final _that = this;
switch (_that) {
case TripWithoutPassport():
return noPassport();case TripUnknown():
return unknown();case TripAnswered():
return answered(_that.ways,_that.endsSoon);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noPassport,TResult? Function()?  unknown,TResult? Function( NonEmptyList<TripWay> ways,  Option<({Passport passport, CalendarDate lastDay})> endsSoon)?  answered,}) {final _that = this;
switch (_that) {
case TripWithoutPassport() when noPassport != null:
return noPassport();case TripUnknown() when unknown != null:
return unknown();case TripAnswered() when answered != null:
return answered(_that.ways,_that.endsSoon);case _:
  return null;

}
}

}

/// @nodoc


class TripWithoutPassport implements TripCheck {
  const TripWithoutPassport();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripWithoutPassport);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripCheck.noPassport()';
}


}




/// @nodoc


class TripUnknown implements TripCheck {
  const TripUnknown();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripUnknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TripCheck.unknown()';
}


}




/// @nodoc


class TripAnswered implements TripCheck {
  const TripAnswered(this.ways, {required this.endsSoon});
  

 final  NonEmptyList<TripWay> ways;
/// Your passport, when it ends less than [passportMargin] months after the
/// trip. Many countries ask for that much, and the rules do not say which.
 final  Option<({Passport passport, CalendarDate lastDay})> endsSoon;

/// Create a copy of TripCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripAnsweredCopyWith<TripAnswered> get copyWith => _$TripAnsweredCopyWithImpl<TripAnswered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripAnswered&&(identical(other.ways, ways) || other.ways == ways)&&(identical(other.endsSoon, endsSoon) || other.endsSoon == endsSoon));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ways,endsSoon);
}

@override
String toString() {
    return 'TripCheck.answered(ways: $ways, endsSoon: $endsSoon)';
}


}

/// @nodoc
abstract mixin class $TripAnsweredCopyWith<$Res> implements $TripCheckCopyWith<$Res> {
  factory $TripAnsweredCopyWith(TripAnswered value, $Res Function(TripAnswered) _then) = _$TripAnsweredCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<TripWay> ways, Option<({Passport passport, CalendarDate lastDay})> endsSoon
});




}
/// @nodoc
class _$TripAnsweredCopyWithImpl<$Res>
    implements $TripAnsweredCopyWith<$Res> {
  _$TripAnsweredCopyWithImpl(this._self, this._then);

  final TripAnswered _self;
  final $Res Function(TripAnswered) _then;

/// Create a copy of TripCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ways = null,Object? endsSoon = null,}) {
  return _then(TripAnswered(
null == ways ? _self.ways : ways // ignore: cast_nullable_to_non_nullable
as NonEmptyList<TripWay>,endsSoon: null == endsSoon ? _self.endsSoon : endsSoon // ignore: cast_nullable_to_non_nullable
as Option<({Passport passport, CalendarDate lastDay})>,
  ));
}


}

// dart format on
