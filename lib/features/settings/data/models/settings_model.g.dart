// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettingsModel _$SettingsModelFromJson(Map<String, dynamic> json) =>
    _SettingsModel(
      languageCode: json['languageCode'] as String?,
      palette: json['palette'] as String?,
      haptics: json['haptics'] as String?,
      reminders: json['reminders'] as String?,
    );

Map<String, dynamic> _$SettingsModelToJson(_SettingsModel instance) =>
    <String, dynamic>{
      'languageCode': instance.languageCode,
      'palette': instance.palette,
      'haptics': instance.haptics,
      'reminders': instance.reminders,
    };
