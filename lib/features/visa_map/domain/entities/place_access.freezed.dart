// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_access.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccessWay {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessWay);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccessWay()';
}


}

/// @nodoc
class $AccessWayCopyWith<$Res>  {
$AccessWayCopyWith(AccessWay _, $Res Function(AccessWay) __);
}


/// Adds pattern-matching-related methods to [AccessWay].
extension AccessWayPatterns on AccessWay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeWay value)?  home,TResult Function( CoveredWay value)?  covered,TResult Function( RuleWay value)?  rule,TResult Function( PerkWay value)?  perk,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeWay() when home != null:
return home(_that);case CoveredWay() when covered != null:
return covered(_that);case RuleWay() when rule != null:
return rule(_that);case PerkWay() when perk != null:
return perk(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeWay value)  home,required TResult Function( CoveredWay value)  covered,required TResult Function( RuleWay value)  rule,required TResult Function( PerkWay value)  perk,}){
final _that = this;
switch (_that) {
case HomeWay():
return home(_that);case CoveredWay():
return covered(_that);case RuleWay():
return rule(_that);case PerkWay():
return perk(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeWay value)?  home,TResult? Function( CoveredWay value)?  covered,TResult? Function( RuleWay value)?  rule,TResult? Function( PerkWay value)?  perk,}){
final _that = this;
switch (_that) {
case HomeWay() when home != null:
return home(_that);case CoveredWay() when covered != null:
return covered(_that);case RuleWay() when rule != null:
return rule(_that);case PerkWay() when perk != null:
return perk(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TravelDocument passport)?  home,TResult Function( TravelDocument document)?  covered,TResult Function( TravelDocument passport,  EntryOption option)?  rule,TResult Function( TravelDocument passport,  TravelDocument document,  Perk perk)?  perk,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeWay() when home != null:
return home(_that.passport);case CoveredWay() when covered != null:
return covered(_that.document);case RuleWay() when rule != null:
return rule(_that.passport,_that.option);case PerkWay() when perk != null:
return perk(_that.passport,_that.document,_that.perk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TravelDocument passport)  home,required TResult Function( TravelDocument document)  covered,required TResult Function( TravelDocument passport,  EntryOption option)  rule,required TResult Function( TravelDocument passport,  TravelDocument document,  Perk perk)  perk,}) {final _that = this;
switch (_that) {
case HomeWay():
return home(_that.passport);case CoveredWay():
return covered(_that.document);case RuleWay():
return rule(_that.passport,_that.option);case PerkWay():
return perk(_that.passport,_that.document,_that.perk);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TravelDocument passport)?  home,TResult? Function( TravelDocument document)?  covered,TResult? Function( TravelDocument passport,  EntryOption option)?  rule,TResult? Function( TravelDocument passport,  TravelDocument document,  Perk perk)?  perk,}) {final _that = this;
switch (_that) {
case HomeWay() when home != null:
return home(_that.passport);case CoveredWay() when covered != null:
return covered(_that.document);case RuleWay() when rule != null:
return rule(_that.passport,_that.option);case PerkWay() when perk != null:
return perk(_that.passport,_that.document,_that.perk);case _:
  return null;

}
}

}

/// @nodoc


class HomeWay extends AccessWay {
  const HomeWay(this.passport): super._();
  

 final  TravelDocument passport;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeWayCopyWith<HomeWay> get copyWith => _$HomeWayCopyWithImpl<HomeWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeWay&&(identical(other.passport, passport) || other.passport == passport));
}


@override
int get hashCode {
    return Object.hash(runtimeType,passport);
}

@override
String toString() {
    return 'AccessWay.home(passport: $passport)';
}


}

