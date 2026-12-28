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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DocumentIssued value)?  issued,TResult Function( DocumentExpired value)?  expired,TResult Function( DocumentTooShort value)?  tooShort,TResult Function( DocumentTooOld value)?  tooOld,TResult Function( RulesChanged value)?  newRules,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DocumentIssued() when issued != null:
return issued(_that);case DocumentExpired() when expired != null:
return expired(_that);case DocumentTooShort() when tooShort != null:
return tooShort(_that);case DocumentTooOld() when tooOld != null:
return tooOld(_that);case RulesChanged() when newRules != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DocumentIssued value)  issued,required TResult Function( DocumentExpired value)  expired,required TResult Function( DocumentTooShort value)  tooShort,required TResult Function( DocumentTooOld value)  tooOld,required TResult Function( RulesChanged value)  newRules,}){
final _that = this;
switch (_that) {
case DocumentIssued():
return issued(_that);case DocumentExpired():
return expired(_that);case DocumentTooShort():
return tooShort(_that);case DocumentTooOld():
return tooOld(_that);case RulesChanged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DocumentIssued value)?  issued,TResult? Function( DocumentExpired value)?  expired,TResult? Function( DocumentTooShort value)?  tooShort,TResult? Function( DocumentTooOld value)?  tooOld,TResult? Function( RulesChanged value)?  newRules,}){
final _that = this;
switch (_that) {
case DocumentIssued() when issued != null:
return issued(_that);case DocumentExpired() when expired != null:
return expired(_that);case DocumentTooShort() when tooShort != null:
return tooShort(_that);case DocumentTooOld() when tooOld != null:
return tooOld(_that);case RulesChanged() when newRules != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TravelDocument document)?  issued,TResult Function( TravelDocument document)?  expired,TResult Function( EntryDocument document)?  tooShort,TResult Function( EntryDocument document)?  tooOld,TResult Function( Passport passport)?  newRules,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DocumentIssued() when issued != null:
return issued(_that.document);case DocumentExpired() when expired != null:
return expired(_that.document);case DocumentTooShort() when tooShort != null:
return tooShort(_that.document);case DocumentTooOld() when tooOld != null:
return tooOld(_that.document);case RulesChanged() when newRules != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TravelDocument document)  issued,required TResult Function( TravelDocument document)  expired,required TResult Function( EntryDocument document)  tooShort,required TResult Function( EntryDocument document)  tooOld,required TResult Function( Passport passport)  newRules,}) {final _that = this;
switch (_that) {
case DocumentIssued():
return issued(_that.document);case DocumentExpired():
return expired(_that.document);case DocumentTooShort():
return tooShort(_that.document);case DocumentTooOld():
return tooOld(_that.document);case RulesChanged():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TravelDocument document)?  issued,TResult? Function( TravelDocument document)?  expired,TResult? Function( EntryDocument document)?  tooShort,TResult? Function( EntryDocument document)?  tooOld,TResult? Function( Passport passport)?  newRules,}) {final _that = this;
switch (_that) {
case DocumentIssued() when issued != null:
return issued(_that.document);case DocumentExpired() when expired != null:
return expired(_that.document);case DocumentTooShort() when tooShort != null:
return tooShort(_that.document);case DocumentTooOld() when tooOld != null:
return tooOld(_that.document);case RulesChanged() when newRules != null:
return newRules(_that.passport);case _:
  return null;

}
}

}

/// @nodoc


class DocumentIssued extends TimelineCause implements DocumentMilestone {
  const DocumentIssued(this.document): super._();
  

 final  TravelDocument document;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentIssuedCopyWith<DocumentIssued> get copyWith => _$DocumentIssuedCopyWithImpl<DocumentIssued>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentIssued&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'TimelineCause.issued(document: $document)';
}


}

