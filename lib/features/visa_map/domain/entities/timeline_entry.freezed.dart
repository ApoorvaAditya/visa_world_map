// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timeline_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimelineCause {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineCause);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TimelineCause()';
}


}

/// @nodoc
class $TimelineCauseCopyWith<$Res>  {
$TimelineCauseCopyWith(TimelineCause _, $Res Function(TimelineCause) __);
}


/// Adds pattern-matching-related methods to [TimelineCause].
extension TimelineCausePatterns on TimelineCause {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DocumentExpired value)?  expired,TResult Function( DocumentTooShort value)?  tooShort,TResult Function( RulesChanged value)?  newRules,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DocumentExpired() when expired != null:
return expired(_that);case DocumentTooShort() when tooShort != null:
return tooShort(_that);case RulesChanged() when newRules != null:
return newRules(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DocumentExpired value)  expired,required TResult Function( DocumentTooShort value)  tooShort,required TResult Function( RulesChanged value)  newRules,}){
final _that = this;
switch (_that) {
case DocumentExpired():
return expired(_that);case DocumentTooShort():
return tooShort(_that);case RulesChanged():
return newRules(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DocumentExpired value)?  expired,TResult? Function( DocumentTooShort value)?  tooShort,TResult? Function( RulesChanged value)?  newRules,}){
final _that = this;
switch (_that) {
case DocumentExpired() when expired != null:
return expired(_that);case DocumentTooShort() when tooShort != null:
return tooShort(_that);case RulesChanged() when newRules != null:
return newRules(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TravelDocument document)?  expired,TResult Function( TravelDocument document)?  tooShort,TResult Function( TravelDocument passport)?  newRules,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DocumentExpired() when expired != null:
return expired(_that.document);case DocumentTooShort() when tooShort != null:
return tooShort(_that.document);case RulesChanged() when newRules != null:
return newRules(_that.passport);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TravelDocument document)  expired,required TResult Function( TravelDocument document)  tooShort,required TResult Function( TravelDocument passport)  newRules,}) {final _that = this;
switch (_that) {
case DocumentExpired():
return expired(_that.document);case DocumentTooShort():
return tooShort(_that.document);case RulesChanged():
return newRules(_that.passport);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TravelDocument document)?  expired,TResult? Function( TravelDocument document)?  tooShort,TResult? Function( TravelDocument passport)?  newRules,}) {final _that = this;
switch (_that) {
case DocumentExpired() when expired != null:
return expired(_that.document);case DocumentTooShort() when tooShort != null:
return tooShort(_that.document);case RulesChanged() when newRules != null:
return newRules(_that.passport);case _:
  return null;

}
}

}

/// @nodoc


class DocumentExpired implements TimelineCause {
  const DocumentExpired(this.document);
  

 final  TravelDocument document;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentExpiredCopyWith<DocumentExpired> get copyWith => _$DocumentExpiredCopyWithImpl<DocumentExpired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentExpired&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'TimelineCause.expired(document: $document)';
}


}

