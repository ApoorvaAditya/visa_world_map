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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Passport passport)?  home,TResult Function( EntryDocument document)?  covered,TResult Function( Passport passport,  EntryOption option)?  rule,TResult Function( Passport passport,  EntryDocument document,  Perk perk)?  perk,required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Passport passport)  home,required TResult Function( EntryDocument document)  covered,required TResult Function( Passport passport,  EntryOption option)  rule,required TResult Function( Passport passport,  EntryDocument document,  Perk perk)  perk,}) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Passport passport)?  home,TResult? Function( EntryDocument document)?  covered,TResult? Function( Passport passport,  EntryOption option)?  rule,TResult? Function( Passport passport,  EntryDocument document,  Perk perk)?  perk,}) {final _that = this;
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
  

 final  Passport passport;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeWayCopyWith<HomeWay> get copyWith => _$HomeWayCopyWithImpl<HomeWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeWay&&const DeepCollectionEquality().equals(other.passport, passport));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(passport));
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
 Passport passport
});




}
/// @nodoc
class _$HomeWayCopyWithImpl<$Res>
    implements $HomeWayCopyWith<$Res> {
  _$HomeWayCopyWithImpl(this._self, this._then);

  final HomeWay _self;
  final $Res Function(HomeWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = freezed,}) {
  return _then(HomeWay(
freezed == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as Passport,
  ));
}


}

/// @nodoc


class CoveredWay extends AccessWay {
  const CoveredWay(this.document): super._();
  

 final  EntryDocument document;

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
 EntryDocument document
});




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
as EntryDocument,
  ));
}


}

/// @nodoc


class RuleWay extends AccessWay {
  const RuleWay({required this.passport, required this.option}): super._();
  

 final  Passport passport;
 final  EntryOption option;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuleWayCopyWith<RuleWay> get copyWith => _$RuleWayCopyWithImpl<RuleWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RuleWay&&const DeepCollectionEquality().equals(other.passport, passport)&&(identical(other.option, option) || other.option == option));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(passport),option);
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
 Passport passport, EntryOption option
});


$EntryOptionCopyWith<$Res> get option;

}
/// @nodoc
class _$RuleWayCopyWithImpl<$Res>
    implements $RuleWayCopyWith<$Res> {
  _$RuleWayCopyWithImpl(this._self, this._then);

  final RuleWay _self;
  final $Res Function(RuleWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = freezed,Object? option = null,}) {
  return _then(RuleWay(
passport: freezed == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as Passport,option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as EntryOption,
  ));
}

/// Create a copy of AccessWay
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
  

 final  Passport passport;
 final  EntryDocument document;
 final  Perk perk;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerkWayCopyWith<PerkWay> get copyWith => _$PerkWayCopyWithImpl<PerkWay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PerkWay&&const DeepCollectionEquality().equals(other.passport, passport)&&(identical(other.document, document) || other.document == document)&&(identical(other.perk, perk) || other.perk == perk));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(passport),document,perk);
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
 Passport passport, EntryDocument document, Perk perk
});


$PerkCopyWith<$Res> get perk;

}
/// @nodoc
class _$PerkWayCopyWithImpl<$Res>
    implements $PerkWayCopyWith<$Res> {
  _$PerkWayCopyWithImpl(this._self, this._then);

  final PerkWay _self;
  final $Res Function(PerkWay) _then;

/// Create a copy of AccessWay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = freezed,Object? document = null,Object? perk = null,}) {
  return _then(PerkWay(
passport: freezed == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as Passport,document: null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as EntryDocument,perk: null == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as Perk,
  ));
}

/// Create a copy of AccessWay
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


class _PlaceAccess extends PlaceAccess {
  const _PlaceAccess(this.status,  List<AccessWay> ways): _ways = ways,super._();
  

@override final  AccessStatus status;
 final  List<AccessWay> _ways;
@override List<AccessWay> get ways {
  if (_ways is EqualUnmodifiableListView) return _ways;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ways);
}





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
    return 'PlaceAccess._internal(status: $status, ways: $ways)';
}


}




// dart format on