/// @nodoc
abstract mixin class $DocumentIssuedCopyWith<$Res> implements $TimelineCauseCopyWith<$Res> {
  factory $DocumentIssuedCopyWith(DocumentIssued value, $Res Function(DocumentIssued) _then) = _$DocumentIssuedCopyWithImpl;
@useResult
$Res call({
 TravelDocument document
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$DocumentIssuedCopyWithImpl<$Res>
    implements $DocumentIssuedCopyWith<$Res> {
  _$DocumentIssuedCopyWithImpl(this._self, this._then);

  final DocumentIssued _self;
  final $Res Function(DocumentIssued) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(DocumentIssued(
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


class DocumentExpired extends TimelineCause implements DocumentMilestone {
  const DocumentExpired(this.document): super._();
  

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


class DocumentTooShort extends TimelineCause {
  const DocumentTooShort(this.document): super._();
  

 final  EntryDocument document;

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
 EntryDocument document
});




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
as EntryDocument,
  ));
}


}

/// @nodoc


class DocumentTooOld extends TimelineCause {
  const DocumentTooOld(this.document): super._();
  

 final  EntryDocument document;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentTooOldCopyWith<DocumentTooOld> get copyWith => _$DocumentTooOldCopyWithImpl<DocumentTooOld>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentTooOld&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'TimelineCause.tooOld(document: $document)';
}


}

/// @nodoc
abstract mixin class $DocumentTooOldCopyWith<$Res> implements $TimelineCauseCopyWith<$Res> {
  factory $DocumentTooOldCopyWith(DocumentTooOld value, $Res Function(DocumentTooOld) _then) = _$DocumentTooOldCopyWithImpl;
@useResult
$Res call({
 EntryDocument document
});




}
/// @nodoc
class _$DocumentTooOldCopyWithImpl<$Res>
    implements $DocumentTooOldCopyWith<$Res> {
  _$DocumentTooOldCopyWithImpl(this._self, this._then);

  final DocumentTooOld _self;
  final $Res Function(DocumentTooOld) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(DocumentTooOld(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as EntryDocument,
  ));
}


}

/// @nodoc


class RulesChanged extends TimelineCause {
  const RulesChanged(this.passport): super._();
  

 final  Passport passport;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RulesChangedCopyWith<RulesChanged> get copyWith => _$RulesChangedCopyWithImpl<RulesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RulesChanged&&const DeepCollectionEquality().equals(other.passport, passport));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(passport));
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
 Passport passport
});




}
/// @nodoc
class _$RulesChangedCopyWithImpl<$Res>
    implements $RulesChangedCopyWith<$Res> {
  _$RulesChangedCopyWithImpl(this._self, this._then);

  final RulesChanged _self;
  final $Res Function(RulesChanged) _then;

/// Create a copy of TimelineCause
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passport = freezed,}) {
  return _then(RulesChanged(
freezed == passport ? _self.passport : passport // ignore: cast_nullable_to_non_nullable
as Passport,
  ));
}


}

/// @nodoc
mixin _$PlaceChange {

 PlaceCode get place; PlaceAccess get before; PlaceAccess get after;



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


class _PlaceChange extends PlaceChange {
  const _PlaceChange(this.place, this.before, this.after): super._();
  

@override final  PlaceCode place;
@override final  PlaceAccess before;
@override final  PlaceAccess after;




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
    return 'PlaceChange._internal(place: $place, before: $before, after: $after)';
}


}




/// @nodoc
mixin _$TimelineEntry {

/// First day of the new situation.
 CalendarDate get date;
/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineEntryCopyWith<TimelineEntry> get copyWith => _$TimelineEntryCopyWithImpl<TimelineEntry>(this as TimelineEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimelineEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineEntry&&(identical(other.date, _this.date) || other.date == _this.date));
}


@override
int get hashCode {
  final _this = this as TimelineEntry;
  return Object.hash(runtimeType,_this.date);
}

