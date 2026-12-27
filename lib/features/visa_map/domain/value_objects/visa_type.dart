import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

/// Exactly what a country asks for.
enum VisaType {
  /// No visa for a limited stay.
  visaFree,

  /// Living and working there is allowed too.
  freeMovement,

  /// A visa issued at the border.
  visaOnArrival,

  /// An entry permit issued at the border.
  permitOnArrival,

  /// An electronic visa.
  eVisa,

  /// An electronic travel authorisation.
  eta,

  /// A visa on arrival that is requested online first.
  eVisaOnArrival,

  /// An ordinary visa that is applied for online.
  onlineVisa,

  /// An online registration before you travel.
  electronicBorderSystem,

  /// A visa from an embassy or consulate.
  visaRequired,

  /// A special permit, such as for a nature reserve.
  specialPermit,

  /// Entry is generally refused.
  admissionRestricted,

  /// Nobody has defined the rules.
  undefined;

  /// The group it belongs to.
  AccessStatus get status => switch (this) {
    visaFree || freeMovement => AccessStatus.noVisa,
    visaOnArrival || permitOnArrival => AccessStatus.onArrival,
    eVisa ||
    eta ||
    eVisaOnArrival ||
    onlineVisa ||
    electronicBorderSystem => AccessStatus.online,
    visaRequired => AccessStatus.embassy,
    specialPermit ||
    admissionRestricted ||
    undefined => AccessStatus.restricted,
  };
}
