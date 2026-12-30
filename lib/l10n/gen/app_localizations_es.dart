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
  String get counterAppBarTitle => 'Contador';

  @override
  String get counterValueLabel => 'Valor actual';

  @override
  String counterValue(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String counterValueSemanticLabel(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Valor actual: $valueString';
  }

  @override
  String get counterIncrementTooltip => 'Aumentar contador';

  @override
  String get counterDecrementTooltip => 'Disminuir contador';

  @override
  String get counterKeyboardHint =>
      'Usa las flechas o + y − para cambiar el valor';

  @override
  String get counterErrorStorage =>
      'No se pudo acceder a los datos guardados. Inténtalo de nuevo.';

  @override
  String get counterErrorCorruptedData =>
      'No se pudieron leer los datos guardados del contador.';

  @override
  String counterErrorBelowMinimum(int min) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String minString = minNumberFormat.format(min);

    return 'El contador no puede bajar de $minString.';
  }

  @override
  String counterErrorAboveMaximum(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'El contador no puede superar $maxString.';
  }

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
  String get postsTitle => 'Publicaciones';

  @override
  String get postsEmpty => 'Aún no hay publicaciones.';

  @override
  String get postsOpenTooltip => 'Abrir publicaciones';

  @override
  String postsOfflineNotice(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Sin conexión. Se muestran las publicaciones guardadas el $dateString.';
  }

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
}