@override
String toString() {
  final _this = this as TimelineEntry;
  return 'TimelineEntry(date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $TimelineEntryCopyWith<$Res>  {
  factory $TimelineEntryCopyWith(TimelineEntry value, $Res Function(TimelineEntry) _then) = _$TimelineEntryCopyWithImpl;
@useResult
$Res call({
 CalendarDate date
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
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccessChanged value)?  changed,TResult Function( NothingChanged value)?  noEffect,TResult Function( AccessBegan value)?  began,TResult Function( NothingToCompare value)?  noComparison,TResult Function( PassportsEnded value)?  noPassport,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccessChanged() when changed != null:
return changed(_that);case NothingChanged() when noEffect != null:
return noEffect(_that);case AccessBegan() when began != null:
return began(_that);case NothingToCompare() when noComparison != null:
return noComparison(_that);case PassportsEnded() when noPassport != null:
return noPassport(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccessChanged value)  changed,required TResult Function( NothingChanged value)  noEffect,required TResult Function( AccessBegan value)  began,required TResult Function( NothingToCompare value)  noComparison,required TResult Function( PassportsEnded value)  noPassport,}){
final _that = this;
switch (_that) {
case AccessChanged():
return changed(_that);case NothingChanged():
return noEffect(_that);case AccessBegan():
return began(_that);case NothingToCompare():
return noComparison(_that);case PassportsEnded():
return noPassport(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccessChanged value)?  changed,TResult? Function( NothingChanged value)?  noEffect,TResult? Function( AccessBegan value)?  began,TResult? Function( NothingToCompare value)?  noComparison,TResult? Function( PassportsEnded value)?  noPassport,}){
final _that = this;
switch (_that) {
case AccessChanged() when changed != null:
return changed(_that);case NothingChanged() when noEffect != null:
return noEffect(_that);case AccessBegan() when began != null:
return began(_that);case NothingToCompare() when noComparison != null:
return noComparison(_that);case PassportsEnded() when noPassport != null:
return noPassport(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CalendarDate date,  NonEmptyList<TimelineCause> causes,  NonEmptyList<PlaceChange> changes)?  changed,TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)?  noEffect,TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones,  NonEmptyList<PlaceChange> opened)?  began,TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)?  noComparison,TResult Function( CalendarDate date,  NonEmptyList<Passport> expired)?  noPassport,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccessChanged() when changed != null:
return changed(_that.date,_that.causes,_that.changes);case NothingChanged() when noEffect != null:
return noEffect(_that.date,_that.milestones);case AccessBegan() when began != null:
return began(_that.date,_that.milestones,_that.opened);case NothingToCompare() when noComparison != null:
return noComparison(_that.date,_that.milestones);case PassportsEnded() when noPassport != null:
return noPassport(_that.date,_that.expired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CalendarDate date,  NonEmptyList<TimelineCause> causes,  NonEmptyList<PlaceChange> changes)  changed,required TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)  noEffect,required TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones,  NonEmptyList<PlaceChange> opened)  began,required TResult Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)  noComparison,required TResult Function( CalendarDate date,  NonEmptyList<Passport> expired)  noPassport,}) {final _that = this;
switch (_that) {
case AccessChanged():
return changed(_that.date,_that.causes,_that.changes);case NothingChanged():
return noEffect(_that.date,_that.milestones);case AccessBegan():
return began(_that.date,_that.milestones,_that.opened);case NothingToCompare():
return noComparison(_that.date,_that.milestones);case PassportsEnded():
return noPassport(_that.date,_that.expired);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CalendarDate date,  NonEmptyList<TimelineCause> causes,  NonEmptyList<PlaceChange> changes)?  changed,TResult? Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)?  noEffect,TResult? Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones,  NonEmptyList<PlaceChange> opened)?  began,TResult? Function( CalendarDate date,  NonEmptyList<DocumentMilestone> milestones)?  noComparison,TResult? Function( CalendarDate date,  NonEmptyList<Passport> expired)?  noPassport,}) {final _that = this;
switch (_that) {
case AccessChanged() when changed != null:
return changed(_that.date,_that.causes,_that.changes);case NothingChanged() when noEffect != null:
return noEffect(_that.date,_that.milestones);case AccessBegan() when began != null:
return began(_that.date,_that.milestones,_that.opened);case NothingToCompare() when noComparison != null:
return noComparison(_that.date,_that.milestones);case PassportsEnded() when noPassport != null:
return noPassport(_that.date,_that.expired);case _:
  return null;

}
}

}

/// @nodoc


