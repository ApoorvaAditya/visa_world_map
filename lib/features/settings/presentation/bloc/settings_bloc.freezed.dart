// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent()';
}


}

/// @nodoc
class $SettingsEventCopyWith<$Res>  {
$SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsStarted value)?  started,TResult Function( SettingsPaletteChanged value)?  paletteChanged,TResult Function( SettingsLocaleChanged value)?  localeChanged,TResult Function( SettingsHapticsChanged value)?  hapticsChanged,TResult Function( SettingsRemindersChanged value)?  remindersChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsPaletteChanged() when paletteChanged != null:
return paletteChanged(_that);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that);case SettingsHapticsChanged() when hapticsChanged != null:
return hapticsChanged(_that);case SettingsRemindersChanged() when remindersChanged != null:
return remindersChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsStarted value)  started,required TResult Function( SettingsPaletteChanged value)  paletteChanged,required TResult Function( SettingsLocaleChanged value)  localeChanged,required TResult Function( SettingsHapticsChanged value)  hapticsChanged,required TResult Function( SettingsRemindersChanged value)  remindersChanged,}){
final _that = this;
switch (_that) {
case SettingsStarted():
return started(_that);case SettingsPaletteChanged():
return paletteChanged(_that);case SettingsLocaleChanged():
return localeChanged(_that);case SettingsHapticsChanged():
return hapticsChanged(_that);case SettingsRemindersChanged():
return remindersChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsStarted value)?  started,TResult? Function( SettingsPaletteChanged value)?  paletteChanged,TResult? Function( SettingsLocaleChanged value)?  localeChanged,TResult? Function( SettingsHapticsChanged value)?  hapticsChanged,TResult? Function( SettingsRemindersChanged value)?  remindersChanged,}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsPaletteChanged() when paletteChanged != null:
return paletteChanged(_that);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that);case SettingsHapticsChanged() when hapticsChanged != null:
return hapticsChanged(_that);case SettingsRemindersChanged() when remindersChanged != null:
return remindersChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( MapPalette palette)?  paletteChanged,TResult Function( LocalePreference locale)?  localeChanged,TResult Function( HapticsPreference haptics)?  hapticsChanged,TResult Function( RemindersPreference reminders)?  remindersChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsPaletteChanged() when paletteChanged != null:
return paletteChanged(_that.palette);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that.locale);case SettingsHapticsChanged() when hapticsChanged != null:
return hapticsChanged(_that.haptics);case SettingsRemindersChanged() when remindersChanged != null:
return remindersChanged(_that.reminders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( MapPalette palette)  paletteChanged,required TResult Function( LocalePreference locale)  localeChanged,required TResult Function( HapticsPreference haptics)  hapticsChanged,required TResult Function( RemindersPreference reminders)  remindersChanged,}) {final _that = this;
switch (_that) {
case SettingsStarted():
return started();case SettingsPaletteChanged():
return paletteChanged(_that.palette);case SettingsLocaleChanged():
return localeChanged(_that.locale);case SettingsHapticsChanged():
return hapticsChanged(_that.haptics);case SettingsRemindersChanged():
return remindersChanged(_that.reminders);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( MapPalette palette)?  paletteChanged,TResult? Function( LocalePreference locale)?  localeChanged,TResult? Function( HapticsPreference haptics)?  hapticsChanged,TResult? Function( RemindersPreference reminders)?  remindersChanged,}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsPaletteChanged() when paletteChanged != null:
return paletteChanged(_that.palette);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that.locale);case SettingsHapticsChanged() when hapticsChanged != null:
return hapticsChanged(_that.haptics);case SettingsRemindersChanged() when remindersChanged != null:
return remindersChanged(_that.reminders);case _:
  return null;

}
}

}

/// @nodoc


class SettingsStarted implements SettingsEvent {
  const SettingsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent.started()';
}


}




/// @nodoc


class SettingsPaletteChanged implements SettingsEvent {
  const SettingsPaletteChanged(this.palette);
  

 final  MapPalette palette;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsPaletteChangedCopyWith<SettingsPaletteChanged> get copyWith => _$SettingsPaletteChangedCopyWithImpl<SettingsPaletteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsPaletteChanged&&(identical(other.palette, palette) || other.palette == palette));
}


@override
int get hashCode {
    return Object.hash(runtimeType,palette);
}

@override
String toString() {
    return 'SettingsEvent.paletteChanged(palette: $palette)';
}


}

/// @nodoc
abstract mixin class $SettingsPaletteChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsPaletteChangedCopyWith(SettingsPaletteChanged value, $Res Function(SettingsPaletteChanged) _then) = _$SettingsPaletteChangedCopyWithImpl;
@useResult
$Res call({
 MapPalette palette
});




}
/// @nodoc
class _$SettingsPaletteChangedCopyWithImpl<$Res>
    implements $SettingsPaletteChangedCopyWith<$Res> {
  _$SettingsPaletteChangedCopyWithImpl(this._self, this._then);

  final SettingsPaletteChanged _self;
  final $Res Function(SettingsPaletteChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? palette = null,}) {
  return _then(SettingsPaletteChanged(
null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as MapPalette,
  ));
}


}

/// @nodoc


class SettingsLocaleChanged implements SettingsEvent {
  const SettingsLocaleChanged(this.locale);
  

 final  LocalePreference locale;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsLocaleChangedCopyWith<SettingsLocaleChanged> get copyWith => _$SettingsLocaleChangedCopyWithImpl<SettingsLocaleChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsLocaleChanged&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale);
}

@override
String toString() {
    return 'SettingsEvent.localeChanged(locale: $locale)';
}


}

