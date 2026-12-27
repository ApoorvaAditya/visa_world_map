// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MapView {

 VisaMapData get data; List<TravelDocument> get documents; CalendarDate get today;/// A later day to show instead of today.
 Option<CalendarDate> get preview;/// Per place, on the day shown.
 Map<PlaceCode, PlaceAccess> get access;/// What will change after today.
 List<TimelineEntry> get timeline;/// Only show these. Empty shows everything.
 Set<AccessStatus> get filter;



@override
bool operator ==(Object other) {
  final _this = this as MapView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapView&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.preview, _this.preview) || other.preview == _this.preview)&&const DeepCollectionEquality().equals(other.access, _this.access)&&const DeepCollectionEquality().equals(other.timeline, _this.timeline)&&const DeepCollectionEquality().equals(other.filter, _this.filter));
}


@override
int get hashCode {
  final _this = this as MapView;
  return Object.hash(runtimeType,_this.data,const DeepCollectionEquality().hash(_this.documents),_this.today,_this.preview,const DeepCollectionEquality().hash(_this.access),const DeepCollectionEquality().hash(_this.timeline),const DeepCollectionEquality().hash(_this.filter));
}

@override
String toString() {
  final _this = this as MapView;
  return 'MapView(data: ${_this.data}, documents: ${_this.documents}, today: ${_this.today}, preview: ${_this.preview}, access: ${_this.access}, timeline: ${_this.timeline}, filter: ${_this.filter})';
}


}





/// @nodoc


class _MapView extends MapView {
  const _MapView({required this.data, required  List<TravelDocument> documents, required this.today, required this.preview, required  Map<PlaceCode, PlaceAccess> access, required  List<TimelineEntry> timeline, required  Set<AccessStatus> filter}): _documents = documents,_access = access,_timeline = timeline,_filter = filter,super._();
  

@override final  VisaMapData data;
 final  List<TravelDocument> _documents;
@override List<TravelDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  CalendarDate today;
/// A later day to show instead of today.
@override final  Option<CalendarDate> preview;
/// Per place, on the day shown.
 final  Map<PlaceCode, PlaceAccess> _access;
/// Per place, on the day shown.
@override Map<PlaceCode, PlaceAccess> get access {
  if (_access is EqualUnmodifiableMapView) return _access;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_access);
}

/// What will change after today.
 final  List<TimelineEntry> _timeline;
/// What will change after today.
@override List<TimelineEntry> get timeline {
  if (_timeline is EqualUnmodifiableListView) return _timeline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeline);
}

/// Only show these. Empty shows everything.
 final  Set<AccessStatus> _filter;
/// Only show these. Empty shows everything.
@override Set<AccessStatus> get filter {
  if (_filter is EqualUnmodifiableSetView) return _filter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_filter);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapView&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.today, today) || other.today == today)&&(identical(other.preview, preview) || other.preview == preview)&&const DeepCollectionEquality().equals(other.access, _access)&&const DeepCollectionEquality().equals(other.timeline, _timeline)&&const DeepCollectionEquality().equals(other.filter, _filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data,const DeepCollectionEquality().hash(_documents),today,preview,const DeepCollectionEquality().hash(_access),const DeepCollectionEquality().hash(_timeline),const DeepCollectionEquality().hash(_filter));
}

@override
String toString() {
    return 'MapView._internal(data: $data, documents: $documents, today: $today, preview: $preview, access: $access, timeline: $timeline, filter: $filter)';
}


}




// dart format on