class AccessChanged extends TimelineEntry {
  const AccessChanged({required this.date, required this.causes, required this.changes}): super._();
  

/// First day of the new situation.
@override final  CalendarDate date;
 final  NonEmptyList<TimelineCause> causes;
/// Places with a different answer.
 final  NonEmptyList<PlaceChange> changes;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessChangedCopyWith<AccessChanged> get copyWith => _$AccessChangedCopyWithImpl<AccessChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessChanged&&(identical(other.date, date) || other.date == date)&&(identical(other.causes, causes) || other.causes == causes)&&(identical(other.changes, changes) || other.changes == changes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,causes,changes);
}

@override
String toString() {
    return 'TimelineEntry.changed(date: $date, causes: $causes, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $AccessChangedCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory $AccessChangedCopyWith(AccessChanged value, $Res Function(AccessChanged) _then) = _$AccessChangedCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, NonEmptyList<TimelineCause> causes, NonEmptyList<PlaceChange> changes
});




}
/// @nodoc
class _$AccessChangedCopyWithImpl<$Res>
    implements $AccessChangedCopyWith<$Res> {
  _$AccessChangedCopyWithImpl(this._self, this._then);

  final AccessChanged _self;
  final $Res Function(AccessChanged) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? causes = null,Object? changes = null,}) {
  return _then(AccessChanged(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,causes: null == causes ? _self.causes : causes // ignore: cast_nullable_to_non_nullable
as NonEmptyList<TimelineCause>,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as NonEmptyList<PlaceChange>,
  ));
}


}

/// @nodoc


class NothingChanged extends TimelineEntry {
  const NothingChanged({required this.date, required this.milestones}): super._();
  

/// First day of the new situation.
@override final  CalendarDate date;
 final  NonEmptyList<DocumentMilestone> milestones;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NothingChangedCopyWith<NothingChanged> get copyWith => _$NothingChangedCopyWithImpl<NothingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NothingChanged&&(identical(other.date, date) || other.date == date)&&(identical(other.milestones, milestones) || other.milestones == milestones));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,milestones);
}

@override
String toString() {
    return 'TimelineEntry.noEffect(date: $date, milestones: $milestones)';
}


}

/// @nodoc
abstract mixin class $NothingChangedCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory $NothingChangedCopyWith(NothingChanged value, $Res Function(NothingChanged) _then) = _$NothingChangedCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, NonEmptyList<DocumentMilestone> milestones
});




}
/// @nodoc
class _$NothingChangedCopyWithImpl<$Res>
    implements $NothingChangedCopyWith<$Res> {
  _$NothingChangedCopyWithImpl(this._self, this._then);

  final NothingChanged _self;
  final $Res Function(NothingChanged) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? milestones = null,}) {
  return _then(NothingChanged(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,milestones: null == milestones ? _self.milestones : milestones // ignore: cast_nullable_to_non_nullable
as NonEmptyList<DocumentMilestone>,
  ));
}


}

/// @nodoc


class AccessBegan extends TimelineEntry {
  const AccessBegan({required this.date, required this.milestones, required this.opened}): super._();
  

/// First day with the passport.
@override final  CalendarDate date;
 final  NonEmptyList<DocumentMilestone> milestones;
/// The places you can enter without an embassy visit from then on.
 final  NonEmptyList<PlaceChange> opened;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessBeganCopyWith<AccessBegan> get copyWith => _$AccessBeganCopyWithImpl<AccessBegan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessBegan&&(identical(other.date, date) || other.date == date)&&(identical(other.milestones, milestones) || other.milestones == milestones)&&(identical(other.opened, opened) || other.opened == opened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,milestones,opened);
}

@override
String toString() {
    return 'TimelineEntry.began(date: $date, milestones: $milestones, opened: $opened)';
}


}

/// @nodoc
abstract mixin class $AccessBeganCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory $AccessBeganCopyWith(AccessBegan value, $Res Function(AccessBegan) _then) = _$AccessBeganCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, NonEmptyList<DocumentMilestone> milestones, NonEmptyList<PlaceChange> opened
});




}
/// @nodoc
class _$AccessBeganCopyWithImpl<$Res>
    implements $AccessBeganCopyWith<$Res> {
  _$AccessBeganCopyWithImpl(this._self, this._then);

  final AccessBegan _self;
  final $Res Function(AccessBegan) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? milestones = null,Object? opened = null,}) {
  return _then(AccessBegan(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,milestones: null == milestones ? _self.milestones : milestones // ignore: cast_nullable_to_non_nullable
as NonEmptyList<DocumentMilestone>,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as NonEmptyList<PlaceChange>,
  ));
}


}