/// @nodoc
abstract mixin class $SettingsLocaleChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsLocaleChangedCopyWith(SettingsLocaleChanged value, $Res Function(SettingsLocaleChanged) _then) = _$SettingsLocaleChangedCopyWithImpl;
@useResult
$Res call({
 LocalePreference locale
});


$LocalePreferenceCopyWith<$Res> get locale;

}
/// @nodoc
class _$SettingsLocaleChangedCopyWithImpl<$Res>
    implements $SettingsLocaleChangedCopyWith<$Res> {
  _$SettingsLocaleChangedCopyWithImpl(this._self, this._then);

  final SettingsLocaleChanged _self;
  final $Res Function(SettingsLocaleChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locale = null,}) {
  return _then(SettingsLocaleChanged(
null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocalePreference,
  ));
}

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalePreferenceCopyWith<$Res> get locale {
  
  return $LocalePreferenceCopyWith<$Res>(_self.locale, (value) {
    return _then(_self.copyWith(locale: value));
  });
}
}

/// @nodoc


class SettingsHapticsChanged implements SettingsEvent {
  const SettingsHapticsChanged(this.haptics);
  

 final  HapticsPreference haptics;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsHapticsChangedCopyWith<SettingsHapticsChanged> get copyWith => _$SettingsHapticsChangedCopyWithImpl<SettingsHapticsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsHapticsChanged&&(identical(other.haptics, haptics) || other.haptics == haptics));
}


@override
int get hashCode {
    return Object.hash(runtimeType,haptics);
}

@override
String toString() {
    return 'SettingsEvent.hapticsChanged(haptics: $haptics)';
}


}

/// @nodoc
abstract mixin class $SettingsHapticsChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsHapticsChangedCopyWith(SettingsHapticsChanged value, $Res Function(SettingsHapticsChanged) _then) = _$SettingsHapticsChangedCopyWithImpl;
@useResult
$Res call({
 HapticsPreference haptics
});




}
/// @nodoc
class _$SettingsHapticsChangedCopyWithImpl<$Res>
    implements $SettingsHapticsChangedCopyWith<$Res> {
  _$SettingsHapticsChangedCopyWithImpl(this._self, this._then);

  final SettingsHapticsChanged _self;
  final $Res Function(SettingsHapticsChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? haptics = null,}) {
  return _then(SettingsHapticsChanged(
null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as HapticsPreference,
  ));
}


}

/// @nodoc


class SettingsRemindersChanged implements SettingsEvent {
  const SettingsRemindersChanged(this.reminders);
  

 final  RemindersPreference reminders;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsRemindersChangedCopyWith<SettingsRemindersChanged> get copyWith => _$SettingsRemindersChangedCopyWithImpl<SettingsRemindersChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsRemindersChanged&&(identical(other.reminders, reminders) || other.reminders == reminders));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reminders);
}

@override
String toString() {
    return 'SettingsEvent.remindersChanged(reminders: $reminders)';
}


}

/// @nodoc
abstract mixin class $SettingsRemindersChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsRemindersChangedCopyWith(SettingsRemindersChanged value, $Res Function(SettingsRemindersChanged) _then) = _$SettingsRemindersChangedCopyWithImpl;
@useResult
$Res call({
 RemindersPreference reminders
});




}
/// @nodoc
class _$SettingsRemindersChangedCopyWithImpl<$Res>
    implements $SettingsRemindersChangedCopyWith<$Res> {
  _$SettingsRemindersChangedCopyWithImpl(this._self, this._then);

  final SettingsRemindersChanged _self;
  final $Res Function(SettingsRemindersChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reminders = null,}) {
  return _then(SettingsRemindersChanged(
null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as RemindersPreference,
  ));
}


}

/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsInitial value)?  initial,TResult Function( SettingsReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsInitial value)  initial,required TResult Function( SettingsReady value)  ready,}){
final _that = this;
switch (_that) {
case SettingsInitial():
return initial(_that);case SettingsReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsInitial value)?  initial,TResult? Function( SettingsReady value)?  ready,}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( AppSettings settings,  Option<SettingsFailure> failure)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsReady() when ready != null:
return ready(_that.settings,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( AppSettings settings,  Option<SettingsFailure> failure)  ready,}) {final _that = this;
switch (_that) {
case SettingsInitial():
return initial();case SettingsReady():
return ready(_that.settings,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( AppSettings settings,  Option<SettingsFailure> failure)?  ready,}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsReady() when ready != null:
return ready(_that.settings,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class SettingsInitial implements SettingsState {
  const SettingsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState.initial()';
}


}




/// @nodoc


class SettingsReady implements SettingsState {
  const SettingsReady(this.settings, {this.failure = const None()});
  

 final  AppSettings settings;
@JsonKey() final  Option<SettingsFailure> failure;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsReadyCopyWith<SettingsReady> get copyWith => _$SettingsReadyCopyWithImpl<SettingsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsReady&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings,failure);
}

@override
String toString() {
    return 'SettingsState.ready(settings: $settings, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SettingsReadyCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $SettingsReadyCopyWith(SettingsReady value, $Res Function(SettingsReady) _then) = _$SettingsReadyCopyWithImpl;
@useResult
$Res call({
 AppSettings settings, Option<SettingsFailure> failure
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$SettingsReadyCopyWithImpl<$Res>
    implements $SettingsReadyCopyWith<$Res> {
  _$SettingsReadyCopyWithImpl(this._self, this._then);

  final SettingsReady _self;
  final $Res Function(SettingsReady) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? failure = null,}) {
  return _then(SettingsReady(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<SettingsFailure>,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
