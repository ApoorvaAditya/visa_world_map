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

 VisaMapData get data; IList<TravelDocument> get documents; CalendarDate get today;/// Per place, today.
 IMap<PlaceCode, PlaceAccess> get access;/// What has changed until today, and what will.
 Timeline get timeline;/// Only show these. Empty shows everything.
 ISet<AccessStatus> get filter;



@override
bool operator ==(Object other) {
  final _this = this as MapView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapView&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.timeline, _this.timeline) || other.timeline == _this.timeline)&&const DeepCollectionEquality().equals(other.filter, _this.filter));
}


@override
int get hashCode {
  final _this = this as MapView;
  return Object.hash(runtimeType,_this.data,const DeepCollectionEquality().hash(_this.documents),_this.today,_this.access,_this.timeline,const DeepCollectionEquality().hash(_this.filter));
}

@override
String toString() {
  final _this = this as MapView;
  return 'MapView(data: ${_this.data}, documents: ${_this.documents}, today: ${_this.today}, access: ${_this.access}, timeline: ${_this.timeline}, filter: ${_this.filter})';
}


}





/// @nodoc


class _MapView extends MapView {
  const _MapView({required this.data, required this.documents, required this.today, required this.access, required this.timeline, required this.filter}): super._();
  

@override final  VisaMapData data;
@override final  IList<TravelDocument> documents;
@override final  CalendarDate today;
/// Per place, today.
@override final  IMap<PlaceCode, PlaceAccess> access;
/// What has changed until today, and what will.
@override final  Timeline timeline;
/// Only show these. Empty shows everything.
@override final  ISet<AccessStatus> filter;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapView&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.documents, documents)&&(identical(other.today, today) || other.today == today)&&(identical(other.access, access) || other.access == access)&&(identical(other.timeline, timeline) || other.timeline == timeline)&&const DeepCollectionEquality().equals(other.filter, filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data,const DeepCollectionEquality().hash(documents),today,access,timeline,const DeepCollectionEquality().hash(filter));
}

@override
String toString() {
    return 'MapView._internal(data: $data, documents: $documents, today: $today, access: $access, timeline: $timeline, filter: $filter)';
}


}




// dart format on