/// @nodoc


class NothingToCompare extends TimelineEntry {
  const NothingToCompare({required this.date, required this.milestones}): super._();
  

/// First day of the new situation.
@override final  CalendarDate date;
 final  NonEmptyList<DocumentMilestone> milestones;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NothingToCompareCopyWith<NothingToCompare> get copyWith => _$NothingToCompareCopyWithImpl<NothingToCompare>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NothingToCompare&&(identical(other.date, date) || other.date == date)&&(identical(other.milestones, milestones) || other.milestones == milestones));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,milestones);
}

@override
String toString() {
    return 'TimelineEntry.noComparison(date: $date, milestones: $milestones)';
}


}

/// @nodoc
abstract mixin class $NothingToCompareCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory $NothingToCompareCopyWith(NothingToCompare value, $Res Function(NothingToCompare) _then) = _$NothingToCompareCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, NonEmptyList<DocumentMilestone> milestones
});




}
/// @nodoc
class _$NothingToCompareCopyWithImpl<$Res>
    implements $NothingToCompareCopyWith<$Res> {
  _$NothingToCompareCopyWithImpl(this._self, this._then);

  final NothingToCompare _self;
  final $Res Function(NothingToCompare) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? milestones = null,}) {
  return _then(NothingToCompare(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,milestones: null == milestones ? _self.milestones : milestones // ignore: cast_nullable_to_non_nullable
as NonEmptyList<DocumentMilestone>,
  ));
}


}

/// @nodoc


class PassportsEnded extends TimelineEntry {
  const PassportsEnded({required this.date, required this.expired}): super._();
  

/// First day without a passport.
@override final  CalendarDate date;
/// The passports whose last day was the day before.
 final  NonEmptyList<Passport> expired;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassportsEndedCopyWith<PassportsEnded> get copyWith => _$PassportsEndedCopyWithImpl<PassportsEnded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PassportsEnded&&(identical(other.date, date) || other.date == date)&&(identical(other.expired, expired) || other.expired == expired));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,expired);
}

@override
String toString() {
    return 'TimelineEntry.noPassport(date: $date, expired: $expired)';
}


}

/// @nodoc
abstract mixin class $PassportsEndedCopyWith<$Res> implements $TimelineEntryCopyWith<$Res> {
  factory $PassportsEndedCopyWith(PassportsEnded value, $Res Function(PassportsEnded) _then) = _$PassportsEndedCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate date, NonEmptyList<Passport> expired
});




}
/// @nodoc
class _$PassportsEndedCopyWithImpl<$Res>
    implements $PassportsEndedCopyWith<$Res> {
  _$PassportsEndedCopyWithImpl(this._self, this._then);

  final PassportsEnded _self;
  final $Res Function(PassportsEnded) _then;

/// Create a copy of TimelineEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? expired = null,}) {
  return _then(PassportsEnded(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,expired: null == expired ? _self.expired : expired // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Passport>,
  ));
}


}

/// @nodoc
mixin _$Timeline {

/// Until today.
 List<TimelineEntry> get past;/// After today.
 List<TimelineEntry> get upcoming;/// The best of these days. `None` when none of them brings more than you
/// had before the first one.
 Option<AccessPeak> get peak;
/// Create a copy of Timeline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineCopyWith<Timeline> get copyWith => _$TimelineCopyWithImpl<Timeline>(this as Timeline, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Timeline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Timeline&&const DeepCollectionEquality().equals(other.past, _this.past)&&const DeepCollectionEquality().equals(other.upcoming, _this.upcoming)&&(identical(other.peak, _this.peak) || other.peak == _this.peak));
}


@override
int get hashCode {
  final _this = this as Timeline;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.past),const DeepCollectionEquality().hash(_this.upcoming),_this.peak);
}

@override
String toString() {
  final _this = this as Timeline;
  return 'Timeline(past: ${_this.past}, upcoming: ${_this.upcoming}, peak: ${_this.peak})';
}


}

