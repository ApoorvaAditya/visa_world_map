// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_impact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DocumentImpact {

 List<PlaceChange> get changes;
/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentImpactCopyWith<DocumentImpact> get copyWith => _$DocumentImpactCopyWithImpl<DocumentImpact>(this as DocumentImpact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DocumentImpact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentImpact&&const DeepCollectionEquality().equals(other.changes, _this.changes));
}


@override
int get hashCode {
  final _this = this as DocumentImpact;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.changes));
}

@override
String toString() {
  final _this = this as DocumentImpact;
  return 'DocumentImpact(changes: ${_this.changes})';
}


}

/// @nodoc
abstract mixin class $DocumentImpactCopyWith<$Res>  {
  factory $DocumentImpactCopyWith(DocumentImpact value, $Res Function(DocumentImpact) _then) = _$DocumentImpactCopyWithImpl;
@useResult
$Res call({
 List<PlaceChange> changes
});




}
/// @nodoc
class _$DocumentImpactCopyWithImpl<$Res>
    implements $DocumentImpactCopyWith<$Res> {
  _$DocumentImpactCopyWithImpl(this._self, this._then);

  final DocumentImpact _self;
  final $Res Function(DocumentImpact) _then;

/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? changes = null,}) {
  return _then(_self.copyWith(
changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentImpact].
extension DocumentImpactPatterns on DocumentImpact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImpactOnEverything value)?  everything,TResult Function( ImpactOnPlaces value)?  places,TResult Function( ImpactInPast value)?  past,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImpactOnEverything() when everything != null:
return everything(_that);case ImpactOnPlaces() when places != null:
return places(_that);case ImpactInPast() when past != null:
return past(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImpactOnEverything value)  everything,required TResult Function( ImpactOnPlaces value)  places,required TResult Function( ImpactInPast value)  past,}){
final _that = this;
switch (_that) {
case ImpactOnEverything():
return everything(_that);case ImpactOnPlaces():
return places(_that);case ImpactInPast():
return past(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImpactOnEverything value)?  everything,TResult? Function( ImpactOnPlaces value)?  places,TResult? Function( ImpactInPast value)?  past,}){
final _that = this;
switch (_that) {
case ImpactOnEverything() when everything != null:
return everything(_that);case ImpactOnPlaces() when places != null:
return places(_that);case ImpactInPast() when past != null:
return past(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Passport passport,  List<PlaceChange> changes)?  everything,TResult Function( TravelDocument document,  List<PlaceChange> changes)?  places,TResult Function( TravelDocument document,  CalendarDate day,  List<PlaceChange> changes)?  past,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImpactOnEverything() when everything != null:
return everything(_that.passport,_that.changes);case ImpactOnPlaces() when places != null:
return places(_that.document,_that.changes);case ImpactInPast() when past != null:
return past(_that.document,_that.day,_that.changes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Passport passport,  List<PlaceChange> changes)  everything,required TResult Function( TravelDocument document,  List<PlaceChange> changes)  places,required TResult Function( TravelDocument document,  CalendarDate day,  List<PlaceChange> changes)  past,}) {final _that = this;
switch (_that) {
case ImpactOnEverything():
return everything(_that.passport,_that.changes);case ImpactOnPlaces():
return places(_that.document,_that.changes);case ImpactInPast():
return past(_that.document,_that.day,_that.changes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Passport passport,  List<PlaceChange> changes)?  everything,TResult? Function( TravelDocument document,  List<PlaceChange> changes)?  places,TResult? Function( TravelDocument document,  CalendarDate day,  List<PlaceChange> changes)?  past,}) {final _that = this;
switch (_that) {
case ImpactOnEverything() when everything != null:
return everything(_that.passport,_that.changes);case ImpactOnPlaces() when places != null:
return places(_that.document,_that.changes);case ImpactInPast() when past != null:
return past(_that.document,_that.day,_that.changes);case _:
  return null;

}
}

}

/// @nodoc


class ImpactOnEverything extends DocumentImpact {
  const ImpactOnEverything(this.passport,  List<PlaceChange> changes): _changes = changes,super._();
  

