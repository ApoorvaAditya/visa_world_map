// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Reminder {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Reminder);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reminder()';
}


}

/// @nodoc
class $ReminderCopyWith<$Res>  {
$ReminderCopyWith(Reminder _, $Res Function(Reminder) __);
}


/// Adds pattern-matching-related methods to [Reminder].
extension ReminderPatterns on Reminder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DocumentEndsReminder value)?  documentEnds,TResult Function( AccessChangesReminder value)?  accessChanges,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DocumentEndsReminder() when documentEnds != null:
return documentEnds(_that);case AccessChangesReminder() when accessChanges != null:
return accessChanges(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DocumentEndsReminder value)  documentEnds,required TResult Function( AccessChangesReminder value)  accessChanges,}){
final _that = this;
switch (_that) {
case DocumentEndsReminder():
return documentEnds(_that);case AccessChangesReminder():
return accessChanges(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DocumentEndsReminder value)?  documentEnds,TResult? Function( AccessChangesReminder value)?  accessChanges,}){
final _that = this;
switch (_that) {
case DocumentEndsReminder() when documentEnds != null:
return documentEnds(_that);case AccessChangesReminder() when accessChanges != null:
return accessChanges(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TravelDocument document,  CalendarDate lastDay,  ReminderLead lead)?  documentEnds,TResult Function( AccessChanged change,  int harder)?  accessChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DocumentEndsReminder() when documentEnds != null:
return documentEnds(_that.document,_that.lastDay,_that.lead);case AccessChangesReminder() when accessChanges != null:
return accessChanges(_that.change,_that.harder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TravelDocument document,  CalendarDate lastDay,  ReminderLead lead)  documentEnds,required TResult Function( AccessChanged change,  int harder)  accessChanges,}) {final _that = this;
switch (_that) {
case DocumentEndsReminder():
return documentEnds(_that.document,_that.lastDay,_that.lead);case AccessChangesReminder():
return accessChanges(_that.change,_that.harder);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TravelDocument document,  CalendarDate lastDay,  ReminderLead lead)?  documentEnds,TResult? Function( AccessChanged change,  int harder)?  accessChanges,}) {final _that = this;
switch (_that) {
case DocumentEndsReminder() when documentEnds != null:
return documentEnds(_that.document,_that.lastDay,_that.lead);case AccessChangesReminder() when accessChanges != null:
return accessChanges(_that.change,_that.harder);case _:
  return null;

}
}

}

/// @nodoc


class DocumentEndsReminder extends Reminder {
  const DocumentEndsReminder({required this.document, required this.lastDay, required this.lead}): super._();
  

 final  TravelDocument document;
 final  CalendarDate lastDay;
 final  ReminderLead lead;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentEndsReminderCopyWith<DocumentEndsReminder> get copyWith => _$DocumentEndsReminderCopyWithImpl<DocumentEndsReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentEndsReminder&&(identical(other.document, document) || other.document == document)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay)&&(identical(other.lead, lead) || other.lead == lead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document,lastDay,lead);
}

@override
String toString() {
    return 'Reminder.documentEnds(document: $document, lastDay: $lastDay, lead: $lead)';
}


}

/// @nodoc
abstract mixin class $DocumentEndsReminderCopyWith<$Res> implements $ReminderCopyWith<$Res> {
  factory $DocumentEndsReminderCopyWith(DocumentEndsReminder value, $Res Function(DocumentEndsReminder) _then) = _$DocumentEndsReminderCopyWithImpl;
@useResult
$Res call({
 TravelDocument document, CalendarDate lastDay, ReminderLead lead
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$DocumentEndsReminderCopyWithImpl<$Res>
    implements $DocumentEndsReminderCopyWith<$Res> {
  _$DocumentEndsReminderCopyWithImpl(this._self, this._then);

  final DocumentEndsReminder _self;
  final $Res Function(DocumentEndsReminder) _then;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,Object? lastDay = null,Object? lead = null,}) {
  return _then(DocumentEndsReminder(
document: null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as CalendarDate,lead: null == lead ? _self.lead : lead // ignore: cast_nullable_to_non_nullable
as ReminderLead,
  ));
}

/// Create a copy of Reminder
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


class AccessChangesReminder extends Reminder {
  const AccessChangesReminder({required this.change, required this.harder}): super._();
  

 final  AccessChanged change;
 final  int harder;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessChangesReminderCopyWith<AccessChangesReminder> get copyWith => _$AccessChangesReminderCopyWithImpl<AccessChangesReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessChangesReminder&&const DeepCollectionEquality().equals(other.change, change)&&(identical(other.harder, harder) || other.harder == harder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(change),harder);
}

@override
String toString() {
    return 'Reminder.accessChanges(change: $change, harder: $harder)';
}


}

/// @nodoc
abstract mixin class $AccessChangesReminderCopyWith<$Res> implements $ReminderCopyWith<$Res> {
  factory $AccessChangesReminderCopyWith(AccessChangesReminder value, $Res Function(AccessChangesReminder) _then) = _$AccessChangesReminderCopyWithImpl;
@useResult
$Res call({
 AccessChanged change, int harder
});




}
/// @nodoc
class _$AccessChangesReminderCopyWithImpl<$Res>
    implements $AccessChangesReminderCopyWith<$Res> {
  _$AccessChangesReminderCopyWithImpl(this._self, this._then);

  final AccessChangesReminder _self;
  final $Res Function(AccessChangesReminder) _then;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? change = freezed,Object? harder = null,}) {
  return _then(AccessChangesReminder(
change: freezed == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as AccessChanged,harder: null == harder ? _self.harder : harder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