/// @nodoc
abstract mixin class $TimelineCopyWith<$Res>  {
  factory $TimelineCopyWith(Timeline value, $Res Function(Timeline) _then) = _$TimelineCopyWithImpl;
@useResult
$Res call({
 List<TimelineEntry> past, List<TimelineEntry> upcoming, Option<AccessPeak> peak
});




}
/// @nodoc
class _$TimelineCopyWithImpl<$Res>
    implements $TimelineCopyWith<$Res> {
  _$TimelineCopyWithImpl(this._self, this._then);

  final Timeline _self;
  final $Res Function(Timeline) _then;

/// Create a copy of Timeline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? past = null,Object? upcoming = null,Object? peak = null,}) {
  return _then(Timeline(
past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,peak: null == peak ? _self.peak : peak // ignore: cast_nullable_to_non_nullable
as Option<AccessPeak>,
  ));
}

}


/// Adds pattern-matching-related methods to [Timeline].
extension TimelinePatterns on Timeline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Timeline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Timeline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Timeline value)  $default,){
final _that = this;
switch (_that) {
case _Timeline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Timeline value)?  $default,){
final _that = this;
switch (_that) {
case _Timeline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TimelineEntry> past,  List<TimelineEntry> upcoming,  Option<AccessPeak> peak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Timeline() when $default != null:
return $default(_that.past,_that.upcoming,_that.peak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TimelineEntry> past,  List<TimelineEntry> upcoming,  Option<AccessPeak> peak)  $default,) {final _that = this;
switch (_that) {
case _Timeline():
return $default(_that.past,_that.upcoming,_that.peak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TimelineEntry> past,  List<TimelineEntry> upcoming,  Option<AccessPeak> peak)?  $default,) {final _that = this;
switch (_that) {
case _Timeline() when $default != null:
return $default(_that.past,_that.upcoming,_that.peak);case _:
  return null;

}
}

}

/// @nodoc


class _Timeline extends Timeline {
  const _Timeline({required  List<TimelineEntry> past, required  List<TimelineEntry> upcoming, required this.peak}): _past = past,_upcoming = upcoming,super._();
  

/// Until today.
 final  List<TimelineEntry> _past;
/// Until today.
@override List<TimelineEntry> get past {
  if (_past is EqualUnmodifiableListView) return _past;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_past);
}

/// After today.
 final  List<TimelineEntry> _upcoming;
/// After today.
@override List<TimelineEntry> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

/// The best of these days. `None` when none of them brings more than you
/// had before the first one.
@override final  Option<AccessPeak> peak;

/// Create a copy of Timeline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimelineCopyWith<_Timeline> get copyWith => __$TimelineCopyWithImpl<_Timeline>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Timeline&&const DeepCollectionEquality().equals(other.past, _past)&&const DeepCollectionEquality().equals(other.upcoming, _upcoming)&&(identical(other.peak, peak) || other.peak == peak));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_past),const DeepCollectionEquality().hash(_upcoming),peak);
}

@override
String toString() {
    return 'Timeline(past: $past, upcoming: $upcoming, peak: $peak)';
}


}

/// @nodoc
abstract mixin class _$TimelineCopyWith<$Res> implements $TimelineCopyWith<$Res> {
  factory _$TimelineCopyWith(_Timeline value, $Res Function(_Timeline) _then) = __$TimelineCopyWithImpl;
@override @useResult
$Res call({
 List<TimelineEntry> past, List<TimelineEntry> upcoming, Option<AccessPeak> peak
});




}
/// @nodoc
class __$TimelineCopyWithImpl<$Res>
    implements _$TimelineCopyWith<$Res> {
  __$TimelineCopyWithImpl(this._self, this._then);

  final _Timeline _self;
  final $Res Function(_Timeline) _then;

/// Create a copy of Timeline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? past = null,Object? upcoming = null,Object? peak = null,}) {
  return _then(_Timeline(
past: null == past ? _self._past : past // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,peak: null == peak ? _self.peak : peak // ignore: cast_nullable_to_non_nullable
as Option<AccessPeak>,
  ));
}


}

// dart format on