/// @nodoc
abstract mixin class $HomeWayCopyWith<$Res> implements $AccessWayCopyWith<$Res> {
  factory $HomeWayCopyWith(HomeWay value, $Res Function(HomeWay) _then) = _$HomeWayCopyWithImpl;
@useResult
$Res call({
 TravelDocument passport
});


$TravelDocumentCopyWith<$Res> get passport;

}
/// @nodoc
class _$HomeWayCopyWithImpl<$Res>
    implements $HomeWayCopyWith<$Res> {
  _$HomeWayCopyWithImpl(this._self, this._then);

  final HomeWay _self;
  final $Res Function(HomeWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = null,}) {
  return _then(HomeWay(
null == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get passport {
  
  return $TravelDocumentCopyWith<$Res>(_self.passport, (value) {
    return _then(_self.copyWith(passport: value));
  });
}
}

/// @nodoc


class CoveredWay extends AccessWay {
  const CoveredWay(this.document): super._();
  

 final  TravelDocument document;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoveredWayCopyWith<CoveredWay> get copyWith => _$CoveredWayCopyWithImpl<CoveredWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CoveredWay&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'AccessWay.covered(document: $document)';
}


}

/// @nodoc
abstract mixin class $CoveredWayCopyWith<$Res> implements $AccessWayCopyWith<$Res> {
  factory $CoveredWayCopyWith(CoveredWay value, $Res Function(CoveredWay) _then) = _$CoveredWayCopyWithImpl;
@useResult
$Res call({
 TravelDocument document
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$CoveredWayCopyWithImpl<$Res>
    implements $CoveredWayCopyWith<$Res> {
  _$CoveredWayCopyWithImpl(this._self, this._then);

  final CoveredWay _self;
  final $Res Function(CoveredWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(CoveredWay(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of AccessWay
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


class RuleWay extends AccessWay {
  const RuleWay({required this.passport, required this.option}): super._();
  

 final  TravelDocument passport;
 final  EntryOption option;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuleWayCopyWith<RuleWay> get copyWith => _$RuleWayCopyWithImpl<RuleWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RuleWay&&(identical(other.passport, passport) || other.passport == passport)&&(identical(other.option, option) || other.option == option));
}


@override
int get hashCode {
    return Object.hash(runtimeType,passport,option);
}

@override
String toString() {
    return 'AccessWay.rule(passport: $passport, option: $option)';
}


}

/// @nodoc
abstract mixin class $RuleWayCopyWith<$Res> implements $AccessWayCopyWith<$Res> {
  factory $RuleWayCopyWith(RuleWay value, $Res Function(RuleWay) _then) = _$RuleWayCopyWithImpl;
@useResult
$Res call({
 TravelDocument passport, EntryOption option
});


$TravelDocumentCopyWith<$Res> get passport;$EntryOptionCopyWith<$Res> get option;

}
/// @nodoc
class _$RuleWayCopyWithImpl<$Res>
    implements $RuleWayCopyWith<$Res> {
  _$RuleWayCopyWithImpl(this._self, this._then);

  final RuleWay _self;
  final $Res Function(RuleWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = null,Object? option = null,}) {
  return _then(RuleWay(
passport: null == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as TravelDocument,option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as EntryOption,
  ));
}

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get passport {
  
  return $TravelDocumentCopyWith<$Res>(_self.passport, (value) {
    return _then(_self.copyWith(passport: value));
  });
}/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryOptionCopyWith<$Res> get option {
  
  return $EntryOptionCopyWith<$Res>(_self.option, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}

/// @nodoc


class PerkWay extends AccessWay {
  const PerkWay({required this.passport, required this.document, required this.perk}): super._();
  

 final  TravelDocument passport;
 final  TravelDocument document;
 final  Perk perk;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerkWayCopyWith<PerkWay> get copyWith => _$PerkWayCopyWithImpl<PerkWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PerkWay&&(identical(other.passport, passport) || other.passport == passport)&&(identical(other.document, document) || other.document == document)&&(identical(other.perk, perk) || other.perk == perk));
}


@override
int get hashCode {
    return Object.hash(runtimeType,passport,document,perk);
}

@override
String toString() {
    return 'AccessWay.perk(passport: $passport, document: $document, perk: $perk)';
}


}

/// @nodoc
abstract mixin class $PerkWayCopyWith<$Res> implements $AccessWayCopyWith<$Res> {
  factory $PerkWayCopyWith(PerkWay value, $Res Function(PerkWay) _then) = _$PerkWayCopyWithImpl;
@useResult
$Res call({
 TravelDocument passport, TravelDocument document, Perk perk
});


$TravelDocumentCopyWith<$Res> get passport;$TravelDocumentCopyWith<$Res> get document;$PerkCopyWith<$Res> get perk;

}
/// @nodoc
class _$PerkWayCopyWithImpl<$Res>
    implements $PerkWayCopyWith<$Res> {
  _$PerkWayCopyWithImpl(this._self, this._then);

  final PerkWay _self;
  final $Res Function(PerkWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = null,Object? document = null,Object? perk = null,}) {
  return _then(PerkWay(
passport: null == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as TravelDocument,document: null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,perk: null == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as Perk,
  ));
}

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get passport {
  
  return $TravelDocumentCopyWith<$Res>(_self.passport, (value) {
    return _then(_self.copyWith(passport: value));
  });
}/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get document {
  
  return $TravelDocumentCopyWith<$Res>(_self.document, (value) {
    return _then(_self.copyWith(document: value));
  });
}/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PerkCopyWith<$Res> get perk {
  
  return $PerkCopyWith<$Res>(_self.perk, (value) {
    return _then(_self.copyWith(perk: value));
  });
}
}

/// @nodoc
mixin _$PlaceAccess {

 AccessStatus get status; List<AccessWay> get ways;
/// Create a copy of PlaceAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceAccessCopyWith<PlaceAccess> get copyWith => _$PlaceAccessCopyWithImpl<PlaceAccess>(this as PlaceAccess, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlaceAccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceAccess&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.ways, _this.ways));
}


@override
int get hashCode {
  final _this = this as PlaceAccess;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.ways));
}

@override
String toString() {
  final _this = this as PlaceAccess;
  return 'PlaceAccess(status: ${_this.status}, ways: ${_this.ways})';
}


}

/// @nodoc
abstract mixin class $PlaceAccessCopyWith<$Res>  {
  factory $PlaceAccessCopyWith(PlaceAccess value, $Res Function(PlaceAccess) _then) = _$PlaceAccessCopyWithImpl;
@useResult
$Res call({
 AccessStatus status, List<AccessWay> ways
});




}
/// @nodoc
class _$PlaceAccessCopyWithImpl<$Res>
    implements $PlaceAccessCopyWith<$Res> {
  _$PlaceAccessCopyWithImpl(this._self, this._then);

  final PlaceAccess _self;
  final $Res Function(PlaceAccess) _then;

/// Create a copy of PlaceAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? ways = null,}) {
  return _then(PlaceAccess(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,ways: null == ways ? _self.ways : ways // ignore: cast_nullable_to_non_nullable
as List<AccessWay>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceAccess].
extension PlaceAccessPatterns on PlaceAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceAccess value)  $default,){
final _that = this;
switch (_that) {
case _PlaceAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceAccess value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccessStatus status,  List<AccessWay> ways)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceAccess() when $default != null:
return $default(_that.status,_that.ways);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccessStatus status,  List<AccessWay> ways)  $default,) {final _that = this;
switch (_that) {
case _PlaceAccess():
return $default(_that.status,_that.ways);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccessStatus status,  List<AccessWay> ways)?  $default,) {final _that = this;
switch (_that) {
case _PlaceAccess() when $default != null:
return $default(_that.status,_that.ways);case _:
  return null;

}
}

}

