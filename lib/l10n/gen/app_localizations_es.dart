// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Visado';

  @override
  String get loadingSemanticLabel => 'Cargando';

  @override
  String get retryButtonLabel => 'Reintentar';

  @override
  String get notFoundTitle => 'Página no encontrada';

  @override
  String get notFoundMessage => 'La página que buscas no existe.';

  @override
  String get goHomeButtonLabel => 'Ir al inicio';

  @override
  String get startupErrorMessage =>
      'La aplicación no pudo iniciarse. Ciérrala e inténtalo de nuevo.';

  @override
  String get errorScreenMessage =>
      'Algo salió mal en esta pantalla. Vuelve atrás e inténtalo de nuevo.';

  @override
  String get networkErrorNoConnection =>
      'Sin conexión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get networkErrorTimeout =>
      'La solicitud tardó demasiado. Inténtalo de nuevo.';

  @override
  String get networkErrorUnauthorized =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get networkErrorForbidden => 'No tienes permiso para hacer eso.';

  @override
  String get networkErrorNotFound => 'No encontramos lo que buscabas.';

  @override
  String get networkErrorRequestRejected =>
      'No se pudo completar la solicitud.';

  @override
  String get networkErrorServer =>
      'Algo salió mal en nuestro servidor. Inténtalo más tarde.';

  @override
  String get networkErrorBadResponse =>
      'Recibimos una respuesta inesperada. Inténtalo de nuevo.';

  @override
  String get networkErrorCancelled => 'La solicitud se canceló.';

  @override
  String get networkErrorBadCertificate =>
      'No se pudo establecer una conexión segura.';

  @override
  String get networkErrorUnexpected => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get languageName => 'Español';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsOpenTooltip => 'Abrir ajustes';

  @override
  String get settingsColorsSection => 'Colores del mapa';

  @override
  String get settingsColorsGreenToBlue => 'De verde a azul';

  @override
  String get settingsColorsGreenToRed => 'De verde a rojo';

  @override
  String get settingsColorsColorBlind => 'Para daltonismo';

  @override
  String get settingsColorsHint =>
      'De un visado que ya tienes a fronteras cerradas, como en el globo y las listas.';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsHapticsSection => 'Respuesta háptica';

  @override
  String get settingsHapticsOff => 'Desactivada';

  @override
  String get settingsHapticsSystem => 'Predeterminado del sistema';

  @override
  String get settingsErrorStorage =>
      'No se pudieron guardar tus ajustes. Inténtalo de nuevo.';

  @override
  String get settingsErrorCorruptedData =>
      'No se pudieron leer tus ajustes guardados; se usan los predeterminados.';

  @override
  String get placeAbkhazia => 'Abjasia';

  @override
  String get placeAkrotiriDhekelia => 'Acrotiri y Dhekelia';

  @override
  String get placeNorthernCyprus => 'Chipre del Norte';

  @override
  String get placeSomaliland => 'Somalilandia';

  @override
  String get placeSouthOssetia => 'Osetia del Sur';

  @override
  String get placeTransnistria => 'Transnistria';

  @override
  String get zoneSchengen => 'espacio Schengen';

  @override
  String get zoneEu => 'Unión Europea';

  @override
  String get zoneGcc => 'países del Golfo (CCG)';

  @override
  String get mapSemanticLabel =>
      'Mapa del mundo. La lista de países dice lo mismo con palabras.';

  @override
  String get mapZoomIn => 'Acercar';

  @override
  String get mapZoomOut => 'Alejar';

  @override
  String get mapLoadError =>
      'No se han podido leer las reglas de visado. Inténtalo de nuevo o reinstala la app si sigue pasando.';

  @override
  String get sheetHandleLabel => 'Tamaño del panel';

  @override
  String get sheetPeek => 'Pequeño';

  @override
  String get sheetHalf => 'Media pantalla';

  @override
  String get sheetFull => 'Pantalla completa';

  @override
  String get tabCountries => 'Países';

  @override
  String get tabDocuments => 'Documentos';

  @override
  String get tabTimeline => 'Cronología';

  @override
  String get timelineSubtitle => 'Lo que ha cambiado y lo que cambiará';

  @override
  String get tabMore => 'Más';

  @override
  String get backToMore => 'Volver a Más';

  @override
  String headlineReachable(int count, int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$count de $total lugares, el $shareString: sin visado, a la llegada o en línea';
  }

  @override
  String headlineFiltered(int count, int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$count de $total lugares, $shareString, están en tu filtro';
  }

  @override
  String number(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String headlineTotal(int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return 'de $total lugares ($shareString)';
  }

  @override
  String get headlineReachableCaption => 'sin visado, a la llegada o en línea';

  @override
  String get headlineFilteredCaption => 'en tu filtro';

  @override
  String get headlineWelcome => 'Descubre adónde te lleva tu pasaporte';

  @override
  String get headlineNoRules => 'Aún no hay reglas de visado para tu pasaporte';

  @override
  String get addPassportButton => 'Añade tu pasaporte';

  @override
  String get statusHome => 'Tu país';

  @override
  String get statusNoVisa => 'Sin visado';

  @override
  String get statusCovered => 'Cubierto';

  @override
  String get statusOnArrival => 'A la llegada';

  @override
  String get statusOnline => 'En línea';

  @override
  String get statusEmbassy => 'Embajada';

  @override
  String get statusRestricted => 'Restringido';

  @override
  String get statusNoData => 'Sin datos';

  @override
  String get statusNotSet => 'Añade un pasaporte para verlo';

  @override
  String get typeVisaFree => 'No necesitas visado';

  @override
  String get typeFreeMovement => 'Libre circulación';

  @override
  String get typeVisaOnArrival => 'Visado a la llegada';

  @override
  String get typePermitOnArrival => 'Permiso a la llegada';

  @override
  String get typeEVisa => 'Visado electrónico';

  @override
  String get typeEta => 'Autorización electrónica de viaje';

  @override
  String get typeEVisaOnArrival => 'Visado electrónico a la llegada';

  @override
  String get typeOnlineVisa => 'Visado con solicitud en línea';

  @override
  String get typeElectronicBorderSystem => 'Registro en línea antes de viajar';

  @override
  String get typeVisaRequired => 'Visado en una embajada';

  @override
  String get typeSpecialPermit => 'Permiso especial';

  @override
  String get typeAdmissionRestricted =>
      'La entrada se deniega en la mayoría de los casos';

  @override
  String get typeUndefined => 'Sin reglas definidas';

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String durationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String durationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String durationYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String stayUpTo(String duration) {
    return 'Hasta $duration';
  }

  @override
  String get stayUnlimited => 'Sin límite de tiempo';

  @override
  String get searchPlaces => 'Buscar países';

  @override
  String get searchClear => 'Borrar búsqueda';

  @override
  String get searchEmpty => 'Ningún país coincide. Prueba con otro nombre.';

  @override
  String filterWithCount(String status, int count) {
    return '$status, $count';
  }

  @override
  String headingWithCount(String title, int count) {
    return '$title ($count)';
  }

  @override
  String get filterLabel => 'Filtrar por cómo entras';

  @override
  String get filterClear => 'Mostrar todos los lugares';

  @override
  String get settingsErrorNoNotifications =>
      'Visado no puede enviar notificaciones. Permítelas en los ajustes de tu dispositivo.';

  @override
  String get settingsErrorRemindersNotStopped =>
      'No se pudieron desactivar los recordatorios. Inténtalo de nuevo.';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsRemindersHint =>
      'Una notificación antes de que caduque un documento y antes de que sea más difícil entrar en algún país.';

  @override
  String reminderEndsTitle(String document) {
    return 'Tu $document caduca pronto';
  }

  @override
  String reminderEndsSixMonths(String date) {
    return 'Es válido hasta el $date, dentro de seis meses. Muchos países piden que quede ese tiempo al llegar.';
  }

  @override
  String reminderEndsOneMonth(String date) {
    return 'Es válido hasta el $date, dentro de un mes. Renuévalo antes de viajar.';
  }

  @override
  String reminderEndsOneWeek(String date) {
    return 'Es válido hasta el $date, dentro de una semana.';
  }

  @override
  String reminderHarderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La semana que viene será más difícil entrar en $count lugares',
      one: 'La semana que viene será más difícil entrar en 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String reminderHarderBody(String date, String reason) {
    return 'Desde el $date: $reason';
  }

  @override
  String get scrubberLabel => 'Día en el mapa';

  @override
  String get scrubberPick => 'Elegir un día';

  @override
  String get scrubberToday => 'Volver a hoy';

  @override
  String get scrubberIsToday => 'Hoy';

  @override
  String scrubberPlaces(int count, int total) {
    return '$count de $total lugares';
  }

  @override
  String listOr(String first, String last) {
    return '$first o $last';
  }

  @override
  String withDocument(String document) {
    return 'Con tu $document';
  }

  @override
  String withTwoDocuments(String passport, String document) {
    return 'Con tu $passport y tu $document';
  }

  @override
  String documentPassport(String country) {
    return 'pasaporte de $country';
  }

  @override
  String documentVisa(String country) {
    return 'visado de $country';
  }

  @override
  String documentTransitVisa(String country) {
    return 'visado de tránsito de $country';
  }

  @override
  String documentPermit(String country) {
    return 'permiso de residencia de $country';
  }

  @override
  String get kindPassport => 'Pasaporte';

  @override
  String get kindVisa => 'Visado';

  @override
  String get kindTransitVisa => 'Visado de tránsito';

  @override
  String get kindPermit => 'Permiso de residencia';

  @override
  String get kindPermitShort => 'Permiso';

  @override
  String get entriesSingle => 'Una entrada';

  @override
  String get entriesMultiple => 'Varias entradas';

  @override
  String get visaChoiceSingle => 'Una';

  @override
  String get visaChoiceMultiple => 'Varias';

  @override
  String get visaChoiceTransit => 'Tránsito';

  @override
  String get transitVisaHint =>
      'Para hacer escala o ir de paso. No te abre ningún país en el mapa.';

  @override
  String get permitTemporary => 'Temporal';

  @override
  String get permitPermanent => 'Permanente';

  @override
  String get acceptedVisa => 'un visado';

  @override
  String get acceptedSingleVisa => 'un visado de una entrada';

  @override
  String get acceptedMultipleVisa => 'un visado de varias entradas';

  @override
  String get acceptedPermit => 'un permiso de residencia';

  @override
  String get acceptedTemporaryPermit => 'un permiso de residencia temporal';

  @override
  String get acceptedPermanentPermit => 'la residencia permanente';

  @override
  String get easierTitle => 'Qué lo haría más fácil';

  @override
  String easierItem(String documents, String issuers) {
    return 'Si tienes $documents de: $issuers';
  }

  @override
  String minValidity(String duration) {
    return 'Debe seguir siendo válido $duration después de tu llegada.';
  }

  @override
  String get tripTitle => 'Comprobar un viaje';

  @override
  String get tripSubtitle => 'Si tus documentos son suficientes';

  @override
  String get tripArrival => 'Llegada';

  @override
  String get tripDeparture => 'Salida';

  @override
  String get tripPickDate => 'Elige un día';

  @override
  String tripLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get tripEnough => 'Tus documentos son suficientes';

  @override
  String get tripEnoughOnArrival => 'Puedes ir, con un visado a la llegada';

  @override
  String get tripEnoughOnline => 'Puedes ir si antes lo solicitas en línea';

  @override
  String get tripNotEnough => 'Tus documentos no son suficientes';

  @override
  String get tripNeedsVisa => 'Primero necesitas un visado';

  @override
  String get tripClosed => 'No puedes entrar como visitante';

  @override
  String tripNoPassport(String date) {
    return 'Ningún pasaporte tuyo sirve el $date';
  }

  @override
  String get tripUnknown => 'Todavía no hay reglas para tu pasaporte';

  @override
  String tripTooLong(String date) {
    return 'Puedes quedarte hasta el $date, antes de tu salida';
  }

  @override
  String tripDocumentEnds(String document, String date) {
    return 'Tu $document caduca el $date, antes de tu salida';
  }

  @override
  String tripEndsSoon(String document, String date) {
    return 'Tu $document caduca el $date, menos de seis meses después del viaje. Muchos países piden seis meses: compruébalo antes de reservar.';
  }

  @override
  String get tripFootnote => 'No cuenta los días que ya has pasado allí.';

  @override
  String get otherWaysTitle => 'Otras formas de entrar';

  @override
  String get notesTitle => 'Notas';

  @override
  String get notesTitleEnglish => 'Notas, en inglés';

  @override
  String get changesTitle => 'Qué va a cambiar';

  @override
  String get pastTitle => 'Acceso anterior';

  @override
  String pastPeriod(String from, String until) {
    return 'Del $from al $until';
  }

  @override
  String get closeButtonLabel => 'Cerrar';

  @override
  String changeNoPassport(String date) {
    return 'Desde el $date necesitas un pasaporte nuevo';
  }

  @override
  String get unknownPlace => 'Este país no está en el mapa.';

  @override
  String get documentsEmpty =>
      'Añade tus pasaportes, visados y permisos de residencia. Se quedan en este dispositivo.';

  @override
  String get documentsValid => 'Válidos';

  @override
  String get documentsExpired => 'Caducados';

  @override
  String get addDocument => 'Añadir documento';

  @override
  String get editDocument => 'Editar documento';

  @override
  String statusWithCondition(String status) {
    return '$status, con condiciones';
  }

  @override
  String documentValidUntil(String document, String date) {
    return 'Tu $document es válido hasta el $date.';
  }

  @override
  String documentExpiredOn(String document, String date) {
    return 'Tu $document caducó el $date, pero aquí todavía sirve.';
  }

  @override
  String maxExpired(String duration) {
    return 'Puede haber caducado hace $duration como máximo.';
  }

  @override
  String easierTooShort(String document, String date) {
    return 'Tu $document termina demasiado pronto, el $date.';
  }

  @override
  String causeTooOld(String document) {
    return 'Tu $document caducó hace demasiado tiempo para servir en ningún sitio';
  }

  @override
  String validUntil(String date) {
    return 'Caduca el $date';
  }

  @override
  String get noExpiry => 'Sin fecha de caducidad';

  @override
  String get addExpiry => 'Añadir fecha de caducidad';

  @override
  String expiredOnCard(String date) {
    return 'Caducó el\n$date';
  }

  @override
  String expiredOn(String date) {
    return 'Caducó el $date';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count días',
      one: 'Queda 1 día',
      zero: 'Último día',
    );
    return '$_temp0';
  }

  @override
  String monthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count meses',
      one: 'Queda 1 mes',
    );
    return '$_temp0';
  }

  @override
  String yearsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count años',
      one: 'Queda 1 año',
    );
    return '$_temp0';
  }

  @override
  String yearsMonthsLeft(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return '$_temp0 y $_temp1';
  }

  @override
  String yearsMonthsLeftLabel(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Quedan $years años',
      one: 'Queda 1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return '$_temp0 y $_temp1';
  }

  @override
  String get passportNoData => 'Aún sin reglas de visado';

  @override
  String get fieldKind => 'Tipo de documento';

  @override
  String get fieldIssuer => 'Expedido por';

  @override
  String get fieldIssuerHint => 'Elige un país';

  @override
  String get fieldExpiry => 'Fecha de caducidad';

  @override
  String get fieldEntries => 'Entradas';

  @override
  String get fieldPermit => 'Residencia';

  @override
  String get doneButton => 'Listo';

  @override
  String get saveButton => 'Guardar';

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get deleteTitle => '¿Eliminar este documento?';

  @override
  String get deleteMessage => 'El mapa dejará de tenerlo en cuenta.';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get documentsErrorStorage =>
      'No se han podido guardar tus documentos. Inténtalo de nuevo.';

  @override
  String get documentsErrorRead =>
      'No se han podido leer tus documentos guardados. Inténtalo de nuevo.';

  @override
  String get unknownDocument => 'Este documento no está en este dispositivo.';

  @override
  String get documentsErrorCorrupted =>
      'No se han podido leer tus documentos guardados. Vuelve a añadirlos.';

  @override
  String get timelineEmpty =>
      'Nada cambia a partir de ahora. Añade un pasaporte válido para ver qué ganarás o perderás y cuándo.';

  @override
  String timelineIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'Mañana',
    );
    return '$_temp0';
  }

  @override
  String timelineInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count meses',
      one: 'En 1 mes',
    );
    return '$_temp0';
  }

  @override
  String timelineInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count años',
      one: 'En 1 año',
    );
    return '$_temp0';
  }

  @override
  String timelineInYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return 'En $_temp0 y $_temp1';
  }

  @override
  String causeExpired(String document) {
    return 'Tu $document ya no sirve';
  }

  @override
  String causeTooShortForPlace(String document) {
    return 'A tu $document le queda poco tiempo';
  }

  @override
  String causeTooShort(String document) {
    return 'A tu $document le queda poco tiempo para algunos países';
  }

  @override
  String causeRules(String document) {
    return 'Nuevas reglas para tu $document';
  }

  @override
  String timelineHarder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países se complican',
      one: '1 país se complica',
    );
    return '$_temp0';
  }

  @override
  String timelineEasier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países se facilitan',
      one: '1 país se facilita',
    );
    return '$_temp0';
  }

  @override
  String timelineShorter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países te dejan quedarte menos tiempo',
      one: '1 país te deja quedarte menos tiempo',
    );
    return '$_temp0';
  }

  @override
  String timelineSameStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países permiten otra estancia',
      one: '1 país permite otra estancia',
    );
    return '$_temp0';
  }

  @override
  String get timelineNoChangeTransit =>
      'Nada cambia: un visado de tránsito no abre ningún país.';

  @override
  String get timelineNoChange =>
      'Nada cambia: tus otros documentos lo compensan.';

  @override
  String get timelineNoPassport =>
      'Desde este día necesitas un pasaporte válido. Renuévalo antes de viajar.';

  @override
  String timelineChange(String before, String after) {
    return '$before, luego $after';
  }

  @override
  String get dayWithoutChanges => 'Este día no cambia nada.';

  @override
  String get visaWithoutChanges => 'Este visado no te abre nada nuevo.';

  @override
  String get permitWithoutChanges =>
      'Este permiso de residencia no te abre nada nuevo.';

  @override
  String mapWithPermitCountry(String country) {
    return 'Con permiso de $country';
  }

  @override
  String mapWithPermitZone(String zone) {
    return 'Con permiso del $zone';
  }

  @override
  String mapWithVisaCountry(String country) {
    return 'Con visado de $country';
  }

  @override
  String mapWithVisaZone(String zone) {
    return 'Con visado del $zone';
  }

  @override
  String previewBanner(String date) {
    return 'Mapa del $date';
  }

  @override
  String get aboutSection => 'Sobre los datos';

  @override
  String get aboutDisclaimer =>
      'Solo a título informativo. Las reglas cambian: consulta con la embajada antes de viajar.';

  @override
  String get aboutRulesSection => 'Reglas de visado';

  @override
  String get aboutRulesLicense =>
      'Cualquiera puede compartir y adaptar las reglas con la misma licencia: creativecommons.org/licenses/by-sa/4.0';

  @override
  String aboutRules(String country) {
    return 'Pasaporte de $country';
  }

  @override
  String aboutRulesSource(String date) {
    return 'Wikipedia, $date. Licencia: CC BY-SA 4.0. Resumido y adaptado para esta app.';
  }

  @override
  String get aboutMap => 'Mapa';

  @override
  String get aboutShapes => 'Formas de los países';

  @override
  String get aboutShapesSource => 'Natural Earth, dominio público.';

  @override
  String get aboutGlobe => 'Globo';

  @override
  String get aboutGlobeSource =>
      'Mapas de Apple en dispositivos Apple; en los demás, MapLibre con imágenes nocturnas de la NASA.';

  @override
  String get aboutBorders =>
      'Las fronteras están simplificadas y no toman posición en disputas.';

  @override
  String get aboutReadingSection => 'Para saber más';

  @override
  String get aboutCitizenship => 'Ciudadanía múltiple';

  @override
  String get aboutCitizenshipSource =>
      'Wikipedia: qué países permiten tener más de una ciudadanía.';

  @override
  String get linkError => 'No se ha podido abrir el enlace.';

  @override
  String get globeUnavailable =>
      'Este dispositivo no puede mostrar el globo. La lista dice lo mismo con palabras.';

  @override
  String get planTitle => 'Plan';

  @override
  String get planSubtitle => 'Tu próximo pasaporte, visado o permiso';

  @override
  String get planNoPassport =>
      'Añade tu pasaporte para ver qué visado o permiso de residencia te abriría más lugares.';

  @override
  String get planEmpty =>
      'Ningún otro visado ni permiso de residencia abre más que el país que lo emite.';

  @override
  String get planAssumption =>
      'Se cuentan visados de varias entradas y permisos de residencia temporales con validez suficiente. No se tiene en cuenta cuánto cuestan ni si te los darían.';

  @override
  String planPermitCountry(String country) {
    return 'Permiso de $country';
  }

  @override
  String planPermitZone(String zone) {
    return 'Permiso del $zone';
  }

  @override
  String planPermanent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares nuevos con residencia permanente',
      one: '1 lugar nuevo con residencia permanente',
    );
    return '$_temp0';
  }

  @override
  String planVisaCountry(String country) {
    return 'Visado de $country';
  }

  @override
  String planVisaZone(String zone) {
    return 'Visado del $zone';
  }

  @override
  String planNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares nuevos',
      one: '1 lugar nuevo',
    );
    return '$_temp0';
  }

  @override
  String planNewCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nuevos',
      one: 'nuevo',
    );
    return '$_temp0';
  }

  @override
  String planEasier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares más se facilitan',
      one: '1 lugar más se facilita',
    );
    return '$_temp0';
  }

  @override
  String planConditions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de los lugares nuevos tienen condiciones',
      one: '1 de los lugares nuevos tiene condiciones',
    );
    return '$_temp0';
  }

  @override
  String planSingleEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count lugares nuevos con un visado de una entrada',
      one: 'Solo 1 lugar nuevo con un visado de una entrada',
      zero: 'Nada nuevo con un visado de una entrada',
    );
    return '$_temp0';
  }

  @override
  String planLessFrom(String countries) {
    return 'Menos si lo emite $countries';
  }

  @override
  String get applyOnline => 'Se solicita en línea';

  @override
  String get applyEmbassy => 'Se solicita en una embajada o un consulado';

  @override
  String get compareTitle => 'Qué visado pedir';

  @override
  String compareOwnOnly(String country, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'El visado de $country también abre $count lugares más',
      one: 'El visado de $country también abre 1 lugar más',
    );
    return '$_temp0';
  }

  @override
  String get compareEasiest => 'El más fácil';

  @override
  String get compareOpensMost => 'El que más abre';

  @override
  String compareEntry(String entry) {
    return 'Con él: $entry';
  }

  @override
  String compareBesides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'También abre $count lugares más',
      one: 'También abre 1 lugar más',
    );
    return '$_temp0';
  }

  @override
  String issuedOn(String date) {
    return 'Expedido el $date';
  }

  @override
  String get fieldIssued => 'Fecha de emisión';

  @override
  String get addIssued => 'Añadir fecha de expedición';

  @override
  String get impactEverything =>
      'Es tu único pasaporte válido, así que todo depende de él. Sin él no cuenta ningún visado ni permiso.';

  @override
  String get impactNone => 'Ahora mismo no cambia adónde puedes ir.';

  @override
  String impactOpens(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te abre $count lugares',
      one: 'Te abre 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactEases(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te facilita $count lugares',
      one: 'Te facilita 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cambia cuánto puedes quedarte en $count lugares',
      one: 'Cambia cuánto puedes quedarte en 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactBanner(String document) {
    return 'Donde te ayuda tu $document';
  }

  @override
  String impactPast(String date) {
    return 'El $date, su último día, esto es lo que hizo por ti.';
  }

  @override
  String get impactPastNone =>
      'Ni siquiera en su último día cambió adónde podías ir.';

  @override
  String impactOpened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abrió $count lugares',
      one: 'Abrió 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactEased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Facilitó $count lugares',
      one: 'Facilitó 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactStayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cambió cuánto podías quedarte en $count lugares',
      one: 'Cambió cuánto podías quedarte en 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String impactBannerPast(String document) {
    return 'Donde te ayudó tu $document';
  }

  @override
  String causeIssued(String document) {
    return 'Se expidió tu $document';
  }

  @override
  String causeExpiredPast(String document) {
    return 'Tu $document ya no servía';
  }

  @override
  String causeTooShortPast(String document) {
    return 'A tu $document le quedaba poco tiempo para algunos países';
  }

  @override
  String causeTooShortForPlacePast(String document) {
    return 'A tu $document le quedaba poco tiempo';
  }

  @override
  String causeTooOldPast(String document) {
    return 'Tu $document había caducado hacía demasiado tiempo para servir en ningún sitio';
  }

  @override
  String timelineHarderPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países se complicaron',
      one: '1 país se complicó',
    );
    return '$_temp0';
  }

  @override
  String timelineEasierPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países se facilitaron',
      one: '1 país se facilitó',
    );
    return '$_temp0';
  }

  @override
  String timelineShorterPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países acortaron tu estancia',
      one: '1 país acortó tu estancia',
    );
    return '$_temp0';
  }

  @override
  String timelineSameStatusPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países cambiaron cuánto puedes quedarte',
      one: '1 país cambió cuánto puedes quedarte',
    );
    return '$_temp0';
  }

  @override
  String get timelineNoChangePast => 'No cambió adónde podías ir.';

  @override
  String get timelineNoPassportPast =>
      'Desde este día no tenías un pasaporte válido.';

  @override
  String timelineAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count días',
      one: 'Ayer',
      zero: 'Hoy',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count meses',
      one: 'Hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count años',
      one: 'Hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return 'Hace $_temp0 y $_temp1';
  }

  @override
  String timelineToday(String date) {
    return 'Hoy, $date';
  }

  @override
  String timelineEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos anteriores',
      one: '1 evento anterior',
    );
    return '$_temp0';
  }

  @override
  String planAlsoOpens(String places) {
    return 'También te abre: $places';
  }

  @override
  String get wayHome => 'Titular de pasaporte';

  @override
  String timelineOpened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puedes ir a $count lugares sin pasar por una embajada',
      one: 'Puedes ir a 1 lugar sin pasar por una embajada',
    );
    return '$_temp0';
  }

  @override
  String timelineOpenedPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Podías ir a $count lugares sin pasar por una embajada',
      one: 'Podías ir a 1 lugar sin pasar por una embajada',
    );
    return '$_temp0';
  }

  @override
  String timelinePeak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mayor acceso: $count lugares',
      one: 'Mayor acceso: 1 lugar',
    );
    return '$_temp0';
  }

  @override
  String causeExpires(String document) {
    return 'Tu $document caduca';
  }

  @override
  String changeEffect(String date, String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'home': 'tienes pasaporte de este país',
      'noVisa': 'no necesitas visado',
      'covered': 'entras con tu visado o permiso',
      'onArrival': 'recibes el visado al llegar',
      'online': 'tienes que solicitarlo en línea',
      'embassy': 'necesitas un visado de una embajada',
      'restricted': 'la entrada está restringida',
      'other': 'no hay datos',
    });
    return 'Desde el $date $_temp0';
  }

  @override
  String changeStay(String date, String stay) {
    return 'Desde el $date: $stay';
  }

  @override
  String get stayUnknown => 'Duración de la estancia desconocida';

  @override
  String get fieldRequired => 'Este campo es obligatorio';

  @override
  String get addFavorite => 'Añadir a favoritos';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get allCountriesTitle => 'Todos los países';

  @override
  String get favoritesErrorStorage =>
      'No se pudieron guardar tus favoritos. Inténtalo de nuevo.';

  @override
  String get favoritesErrorCorruptedData =>
      'No se pudieron leer tus favoritos guardados.';

  @override
  String get demoMode => 'Modo de demostración';

  @override
  String get demoModeSubtitle =>
      'Prueba otros documentos. Los tuyos no cambian.';

  @override
  String get demoCopyDocuments => 'Copiar mis documentos';

  @override
  String get demoLabel => 'Demostración';

  @override
  String get demoEnd => 'Terminar demostración';

  @override
  String get friendsTitle => 'Comparar con amigos';

  @override
  String get friendsSubtitle => 'Adónde pueden ir todos';

  @override
  String get friendsEmpty => 'Aún no hay amigos con quienes comparar.';

  @override
  String get friendsAdd => 'Añadir un amigo';

  @override
  String get friendsShare => 'Compartir mis documentos';

  @override
  String get friendsShareNote =>
      'El código contiene países, tipos y fechas. Ni números ni nombre.';

  @override
  String get friendsShareMessage =>
      'Compara tus documentos de viaje con los míos en Visado: copia este mensaje y pégalo en Comparar con amigos.';

  @override
  String get friendsName => 'Nombre';

  @override
  String friendsNameTooLong(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Usa como máximo $maxString caracteres.';
  }

  @override
  String get friendsCode => 'Su código';

  @override
  String get friendsPaste => 'Pegar';

  @override
  String get friendsCodeMissing => 'No hay ningún código en este texto.';

  @override
  String get friendsCodeDamaged =>
      'El código está incompleto o dañado. Pídelo otra vez.';

  @override
  String get friendsCodeNewer =>
      'Este código es de una versión más nueva. Actualiza la app para leerlo.';

  @override
  String get friendsCodeEmpty => 'Este código no contiene documentos.';

  @override
  String get friendsClipboardEmpty => 'No hay nada que pegar.';

  @override
  String get friendsErrorStorage =>
      'No se han podido leer o guardar tus amigos. Inténtalo de nuevo.';

  @override
  String get friendsErrorCorruptedData =>
      'No se han podido leer tus amigos guardados. Si añades uno, se sustituirán.';

  @override
  String get friendsErrorSharing =>
      'No se han podido compartir tus documentos.';

  @override
  String get friendsErrorClipboard => 'No se ha podido leer el portapapeles.';

  @override
  String get friendsUnknown => 'Este amigo ya no está guardado.';

  @override
  String get friendsDelete => 'Eliminar amigo';

  @override
  String friendsDeleteTitle(String name) {
    return '¿Eliminar a $name?';
  }

  @override
  String get friendsDeleteMessage =>
      'Sus documentos se borrarán de este dispositivo.';

  @override
  String get friendsYouNoPassport => 'Añade tu pasaporte para comparar.';

  @override
  String get friendsYouPassportNotValid =>
      'No tienes ningún pasaporte válido hoy.';

  @override
  String get friendsYouNoRules =>
      'La app aún no tiene las normas de tu pasaporte, así que no puede comparar.';

  @override
  String friendsTheyNoPassport(String name) {
    return '$name no ha compartido ningún pasaporte.';
  }

  @override
  String friendsTheyPassportNotValid(String name) {
    return '$name no tiene ningún pasaporte válido hoy.';
  }

  @override
  String friendsTheyNoRules(String name) {
    return 'La app aún no tiene las normas del pasaporte de $name, así que no puede comparar.';
  }

  @override
  String listAnd(String first, String last) {
    return '$first y $last';
  }

  @override
  String listAndMany(String first, String last) {
    return '$first y $last';
  }

  @override
  String get friendsChoose =>
      'Toca a un amigo para quitarlo o volver a incluirlo.';

  @override
  String friendsAbout(String name) {
    return 'Ver solo a $name';
  }

  @override
  String friendsCompare(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comparar con $countString amigos',
      one: 'Comparar con 1 amigo',
      zero: 'Comparar',
    );
    return '$_temp0';
  }

  @override
  String get friendsGroupTitle => 'Adónde podemos ir todos';

  @override
  String get friendsYouName => 'Tú';

  @override
  String get friendsYouInList => 'tú';

  @override
  String friendsOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$name y $countString más';
  }

  @override
  String friendsNamesAndOthers(String names, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$names y $countString más';
  }

  @override
  String friendsSameForAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos',
      two: 'ambos',
    );
    return '$_temp0';
  }

  @override
  String friendsHarderFor(String way, String who) {
    return '$way: $who';
  }

  @override
  String get friendsNoVisaForAnyone => 'Nadie tiene que sacar visado';

  @override
  String get friendsOnArrivalAtMost => 'Como mucho, visado a la llegada';

  @override
  String get friendsOnlineAtMost => 'Como mucho, una solicitud en línea';

  @override
  String get friendsEmbassyForSomeone => 'Alguien tiene que ir a una embajada';

  @override
  String get friendsClosedForSomeone => 'Restringido para alguien';

  @override
  String get friendsNoDataFor => 'Sin datos';

  @override
  String friendsLeaveOut(String name) {
    return 'Comparar sin $name';
  }
}