 final  Passport passport;
 final  List<PlaceChange> _changes;
@override List<PlaceChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImpactOnEverythingCopyWith<ImpactOnEverything> get copyWith => _$ImpactOnEverythingCopyWithImpl<ImpactOnEverything>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImpactOnEverything&&const DeepCollectionEquality().equals(other.passport, passport)&&const DeepCollectionEquality().equals(other.changes, _changes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(passport),const DeepCollectionEquality().hash(_changes));
}

@override
String toString() {
    return 'DocumentImpact.everything(passport: $passport, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $ImpactOnEverythingCopyWith<$Res> implements $DocumentImpactCopyWith<$Res> {
  factory $ImpactOnEverythingCopyWith(ImpactOnEverything value, $Res Function(ImpactOnEverything) _then) = _$ImpactOnEverythingCopyWithImpl;
@override @useResult
$Res call({
 Passport passport, List<PlaceChange> changes
});




}
/// @nodoc
class _$ImpactOnEverythingCopyWithImpl<$Res>
    implements $ImpactOnEverythingCopyWith<$Res> {
  _$ImpactOnEverythingCopyWithImpl(this._self, this._then);

  final ImpactOnEverything _self;
  final $Res Function(ImpactOnEverything) _then;

/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passport = freezed,Object? changes = null,}) {
  return _then(ImpactOnEverything(
freezed == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as Passport,null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}


}

/// @nodoc


class ImpactOnPlaces extends DocumentImpact {
  const ImpactOnPlaces(this.document,  List<PlaceChange> changes): _changes = changes,super._();
  

 final  TravelDocument document;
 final  List<PlaceChange> _changes;
@override List<PlaceChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImpactOnPlacesCopyWith<ImpactOnPlaces> get copyWith => _$ImpactOnPlacesCopyWithImpl<ImpactOnPlaces>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImpactOnPlaces&&(identical(other.document, document) || other.document == document)&&const DeepCollectionEquality().equals(other.changes, _changes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document,const DeepCollectionEquality().hash(_changes));
}

@override
String toString() {
    return 'DocumentImpact.places(document: $document, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $ImpactOnPlacesCopyWith<$Res> implements $DocumentImpactCopyWith<$Res> {
  factory $ImpactOnPlacesCopyWith(ImpactOnPlaces value, $Res Function(ImpactOnPlaces) _then) = _$ImpactOnPlacesCopyWithImpl;
@override @useResult
$Res call({
 TravelDocument document, List<PlaceChange> changes
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$ImpactOnPlacesCopyWithImpl<$Res>
    implements $ImpactOnPlacesCopyWith<$Res> {
  _$ImpactOnPlacesCopyWithImpl(this._self, this._then);

  final ImpactOnPlaces _self;
  final $Res Function(ImpactOnPlaces) _then;

/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? document = null,Object? changes = null,}) {
  return _then(ImpactOnPlaces(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}

/// Create a copy of DocumentImpact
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


class ImpactInPast extends DocumentImpact {
  const ImpactInPast(this.document, this.day,  List<PlaceChange> changes): _changes = changes,super._();
  

 final  TravelDocument document;
 final  CalendarDate day;
 final  List<PlaceChange> _changes;
@override List<PlaceChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImpactInPastCopyWith<ImpactInPast> get copyWith => _$ImpactInPastCopyWithImpl<ImpactInPast>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImpactInPast&&(identical(other.document, document) || other.document == document)&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other.changes, _changes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document,day,const DeepCollectionEquality().hash(_changes));
}

@override
String toString() {
    return 'DocumentImpact.past(document: $document, day: $day, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $ImpactInPastCopyWith<$Res> implements $DocumentImpactCopyWith<$Res> {
  factory $ImpactInPastCopyWith(ImpactInPast value, $Res Function(ImpactInPast) _then) = _$ImpactInPastCopyWithImpl;
@override @useResult
$Res call({
 TravelDocument document, CalendarDate day, List<PlaceChange> changes
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$ImpactInPastCopyWithImpl<$Res>
    implements $ImpactInPastCopyWith<$Res> {
  _$ImpactInPastCopyWithImpl(this._self, this._then);

  final ImpactInPast _self;
  final $Res Function(ImpactInPast) _then;

/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? document = null,Object? day = null,Object? changes = null,}) {
  return _then(ImpactInPast(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as CalendarDate,null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}

/// Create a copy of DocumentImpact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentCopyWith<$Res> get document {
  
  return $TravelDocumentCopyWith<$Res>(_self.document, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}

// dart format on
