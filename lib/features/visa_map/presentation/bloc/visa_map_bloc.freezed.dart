// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visa_map_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisaMapEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaMapEvent()';
}


}

/// @nodoc
class $VisaMapEventCopyWith<$Res>  {
$VisaMapEventCopyWith(VisaMapEvent _, $Res Function(VisaMapEvent) __);
}


/// Adds pattern-matching-related methods to [VisaMapEvent].
extension VisaMapEventPatterns on VisaMapEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisaMapStarted value)?  started,TResult Function( VisaMapDocumentsChanged value)?  documentsChanged,TResult Function( VisaMapPreviewed value)?  previewed,TResult Function( VisaMapFilterToggled value)?  filterToggled,TResult Function( VisaMapResumed value)?  resumed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisaMapStarted() when started != null:
return started(_that);case VisaMapDocumentsChanged() when documentsChanged != null:
return documentsChanged(_that);case VisaMapPreviewed() when previewed != null:
return previewed(_that);case VisaMapFilterToggled() when filterToggled != null:
return filterToggled(_that);case VisaMapResumed() when resumed != null:
return resumed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisaMapStarted value)  started,required TResult Function( VisaMapDocumentsChanged value)  documentsChanged,required TResult Function( VisaMapPreviewed value)  previewed,required TResult Function( VisaMapFilterToggled value)  filterToggled,required TResult Function( VisaMapResumed value)  resumed,}){
final _that = this;
switch (_that) {
case VisaMapStarted():
return started(_that);case VisaMapDocumentsChanged():
return documentsChanged(_that);case VisaMapPreviewed():
return previewed(_that);case VisaMapFilterToggled():
return filterToggled(_that);case VisaMapResumed():
return resumed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisaMapStarted value)?  started,TResult? Function( VisaMapDocumentsChanged value)?  documentsChanged,TResult? Function( VisaMapPreviewed value)?  previewed,TResult? Function( VisaMapFilterToggled value)?  filterToggled,TResult? Function( VisaMapResumed value)?  resumed,}){
final _that = this;
switch (_that) {
case VisaMapStarted() when started != null:
return started(_that);case VisaMapDocumentsChanged() when documentsChanged != null:
return documentsChanged(_that);case VisaMapPreviewed() when previewed != null:
return previewed(_that);case VisaMapFilterToggled() when filterToggled != null:
return filterToggled(_that);case VisaMapResumed() when resumed != null:
return resumed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( List<TravelDocument> documents)?  documentsChanged,TResult Function( Option<CalendarDate> date)?  previewed,TResult Function( AccessStatus status)?  filterToggled,TResult Function()?  resumed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisaMapStarted() when started != null:
return started();case VisaMapDocumentsChanged() when documentsChanged != null:
return documentsChanged(_that.documents);case VisaMapPreviewed() when previewed != null:
return previewed(_that.date);case VisaMapFilterToggled() when filterToggled != null:
return filterToggled(_that.status);case VisaMapResumed() when resumed != null:
return resumed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( List<TravelDocument> documents)  documentsChanged,required TResult Function( Option<CalendarDate> date)  previewed,required TResult Function( AccessStatus status)  filterToggled,required TResult Function()  resumed,}) {final _that = this;
switch (_that) {
case VisaMapStarted():
return started();case VisaMapDocumentsChanged():
return documentsChanged(_that.documents);case VisaMapPreviewed():
return previewed(_that.date);case VisaMapFilterToggled():
return filterToggled(_that.status);case VisaMapResumed():
return resumed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( List<TravelDocument> documents)?  documentsChanged,TResult? Function( Option<CalendarDate> date)?  previewed,TResult? Function( AccessStatus status)?  filterToggled,TResult? Function()?  resumed,}) {final _that = this;
switch (_that) {
case VisaMapStarted() when started != null:
return started();case VisaMapDocumentsChanged() when documentsChanged != null:
return documentsChanged(_that.documents);case VisaMapPreviewed() when previewed != null:
return previewed(_that.date);case VisaMapFilterToggled() when filterToggled != null:
return filterToggled(_that.status);case VisaMapResumed() when resumed != null:
return resumed();case _:
  return null;

}
}

}

/// @nodoc


class VisaMapStarted implements VisaMapEvent {
  const VisaMapStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaMapEvent.started()';
}


}




/// @nodoc


class VisaMapDocumentsChanged implements VisaMapEvent {
  const VisaMapDocumentsChanged( List<TravelDocument> documents): _documents = documents;
  

 final  List<TravelDocument> _documents;
 List<TravelDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapDocumentsChangedCopyWith<VisaMapDocumentsChanged> get copyWith => _$VisaMapDocumentsChangedCopyWithImpl<VisaMapDocumentsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapDocumentsChanged&&const DeepCollectionEquality().equals(other.documents, _documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'VisaMapEvent.documentsChanged(documents: $documents)';
}


}