/// @nodoc


class _PlaceAccess extends PlaceAccess {
  const _PlaceAccess({required this.status, required  List<AccessWay> ways}): _ways = ways,super._();
  

@override final  AccessStatus status;
 final  List<AccessWay> _ways;
@override List<AccessWay> get ways {
  if (_ways is EqualUnmodifiableListView) return _ways;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ways);
}


/// Create a copy of PlaceAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceAccessCopyWith<_PlaceAccess> get copyWith => __$PlaceAccessCopyWithImpl<_PlaceAccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceAccess&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.ways, _ways));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_ways));
}

@override
String toString() {
    return 'PlaceAccess(status: $status, ways: $ways)';
}


}

/// @nodoc
abstract mixin class _$PlaceAccessCopyWith<$Res> implements $PlaceAccessCopyWith<$Res> {
  factory _$PlaceAccessCopyWith(_PlaceAccess value, $Res Function(_PlaceAccess) _then) = __$PlaceAccessCopyWithImpl;
@override @useResult
$Res call({
 AccessStatus status, List<AccessWay> ways
});




}
/// @nodoc
class __$PlaceAccessCopyWithImpl<$Res>
    implements _$PlaceAccessCopyWith<$Res> {
  __$PlaceAccessCopyWithImpl(this._self, this._then);

  final _PlaceAccess _self;
  final $Res Function(_PlaceAccess) _then;

/// Create a copy of PlaceAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? ways = null,}) {
  return _then(_PlaceAccess(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,ways: null == ways ? _self._ways : ways // ignore: cast_nullable_to_non_nullable
as List<AccessWay>,
  ));
}


}

// dart format on
