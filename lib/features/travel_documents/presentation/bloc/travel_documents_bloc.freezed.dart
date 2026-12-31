// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_documents_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TravelDocumentsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsEvent()';
}


}

/// @nodoc
class $TravelDocumentsEventCopyWith<$Res>  {
$TravelDocumentsEventCopyWith(TravelDocumentsEvent _, $Res Function(TravelDocumentsEvent) __);
}


/// Adds pattern-matching-related methods to [TravelDocumentsEvent].
extension TravelDocumentsEventPatterns on TravelDocumentsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TravelDocumentsStarted value)?  started,TResult Function( TravelDocumentsSaved value)?  saved,TResult Function( TravelDocumentsDeleted value)?  deleted,TResult Function( TravelDocumentsDemoStarted value)?  demoStarted,TResult Function( TravelDocumentsDemoEnded value)?  demoEnded,TResult Function( TravelDocumentsDemoCopied value)?  demoCopied,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TravelDocumentsStarted() when started != null:
return started(_that);case TravelDocumentsSaved() when saved != null:
return saved(_that);case TravelDocumentsDeleted() when deleted != null:
return deleted(_that);case TravelDocumentsDemoStarted() when demoStarted != null:
return demoStarted(_that);case TravelDocumentsDemoEnded() when demoEnded != null:
return demoEnded(_that);case TravelDocumentsDemoCopied() when demoCopied != null:
return demoCopied(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TravelDocumentsStarted value)  started,required TResult Function( TravelDocumentsSaved value)  saved,required TResult Function( TravelDocumentsDeleted value)  deleted,required TResult Function( TravelDocumentsDemoStarted value)  demoStarted,required TResult Function( TravelDocumentsDemoEnded value)  demoEnded,required TResult Function( TravelDocumentsDemoCopied value)  demoCopied,}){
final _that = this;
switch (_that) {
case TravelDocumentsStarted():
return started(_that);case TravelDocumentsSaved():
return saved(_that);case TravelDocumentsDeleted():
return deleted(_that);case TravelDocumentsDemoStarted():
return demoStarted(_that);case TravelDocumentsDemoEnded():
return demoEnded(_that);case TravelDocumentsDemoCopied():
return demoCopied(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TravelDocumentsStarted value)?  started,TResult? Function( TravelDocumentsSaved value)?  saved,TResult? Function( TravelDocumentsDeleted value)?  deleted,TResult? Function( TravelDocumentsDemoStarted value)?  demoStarted,TResult? Function( TravelDocumentsDemoEnded value)?  demoEnded,TResult? Function( TravelDocumentsDemoCopied value)?  demoCopied,}){
final _that = this;
switch (_that) {
case TravelDocumentsStarted() when started != null:
return started(_that);case TravelDocumentsSaved() when saved != null:
return saved(_that);case TravelDocumentsDeleted() when deleted != null:
return deleted(_that);case TravelDocumentsDemoStarted() when demoStarted != null:
return demoStarted(_that);case TravelDocumentsDemoEnded() when demoEnded != null:
return demoEnded(_that);case TravelDocumentsDemoCopied() when demoCopied != null:
return demoCopied(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( TravelDocument document)?  saved,TResult Function( UniqueId id)?  deleted,TResult Function()?  demoStarted,TResult Function()?  demoEnded,TResult Function()?  demoCopied,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TravelDocumentsStarted() when started != null:
return started();case TravelDocumentsSaved() when saved != null:
return saved(_that.document);case TravelDocumentsDeleted() when deleted != null:
return deleted(_that.id);case TravelDocumentsDemoStarted() when demoStarted != null:
return demoStarted();case TravelDocumentsDemoEnded() when demoEnded != null:
return demoEnded();case TravelDocumentsDemoCopied() when demoCopied != null:
return demoCopied();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( TravelDocument document)  saved,required TResult Function( UniqueId id)  deleted,required TResult Function()  demoStarted,required TResult Function()  demoEnded,required TResult Function()  demoCopied,}) {final _that = this;
switch (_that) {
case TravelDocumentsStarted():
return started();case TravelDocumentsSaved():
return saved(_that.document);case TravelDocumentsDeleted():
return deleted(_that.id);case TravelDocumentsDemoStarted():
return demoStarted();case TravelDocumentsDemoEnded():
return demoEnded();case TravelDocumentsDemoCopied():
return demoCopied();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( TravelDocument document)?  saved,TResult? Function( UniqueId id)?  deleted,TResult? Function()?  demoStarted,TResult? Function()?  demoEnded,TResult? Function()?  demoCopied,}) {final _that = this;
switch (_that) {
case TravelDocumentsStarted() when started != null:
return started();case TravelDocumentsSaved() when saved != null:
return saved(_that.document);case TravelDocumentsDeleted() when deleted != null:
return deleted(_that.id);case TravelDocumentsDemoStarted() when demoStarted != null:
return demoStarted();case TravelDocumentsDemoEnded() when demoEnded != null:
return demoEnded();case TravelDocumentsDemoCopied() when demoCopied != null:
return demoCopied();case _:
  return null;

}
}

}