/// @nodoc
abstract mixin class $VisaMapDocumentsChangedCopyWith<$Res> implements $VisaMapEventCopyWith<$Res> {
  factory $VisaMapDocumentsChangedCopyWith(VisaMapDocumentsChanged value, $Res Function(VisaMapDocumentsChanged) _then) = _$VisaMapDocumentsChangedCopyWithImpl;
@useResult
$Res call({
 List<TravelDocument> documents
});




}
/// @nodoc
class _$VisaMapDocumentsChangedCopyWithImpl<$Res>
    implements $VisaMapDocumentsChangedCopyWith<$Res> {
  _$VisaMapDocumentsChangedCopyWithImpl(this._self, this._then);

  final VisaMapDocumentsChanged _self;
  final $Res Function(VisaMapDocumentsChanged) _then;

/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? documents = null,}) {
  return _then(VisaMapDocumentsChanged(
null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocument>,
  ));
}


}

/// @nodoc


class VisaMapPreviewed implements VisaMapEvent {
  const VisaMapPreviewed(this.date);
  

 final  Option<CalendarDate> date;

/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapPreviewedCopyWith<VisaMapPreviewed> get copyWith => _$VisaMapPreviewedCopyWithImpl<VisaMapPreviewed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapPreviewed&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'VisaMapEvent.previewed(date: $date)';
}


}

/// @nodoc
abstract mixin class $VisaMapPreviewedCopyWith<$Res> implements $VisaMapEventCopyWith<$Res> {
  factory $VisaMapPreviewedCopyWith(VisaMapPreviewed value, $Res Function(VisaMapPreviewed) _then) = _$VisaMapPreviewedCopyWithImpl;
@useResult
$Res call({
 Option<CalendarDate> date
});




}
/// @nodoc
class _$VisaMapPreviewedCopyWithImpl<$Res>
    implements $VisaMapPreviewedCopyWith<$Res> {
  _$VisaMapPreviewedCopyWithImpl(this._self, this._then);

  final VisaMapPreviewed _self;
  final $Res Function(VisaMapPreviewed) _then;

/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(VisaMapPreviewed(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,
  ));
}


}

/// @nodoc


class VisaMapFilterToggled implements VisaMapEvent {
  const VisaMapFilterToggled(this.status);
  

 final  AccessStatus status;

/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapFilterToggledCopyWith<VisaMapFilterToggled> get copyWith => _$VisaMapFilterToggledCopyWithImpl<VisaMapFilterToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapFilterToggled&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'VisaMapEvent.filterToggled(status: $status)';
}


}

/// @nodoc
abstract mixin class $VisaMapFilterToggledCopyWith<$Res> implements $VisaMapEventCopyWith<$Res> {
  factory $VisaMapFilterToggledCopyWith(VisaMapFilterToggled value, $Res Function(VisaMapFilterToggled) _then) = _$VisaMapFilterToggledCopyWithImpl;
@useResult
$Res call({
 AccessStatus status
});




}
/// @nodoc
class _$VisaMapFilterToggledCopyWithImpl<$Res>
    implements $VisaMapFilterToggledCopyWith<$Res> {
  _$VisaMapFilterToggledCopyWithImpl(this._self, this._then);

  final VisaMapFilterToggled _self;
  final $Res Function(VisaMapFilterToggled) _then;

/// Create a copy of VisaMapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(VisaMapFilterToggled(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,
  ));
}


}

/// @nodoc


class VisaMapResumed implements VisaMapEvent {
  const VisaMapResumed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapResumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisaMapEvent.resumed()';
}


}




/// @nodoc
mixin _$VisaMapState {

 List<TravelDocument> get documents;
/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapStateCopyWith<VisaMapState> get copyWith => _$VisaMapStateCopyWithImpl<VisaMapState>(this as VisaMapState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisaMapState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapState&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}


@override
int get hashCode {
  final _this = this as VisaMapState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as VisaMapState;
  return 'VisaMapState(documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $VisaMapStateCopyWith<$Res>  {
  factory $VisaMapStateCopyWith(VisaMapState value, $Res Function(VisaMapState) _then) = _$VisaMapStateCopyWithImpl;
@useResult
$Res call({
 List<TravelDocument> documents
});




}
/// @nodoc
class _$VisaMapStateCopyWithImpl<$Res>
    implements $VisaMapStateCopyWith<$Res> {
  _$VisaMapStateCopyWithImpl(this._self, this._then);

  final VisaMapState _self;
  final $Res Function(VisaMapState) _then;

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documents = null,}) {
  return _then(_self.copyWith(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocument>,
  ));
}

}