/// @nodoc
abstract mixin class $DocumentExpiredCopyWith<$Res> implements $TimelineCauseCopyWith<$Res> {
  factory $DocumentExpiredCopyWith(DocumentExpired value, $Res Function(DocumentExpired) _then) = _$DocumentExpiredCopyWithImpl;
@useResult
$Res call({
 TravelDocument document
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$DocumentExpiredCopyWithImpl<$Res>
    implements $DocumentExpiredCopyWith<$Res> {
  _$DocumentExpiredCopyWithImpl(this._self, this._then);

  final DocumentExpired _self;
  final $Res Function(DocumentExpired) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(DocumentExpired(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of TimelineCause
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


class DocumentTooShort implements TimelineCause {
  const DocumentTooShort(this.document);
  

 final  TravelDocument document;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentTooShortCopyWith<DocumentTooShort> get copyWith => _$DocumentTooShortCopyWithImpl<DocumentTooShort>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentTooShort&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'TimelineCause.tooShort(document: $document)';
}


}

/// @nodoc
abstract mixin class $DocumentTooShortCopyWith<$Res> implements $TimelineCauseCopyWith<$Res> {
  factory $DocumentTooShortCopyWith(DocumentTooShort value, $Res Function(DocumentTooShort) _then) = _$DocumentTooShortCopyWithImpl;
@useResult
$Res call({
 TravelDocument document
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$DocumentTooShortCopyWithImpl<$Res>
    implements $DocumentTooShortCopyWith<$Res> {
  _$DocumentTooShortCopyWithImpl(this._self, this._then);

  final DocumentTooShort _self;
  final $Res Function(DocumentTooShort) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(DocumentTooShort(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of TimelineCause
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


class RulesChanged implements TimelineCause {
  const RulesChanged(this.passport);
  

 final  TravelDocument passport;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RulesChangedCopyWith<RulesChanged> get copyWith => _$RulesChangedCopyWithImpl<RulesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RulesChanged&&(identical(other.passport, passport) || other.passport == passport));
}


@override
int get hashCode {
    return Object.hash(runtimeType,passport);
}

@override
String toString() {
    return 'TimelineCause.newRules(passport: $passport)';
}


}

/// @nodoc
abstract mixin class $RulesChangedCopyWith<$Res> implements $TimelineCauseCopyWith<$Res> {
  factory $RulesChangedCopyWith(RulesChanged value, $Res Function(RulesChanged) _then) = _$RulesChangedCopyWithImpl;
@useResult
$Res call({
 TravelDocument passport
});


$TravelDocumentCopyWith<$Res> get passport;

}
/// @nodoc
class _$RulesChangedCopyWithImpl<$Res>
    implements $RulesChangedCopyWith<$Res> {
  _$RulesChangedCopyWithImpl(this._self, this._then);

  final RulesChanged _self;
  final $Res Function(RulesChanged) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = null,}) {
  return _then(RulesChanged(
null == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of TimelineCause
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
mixin _$PlaceChange {

 PlaceCode get place; PlaceAccess get before; PlaceAccess get after;
/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceChangeCopyWith<PlaceChange> get copyWith => _$PlaceChangeCopyWithImpl<PlaceChange>(this as PlaceChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlaceChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceChange&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.before, _this.before) || other.before == _this.before)&&(identical(other.after, _this.after) || other.after == _this.after));
}


@override
int get hashCode {
  final _this = this as PlaceChange;
  return Object.hash(runtimeType,_this.place,_this.before,_this.after);
}

@override
String toString() {
  final _this = this as PlaceChange;
  return 'PlaceChange(place: ${_this.place}, before: ${_this.before}, after: ${_this.after})';
}


}

/// @nodoc
abstract mixin class $PlaceChangeCopyWith<$Res>  {
  factory $PlaceChangeCopyWith(PlaceChange value, $Res Function(PlaceChange) _then) = _$PlaceChangeCopyWithImpl;
@useResult
$Res call({
 PlaceCode place, PlaceAccess before, PlaceAccess after
});


$PlaceAccessCopyWith<$Res> get before;$PlaceAccessCopyWith<$Res> get after;

}
/// @nodoc
class _$PlaceChangeCopyWithImpl<$Res>
    implements $PlaceChangeCopyWith<$Res> {
  _$PlaceChangeCopyWithImpl(this._self, this._then);

  final PlaceChange _self;
  final $Res Function(PlaceChange) _then;

/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? before = null,Object? after = null,}) {
  return _then(PlaceChange(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceCode,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as PlaceAccess,after: null == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as PlaceAccess,
  ));
}
/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceAccessCopyWith<$Res> get before {
  
  return $PlaceAccessCopyWith<$Res>(_self.before, (value) {
    return _then(_self.copyWith(before: value));
  });
}/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceAccessCopyWith<$Res> get after {
  
  return $PlaceAccessCopyWith<$Res>(_self.after, (value) {
    return _then(_self.copyWith(after: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlaceChange].
extension PlaceChangePatterns on PlaceChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceChange value)  $default,){
final _that = this;
switch (_that) {
case _PlaceChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceChange value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceCode place,  PlaceAccess before,  PlaceAccess after)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceChange() when $default != null:
return $default(_that.place,_that.before,_that.after);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceCode place,  PlaceAccess before,  PlaceAccess after)  $default,) {final _that = this;
switch (_that) {
case _PlaceChange():
return $default(_that.place,_that.before,_that.after);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceCode place,  PlaceAccess before,  PlaceAccess after)?  $default,) {final _that = this;
switch (_that) {
case _PlaceChange() when $default != null:
return $default(_that.place,_that.before,_that.after);case _:
  return null;

}
}

}

/// @nodoc


class _PlaceChange extends PlaceChange {
  const _PlaceChange({required this.place, required this.before, required this.after}): super._();
  

@override final  PlaceCode place;
@override final  PlaceAccess before;
@override final  PlaceAccess after;

/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceChangeCopyWith<_PlaceChange> get copyWith => __$PlaceChangeCopyWithImpl<_PlaceChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceChange&&(identical(other.place, place) || other.place == place)&&(identical(other.before, before) || other.before == before)&&(identical(other.after, after) || other.after == after));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,before,after);
}

@override
String toString() {
    return 'PlaceChange(place: $place, before: $before, after: $after)';
}


}

/// @nodoc
abstract mixin class _$PlaceChangeCopyWith<$Res> implements $PlaceChangeCopyWith<$Res> {
  factory _$PlaceChangeCopyWith(_PlaceChange value, $Res Function(_PlaceChange) _then) = __$PlaceChangeCopyWithImpl;
@override @useResult
$Res call({
 PlaceCode place, PlaceAccess before, PlaceAccess after
});


@override $PlaceAccessCopyWith<$Res> get before;@override $PlaceAccessCopyWith<$Res> get after;

}
/// @nodoc
class __$PlaceChangeCopyWithImpl<$Res>
    implements _$PlaceChangeCopyWith<$Res> {
  __$PlaceChangeCopyWithImpl(this._self, this._then);

  final _PlaceChange _self;
  final $Res Function(_PlaceChange) _then;

/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? before = null,Object? after = null,}) {
  return _then(_PlaceChange(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceCode,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as PlaceAccess,after: null == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as PlaceAccess,
  ));
}

/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceAccessCopyWith<$Res> get before {
  
  return $PlaceAccessCopyWith<$Res>(_self.before, (value) {
    return _then(_self.copyWith(before: value));
  });
}/// Create a copy of PlaceChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceAccessCopyWith<$Res> get after {
  
  return $PlaceAccessCopyWith<$Res>(_self.after, (value) {
    return _then(_self.copyWith(after: value));
  });
}
}

/// @nodoc
mixin _$TimelineEntry {

/// First day of the new situation.
 CalendarDate get date; List<TimelineCause> get causes;/// Places with a different answer. Empty when other documents make up for
/// it.
 List<PlaceChange> get changes;
/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineEntryCopyWith<TimelineEntry> get copyWith => _$TimelineEntryCopyWithImpl<TimelineEntry>(this as TimelineEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimelineEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineEntry&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.causes, _this.causes)&&const DeepCollectionEquality().equals(other.changes, _this.changes));
}