/// @nodoc


class TravelDocumentsStarted implements TravelDocumentsEvent {
  const TravelDocumentsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsEvent.started()';
}


}




/// @nodoc


class TravelDocumentsSaved implements TravelDocumentsEvent {
  const TravelDocumentsSaved(this.document);
  

 final  TravelDocument document;

/// Create a copy of TravelDocumentsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentsSavedCopyWith<TravelDocumentsSaved> get copyWith => _$TravelDocumentsSavedCopyWithImpl<TravelDocumentsSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsSaved&&(identical(other.document, document) || other.document == document));
}


@override
int get hashCode {
    return Object.hash(runtimeType,document);
}

@override
String toString() {
    return 'TravelDocumentsEvent.saved(document: $document)';
}


}

/// @nodoc
abstract mixin class $TravelDocumentsSavedCopyWith<$Res> implements $TravelDocumentsEventCopyWith<$Res> {
  factory $TravelDocumentsSavedCopyWith(TravelDocumentsSaved value, $Res Function(TravelDocumentsSaved) _then) = _$TravelDocumentsSavedCopyWithImpl;
@useResult
$Res call({
 TravelDocument document
});


$TravelDocumentCopyWith<$Res> get document;

}
/// @nodoc
class _$TravelDocumentsSavedCopyWithImpl<$Res>
    implements $TravelDocumentsSavedCopyWith<$Res> {
  _$TravelDocumentsSavedCopyWithImpl(this._self, this._then);

  final TravelDocumentsSaved _self;
  final $Res Function(TravelDocumentsSaved) _then;

/// Create a copy of TravelDocumentsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? document = null,}) {
  return _then(TravelDocumentsSaved(
null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as TravelDocument,
  ));
}

/// Create a copy of TravelDocumentsEvent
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


class TravelDocumentsDeleted implements TravelDocumentsEvent {
  const TravelDocumentsDeleted(this.id);
  

 final  UniqueId id;

/// Create a copy of TravelDocumentsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentsDeletedCopyWith<TravelDocumentsDeleted> get copyWith => _$TravelDocumentsDeletedCopyWithImpl<TravelDocumentsDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TravelDocumentsEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $TravelDocumentsDeletedCopyWith<$Res> implements $TravelDocumentsEventCopyWith<$Res> {
  factory $TravelDocumentsDeletedCopyWith(TravelDocumentsDeleted value, $Res Function(TravelDocumentsDeleted) _then) = _$TravelDocumentsDeletedCopyWithImpl;
@useResult
$Res call({
 UniqueId id
});




}
/// @nodoc
class _$TravelDocumentsDeletedCopyWithImpl<$Res>
    implements $TravelDocumentsDeletedCopyWith<$Res> {
  _$TravelDocumentsDeletedCopyWithImpl(this._self, this._then);

  final TravelDocumentsDeleted _self;
  final $Res Function(TravelDocumentsDeleted) _then;

/// Create a copy of TravelDocumentsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(TravelDocumentsDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,
  ));
}


}

/// @nodoc


class TravelDocumentsDemoStarted implements TravelDocumentsEvent {
  const TravelDocumentsDemoStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsDemoStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsEvent.demoStarted()';
}


}




/// @nodoc


class TravelDocumentsDemoEnded implements TravelDocumentsEvent {
  const TravelDocumentsDemoEnded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsDemoEnded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsEvent.demoEnded()';
}


}




/// @nodoc


class TravelDocumentsDemoCopied implements TravelDocumentsEvent {
  const TravelDocumentsDemoCopied();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsDemoCopied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsEvent.demoCopied()';
}


}




/// @nodoc
mixin _$TravelDocumentsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsState()';
}


}

/// @nodoc
class $TravelDocumentsStateCopyWith<$Res>  {
$TravelDocumentsStateCopyWith(TravelDocumentsState _, $Res Function(TravelDocumentsState) __);
}