/// Adds pattern-matching-related methods to [VisaMapState].
extension VisaMapStatePatterns on VisaMapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisaMapLoading value)?  loading,TResult Function( VisaMapFailed value)?  failed,TResult Function( VisaMapReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisaMapLoading() when loading != null:
return loading(_that);case VisaMapFailed() when failed != null:
return failed(_that);case VisaMapReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisaMapLoading value)  loading,required TResult Function( VisaMapFailed value)  failed,required TResult Function( VisaMapReady value)  ready,}){
final _that = this;
switch (_that) {
case VisaMapLoading():
return loading(_that);case VisaMapFailed():
return failed(_that);case VisaMapReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisaMapLoading value)?  loading,TResult? Function( VisaMapFailed value)?  failed,TResult? Function( VisaMapReady value)?  ready,}){
final _that = this;
switch (_that) {
case VisaMapLoading() when loading != null:
return loading(_that);case VisaMapFailed() when failed != null:
return failed(_that);case VisaMapReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<TravelDocument> documents)?  loading,TResult Function( VisaMapFailure failure,  List<TravelDocument> documents)?  failed,TResult Function( VisaMapData data,  List<TravelDocument> documents,  CalendarDate today,  Option<CalendarDate> preview,  Map<PlaceCode, PlaceAccess> access,  List<TimelineEntry> timeline,  Set<AccessStatus> filter)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisaMapLoading() when loading != null:
return loading(_that.documents);case VisaMapFailed() when failed != null:
return failed(_that.failure,_that.documents);case VisaMapReady() when ready != null:
return ready(_that.data,_that.documents,_that.today,_that.preview,_that.access,_that.timeline,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<TravelDocument> documents)  loading,required TResult Function( VisaMapFailure failure,  List<TravelDocument> documents)  failed,required TResult Function( VisaMapData data,  List<TravelDocument> documents,  CalendarDate today,  Option<CalendarDate> preview,  Map<PlaceCode, PlaceAccess> access,  List<TimelineEntry> timeline,  Set<AccessStatus> filter)  ready,}) {final _that = this;
switch (_that) {
case VisaMapLoading():
return loading(_that.documents);case VisaMapFailed():
return failed(_that.failure,_that.documents);case VisaMapReady():
return ready(_that.data,_that.documents,_that.today,_that.preview,_that.access,_that.timeline,_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<TravelDocument> documents)?  loading,TResult? Function( VisaMapFailure failure,  List<TravelDocument> documents)?  failed,TResult? Function( VisaMapData data,  List<TravelDocument> documents,  CalendarDate today,  Option<CalendarDate> preview,  Map<PlaceCode, PlaceAccess> access,  List<TimelineEntry> timeline,  Set<AccessStatus> filter)?  ready,}) {final _that = this;
switch (_that) {
case VisaMapLoading() when loading != null:
return loading(_that.documents);case VisaMapFailed() when failed != null:
return failed(_that.failure,_that.documents);case VisaMapReady() when ready != null:
return ready(_that.data,_that.documents,_that.today,_that.preview,_that.access,_that.timeline,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class VisaMapLoading implements VisaMapState {
  const VisaMapLoading({ List<TravelDocument> documents = const <TravelDocument>[]}): _documents = documents;
  

 final  List<TravelDocument> _documents;
@override@JsonKey() List<TravelDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapLoadingCopyWith<VisaMapLoading> get copyWith => _$VisaMapLoadingCopyWithImpl<VisaMapLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapLoading&&const DeepCollectionEquality().equals(other.documents, _documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'VisaMapState.loading(documents: $documents)';
}


}

/// @nodoc
abstract mixin class $VisaMapLoadingCopyWith<$Res> implements $VisaMapStateCopyWith<$Res> {
  factory $VisaMapLoadingCopyWith(VisaMapLoading value, $Res Function(VisaMapLoading) _then) = _$VisaMapLoadingCopyWithImpl;
@override @useResult
$Res call({
 List<TravelDocument> documents
});




}
/// @nodoc
class _$VisaMapLoadingCopyWithImpl<$Res>
    implements $VisaMapLoadingCopyWith<$Res> {
  _$VisaMapLoadingCopyWithImpl(this._self, this._then);

  final VisaMapLoading _self;
  final $Res Function(VisaMapLoading) _then;

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documents = null,}) {
  return _then(VisaMapLoading(
documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocument>,
  ));
}


}

/// @nodoc


class VisaMapFailed implements VisaMapState {
  const VisaMapFailed(this.failure, {required  List<TravelDocument> documents}): _documents = documents;
  

 final  VisaMapFailure failure;
 final  List<TravelDocument> _documents;
@override List<TravelDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapFailedCopyWith<VisaMapFailed> get copyWith => _$VisaMapFailedCopyWithImpl<VisaMapFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapFailed&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.documents, _documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'VisaMapState.failed(failure: $failure, documents: $documents)';
}


}