@override
int get hashCode {
  final _this = this as TimelineEntry;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.causes),const DeepCollectionEquality().hash(_this.changes));
}

@override
String toString() {
  final _this = this as TimelineEntry;
  return 'TimelineEntry(date: ${_this.date}, causes: ${_this.causes}, changes: ${_this.changes})';
}


}

/// @nodoc
abstract mixin class $TimelineEntryCopyWith<$Res>  {
  factory $TimelineEntryCopyWith(TimelineEntry value, $Res Function(TimelineEntry) _then) = _$TimelineEntryCopyWithImpl;
@useResult
$Res call({
 CalendarDate date, List<TimelineCause> causes, List<PlaceChange> changes
});




}
/// @nodoc
class _$TimelineEntryCopyWithImpl<$Res>
    implements $TimelineEntryCopyWith<$Res> {
  _$TimelineEntryCopyWithImpl(this._self, this._then);

  final TimelineEntry _self;
  final $Res Function(TimelineEntry) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? causes = null,Object? changes = null,}) {
  return _then(TimelineEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,causes: null == causes ? _self.causes : causes // ignore: cast_nullable_to_non_nullable
as List<TimelineCause>,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}

}


/// Adds pattern-matching-related methods to [TimelineEntry].
extension TimelineEntryPatterns on TimelineEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimelineEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimelineEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimelineEntry value)  $default,){
final _that = this;
switch (_that) {
case _TimelineEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimelineEntry value)?  $default,){
final _that = this;
switch (_that) {
case _TimelineEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarDate date,  List<TimelineCause> causes,  List<PlaceChange> changes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimelineEntry() when $default != null:
return $default(_that.date,_that.causes,_that.changes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarDate date,  List<TimelineCause> causes,  List<PlaceChange> changes)  $default,) {final _that = this;
switch (_that) {
case _TimelineEntry():
return $default(_that.date,_that.causes,_that.changes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarDate date,  List<TimelineCause> causes,  List<PlaceChange> changes)?  $default,) {final _that = this;
switch (_that) {
case _TimelineEntry() when $default != null:
return $default(_that.date,_that.causes,_that.changes);case _:
  return null;

}
}

}

/// @nodoc


class _TimelineEntry implements TimelineEntry {
  const _TimelineEntry({required this.date, required  List<TimelineCause> causes, required  List<PlaceChange> changes}): _causes = causes,_changes = changes;
  

/// First day of the new situation.
@override final  CalendarDate date;
 final  List<TimelineCause> _causes;
@override List<TimelineCause> get causes {
  if (_causes is EqualUnmodifiableListView) return _causes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_causes);
}

/// Places with a different answer. Empty when other documents make up for
/// it.
 final  List<PlaceChange> _changes;
/// Places with a different answer. Empty when other documents make up for
/// it.
@override List<PlaceChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimelineEntryCopyWith<_TimelineEntry> get copyWith => __$TimelineEntryCopyWithImpl<_TimelineEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimelineEntry&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.causes, _causes)&&const DeepCollectionEquality().equals(other.changes, _changes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_causes),const DeepCollectionEquality().hash(_changes));
}

@override
String toString() {
    return 'TimelineEntry(date: $date, causes: $causes, changes: $changes)';
}


}

/// @nodoc
abstract mixin class _$TimelineEntryCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory _$TimelineEntryCopyWith(_TimelineEntry value, $Res Function(_TimelineEntry) _then) = __$TimelineEntryCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, List<TimelineCause> causes, List<PlaceChange> changes
});




}
/// @nodoc
class __$TimelineEntryCopyWithImpl<$Res>
    implements _$TimelineEntryCopyWith<$Res> {
  __$TimelineEntryCopyWithImpl(this._self, this._then);

  final _TimelineEntry _self;
  final $Res Function(_TimelineEntry) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? causes = null,Object? changes = null,}) {
  return _then(_TimelineEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,causes: null == causes ? _self._causes : causes // ignore: cast_nullable_to_non_nullable
as List<TimelineCause>,changes: null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<PlaceChange>,
  ));
}


}

// dart format on