/// Adds pattern-matching-related methods to [TravelDocumentsState].
extension TravelDocumentsStatePatterns on TravelDocumentsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TravelDocumentsInitial value)?  initial,TResult Function( TravelDocumentsUnavailable value)?  unavailable,TResult Function( TravelDocumentsReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TravelDocumentsInitial() when initial != null:
return initial(_that);case TravelDocumentsUnavailable() when unavailable != null:
return unavailable(_that);case TravelDocumentsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TravelDocumentsInitial value)  initial,required TResult Function( TravelDocumentsUnavailable value)  unavailable,required TResult Function( TravelDocumentsReady value)  ready,}){
final _that = this;
switch (_that) {
case TravelDocumentsInitial():
return initial(_that);case TravelDocumentsUnavailable():
return unavailable(_that);case TravelDocumentsReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TravelDocumentsInitial value)?  initial,TResult? Function( TravelDocumentsUnavailable value)?  unavailable,TResult? Function( TravelDocumentsReady value)?  ready,}){
final _that = this;
switch (_that) {
case TravelDocumentsInitial() when initial != null:
return initial(_that);case TravelDocumentsUnavailable() when unavailable != null:
return unavailable(_that);case TravelDocumentsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( TravelDocumentsFailure failure)?  unavailable,TResult Function( IList<TravelDocument> documents,  Option<TravelDocumentsFailure> failure,  DocumentsMode mode)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TravelDocumentsInitial() when initial != null:
return initial();case TravelDocumentsUnavailable() when unavailable != null:
return unavailable(_that.failure);case TravelDocumentsReady() when ready != null:
return ready(_that.documents,_that.failure,_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( TravelDocumentsFailure failure)  unavailable,required TResult Function( IList<TravelDocument> documents,  Option<TravelDocumentsFailure> failure,  DocumentsMode mode)  ready,}) {final _that = this;
switch (_that) {
case TravelDocumentsInitial():
return initial();case TravelDocumentsUnavailable():
return unavailable(_that.failure);case TravelDocumentsReady():
return ready(_that.documents,_that.failure,_that.mode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( TravelDocumentsFailure failure)?  unavailable,TResult? Function( IList<TravelDocument> documents,  Option<TravelDocumentsFailure> failure,  DocumentsMode mode)?  ready,}) {final _that = this;
switch (_that) {
case TravelDocumentsInitial() when initial != null:
return initial();case TravelDocumentsUnavailable() when unavailable != null:
return unavailable(_that.failure);case TravelDocumentsReady() when ready != null:
return ready(_that.documents,_that.failure,_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class TravelDocumentsInitial extends TravelDocumentsState {
  const TravelDocumentsInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TravelDocumentsState.initial()';
}


}




/// @nodoc


class TravelDocumentsUnavailable extends TravelDocumentsState {
  const TravelDocumentsUnavailable(this.failure): super._();
  

 final  TravelDocumentsFailure failure;

/// Create a copy of TravelDocumentsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentsUnavailableCopyWith<TravelDocumentsUnavailable> get copyWith => _$TravelDocumentsUnavailableCopyWithImpl<TravelDocumentsUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsUnavailable&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'TravelDocumentsState.unavailable(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $TravelDocumentsUnavailableCopyWith<$Res> implements $TravelDocumentsStateCopyWith<$Res> {
  factory $TravelDocumentsUnavailableCopyWith(TravelDocumentsUnavailable value, $Res Function(TravelDocumentsUnavailable) _then) = _$TravelDocumentsUnavailableCopyWithImpl;
@useResult
$Res call({
 TravelDocumentsFailure failure
});


$TravelDocumentsFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$TravelDocumentsUnavailableCopyWithImpl<$Res>
    implements $TravelDocumentsUnavailableCopyWith<$Res> {
  _$TravelDocumentsUnavailableCopyWithImpl(this._self, this._then);

  final TravelDocumentsUnavailable _self;
  final $Res Function(TravelDocumentsUnavailable) _then;

/// Create a copy of TravelDocumentsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(TravelDocumentsUnavailable(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as TravelDocumentsFailure,
  ));
}

/// Create a copy of TravelDocumentsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TravelDocumentsFailureCopyWith<$Res> get failure {
  
  return $TravelDocumentsFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class TravelDocumentsReady extends TravelDocumentsState {
  const TravelDocumentsReady(this.documents, {this.failure = const None(), this.mode = DocumentsMode.stored}): super._();
  

 final  IList<TravelDocument> documents;
@JsonKey() final  Option<TravelDocumentsFailure> failure;
@JsonKey() final  DocumentsMode mode;

/// Create a copy of TravelDocumentsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelDocumentsReadyCopyWith<TravelDocumentsReady> get copyWith => _$TravelDocumentsReadyCopyWithImpl<TravelDocumentsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelDocumentsReady&&const DeepCollectionEquality().equals(other.documents, documents)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(documents),failure,mode);
}

@override
String toString() {
    return 'TravelDocumentsState.ready(documents: $documents, failure: $failure, mode: $mode)';
}


}

/// @nodoc
abstract mixin class $TravelDocumentsReadyCopyWith<$Res> implements $TravelDocumentsStateCopyWith<$Res> {
  factory $TravelDocumentsReadyCopyWith(TravelDocumentsReady value, $Res Function(TravelDocumentsReady) _then) = _$TravelDocumentsReadyCopyWithImpl;
@useResult
$Res call({
 IList<TravelDocument> documents, Option<TravelDocumentsFailure> failure, DocumentsMode mode
});




}
/// @nodoc
class _$TravelDocumentsReadyCopyWithImpl<$Res>
    implements $TravelDocumentsReadyCopyWith<$Res> {
  _$TravelDocumentsReadyCopyWithImpl(this._self, this._then);

  final TravelDocumentsReady _self;
  final $Res Function(TravelDocumentsReady) _then;

/// Create a copy of TravelDocumentsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? documents = null,Object? failure = null,Object? mode = null,}) {
  return _then(TravelDocumentsReady(
null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as IList<TravelDocument>,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<TravelDocumentsFailure>,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as DocumentsMode,
  ));
}


}

// dart format on