/// @nodoc
abstract mixin class $VisaMapFailedCopyWith<$Res> implements $VisaMapStateCopyWith<$Res> {
  factory $VisaMapFailedCopyWith(VisaMapFailed value, $Res Function(VisaMapFailed) _then) = _$VisaMapFailedCopyWithImpl;
@override @useResult
$Res call({
 VisaMapFailure failure, List<TravelDocument> documents
});


$VisaMapFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$VisaMapFailedCopyWithImpl<$Res>
    implements $VisaMapFailedCopyWith<$Res> {
  _$VisaMapFailedCopyWithImpl(this._self, this._then);

  final VisaMapFailed _self;
  final $Res Function(VisaMapFailed) _then;

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? documents = null,}) {
  return _then(VisaMapFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisaMapFailure,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocument>,
  ));
}

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisaMapFailureCopyWith<$Res> get failure {
  
  return $VisaMapFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class VisaMapReady implements VisaMapState {
  const VisaMapReady({required this.data, required  List<TravelDocument> documents, required this.today, required this.preview, required  Map<PlaceCode, PlaceAccess> access, required  List<TimelineEntry> timeline, required  Set<AccessStatus> filter}): _documents = documents,_access = access,_timeline = timeline,_filter = filter;
  

 final  VisaMapData data;
 final  List<TravelDocument> _documents;
@override List<TravelDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

 final  CalendarDate today;
/// A later day to show instead of today.
 final  Option<CalendarDate> preview;
/// Per place, on the day shown.
 final  Map<PlaceCode, PlaceAccess> _access;
/// Per place, on the day shown.
 Map<PlaceCode, PlaceAccess> get access {
  if (_access is EqualUnmodifiableMapView) return _access;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_access);
}

/// What will change after today.
 final  List<TimelineEntry> _timeline;
/// What will change after today.
 List<TimelineEntry> get timeline {
  if (_timeline is EqualUnmodifiableListView) return _timeline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeline);
}

/// Only show these. Empty shows everything.
 final  Set<AccessStatus> _filter;
/// Only show these. Empty shows everything.
 Set<AccessStatus> get filter {
  if (_filter is EqualUnmodifiableSetView) return _filter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_filter);
}


/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapReadyCopyWith<VisaMapReady> get copyWith => _$VisaMapReadyCopyWithImpl<VisaMapReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapReady&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.today, today) || other.today == today)&&(identical(other.preview, preview) || other.preview == preview)&&const DeepCollectionEquality().equals(other.access, _access)&&const DeepCollectionEquality().equals(other.timeline, _timeline)&&const DeepCollectionEquality().equals(other.filter, _filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data,const DeepCollectionEquality().hash(_documents),today,preview,const DeepCollectionEquality().hash(_access),const DeepCollectionEquality().hash(_timeline),const DeepCollectionEquality().hash(_filter));
}

@override
String toString() {
    return 'VisaMapState.ready(data: $data, documents: $documents, today: $today, preview: $preview, access: $access, timeline: $timeline, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $VisaMapReadyCopyWith<$Res> implements $VisaMapStateCopyWith<$Res> {
  factory $VisaMapReadyCopyWith(VisaMapReady value, $Res Function(VisaMapReady) _then) = _$VisaMapReadyCopyWithImpl;
@override @useResult
$Res call({
 VisaMapData data, List<TravelDocument> documents, CalendarDate today, Option<CalendarDate> preview, Map<PlaceCode, PlaceAccess> access, List<TimelineEntry> timeline, Set<AccessStatus> filter
});


$VisaMapDataCopyWith<$Res> get data;

}
/// @nodoc
class _$VisaMapReadyCopyWithImpl<$Res>
    implements $VisaMapReadyCopyWith<$Res> {
  _$VisaMapReadyCopyWithImpl(this._self, this._then);

  final VisaMapReady _self;
  final $Res Function(VisaMapReady) _then;

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? documents = null,Object? today = null,Object? preview = null,Object? access = null,Object? timeline = null,Object? filter = null,}) {
  return _then(VisaMapReady(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VisaMapData,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<TravelDocument>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as CalendarDate,preview: null == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,access: null == access ? _self._access : access // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, PlaceAccess>,timeline: null == timeline ? _self._timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,filter: null == filter ? _self._filter : filter // ignore: cast_nullable_to_non_nullable
as Set<AccessStatus>,
  ));
}

/// Create a copy of VisaMapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisaMapDataCopyWith<$Res> get data {
  
  return $VisaMapDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
