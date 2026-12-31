// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Wherelog';

  @override
  String get loadingSemanticLabel => 'Cargando';

  @override
  String get retryButtonLabel => 'Reintentar';

  @override
  String get doneButtonLabel => 'Listo';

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
  String get settingsThemeSection => 'Tema';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsErrorStorage =>
      'No se pudieron guardar tus ajustes. Inténtalo de nuevo.';

  @override
  String get settingsErrorCorruptedData =>
      'No se pudieron leer tus ajustes guardados; se usan los predeterminados.';

  @override
  String get offlineDataSection => 'Datos sin conexión';

  @override
  String get offlineDataDescription =>
      'Las copias guardadas permiten mostrar tus últimos datos cuando no tienes conexión. Borrarlas libera espacio; la próxima vez que estés sin conexión esos datos no estarán disponibles.';

  @override
  String get offlineDataClearButton => 'Borrar datos sin conexión';

  @override
  String get offlineDataCleared => 'Datos sin conexión borrados.';

  @override
  String get offlineDataClearFailed =>
      'No se pudieron borrar todos los datos sin conexión. Inténtalo de nuevo.';

  @override
  String get mapViewWorld => 'Mundo';

  @override
  String get mapViewUsStates => 'Estados de EE. UU.';

  @override
  String get mapViewUsCounties => 'Condados de EE. UU.';

  @override
  String get mapViewSemanticLabel => 'Mapa que se muestra';

  @override
  String get visitLevelLived => 'Viví allí';

  @override
  String get visitLevelStayedOvernight => 'Pasé la noche';

  @override
  String get visitLevelVisited => 'Visité';

  @override
  String get visitLevelPassedThrough => 'Pasé por allí';

  @override
  String get visitLevelAirportOnly => 'Solo el aeropuerto';

  @override
  String get visitLevelCounts => 'Cuenta como visitado';

  @override
  String get visitLevelDoesNotCount => 'Se guarda, pero no cuenta';

  @override
  String get placeNotMarked => 'Sin marcar';

  @override
  String placeLevelFromInside(String level) {
    return '$level, por lugares dentro de él';
  }

  @override
  String get placeSheetHeader => '¿Cuánto lo conoces?';

  @override
  String get placeClearMark => 'Quitar marca';

  @override
  String get placesShowList => 'Ver lista';

  @override
  String get placesShowMap => 'Ver mapa';

  @override
  String get placesSearchLabel => 'Buscar lugares';

  @override
  String get placesNoMatches => 'Ningún lugar coincide';

  @override
  String placesVisitedSummary(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString de $totalString visitados';
  }

  @override
  String placesMapSemanticLabel(String map) {
    return 'Mapa: $map. Para marcar lugares con un lector de pantalla, muestra la lista.';
  }

  @override
  String get placesLoadError => 'No se pudieron cargar tus lugares.';

  @override
  String get placesRetry => 'Reintentar';

  @override
  String get placesSaveError => 'No se pudo guardar el cambio.';

  @override
  String get statsTitle => 'Estadísticas';

  @override
  String get statsOpenTooltip => 'Abrir estadísticas';

  @override
  String get placeKindCountries => 'Países';

  @override
  String get placeKindUsStates => 'Estados de EE. UU.';

  @override
  String get placeKindUsCounties => 'Condados de EE. UU.';

  @override
  String get placeKindRegions => 'Regiones';

  @override
  String get placeKindCities => 'Ciudades';

  @override
  String statsOfTotal(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'de $totalString';
  }

  @override
  String get statsMarked => 'marcados';

  @override
  String statsShare(double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$shareString';
  }

  @override
  String statsNotCounted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString más de paso o solo en el aeropuerto',
      one: '1 más de paso o solo en el aeropuerto',
    );
    return '$_temp0';
  }

  @override
  String statsRowSemanticLabel(String kind, int count, String total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$kind: $countString visitados $total';
  }

  @override
  String get statsFootnote =>
      'Cuentan Viví allí, Pasé la noche y Visité. Los territorios como Groenlandia y Washington D. C. se quedan en el mapa, pero no cuentan.';

  @override
  String statsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String mapViewRegionsOf(String country) {
    return 'Regiones de $country';
  }

  @override
  String get mapViewBackToWorld => 'Mundo';

  @override
  String get placeShowRegions => 'Ver regiones';

  @override
  String get mapViewCities => 'Ciudades';

  @override
  String placesCitiesVisitedSummary(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ciudades visitadas',
      one: '1 ciudad visitada',
    );
    return '$_temp0';
  }

  @override
  String get milestonesTitle => 'Logros';

  @override
  String get milestonesOpenTooltip => 'Abrir logros';

  @override
  String milestonesEarnedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString conseguidos';
  }

  @override
  String milestonesNextUp(String milestone, int have, int need) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat needNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String needString = needNumberFormat.format(need);

    return 'Siguiente: $milestone, $haveString de $needString';
  }

  @override
  String get milestonesAllEarned => 'Tienes todos los logros.';

  @override
  String milestoneProgress(int have, int need) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat needNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String needString = needNumberFormat.format(need);

    return '$haveString de $needString';
  }

  @override
  String get milestoneEarned => 'Conseguido';

  @override
  String milestoneSemanticLabel(String milestone, String status) {
    return '$milestone: $status';
  }

  @override
  String milestoneCountries(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString países';
  }

  @override
  String milestoneContinents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString continentes';
  }

  @override
  String get milestoneEveryContinent => 'Todos los continentes';

  @override
  String milestoneUsStates(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString estados';
  }

  @override
  String get milestoneHalfTheStates => 'La mitad de los estados';

  @override
  String get milestoneAllStates => 'Los 50 estados';

  @override
  String get milestoneGreatLakes => 'Estados de los Grandes Lagos';

  @override
  String get milestoneWestCoast => 'Costa oeste';

  @override
  String get milestoneFourCorners => 'Four Corners';

  @override
  String milestoneUsCounties(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString condados';
  }

  @override
  String get milestoneEveryCountyOfAState => 'Todos los condados de un estado';

  @override
  String get printTitle => 'Compartir una lámina';

  @override
  String get printOpenTooltip => 'Compartir una lámina';

  @override
  String get printHeadline => 'Donde he estado';

  @override
  String get printShare => 'Compartir';

  @override
  String get printShareText => 'Donde he estado, marcado en Wherelog';

  @override
  String get printShareError =>
      'No se pudo abrir el menú para compartir. Inténtalo de nuevo.';

  @override
  String printSemanticLabel(String map) {
    return 'Lámina del mapa $map';
  }

  @override
  String get reviewOpenTooltip => 'Lugares según tu ubicación';

  @override
  String get reviewTitle => 'Lugares según tu ubicación';

  @override
  String get reviewSwitch => 'Encontrar lugares mientras viajo';

  @override
  String get reviewSwitchHint =>
      'Revisa más o menos dónde estás cuando te mueves unos kilómetros. No se marca nada hasta que lo confirmes aquí.';

  @override
  String get reviewAccessWhileOpen =>
      'Solo se encuentran lugares con Wherelog abierto. Para encontrarlos en segundo plano, permite la ubicación siempre en los ajustes del teléfono.';

  @override
  String get reviewAccessDenied =>
      'El acceso a la ubicación está desactivado. Puedes permitirlo en los ajustes del teléfono.';

  @override
  String get reviewAccessUnavailable =>
      'La ubicación no está disponible en este dispositivo ahora.';

  @override
  String get reviewWaiting => 'Por revisar';

  @override
  String get reviewNothing => 'Nada por revisar.';

  @override
  String reviewSeenOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Visto el $dateString';
  }

  @override
  String reviewWhereSeen(String where, String seen) {
    return '$where · $seen';
  }

  @override
  String reviewDismiss(String place) {
    return 'Descartar $place';
  }

  @override
  String reviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares por revisar',
      one: '1 lugar por revisar',
    );
    return '$_temp0';
  }

  @override
  String get reviewBannerAction => 'Revisar';

  @override
  String get reviewNoticeTitle => 'Wherelog está buscando lugares';

  @override
  String get reviewNoticeText => 'Desactívalo en Lugares según tu ubicación.';

  @override
  String get accountSection => 'Sincronización';

  @override
  String get accountOpen => 'Sincronizar entre dispositivos';

  @override
  String get accountOpenHint =>
      'Inicia sesión para tener tus lugares en todos tus dispositivos.';

  @override
  String get accountTitle => 'Sincronización';

  @override
  String get accountUnavailable =>
      'La sincronización no está configurada en esta versión de Wherelog, así que tus lugares se quedan en este dispositivo.';

  @override
  String get accountIntro =>
      'Inicia sesión para tener tus lugares en todos tus dispositivos. Todo funciona también sin cuenta.';

  @override
  String get accountEmail => 'Correo electrónico';

  @override
  String get accountPassword => 'Contraseña';

  @override
  String get accountPasswordHint => 'Al menos 8 caracteres';

  @override
  String get accountSignIn => 'Iniciar sesión';

  @override
  String get accountSignUp => 'Crear cuenta';

  @override
  String get accountForgot => 'Olvidé la contraseña';

  @override
  String accountSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get accountSignedInNoEmail => 'Sesión iniciada';

  @override
  String get accountSyncing =>
      'Tus lugares se sincronizan cada vez que cambian.';

  @override
  String get accountSignOut => 'Cerrar sesión';

  @override
  String accountConfirmSent(String email) {
    return 'Revisa $email: te enviamos un enlace para confirmar tu cuenta. Después inicia sesión.';
  }

  @override
  String accountResetSent(String email) {
    return 'Si $email tiene una cuenta, te enviamos un enlace para elegir una contraseña nueva.';
  }

  @override
  String get accountErrorCredentials =>
      'Ese correo y esa contraseña no coinciden con ninguna cuenta.';

  @override
  String get accountErrorNotConfirmed =>
      'Confirma primero tu correo con el enlace que te enviamos.';

  @override
  String get accountErrorTaken =>
      'Ese correo ya tiene una cuenta. Prueba a iniciar sesión.';

  @override
  String get accountErrorWeakPassword => 'Elige una contraseña más larga.';

  @override
  String get accountErrorRateLimited =>
      'Demasiados intentos. Espera un minuto y vuelve a intentarlo.';

  @override
  String get accountErrorUnavailable =>
      'No se puede conectar con el servidor ahora. Inténtalo más tarde.';

  @override
  String get accountErrorFailed => 'No funcionó. Inténtalo de nuevo.';
}
