// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_form_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DocumentFormTarget {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentFormTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DocumentFormTarget()';
}


}

/// @nodoc
class $DocumentFormTargetCopyWith<$Res>  {
$DocumentFormTargetCopyWith(DocumentFormTarget _, $Res Function(DocumentFormTarget) __);
}


/// Adds pattern-matching-related methods to [DocumentFormTarget].
extension DocumentFormTargetPatterns on DocumentFormTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NewDocument value)?  newDocument,TResult Function( ExistingDocument value)?  existing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NewDocument() when newDocument != null:
return newDocument(_that);case ExistingDocument() when existing != null:
return existing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NewDocument value)  newDocument,required TResult Function( ExistingDocument value)  existing,}){
final _that = this;
switch (_that) {
case NewDocument():
return newDocument(_that);case ExistingDocument():
return existing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NewDocument value)?  newDocument,TResult? Function( ExistingDocument value)?  existing,}){
final _that = this;
switch (_that) {
case NewDocument() when newDocument != null:
return newDocument(_that);case ExistingDocument() when existing != null:
return existing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DocumentKind kind)?  newDocument,TResult Function( String id)?  existing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NewDocument() when newDocument != null:
return newDocument(_that.kind);case ExistingDocument() when existing != null:
return existing(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DocumentKind kind)  newDocument,required TResult Function( String id)  existing,}) {final _that = this;
switch (_that) {
case NewDocument():
return newDocument(_that.kind);case ExistingDocument():
return existing(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DocumentKind kind)?  newDocument,TResult? Function( String id)?  existing,}) {final _that = this;
switch (_that) {
case NewDocument() when newDocument != null:
return newDocument(_that.kind);case ExistingDocument() when existing != null:
return existing(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class NewDocument implements DocumentFormTarget {
  const NewDocument(this.kind);
  

 final  DocumentKind kind;

/// Create a copy of DocumentFormTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewDocumentCopyWith<NewDocument> get copyWith => _$NewDocumentCopyWithImpl<NewDocument>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDocument&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind);
}

@override
String toString() {
    return 'DocumentFormTarget.newDocument(kind: $kind)';
}


}

/// @nodoc
abstract mixin class $NewDocumentCopyWith<$Res> implements $DocumentFormTargetCopyWith<$Res> {
  factory $NewDocumentCopyWith(NewDocument value, $Res Function(NewDocument) _then) = _$NewDocumentCopyWithImpl;
@useResult
$Res call({
 DocumentKind kind
});




}
/// @nodoc
class _$NewDocumentCopyWithImpl<$Res>
    implements $NewDocumentCopyWith<$Res> {
  _$NewDocumentCopyWithImpl(this._self, this._then);

  final NewDocument _self;
  final $Res Function(NewDocument) _then;

/// Create a copy of DocumentFormTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(NewDocument(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DocumentKind,
  ));
}


}

/// @nodoc


class ExistingDocument implements DocumentFormTarget {
  const ExistingDocument(this.id);
  

 final  String id;

/// Create a copy of DocumentFormTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExistingDocumentCopyWith<ExistingDocument> get copyWith => _$ExistingDocumentCopyWithImpl<ExistingDocument>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExistingDocument&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DocumentFormTarget.existing(id: $id)';
}


}

/// @nodoc
abstract mixin class $ExistingDocumentCopyWith<$Res> implements $DocumentFormTargetCopyWith<$Res> {
  factory $ExistingDocumentCopyWith(ExistingDocument value, $Res Function(ExistingDocument) _then) = _$ExistingDocumentCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$ExistingDocumentCopyWithImpl<$Res>
    implements $ExistingDocumentCopyWith<$Res> {
  _$ExistingDocumentCopyWithImpl(this._self, this._then);

  final ExistingDocument _self;
  final $Res Function(ExistingDocument) _then;

/// Create a copy of DocumentFormTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ExistingDocument(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
