// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Dottoday';

  @override
  String get navShowSidebar => 'Mostrar barra lateral';

  @override
  String get navHideSidebar => 'Ocultar barra lateral';

  @override
  String get navMenu => 'Menú';

  @override
  String get failureStorage =>
      'No se pudo guardar en este dispositivo. Inténtalo de nuevo.';

  @override
  String get failureNetworkOffline =>
      'Estás sin conexión. Los cambios se guardan en este dispositivo y se sincronizarán más tarde.';

  @override
  String get failureNetworkTimeout =>
      'El servidor tardó demasiado en responder. Inténtalo de nuevo.';

  @override
  String get failureNetworkServer =>
      'El servidor tuvo un problema. Tus datos están a salvo en este dispositivo.';

  @override
  String get failureAuth =>
      'Tu sesión ha terminado. Vuelve a iniciar sesión para seguir sincronizando.';

  @override
  String get failureValidationRequired => 'Este campo no puede estar vacío.';

  @override
  String get failureValidationTooLong =>
      'Es demasiado largo. Prueba con algo más corto.';

  @override
  String get failureValidationOutOfRange =>
      'Ese valor está fuera del rango permitido.';

  @override
  String get failureValidationInvalidFormat =>
      'Eso no parece correcto. Revisa el formato.';

  @override
  String get failureValidationTooLarge => 'Ese archivo es demasiado grande.';

  @override
  String get failureNotFound => 'Este elemento ya no existe.';

  @override
  String get failureConflict =>
      'Este elemento cambió en otro dispositivo. Elige qué versión conservar.';

  @override
  String get failurePermissionNotifications =>
      'Las notificaciones de Dottoday están desactivadas. Puedes activarlas en los ajustes del sistema.';

  @override
  String get failurePermissionCalendar =>
      'Dottoday no puede ver tus calendarios. Puedes permitir el acceso en los ajustes del sistema.';

  @override
  String get failureUndoExpired =>
      'Ya no se puede deshacer. Las tareas eliminadas permanecen en la papelera 30 días.';

  @override
  String get failureUnexpected => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get navToday => 'Hoy';

  @override
  String get navNow => 'Ahora';

  @override
  String nowSummary(String now, String windDown) {
    return 'Ahora $now · Cierre del día a las $windDown';
  }

  @override
  String get nowAlsoNow => 'También ahora';

  @override
  String get nowNext => 'Después';

  @override
  String get nowOrbCaption => 'min restantes';

  @override
  String get nowOrbHoursCaption => 'restantes';

  @override
  String get nowOrbFree => 'libres';

  @override
  String get nowHours => 'h';

  @override
  String get nowOpenDay => 'Un día libre';

  @override
  String nowFreeUntil(String time) {
    return 'Libre hasta el cierre del día a las $time.';
  }

  @override
  String get nowAddToDay => 'Añadir al día';

  @override
  String get nowOneThing => 'Con una cosa basta. O pega una lista.';

  @override
  String get nowFocusHint => 'Abre el enfoque';

  @override
  String horizonLabel(String wake, String windDown, String now) {
    return 'Horizonte del día, de $wake a $windDown, ahora $now';
  }

  @override
  String get horizonOpensToday => 'Abre Hoy';

  @override
  String nowAt(String time) {
    return 'Ahora · $time';
  }

  @override
  String nowDateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String nowWindDown(String time) {
    return 'Desconexión a las $time';
  }

  @override
  String nowMore(String count) {
    return '· $count más';
  }

  @override
  String get nowAddField => 'Añadir una tarea · pega varias líneas para varias';

  @override
  String get addMinimalTitle => 'Nueva tarea';

  @override
  String get addMinimalTitleAndroid => 'Añadir una tarea';

  @override
  String get addWhatAndWhen => 'Qué y cuándo';

  @override
  String get addClear => 'Borrar';

  @override
  String addWhenDay(String day, String time) {
    return '$day $time';
  }

  @override
  String addLandsAt(String range) {
    return 'Queda a las $range';
  }

  @override
  String get addFreeNoOverlap => 'libre, sin solapamiento';

  @override
  String get addSeveralLines =>
      '¿Varias líneas? Verás primero un plan. No se añade nada hasta que aceptes.';

  @override
  String get addSeveralLinesShort => 'Varias líneas abren primero un plan';

  @override
  String get taskMStarts => 'Empieza';

  @override
  String get taskMCaption => 'Tarea';

  @override
  String get taskMMoreHint =>
      'Editor completo · avisos, repetir, pasos, notas, color e icono';

  @override
  String get taskMShorter => '15 min menos';

  @override
  String get taskMLonger => '15 min más';

  @override
  String get dayColumnHide => 'Ocultar la columna Día';

  @override
  String get dayColumnShow => 'Mostrar la columna Día';

  @override
  String get dayColumnHint =>
      'Haz clic en una tarea y se abre en esta columna. Ciérrala y vuelve el día.';

  @override
  String get nowDotOpen => 'Abrir';

  @override
  String get nowDotMarkDone => 'Marcar como hecha';

  @override
  String get nowDotMoveTo => 'Mover a…';

  @override
  String get navInbox => 'Bandeja de entrada';

  @override
  String get navInboxTab => 'Bandeja de entrada';

  @override
  String get navWeek => 'Semana';

  @override
  String get navSearch => 'Buscar';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get quickAddTooltip => 'Añadir una tarea';

  @override
  String get sheetClose => 'Cerrar';

  @override
  String get timeInputLabel => 'Hora';

  @override
  String get timeInputHint => 'p. ej., 9:30 o 14:00';

  @override
  String get timeInputInvalid => 'Escribe una hora como 9:30 o 14:00';

  @override
  String get timeInputPick => 'Elegir una hora';

  @override
  String get timeInputDone => 'Hecho';

  @override
  String get durationLabel => 'Duración';

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get durationCustom => 'Personalizada';

  @override
  String get durationCustomHint => 'p. ej., 40 min o 1h30';

  @override
  String get durationCustomInvalid => 'Usa de 5 min a 24 h, como 40 min o 1h30';

  @override
  String get colorCoral => 'Coral';

  @override
  String get colorAmber => 'Ámbar';

  @override
  String get colorMint => 'Verde';

  @override
  String get colorTeal => 'Verde azulado';

  @override
  String get colorSky => 'Cielo';

  @override
  String get colorIndigo => 'Índigo';

  @override
  String get colorViolet => 'Violeta';

  @override
  String get colorRose => 'Rosa';

  @override
  String get colorSlate => 'Pizarra';

  @override
  String get colorBrown => 'Marrón';

  @override
  String get colorPlum => 'Ciruela';

  @override
  String get colorOlive => 'Oliva';

  @override
  String get colorCustom => 'Color personalizado';

  @override
  String get undoAction => 'Deshacer';

  @override
  String get syncLocalOnly => 'En este dispositivo';

  @override
  String get syncSynced => 'Sincronizado';

  @override
  String get syncSyncing => 'Sincronizando';

  @override
  String get syncOffline => 'Sin conexión';

  @override
  String get syncError => 'Problema de sincronización';

  @override
  String timelineNow(String time) {
    return 'Ahora, $time';
  }

  @override
  String timelineBeforeHours(String time) {
    return 'Antes de las $time';
  }

  @override
  String timelineAfterHours(String time) {
    return 'Después de las $time';
  }

  @override
  String timelineMoreBlocks(int count) {
    return '+$count';
  }

  @override
  String timelineMoreBlocksLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloques más',
      one: '1 bloque más',
    );
    return '$_temp0';
  }

  @override
  String get timelineAllDay => 'Todo el día';

  @override
  String blockTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String blockSemantics(String title, String start, String end) {
    return '$title, de $start a $end';
  }

  @override
  String get timelineMenu => 'Más opciones';

  @override
  String get debugLoadDemoDay => 'Cargar día de demostración (debug)';

  @override
  String get debugDemoDayLoaded => 'Día de demostración cargado';

  @override
  String get semanticsSeparator => ', ';

  @override
  String get blockDone => 'hecha';

  @override
  String get blockNotDoneYet => 'aún sin hacer';

  @override
  String blockSubtasks(int done, int total) {
    return '$done de $total subtareas hechas';
  }

  @override
  String blockSubtasksShort(int done, int total) {
    return '$done/$total';
  }

  @override
  String get blockRecurring => 'periódica';

  @override
  String get blockPinned => 'fijada';

  @override
  String get blockFromCalendar => 'de tu calendario';

  @override
  String blockAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avisos',
      one: '1 aviso',
    );
    return '$_temp0';
  }

  @override
  String get blockStartsBefore => 'continúa del día anterior';

  @override
  String get blockEndsAfter => 'continúa al día siguiente';

  @override
  String blockMarkDone(String title) {
    return 'Marcar $title como hecha';
  }

  @override
  String blockMarkNotDone(String title) {
    return 'Marcar $title como sin hacer';
  }

  @override
  String get undoMarkedDone => 'Marcada como hecha';

  @override
  String get undoMarkedNotDone => 'Marcada como sin hacer';

  @override
  String dotUpcoming(String title) {
    return '$title, próxima';
  }

  @override
  String dotLive(String title) {
    return '$title, en curso';
  }

  @override
  String dotLiveLeft(String title, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'quedan $minutes minutos',
      one: 'queda 1 minuto',
    );
    return '$title, en curso, $_temp0';
  }

  @override
  String dotDone(String title) {
    return '$title, hecha';
  }

  @override
  String dotSkipped(String title) {
    return '$title, omitida';
  }

  @override
  String dotMissed(String title) {
    return '$title, sin hacer';
  }

  @override
  String get dotMarkDoneHint => 'Marcar como hecha';

  @override
  String get dotMarkNotDoneHint => 'Marcar como sin hacer';

  @override
  String get dotOpenHint => 'Abrir';

  @override
  String threadOverlapShare(String first, String second, String share) {
    return '$first y $second $share';
  }

  @override
  String threadOverlapShareTime(String duration) {
    return 'comparten $duration';
  }

  @override
  String threadOverlapRange(String range) {
    return 'Solapamiento · $range';
  }

  @override
  String rowLabel(String title, String range) {
    return '$title, $range';
  }

  @override
  String rowMissed(String label) {
    return '$label, sin hacer';
  }

  @override
  String rowPinned(String label) {
    return '$label, fijada';
  }

  @override
  String rowRepeats(String label) {
    return '$label, se repite';
  }

  @override
  String get rowMissedMeta => '· sin hacer';

  @override
  String threadWake(String time) {
    return 'Despertar · $time';
  }

  @override
  String threadBed(String time) {
    return 'Desconexión · $time';
  }

  @override
  String get capEditHint => 'Cambiar la hora';

  @override
  String get capEveryDay => 'Todos los días';

  @override
  String capEveryWeekday(String weekday) {
    return 'Cada $weekday';
  }

  @override
  String threadFree(String duration) {
    return '$duration libre';
  }

  @override
  String threadAddHere(String duration) {
    return '$duration libre · añadir aquí';
  }

  @override
  String threadAddHereLabel(String duration, String time) {
    return '$duration libre desde las $time. Añade una tarea aquí';
  }

  @override
  String liveSubtasks(int done, int total) {
    return '$done de $total';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'quedan $minutes min',
      one: 'queda 1 min',
    );
    return '$_temp0';
  }

  @override
  String liveNowLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'quedan $minutes min',
      one: 'queda 1 min',
    );
    return 'Ahora, $_temp0';
  }

  @override
  String get liveDone => 'Hecho';

  @override
  String get liveExtend => '+15 min';

  @override
  String get liveShiftRest => 'Desplazar el resto';

  @override
  String durationHoursMinutesShort(int hours, int minutes) {
    return '$hours h $minutes';
  }

  @override
  String liveMeta(String range, String duration) {
    return '$range · $duration';
  }

  @override
  String rowWithSubtasks(String label, String progress) {
    return '$label, $progress';
  }

  @override
  String dayDotLabel(int percent) {
    return 'Día al $percent %';
  }

  @override
  String get weekStripShowMonth => 'Mostrar mes';

  @override
  String get weekStripHideMonth => 'Ocultar mes';

  @override
  String get dayCardTodaySuffix => ' · Hoy';

  @override
  String dayCardSummary(int done, int total, String planned) {
    return '$done de $total hechas · $planned planificado';
  }

  @override
  String dayCardNothing(String free) {
    return 'Nada planificado · $free libre';
  }

  @override
  String dayPagerPosition(int position, int count) {
    return 'Día $position de $count';
  }

  @override
  String monthMore(int count) {
    return '+$count más';
  }

  @override
  String monthDoneOf(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String get monthLightDay => 'Día ligero';

  @override
  String monthMissedItem(String title) {
    return '$title · sin hacer';
  }

  @override
  String monthNowItem(String title) {
    return '$title · ahora';
  }

  @override
  String threadTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get debugConceptPreview => 'Vista previa del concepto A (debug)';

  @override
  String todayGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Buenos días',
      'afternoon': 'Buenas tardes',
      'other': 'Buenas noches',
    });
    return '$_temp0';
  }

  @override
  String todayGreetingName(String part, String name) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Buenos días, $name',
      'afternoon': 'Buenas tardes, $name',
      'other': 'Buenas noches, $name',
    });
    return '$_temp0';
  }

  @override
  String get todayEmpty =>
      'Nada planificado · desliza la tira para planificar o toca +';

  @override
  String get todayAllDay => 'Todo el día';

  @override
  String monthFooterPlanned(String month, int count, int days) {
    return '$month · $count de $days días planificados';
  }

  @override
  String monthDaysPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días planificados',
      one: '1 día planificado',
    );
    return '$_temp0';
  }

  @override
  String monthNav(String previous, String current, String next) {
    return '$previous · $current · $next';
  }

  @override
  String get monthPrevious => 'Mes anterior';

  @override
  String get monthNext => 'Mes siguiente';

  @override
  String get todayPill => 'Hoy';

  @override
  String monthCellLabel(String day, int done, int total) {
    return '$day, $done de $total hechas';
  }

  @override
  String get emptyAddToDay => 'Añadir a este día';

  @override
  String emptyPullInbox(int count) {
    return 'Traer de la bandeja · $count';
  }

  @override
  String get emptyCopyDay => 'Copiar un día…';

  @override
  String get emptyDayBody =>
      'Un día libre. Añade lo que importa, pon una rutina o trae algo de la bandeja.';

  @override
  String get emptyAddTask => 'Añadir una tarea';

  @override
  String get emptyDropRoutine => 'Poner una rutina';

  @override
  String get copyDayTitle => '¿Qué día copiar?';

  @override
  String copyDayDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas copiadas',
      one: '1 tarea copiada',
    );
    return '$_temp0';
  }

  @override
  String get copyDayNothing => 'Ese día no tiene nada que copiar';

  @override
  String snackDone(String title) {
    return '$title hecha';
  }

  @override
  String snackNotDone(String title) {
    return '$title reabierta';
  }

  @override
  String snackExtended(String title, String time) {
    return '$title ahora termina a las $time';
  }

  @override
  String snackShifted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas',
      one: '1 tarea movida',
    );
    return '$_temp0';
  }

  @override
  String snackShiftedPartial(int count, String pin) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas · detenido en $pin (fijada)',
      one: '1 tarea movida · detenido en $pin (fijada)',
      zero: 'Nada movido: $pin está fijada',
    );
    return '$_temp0';
  }

  @override
  String sheetMetaDay(String day, String range, String duration) {
    return '$day · $range · $duration';
  }

  @override
  String get sheetToday => 'Hoy';

  @override
  String get sheetTomorrow => 'Mañana';

  @override
  String get sheetInbox => 'Bandeja de entrada';

  @override
  String get sheetDone => 'Hecho';

  @override
  String get sheetUndone => 'Sin hacer';

  @override
  String get sheetExtend => '+15 min';

  @override
  String get sheetShift => 'Desplazar';

  @override
  String get sheetMove => 'Mover';

  @override
  String get sheetEdit => 'Editar';

  @override
  String sheetSubtasks(int done, int total) {
    return 'Subtareas · $done de $total';
  }

  @override
  String get sheetSubtasksNone => 'Subtareas';

  @override
  String get sheetAddSubtask => '+ Añadir';

  @override
  String get sheetNewSubtask => 'Nueva subtarea';

  @override
  String get sheetAlerts => 'Avisos';

  @override
  String get sheetRepeat => 'Repetir';

  @override
  String get sheetLook => 'Color e icono';

  @override
  String get sheetNever => 'Nunca';

  @override
  String get sheetNoAlerts => 'Ninguno';

  @override
  String get sheetNotFound => 'Esta tarea ya no está aquí';

  @override
  String get alertAtStart => 'al empezar';

  @override
  String get alertAtEnd => 'al terminar';

  @override
  String alertBefore(int minutes) {
    return '$minutes min antes';
  }

  @override
  String alertOverdue(int minutes) {
    return '$minutes min después del final';
  }

  @override
  String alertJoin(String first, String rest) {
    return '$first · $rest';
  }

  @override
  String get repeatDaily => 'Cada día';

  @override
  String get repeatWeekdays => 'Entre semana';

  @override
  String repeatWeekly(String days) {
    return 'Cada semana el $days';
  }

  @override
  String get repeatMonthly => 'Cada mes';

  @override
  String get repeatYearly => 'Cada año';

  @override
  String get repeatCustom => 'Personalizado';

  @override
  String listJoin(String first, String rest) {
    return '$first, $rest';
  }

  @override
  String sheetLeftSuffix(String left) {
    return ' · $left';
  }

  @override
  String get colourIconCaption => 'Color e icono';

  @override
  String get colourIconMore => 'Todos los iconos';

  @override
  String get editorCaption => 'Editar tarea';

  @override
  String get editorTitleHint => '¿Qué es?';

  @override
  String get editorWhen => 'Cuándo';

  @override
  String get editorStart => 'Inicio';

  @override
  String editorEndsAt(String time) {
    return '→ $time';
  }

  @override
  String get editorDuration => 'Duración';

  @override
  String get editorNotes => 'Notas';

  @override
  String get editorNotesHint => 'Añadir notas';

  @override
  String get editorSave => 'Guardar';

  @override
  String get editorMoveToInbox => 'Mover a la bandeja';

  @override
  String get editorDelete => 'Eliminar tarea';

  @override
  String editorDeleteConfirm(String title) {
    return '¿Eliminar “$title”?';
  }

  @override
  String get editorDeleteBody =>
      'Irá a la papelera durante 30 días. Puedes deshacerlo justo después.';

  @override
  String get editorCancel => 'Cancelar';

  @override
  String snackDeleted(String title) {
    return '$title eliminada';
  }

  @override
  String snackMovedToInbox(String title) {
    return '$title movida a la bandeja';
  }

  @override
  String get editorPickDay => 'Elige un día';

  @override
  String dragDropAt(String time) {
    return '→ $time';
  }

  @override
  String snackMoved(String title, String time) {
    return '$title movida a las $time';
  }

  @override
  String snackMovedDay(String title, String day) {
    return '$title movida a $day';
  }

  @override
  String get shiftChipLabel => 'Mover las siguientes';

  @override
  String get shiftChipCalendar => 'También eventos del calendario';

  @override
  String snackMovedShifted(String title, String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title movida a las $time · $count tareas posteriores también',
      one: '$title movida a las $time · 1 tarea posterior también',
      zero: '$title movida a las $time',
    );
    return '$_temp0';
  }

  @override
  String snackMovedShiftedPartial(String title, String time, String pin) {
    return '$title movida a las $time · detenido en $pin (fijada)';
  }

  @override
  String get selectAction => 'Seleccionar';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionadas',
      one: '1 seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get selectionClose => 'Terminar selección';

  @override
  String get selectionMove => 'Mover';

  @override
  String get selectionMoveTitle => 'Mover a';

  @override
  String get selectionDuplicate => 'Duplicar';

  @override
  String get selectionColour => 'Color';

  @override
  String get selectionDelete => 'Eliminar';

  @override
  String selectionDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count tareas?',
      one: '¿Eliminar 1 tarea?',
    );
    return '$_temp0';
  }

  @override
  String snackManyMoved(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas a $day',
      one: '1 tarea movida a $day',
    );
    return '$_temp0';
  }

  @override
  String snackManyDuplicated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas duplicadas',
      one: '1 tarea duplicada',
    );
    return '$_temp0';
  }

  @override
  String snackManyRecoloured(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Color cambiado en $count tareas',
      one: 'Color cambiado en 1 tarea',
    );
    return '$_temp0';
  }

  @override
  String snackManyDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas a la papelera',
      one: '1 tarea movida a la papelera',
    );
    return '$_temp0';
  }

  @override
  String get inboxSchedule => 'Programar';

  @override
  String get inboxTrash => 'Mover a la papelera';

  @override
  String inboxRowLabel(String title, String length) {
    return '$title, $length';
  }

  @override
  String inboxSummary(int count, String work) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin programar',
      one: '1 sin programar',
    );
    return '$_temp0 · $work de trabajo';
  }

  @override
  String get inboxAddHint => 'Llamar a mamá mañana 15:00 20 min';

  @override
  String get inboxAddLabel => 'Añadir una tarea';

  @override
  String get inboxFilterAll => 'Todas';

  @override
  String get inboxFilterUnder30 => 'Menos de 30 min';

  @override
  String get inboxFilterFits => 'Cabe hoy';

  @override
  String inboxNextSlot(String range, String title) {
    return 'Próximo hueco libre hoy: $range · cabe $title';
  }

  @override
  String get inboxPlace => 'Colocar';

  @override
  String inboxCompleted(int count) {
    return 'Completadas · $count';
  }

  @override
  String get inboxEmpty => 'La bandeja está vacía';

  @override
  String get inboxEmptyBody =>
      'Las tareas sin hora esperan aquí. Toca + o pega una lista para añadir varias.';

  @override
  String get inboxNoMatch => 'Nada encaja con este filtro';

  @override
  String get inboxUntitled => 'Nueva tarea';

  @override
  String inboxScheduleTitle(String title) {
    return 'Programar $title';
  }

  @override
  String whenMoveTitle(String title) {
    return 'Mover $title';
  }

  @override
  String whenKeepsLength(String when) {
    return '$when · mantiene su duración';
  }

  @override
  String whenFromInbox(String length) {
    return 'Desde la bandeja · $length';
  }

  @override
  String get whenFreeTime => 'Tiempo libre';

  @override
  String get whenPickDay => 'O elige un día y una hora';

  @override
  String get whenDate => 'Fecha…';

  @override
  String whenMoveTo(String time) {
    return 'Mover a las $time';
  }

  @override
  String whenPlaceAt(String time) {
    return 'Colocar a las $time';
  }

  @override
  String whenRangeFree(String range) {
    return '$range · libre';
  }

  @override
  String whenRangeOverlaps(String range, String title) {
    return '$range · se solapa con $title';
  }

  @override
  String get whenBarLabel => 'Hora de inicio';

  @override
  String inboxScheduleToday(String range) {
    return 'Hoy, $range';
  }

  @override
  String inboxScheduleTomorrow(String range) {
    return 'Mañana, $range';
  }

  @override
  String get inboxScheduleNone =>
      'No hay huecos libres hoy ni mañana. Haz sitio en Hoy o arrástrala desde la semana.';

  @override
  String snackScheduled(String title, String when) {
    return '$title programada para $when';
  }

  @override
  String snackAddedInbox(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas añadidas',
      one: '$title añadida a la bandeja',
    );
    return '$_temp0';
  }

  @override
  String snackAddedTimed(String title, String when) {
    return '$title añadida para $when';
  }

  @override
  String snackTrashed(String title) {
    return '$title movida a la papelera';
  }

  @override
  String get addTitleLabel => 'Título';

  @override
  String get addTypeTimeHint =>
      'Escribe también una hora: ‘Ir de compras 17:00 1 h’';

  @override
  String addRemoveToken(String token) {
    return 'Quitar “$token”';
  }

  @override
  String get addSuggestions => 'Sugerencias';

  @override
  String get addFromHabits => 'según tus hábitos';

  @override
  String addHabitUsual(String range, String length) {
    return 'normalmente $range · $length';
  }

  @override
  String addHabitNoTime(String length) {
    return 'sin hora fija · $length';
  }

  @override
  String addHabitLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String get addToInbox => 'Añadir a la bandeja';

  @override
  String get addBack => 'Atrás';

  @override
  String addWhenOnDay(String day, String time) {
    return '$day, $time';
  }

  @override
  String get pickerLabel => 'Hora de inicio';

  @override
  String addWhenSummary(String day, String range, String length) {
    return '$day · $range · $length';
  }

  @override
  String get addTimeCaption => 'Hora';

  @override
  String get addDurationCaption => 'Duración';

  @override
  String addFreeUntil(String time) {
    return 'Libre hasta las $time · sin solapes';
  }

  @override
  String addOverlaps(int count, String title, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se solapa con $title y $others más',
      one: 'Se solapa con $title',
    );
    return '$_temp0 · puedes añadirla igualmente';
  }

  @override
  String addLandsOn(String day, String range) {
    return 'Irá el $day a las $range';
  }

  @override
  String get addSlotFree => 'el hueco está libre';

  @override
  String addSlotBusy(String title) {
    return 'se solapa con $title';
  }

  @override
  String get addAdd => 'Añadir';

  @override
  String get addAnother => 'Añadir otra';

  @override
  String durationChipMinutes(int minutes) {
    return '$minutes';
  }

  @override
  String durationChipHours(String hours) {
    return '$hours h';
  }

  @override
  String get inboxPickTime => 'Elegir una hora…';

  @override
  String get durationSheetTitle => 'Duración';

  @override
  String get durationTypeLabel => 'O escribe una duración';

  @override
  String durationEnds(String time) {
    return 'termina a las $time';
  }

  @override
  String durationFitsBefore(String title, String time) {
    return 'Aún cabe antes de $title a las $time';
  }

  @override
  String durationFitsWindDown(String time) {
    return 'Cabe antes de la desconexión, a las $time';
  }

  @override
  String durationRunsInto(String title, String time) {
    return 'Se solapa con $title a las $time';
  }

  @override
  String durationPastWindDown(String time) {
    return 'Pasa de la desconexión, a las $time';
  }

  @override
  String get durationPresets => 'Predefinidas';

  @override
  String get durationReset => 'Restablecer';

  @override
  String get durationAddPreset => 'predefinida';

  @override
  String get durationAddPresetLabel => 'Guardar esta duración como predefinida';

  @override
  String durationRemovePreset(String length) {
    return 'Quitar la duración predefinida de $length';
  }

  @override
  String durationPresetMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationPresetHours(int hours) {
    return '$hours h';
  }

  @override
  String durationPresetHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get addMoreTime => 'Más opciones de hora';

  @override
  String get addMoreDuration => 'Más duraciones';

  @override
  String get timeMenuChangeDay => 'Cambiar día';

  @override
  String get timeMenuPickWeek => 'Elegir de la semana';

  @override
  String get timeMenuAllDay => 'Hacerla de todo el día';

  @override
  String get timeMenuTimed => 'Ponerle una hora';

  @override
  String get timeMenuInbox => 'Enviar a la bandeja';

  @override
  String get timeMenuZone => 'Zona horaria';

  @override
  String get timeMenuType => 'Escribir una hora';

  @override
  String get zoneSearch => 'Busca una ciudad o zona';

  @override
  String get weekPrevious => 'Semana anterior';

  @override
  String get weekNext => 'Semana siguiente';

  @override
  String get addAllDay => 'Todo el día';

  @override
  String get addLandsOnEdit => 'Editar';

  @override
  String addLandsOnAllDay(String day) {
    return 'Irá el $day · todo el día';
  }

  @override
  String pasteAsk(int count) {
    return '¿Añadir $count tareas?';
  }

  @override
  String pasteAdd(int count) {
    return 'Añadir $count';
  }

  @override
  String get pasteKeep => 'Dejar como una';

  @override
  String get searchSubtitle => 'Todo lo que has planificado';

  @override
  String get searchFieldLabel => 'Buscar en títulos, notas y subtareas';

  @override
  String get searchClear => 'Borrar búsqueda';

  @override
  String searchRingLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
      zero: 'Sin resultados',
    );
    return '$_temp0';
  }

  @override
  String get searchFilterAll => 'Todo';

  @override
  String get searchFilterToday => 'Hoy';

  @override
  String get searchFilterWeek => 'Esta semana';

  @override
  String get searchFilterInbox => 'Bandeja';

  @override
  String get searchFilterDone => 'Hechas';

  @override
  String get searchFilterColour => 'Color';

  @override
  String get searchFilterIcon => 'Icono';

  @override
  String get searchPickColour => 'Mostrar un color';

  @override
  String get searchPickIcon => 'Mostrar un icono';

  @override
  String searchGroupToday(String weekday) {
    return '$weekday · Hoy';
  }

  @override
  String get searchGroupInbox => 'Bandeja de entrada';

  @override
  String searchMetaDay(String day, String range) {
    return '$day · $range';
  }

  @override
  String searchMetaDone(String when) {
    return '$when · Hecha';
  }

  @override
  String searchMetaMissed(String when) {
    return '$when · sin hacer';
  }

  @override
  String searchMetaInbox(String length) {
    return 'Bandeja · $length';
  }

  @override
  String searchRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String get searchRecent => 'Recientes';

  @override
  String searchRecentLabel(String query) {
    return 'Volver a buscar $query';
  }

  @override
  String get searchEmpty =>
      'Encuentra todo lo que has planificado: títulos, notas y subtareas, también las hechas.';

  @override
  String searchNoResults(String query) {
    return 'No hay resultados para “$query”';
  }

  @override
  String get searchNoResultsHint => 'Prueba con menos palabras u otro filtro.';

  @override
  String get searchShowAll => 'Mostrar todo';

  @override
  String searchDayLabel(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String settingsLocalOnly(String name) {
    return '$name · en este dispositivo';
  }

  @override
  String get settingsLocalOnlyNoName => 'En este dispositivo';

  @override
  String settingsAvatarLabel(String name) {
    return 'Cuenta: $name';
  }

  @override
  String settingsAwake(String length) {
    return '$length despierto';
  }

  @override
  String get settingsWakeUp => 'Despertar';

  @override
  String get settingsWindDown => 'Desconexión';

  @override
  String get settingsSameEveryDay => 'Igual todos los días';

  @override
  String settingsCustomDays(String days) {
    return '$days';
  }

  @override
  String get settingsWeekStarts => 'La semana empieza';

  @override
  String get settingsTimeFormat => 'Formato de hora';

  @override
  String settingsTimeSystem(String example) {
    return 'Dispositivo ($example)';
  }

  @override
  String get settingsTime12 => '12 h';

  @override
  String get settingsTime24 => '24 h';

  @override
  String get settingsPlanning => 'Planificación';

  @override
  String get settingsDefaultDuration => 'Duración predeterminada';

  @override
  String get settingsSnap => 'Ajustar a';

  @override
  String settingsSnapValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get settingsShiftLater => 'Mover las siguientes';

  @override
  String get settingsShiftAsk => 'Preguntar cada vez';

  @override
  String get settingsShiftAlways => 'Siempre';

  @override
  String get settingsShiftNever => 'Nunca';

  @override
  String get settingsShowFree => 'Mostrar tiempo libre';

  @override
  String get settingsShowFreeDetail => 'Huecos punteados en el hilo';

  @override
  String get settingsLateNudge => 'Aviso de retraso';

  @override
  String get settingsLateNudgeDetail => 'Ofrecer mover el resto del día';

  @override
  String get settingsRoll => 'Pasar lo pendiente a mañana';

  @override
  String get settingsRollDetail => 'Si no, vuelve a la bandeja';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsTaskStarts => 'Al empezar una tarea';

  @override
  String get settingsAlertNone => 'Sin aviso';

  @override
  String get settingsAlertAtStart => 'Al empezar';

  @override
  String settingsAlertBefore(int minutes) {
    return '$minutes min antes';
  }

  @override
  String get settingsWindDownReminder => 'Recordatorio de desconexión';

  @override
  String get settingsWindDownReminderDetail =>
      'En la Desconexión, con la primera tarea de mañana';

  @override
  String get settingsLook => 'Aspecto';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Como el dispositivo';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsAccent => 'Color de acento';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsData => 'Datos';

  @override
  String get settingsTrash => 'Papelera';

  @override
  String get settingsTrashDetail => 'Las tareas eliminadas se guardan 30 días';

  @override
  String get settingsTrashEmpty => 'La papelera está vacía';

  @override
  String get settingsRestore => 'Restaurar';

  @override
  String settingsRestored(String title) {
    return '$title restaurada';
  }

  @override
  String get trashDeleteNow => 'Eliminar ahora';

  @override
  String trashDeleteNowTitle(String title) {
    return '¿Eliminar “$title” ahora?';
  }

  @override
  String get trashDeleteNowBody => 'Después ya no se podrá restaurar.';

  @override
  String get trashDeleteNowAction => 'Eliminar';

  @override
  String get trashEmptyTitle => '¿Vaciar la papelera?';

  @override
  String trashEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se eliminarán $count tareas.',
      one: 'Se eliminará 1 tarea.',
    );
    return '$_temp0 Después ya no se podrán restaurar.';
  }

  @override
  String get trashEmptyAction => 'Vaciar papelera';

  @override
  String get trashEmptied => 'Papelera vaciada';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get settingsWhatsNew => 'Novedades';

  @override
  String changelogVersion(String version) {
    return 'Versión $version';
  }

  @override
  String changelogInstalled(String version) {
    return 'Versión $version · en este dispositivo';
  }

  @override
  String get changelogIntro => 'Qué cambió en cada versión de Dottoday.';

  @override
  String get releaseNotes010 =>
      'Planifica tu día en un solo hilo: arrastra una tarea para moverla, arrastra su borde para cambiar su duración y mueve todo lo que viene después de una vez.\nAñade una tarea con dos toques, escribe horas con palabras sencillas o pega una lista para añadir varias a la vez.\nTareas periódicas, recordatorios con antelación y tus calendarios en la línea de tiempo.\nSincroniza entre iPhone, Android, Mac y la web, con un estado visible y sin perder nada.\nExporta todo como JSON, CSV o archivo de calendario, y restaura una copia de seguridad.\nEnvía comentarios desde Ajustes y lee aquí las novedades tras cada actualización.';

  @override
  String whatsNewBanner(String version) {
    return 'Ya está aquí Dottoday $version';
  }

  @override
  String get whatsNewOpen => 'Ver novedades';

  @override
  String get settingsFeedback => 'Enviar comentarios';

  @override
  String get settingsFeedbackIntro =>
      'Abre un borrador en tu app de correo y lo envías desde allí. No se incluye nada de lo que dicen tus tareas.';

  @override
  String get settingsFeedbackDiagnostics => 'Añadir diagnóstico';

  @override
  String get settingsFeedbackDiagnosticsHint =>
      'Versión de la app, tipo de dispositivo, estado de sincronización y cuántas tareas tienes; nunca lo que dicen.';

  @override
  String get settingsFeedbackDiagnosticsFailed =>
      'No se pudo leer el diagnóstico, así que el correo se envía sin él.';

  @override
  String get settingsFeedbackPreview => 'Se añade al final de tu correo:';

  @override
  String get settingsFeedbackWrite => 'Escribir correo';

  @override
  String get settingsFeedbackSubject => 'Comentarios sobre Dottoday';

  @override
  String get settingsFeedbackNoMail =>
      'No hay ninguna app de correo configurada en este dispositivo.';

  @override
  String settingsAccentLabel(String name) {
    return 'Acento $name';
  }

  @override
  String get dayCardYesterdaySuffix => ' · Ayer';

  @override
  String get dayCardTomorrowSuffix => ' · Mañana';

  @override
  String spreadPlanned(int count) {
    return '$count planificadas';
  }

  @override
  String spreadSubtitle(String date, int done, int total) {
    return '$date · $done de $total hechas';
  }

  @override
  String get spreadPreviousDay => 'Día anterior';

  @override
  String get spreadNextDay => 'Día siguiente';

  @override
  String threadDropInbox(String duration) {
    return '$duration libre · suelta aquí una tarea de la bandeja';
  }

  @override
  String get runningLate => 'Voy con retraso';

  @override
  String runningLateBy(int minutes) {
    return '+$minutes min';
  }

  @override
  String snackRunningLate(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas $minutes min más tarde',
      one: '1 tarea movida $minutes min más tarde',
      zero: 'No queda nada que mover',
    );
    return '$_temp0';
  }

  @override
  String snackRunningLatePartial(int count, int minutes, String pinned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas movidas $minutes min más tarde',
      one: '1 tarea movida $minutes min más tarde',
    );
    return '$_temp0 · $pinned se queda donde está';
  }

  @override
  String get spreadNothing => 'Nada planificado';

  @override
  String threadFreeFits(String duration, String title) {
    return '$duration libre · cabe $title';
  }

  @override
  String inboxFitsToday(String time) {
    return 'Cabe hoy $time';
  }

  @override
  String inboxFitsDay(String day, String time) {
    return 'Cabe $day $time';
  }

  @override
  String get inboxFitsNone => 'No hay sitio esta semana';

  @override
  String inboxAddedMeta(String duration, String when) {
    return '$duration · añadida $when';
  }

  @override
  String get inboxAddedToday => 'hoy';

  @override
  String get inboxAddedYesterday => 'ayer';

  @override
  String inboxSortLabel(String order) {
    return 'Ordenar: $order';
  }

  @override
  String get inboxSortAdded => 'añadidas';

  @override
  String get inboxSortDuration => 'duración';

  @override
  String get inboxSortFit => 'primer hueco';

  @override
  String get inboxAutoPlan => 'Planificar la semana';

  @override
  String snackAutoPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas planificadas esta semana',
      one: '1 tarea planificada esta semana',
      zero: 'Nada cabe esta semana',
    );
    return '$_temp0';
  }

  @override
  String snackAutoPlannedPartial(int count, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas planificadas',
      one: '1 tarea planificada',
    );
    return '$_temp0 · $left siguen en la bandeja';
  }

  @override
  String get inboxDropToday => 'Soltar en hoy';

  @override
  String inboxDropTodayFree(String duration) {
    return '$duration libre';
  }

  @override
  String inboxDropHint(String keys) {
    return 'Arrastra una tarea a un hueco punteado o pulsa $keys en una fila para colocarla en el primer hueco que encaje.';
  }

  @override
  String inboxUnscheduledCount(int count) {
    return '$count sin programar';
  }

  @override
  String inboxRowFitLabel(String row, String fit) {
    return '$row, $fit';
  }

  @override
  String inboxScheduleDay(String day, String range) {
    return '$day, $range';
  }

  @override
  String capacityRingLabel(String planned, String awake) {
    return '$planned planificado de $awake despierto';
  }

  @override
  String weekBusiest(String day, String planned) {
    return 'Más ocupado · $day · $planned';
  }

  @override
  String weekLightest(String day, String planned) {
    return 'Más ligero · $day · $planned';
  }

  @override
  String weekFree(String free) {
    return 'Libre · $free sin planificar';
  }

  @override
  String weekDone(int done, int total) {
    return 'Hechas · $done de $total';
  }

  @override
  String get weekBusiestTag => 'Más ocupado';

  @override
  String get weekLightestTag => 'Más ligero';

  @override
  String get weekTitle => 'Esta semana';

  @override
  String weekSubtitle(String range, int done, int total, String planned) {
    return '$range · $done de $total hechas · $planned planificado';
  }

  @override
  String weekDayFree(String free) {
    return '$free libre';
  }

  @override
  String weekTodayDay(String day) {
    return '$day · Hoy';
  }

  @override
  String gridDayDone(String count) {
    return '$count hechas';
  }

  @override
  String gridTodayCount(String done, String total, String planned) {
    return '$done de $total · $planned';
  }

  @override
  String get gridMoveEarlier => 'Mover antes';

  @override
  String get gridMoveLater => 'Mover más tarde';

  @override
  String get gridMoveDayBefore => 'Mover al día anterior';

  @override
  String get gridMoveDayAfter => 'Mover al día siguiente';

  @override
  String inspectorRegion(Object title) {
    return 'Inspector: $title';
  }

  @override
  String inspectorExtendChip(int minutes) {
    return '+$minutes';
  }

  @override
  String inspectorExtendLabel(int minutes) {
    return 'Alargar la tarea $minutes minutos';
  }

  @override
  String get inspectorShiftRest => 'Desplazar el resto';

  @override
  String get inspectorDate => 'Fecha';

  @override
  String get inspectorEnd => 'Fin';

  @override
  String get inspectorAddAlert => 'Añadir aviso';

  @override
  String inspectorOverlaps(String other, String range) {
    return 'Se solapa con $other $range';
  }

  @override
  String get inspectorShow => 'Mostrar el inspector';

  @override
  String get inspectorHide => 'Ocultar el inspector';

  @override
  String get weekViewWeek => 'Semana';

  @override
  String get weekViewMonth => 'Mes';

  @override
  String get weekToday => 'Hoy';

  @override
  String weekDropAt(String day, String range) {
    return '$day · $range';
  }

  @override
  String weekCardLeft(int minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String weekCardSkipped(String range) {
    return '$range · omitida';
  }

  @override
  String weekRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String monthStats(int done, int missed, int ahead) {
    return '$done hechas · $missed sin hacer · $ahead por delante';
  }

  @override
  String monthStatsBusiest(String stats, String day) {
    return '$stats · día más ocupado $day';
  }

  @override
  String get editorClose => 'Cerrar';

  @override
  String get editorEscKey => 'esc';

  @override
  String get shortcutsTitle => 'Atajos de teclado';

  @override
  String get shortcutsEverywhere => 'En todas partes';

  @override
  String get shortcutsTodaySection => 'Hoy';

  @override
  String get shortcutsWeekMonth => 'Semana y mes';

  @override
  String get shortcutsInbox => 'Bandeja de entrada';

  @override
  String get shortcutsEditor => 'Al editar una tarea';

  @override
  String get shortcutAdd => 'Añadir una tarea';

  @override
  String get shortcutGoToday => 'Ir a Hoy';

  @override
  String get shortcutGoNow => 'Ir a Ahora';

  @override
  String get shortcutGoInbox => 'Ir a la bandeja';

  @override
  String get shortcutGoWeek => 'Ir a Semana';

  @override
  String get shortcutGoMonth => 'Ir a Mes';

  @override
  String get shortcutShowKeys => 'Mostrar estos atajos';

  @override
  String get shortcutPrevDay => 'Día anterior';

  @override
  String get shortcutNextDay => 'Día siguiente';

  @override
  String get shortcutBackToday => 'Volver a hoy';

  @override
  String get shortcutGoToDate => 'Ir a una fecha';

  @override
  String get shortcutDoneLive => 'Marcar la tarea actual como hecha';

  @override
  String get shortcutPrevPeriod => 'Semana o mes anterior';

  @override
  String get shortcutNextPeriod => 'Semana o mes siguiente';

  @override
  String get shortcutThisPeriod => 'Esta semana o mes';

  @override
  String get shortcutPlaceFirst =>
      'Colocar la tarea seleccionada en su primer hueco libre';

  @override
  String get shortcutAutoPlan => 'Planificar la semana';

  @override
  String get shortcutSave => 'Guardar y cerrar';

  @override
  String get shortcutDone => 'Marcar como hecha';

  @override
  String get shortcutClose => 'Cerrar';

  @override
  String get repeatTitle => 'Repetir';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String get repeatEveryWeekday => 'Cada día laborable';

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeksOn(int count, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas el $days',
      one: 'Cada semana el $days',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonthsOnDay(int count, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses el día $day',
      one: 'Cada mes el día $day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonthsOnNth(int count, String nth, String weekday) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses el $nth $weekday',
      one: 'Cada mes el $nth $weekday',
    );
    return '$_temp0';
  }

  @override
  String repeatNth(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '1': 'primer',
      '2': 'segundo',
      '3': 'tercer',
      '4': 'cuarto',
      'other': 'último',
    });
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }

  @override
  String repeatTimes(String summary, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'una vez',
    );
    return '$summary · $_temp0';
  }

  @override
  String repeatUntil(String summary, String date) {
    return '$summary · hasta el $date';
  }

  @override
  String get repeatChoiceDaily => 'Cada día';

  @override
  String get repeatChoiceWeekly => 'Cada semana';

  @override
  String get repeatChoiceMonthly => 'Cada mes';

  @override
  String get repeatChoiceYearly => 'Cada año';

  @override
  String get repeatChoiceCustom => 'Personalizado';

  @override
  String repeatOnDay(int day) {
    return 'El día $day';
  }

  @override
  String repeatOnNth(String nth, String weekday) {
    return 'El $nth $weekday';
  }

  @override
  String get repeatEvery => 'Cada';

  @override
  String repeatUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'semanas',
      one: 'semana',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meses',
      one: 'mes',
    );
    return '$_temp0';
  }

  @override
  String get repeatIntervalLess => 'Menos';

  @override
  String get repeatIntervalMore => 'Más';

  @override
  String get repeatEnds => 'Termina';

  @override
  String get repeatEndsNever => 'Nunca';

  @override
  String get repeatEndsAfter => 'Después de';

  @override
  String get repeatEndsOn => 'En una fecha';

  @override
  String repeatEndsAfterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get repeatDone => 'Hecho';

  @override
  String get scopeTitleEdit => '¿Cuáles cambiar?';

  @override
  String get scopeTitleDelete => '¿Cuáles eliminar?';

  @override
  String get scopeThis => 'Solo esta';

  @override
  String get scopeFollowing => 'Esta y las siguientes';

  @override
  String get scopeAll => 'Todas';

  @override
  String get scopeAllDetail => 'Las anteriores se quedan como estaban';

  @override
  String snackSeriesChanged(String title) {
    return '$title cambiada';
  }

  @override
  String snackSeriesNotSent(String calendar) {
    return 'Cambiado solo en Dottoday. No se pudo conectar con $calendar.';
  }

  @override
  String seriesDeleteCalendarTitle(String calendar) {
    return '¿Eliminar también de $calendar?';
  }

  @override
  String get seriesDeleteOnlyHere => 'Solo en Dottoday';

  @override
  String seriesDeleteFromCalendar(String calendar) {
    return 'Eliminar también de $calendar';
  }

  @override
  String get seriesDeleteFromCalendarDetail =>
      'Se eliminan todas las repeticiones, en todos tus dispositivos. Deshacer aquí no las recupera.';

  @override
  String snackSeriesDeletedThere(String title, String calendar) {
    return '$title eliminado aquí y de $calendar';
  }

  @override
  String snackSeriesNotDeletedThere(String calendar) {
    return 'Eliminado en Dottoday. No se pudo conectar con $calendar.';
  }

  @override
  String snackSeriesDeleted(String title) {
    return '$title eliminada';
  }

  @override
  String snackRepeatSet(String title, String summary) {
    return '$title se repite: $summary';
  }

  @override
  String snackRepeatStopped(String title) {
    return '$title ya no se repite';
  }

  @override
  String get alertsTitle => 'Avisos';

  @override
  String get alertsAdd => 'Añadir un aviso';

  @override
  String get alertsMax => 'Hasta 5 avisos';

  @override
  String alertsRemove(String alert) {
    return 'Quitar $alert';
  }

  @override
  String get alertsWindDown => 'Recordatorio de desconexión';

  @override
  String get alertsWindDownDetail =>
      'Cada noche, con la primera tarea de mañana';

  @override
  String get alertsDone => 'Hecho';

  @override
  String snackAlertsSaved(String title) {
    return 'Avisos de $title actualizados';
  }

  @override
  String subtaskRemove(String title) {
    return 'Quitar $title';
  }

  @override
  String subtaskMenu(String title) {
    return 'Opciones de $title';
  }

  @override
  String get subtaskSetTime => 'Fijar una duración';

  @override
  String get taskPullUp =>
      'Desliza hacia arriba para la fecha, los avisos, los pasos y las notas';

  @override
  String editorSavedAt(String time) {
    return 'Guardado · $time';
  }

  @override
  String get editorTimeSheet => 'Hora y duración';

  @override
  String subtaskReorder(String title) {
    return 'Reordenar $title';
  }

  @override
  String get subtaskMoveUp => 'Subir';

  @override
  String get subtaskMoveDown => 'Bajar';

  @override
  String subtaskRename(String title) {
    return 'Cambiar el nombre de $title';
  }

  @override
  String get subtaskNow => 'ahora';

  @override
  String get subtaskEveryTime => 'Usar esta lista siempre';

  @override
  String snackSubtaskRemoved(String title) {
    return '$title quitada';
  }

  @override
  String snackListEveryTime(String title) {
    return '$title tendrá esta lista siempre';
  }

  @override
  String get colourIconTitle => 'Color e icono';

  @override
  String get colourIconDone => 'Hecho';

  @override
  String get lookPaletteLabel => 'Color, desliza para ver más';

  @override
  String get lookAllColours => 'Todos los colores';

  @override
  String get lookCurrent => 'Actual';

  @override
  String get lookSuggested => 'Sugeridos';

  @override
  String get lookRecent => 'Reciente';

  @override
  String get lookRecentlyUsed => 'Usados recientemente';

  @override
  String lookAllIcons(String count) {
    return 'Todos los iconos · buscar entre $count';
  }

  @override
  String get lookHint =>
      'Desliza los colores; arrastra hacia arriba o toca Todos los iconos para ver la biblioteca.';

  @override
  String lookSearch(String count) {
    return 'Buscar entre $count iconos';
  }

  @override
  String lookTitleOf(String icon, String colour) {
    return '$icon · $colour';
  }

  @override
  String get lookPreviewStates => 'Pendiente · en curso · hecho';

  @override
  String get lookRingSame => 'Anillo = tu color (ya 3:1)';

  @override
  String lookRingAdjusted(String hex) {
    return 'Anillo ajustado a $hex para que se vea (3:1)';
  }

  @override
  String get lookAhead => 'Pendiente';

  @override
  String get lookInProgress => 'En curso';

  @override
  String get lookDone => 'Hecho';

  @override
  String get lookColourSlider => 'Color';

  @override
  String get lookShadeSlider => 'Tono';

  @override
  String get lookDottodayColours => 'Colores de Dottoday';

  @override
  String get lookYourColours => 'Tus colores';

  @override
  String get lookEdit => 'Editar';

  @override
  String get lookAddColour => 'Guardar en Tus colores';

  @override
  String lookRemoveColour(String colour) {
    return 'Quitar $colour';
  }

  @override
  String get lookHexLabel => 'Color hex';

  @override
  String get lookIcon => 'Icono';

  @override
  String get lookAllIconsOpen => 'Todos los iconos…';

  @override
  String get lookCustomColour => 'Color personalizado';

  @override
  String get lookCustomColourOpen => 'Color personalizado…';

  @override
  String get lookFieldLabel => 'Saturación y brillo';

  @override
  String get lookHueSlider => 'Tono';

  @override
  String get lookEyedropper => 'Tomar un color de la pantalla';

  @override
  String get lookUseAndSave => 'Usar y guardar';

  @override
  String get lookShowColours => 'Mostrar colores…';

  @override
  String get lookMoreColours => 'Más colores…';

  @override
  String get iconSearchHint => 'Buscar iconos';

  @override
  String iconSearchEmpty(String query) {
    return 'Ningún icono coincide con «$query»';
  }

  @override
  String get subtaskRenameTitle => 'Renombrar subtarea';

  @override
  String get subtaskRenameSave => 'Renombrar';

  @override
  String editorZone(String city) {
    return 'Zona horaria · $city';
  }

  @override
  String get todayMenuLate => 'Voy con retraso…';

  @override
  String get todayMenuReview => 'Repasar el día';

  @override
  String get lateAmount => 'Cuánto retraso';

  @override
  String get lateShiftRest => 'Mover el resto';

  @override
  String lateShiftPreview(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas se mueven $minutes min más tarde',
      one: '1 tarea se mueve $minutes min más tarde',
      zero: 'No queda nada que mover',
    );
    return '$_temp0';
  }

  @override
  String lateShiftPreviewPartial(int count, int minutes, String pinned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas se mueven $minutes min más tarde',
      one: '1 tarea se mueve $minutes min más tarde',
    );
    return '$_temp0 · $pinned se queda donde está';
  }

  @override
  String lateSkip(String title) {
    return 'Omitir “$title”';
  }

  @override
  String get lateSkipDetail => 'Libera su tiempo; nada más se mueve';

  @override
  String lateShorten(String title) {
    return 'Acortar “$title”';
  }

  @override
  String lateShortenDetail(int minutes, String end) {
    return 'Empieza $minutes min más tarde y sigue terminando a las $end';
  }

  @override
  String lateShortenTooShort(int minutes) {
    return 'Demasiado corta para quitarle $minutes min';
  }

  @override
  String get lateNothingLeft => 'No queda nada hoy';

  @override
  String snackSkippedTask(String title) {
    return '“$title” omitida';
  }

  @override
  String snackShortened(String title, int minutes) {
    return '“$title” empieza $minutes min más tarde';
  }

  @override
  String get reviewTitle => 'Repaso del día';

  @override
  String reviewSummary(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String get reviewAskTomorrow => '¿Pasar el resto a mañana?';

  @override
  String get reviewAskInbox => '¿Enviar el resto a la bandeja?';

  @override
  String reviewMoveTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pasar $count a mañana',
      one: 'Pasar 1 a mañana',
    );
    return '$_temp0';
  }

  @override
  String reviewSendInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $count a la bandeja',
      one: 'Enviar 1 a la bandeja',
    );
    return '$_temp0';
  }

  @override
  String reviewStaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más se quedan: se repiten o vienen de un calendario',
      one: '1 más se queda: se repite o viene de un calendario',
    );
    return '$_temp0';
  }

  @override
  String get reviewAllDone => 'No queda nada que mover';

  @override
  String snackRolled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas pasadas a mañana',
      one: '1 tarea pasada a mañana',
    );
    return '$_temp0';
  }

  @override
  String snackSentToInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas enviadas a la bandeja',
      one: '1 tarea enviada a la bandeja',
    );
    return '$_temp0';
  }

  @override
  String get promptNotNow => 'Ahora no';

  @override
  String get lateNudgeTitle => '¿Necesitas más tiempo?';

  @override
  String lateNudgeDetail(String title, int minutes) {
    return '“$title” terminó hace $minutes min';
  }

  @override
  String get lateNudgeAction => 'Ponerme al día';

  @override
  String get todayMenuDuplicate => 'Duplicar día…';

  @override
  String get todayMenuCopyText => 'Copiar día como texto';

  @override
  String get duplicateDayTitle => '¿A qué día copiar?';

  @override
  String get snackDayCopied => 'Día copiado como texto';

  @override
  String inboxDoneOn(String date) {
    return 'Hecha el $date';
  }

  @override
  String inboxNotDone(String title) {
    return 'Marcar “$title” como sin hacer';
  }

  @override
  String get inboxClearCompleted => 'Borrar completadas';

  @override
  String snackBackInInbox(String title) {
    return '“$title” vuelve a estar en la bandeja';
  }

  @override
  String snackClearedCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas completadas movidas a la papelera',
      one: '1 tarea completada movida a la papelera',
    );
    return '$_temp0';
  }

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsCalendars => 'Calendarios';

  @override
  String get settingsCalendarsDetail => 'Eventos en tu línea de tiempo';

  @override
  String get settingsExport => 'Exportar';

  @override
  String get settingsExportDetail => 'Tus datos, libres para llevártelos';

  @override
  String get settingsHelp => 'Ayuda';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsAboutApp => 'Acerca de Dottoday';

  @override
  String get settingsBack => 'Volver a Ajustes';

  @override
  String get accountProfile => 'Perfil';

  @override
  String get accountName => 'Nombre';

  @override
  String get accountNameNone => 'Sin definir';

  @override
  String get accountNameTitle => 'Tu nombre';

  @override
  String get accountNameSave => 'Guardar';

  @override
  String get accountSync => 'Sincronización';

  @override
  String get accountLocalBody =>
      'Todo está en este dispositivo. Inicia sesión para sincronizar entre tus dispositivos y guardar una copia segura.';

  @override
  String get accountApple => 'Continuar con Apple';

  @override
  String get accountGoogle => 'Continuar con Google';

  @override
  String get accountEmail => 'Continuar con correo';

  @override
  String get accountComingSoon =>
      'El inicio de sesión llegará con la sincronización en una próxima actualización. Hasta entonces, nada sale de este dispositivo.';

  @override
  String accountSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get accountSignOut => 'Cerrar sesión';

  @override
  String get accountSignOutEverywhere => 'Cerrar sesión en todas partes';

  @override
  String get accountSignedOutHereOnly =>
      'Has cerrado sesión en este dispositivo. No se pudo cerrar sesión en tus otros dispositivos porque no tienes conexión. Para cerrarla en ellos, vuelve a iniciar sesión y elige «Cerrar sesión en todas partes» cuando tengas conexión.';

  @override
  String get accountHeldTasks =>
      'Algunas tareas de este dispositivo proceden de otra cuenta. Se guardan aparte en este dispositivo y no se sincronizarán.';

  @override
  String get accountDelete => 'Eliminar cuenta';

  @override
  String get accountDeleteTitle => '¿Eliminar tu cuenta?';

  @override
  String get accountDeleteExportFirst => 'Exportar mis datos antes';

  @override
  String get accountDeleteBody =>
      'Esto elimina tu cuenta y todo lo sincronizado con ella. También quita tu copia de este dispositivo.';

  @override
  String get accountDeleteWord => 'ELIMINAR';

  @override
  String get calendarsIntro =>
      'Los eventos de tu calendario en la línea de tiempo, junto a tus tareas.';

  @override
  String get calendarsConnected => 'Conectados';

  @override
  String get calendarsNone => 'Aún no hay calendarios conectados';

  @override
  String get calendarsConnect => 'Conectar un calendario';

  @override
  String get calendarsOnline => 'Google y Microsoft';

  @override
  String get calendarsOnlineIntro =>
      'Se conectan una vez y aparecen en cada dispositivo donde inicies sesión. Si un calendario también está en este dispositivo, desactiva uno de los dos.';

  @override
  String get calendarsOnlineSignIn =>
      'Inicia sesión para conectar Google o Microsoft';

  @override
  String get calendarsConnectGoogle => 'Conectar Google Calendar';

  @override
  String get calendarsConnectMicrosoft => 'Conectar Microsoft Outlook';

  @override
  String get calendarsReconnect => 'Volver a conectar';

  @override
  String get calendarsReconnectDetail =>
      'Dottoday no puede acceder a esta cuenta hasta que la vuelvas a conectar';

  @override
  String get calendarsUnreachable =>
      'No se pudo acceder a esta cuenta ahora mismo';

  @override
  String get calendarsDisconnect => 'Desconectar';

  @override
  String calendarsDisconnectTitle(String account) {
    return '¿Desconectar $account?';
  }

  @override
  String get calendarsDisconnectBody =>
      'Sus eventos desaparecen de tu línea de tiempo en todos los dispositivos. Los eventos con tus subtareas o notas van a la papelera.';

  @override
  String get calendarsShifting => 'Cuando el día se mueve';

  @override
  String get calendarsMoveEvents => 'Mover también los eventos del calendario';

  @override
  String get calendarsMoveEventsDetail =>
      'Al mover el resto. Los eventos compartidos y periódicos se quedan donde están.';

  @override
  String get calendarsAsk =>
      'Dottoday pide una vez a tu dispositivo permiso para ver tus calendarios. Luego eliges cuáles se muestran.';

  @override
  String get calendarsOnDevice => 'En este dispositivo';

  @override
  String get calendarsNoneOnDevice => 'No hay calendarios en este dispositivo';

  @override
  String get calendarsReadOnly => 'Solo lectura';

  @override
  String get calendarDeniedTitle => 'El acceso al calendario está desactivado';

  @override
  String get calendarDeniedBody =>
      'Dottoday no puede mostrar tus eventos hasta que permitas el acceso al calendario en los ajustes del dispositivo.';

  @override
  String get calendarSettingsPath =>
      'Abre los Ajustes de tu dispositivo, busca Dottoday y permite el acceso a Calendarios.';

  @override
  String get exportIntro =>
      'Tus tareas son tuyas. Expórtalas cuando quieras, con o sin cuenta.';

  @override
  String get exportFormats => 'Formatos';

  @override
  String get exportJson => 'Todo (JSON)';

  @override
  String get exportJsonDetail => 'Una copia completa que puedes restaurar';

  @override
  String get exportCsv => 'Tareas (CSV)';

  @override
  String get exportCsvDetail => 'Se abre en cualquier hoja de cálculo';

  @override
  String get exportIcs => 'Calendario (.ics)';

  @override
  String get exportIcsDetail => 'Para otras apps de calendario';

  @override
  String get exportPlain =>
      'Los archivos exportados no están cifrados: cualquiera que tenga el archivo puede leer tus tareas. Los eventos de calendario importados se quedan en su calendario y no se incluyen.';

  @override
  String get exportDone => 'Exportado';

  @override
  String get exportHandOffFailed =>
      'No se pudo guardar ni compartir el archivo. No se ha cambiado nada.';

  @override
  String get exportRestore => 'Restaurar';

  @override
  String get exportImport => 'Importar una copia de seguridad…';

  @override
  String get exportImportDetail => 'Un archivo JSON exportado desde Dottoday';

  @override
  String get exportImportTitle =>
      '¿Reemplazar tus tareas con esta copia de seguridad?';

  @override
  String exportImportBody(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
      zero: 'ninguna tarea',
    );
    return 'Este archivo del $date tiene $_temp0. Lo que haya aquí y no esté en él irá a la papelera. Antes se hace una copia de seguridad de lo que hay ahora.';
  }

  @override
  String get exportImportAction => 'Reemplazar';

  @override
  String get exportCancel => 'Cancelar';

  @override
  String get exportImported => 'Copia de seguridad importada';

  @override
  String get exportNotBackup =>
      'Esta no es una copia de seguridad de Dottoday, o viene de una versión más reciente de Dottoday. No se ha cambiado nada.';

  @override
  String get exportTooLarge =>
      'Este archivo supera los 25 MB y es demasiado grande para importarlo. No se ha cambiado nada.';

  @override
  String get exportTooLargeToRestore =>
      'Esta exportación es demasiado grande para que Dottoday la restaure con el formato de importación actual. No se ha creado ninguna exportación restaurable.';

  @override
  String get importStorageFull =>
      'No hay suficiente espacio de almacenamiento para importar esta copia de seguridad. No se ha cambiado nada. Libera espacio e inténtalo de nuevo.';

  @override
  String get backupNotRestorable =>
      'Esta operación no puede continuar porque Dottoday no puede crear una copia de seguridad que pueda restaurar. Tus datos actuales no se han modificado.';

  @override
  String exportSetIntro(int count) {
    return 'Tus datos son grandes, así que se guardan en $count archivos. Mantenlos juntos: necesitas todos para restaurar.';
  }

  @override
  String exportSetDone(int count) {
    return 'Exportado en $count archivos';
  }

  @override
  String get exportCheckFiles => 'Comprobar mis archivos…';

  @override
  String get exportCheckFilesDetail =>
      'Elige todos los archivos para confirmar que están completos';

  @override
  String exportCheckAll(int count) {
    return 'Los $count archivos están aquí y completos.';
  }

  @override
  String exportCheckMissing(int missing, int count) {
    return 'Archivos que faltan: $missing de $count. Elige el manifiesto y cada parte.';
  }

  @override
  String get exportCheckWrong =>
      'Estos archivos no corresponden a esta exportación. Elige los archivos que acabas de guardar.';

  @override
  String exportDownloadTitle(int count) {
    return 'Descargar $count archivos';
  }

  @override
  String get exportDownload => 'Descargar';

  @override
  String get exportDownloaded => 'Descargado';

  @override
  String get exportDownloadNote =>
      'Puede que tu navegador te pida permitir varias descargas.';

  @override
  String get importAddTitle => 'Añadir el resto de esta copia de seguridad';

  @override
  String importAddedCount(int added, int total) {
    return '$added de $total archivos añadidos.';
  }

  @override
  String get importAddFiles => 'Añadir archivos…';

  @override
  String get importPartForeign =>
      'Este archivo no forma parte de esta copia de seguridad. No se ha cambiado nada.';

  @override
  String accountDeleteExportUncertain(int count) {
    return 'Tus datos se entregaron en $count archivos. No podemos confirmar que los hayas guardado todos. Comprueba tus archivos o vuelve a exportar.';
  }

  @override
  String accountDeleteWithoutCopySetQuestion(int count) {
    return '¿Eliminar sin una copia confirmada? No podemos confirmar que se hayan guardado los $count archivos. Podrías perder para siempre datos que no se hayan guardado en otro lugar.';
  }

  @override
  String get exportBackups => 'En este dispositivo';

  @override
  String get exportBackupsNote =>
      'Dottoday guarda una copia de seguridad cada día (las últimas 7) y otra antes de cada importación o restauración, cifradas y solo en este dispositivo.';

  @override
  String get exportBackupsNone =>
      'Aún no hay copias de seguridad. La primera se hará la próxima vez que abras Dottoday.';

  @override
  String get exportBackupDaily => 'Copia diaria';

  @override
  String get exportBackupPreImport => 'Antes de una importación';

  @override
  String get exportBackupPreRestore => 'Antes de una restauración';

  @override
  String get exportRestoreTitle => '¿Volver a esta copia de seguridad?';

  @override
  String exportRestoreBody(String date) {
    return 'Tus tareas vuelven a como estaban el $date. Lo más reciente irá a la papelera. Antes se hace una copia de seguridad de lo que hay ahora.';
  }

  @override
  String get exportRestoreAction => 'Restaurar';

  @override
  String get exportRestored => 'Copia de seguridad restaurada';

  @override
  String get helpIntro =>
      'Respuestas rápidas. ¿Algo más? Envía tus comentarios abajo.';

  @override
  String get helpMoveQ => '¿Cómo muevo una tarea?';

  @override
  String get helpMoveA =>
      'Arrástrala a lo largo del hilo a cualquier hora, incluso sobre otra tarea. Ábrela › Duración para cambiar cuánto dura. Mantén pulsado para elegir varias.';

  @override
  String get helpLateQ => 'Voy con retraso. ¿Se puede mover todo?';

  @override
  String get helpLateA =>
      'Sí: ⋯ › Voy con retraso mueve el resto del día 5, 15 o 30 minutos, hasta las tareas fijadas. También puedes omitir o acortar la tarea actual.';

  @override
  String get helpRepeatQ => '¿Cómo funcionan las tareas periódicas?';

  @override
  String get helpRepeatA =>
      'Abre una tarea › Repetir. Las marcas y subtareas pertenecen a cada día, así que la siguiente empieza de cero.';

  @override
  String get helpPasteQ => '¿Puedo añadir muchas tareas a la vez?';

  @override
  String get helpPasteA =>
      'Pega una lista en Añadir o en el campo de la bandeja: cada línea se convierte en una tarea.';

  @override
  String get helpKeysQ => '¿Hay atajos de teclado?';

  @override
  String get helpKeysA =>
      'En un Mac o en un navegador, pulsa ⌘/ (Ctrl+/ en otros) para verlos todos.';

  @override
  String get privacyLocalTitle => 'En tu dispositivo';

  @override
  String get privacyLocalBody =>
      'Las tareas se guardan cifradas en este dispositivo y la app funciona totalmente sin conexión.';

  @override
  String get privacyTrackTitle => 'Sin seguimiento';

  @override
  String get privacyTrackBody =>
      'Sin anuncios, sin analíticas, sin rastreadores de terceros.';

  @override
  String get privacySyncTitle => 'Cuando inicias sesión';

  @override
  String get privacySyncBody =>
      'La sincronización envía tus tareas por una conexión cifrada a tu propia cuenta, y a ningún otro sitio.';

  @override
  String get privacySearchTitle => 'Búsquedas';

  @override
  String get privacySearchBody =>
      'Las búsquedas recientes se quedan en este dispositivo y nunca se sincronizan ni se exportan.';

  @override
  String get privacyClearSearches => 'Borrar búsquedas recientes';

  @override
  String get privacyCrashTitle => 'Informes de fallos';

  @override
  String get privacyCrashBody =>
      'Si la app falla, envía el tipo de error y en qué parte de la app ocurrió. Nunca tus tareas, notas ni tu cuenta.';

  @override
  String get privacyPolicyOpen => 'Leer la política de privacidad';

  @override
  String get snackSearchesCleared => 'Búsquedas recientes borradas';

  @override
  String get aboutLicences => 'Licencias de código abierto';

  @override
  String get settingsSync => 'Sincronización';

  @override
  String get syncTitle => 'Sincronización';

  @override
  String get syncLocalOnlyBody =>
      'Tus tareas solo están en este dispositivo. Inicia sesión para sincronizarlas entre tus dispositivos.';

  @override
  String get syncSignIn => 'Iniciar sesión…';

  @override
  String get syncJustNow => 'Sincronizado hace un momento';

  @override
  String syncMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sincronizado hace $minutes min',
      one: 'Sincronizado hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String syncAt(String when) {
    return 'Última sincronización: $when';
  }

  @override
  String get syncNever => 'Aún sin sincronizar';

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes de sincronizar',
      one: '1 cambio pendiente de sincronizar',
      zero: 'Nada pendiente de sincronizar',
    );
    return '$_temp0';
  }

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncStateSynced => 'Al día';

  @override
  String get syncStateSyncing => 'Sincronizando…';

  @override
  String get syncStateOffline =>
      'Sin conexión. Los cambios se guardan aquí y se sincronizan cuando vuelvas.';

  @override
  String get syncStateError =>
      'No se pudo sincronizar. Tus cambios están a salvo aquí; se volverá a intentar.';

  @override
  String get syncConflicts => 'Cambiado en dos dispositivos';

  @override
  String get syncConflictHint =>
      'Se usa el cambio del otro dispositivo hasta que elijas.';

  @override
  String syncConflictField(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'El título',
      'start': 'La hora',
      'duration': 'La duración',
      'notes': 'Las notas',
      'colour': 'El color',
      'status': 'Hecha o no',
      'other': 'Un detalle',
    });
    return '$_temp0';
  }

  @override
  String get syncKeepMine => 'Conservar el mío';

  @override
  String get syncKeepTheirs => 'Conservar el otro';

  @override
  String get bannerOffline => 'Sin conexión · todo sigue funcionando aquí';

  @override
  String bannerConflicts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios te necesitan',
      one: '1 cambio te necesita',
    );
    return '$_temp0';
  }

  @override
  String get bannerReview => 'Revisar';

  @override
  String get notifDeniedTitle => 'Las notificaciones están desactivadas';

  @override
  String get notifDeniedBody =>
      'Dottoday no puede recordarte nada hasta que permitas las notificaciones en los ajustes del dispositivo.';

  @override
  String get notifOpenSettings => 'Abrir ajustes';

  @override
  String get notifSettingsPath =>
      'Abre Ajustes › Notificaciones › Dottoday en tu dispositivo y permite las notificaciones.';

  @override
  String syncSummary(String last, String pending) {
    return '$last · $pending';
  }

  @override
  String syncConflictHeading(String title, String field) {
    return '$title · $field';
  }

  @override
  String get recoveryLockedTitle => 'Dottoday no puede abrir tus tareas';

  @override
  String get recoveryLockedBody =>
      'Tus tareas en este dispositivo están bloqueadas con una clave que falta o ha cambiado. Puede pasar tras restaurar un dispositivo o borrar su llavero.';

  @override
  String get recoveryFreshBody =>
      'Empezar de cero aparta el archivo antiguo (nunca se elimina) y abre un planificador vacío. Tus tareas vuelven cuando inicias sesión para sincronizar, o al importar una exportación.';

  @override
  String get recoveryStartFresh => 'Empezar de cero';

  @override
  String get recoveryConfirm =>
      '¿Empezar con un planificador vacío? El archivo antiguo se queda en este dispositivo.';

  @override
  String get recoveryConfirmYes => 'Sí, empezar de cero';

  @override
  String recoveryKept(String where) {
    return 'Tu archivo antiguo se guarda en $where';
  }

  @override
  String get recoveryTabTitle => 'Dottoday está abierto en otra pestaña';

  @override
  String get recoveryTabBody =>
      'Para proteger tus tareas, solo una pestaña puede usarlas a la vez.';

  @override
  String get recoveryUseHere => 'Usarlo aquí';

  @override
  String get recoveryMovedTitle => 'Dottoday se ha pasado a otra pestaña';

  @override
  String get recoveryMovedBody =>
      'Elegiste usar Dottoday en otra pestaña. Tus tareas están guardadas.';

  @override
  String get recoveryNoAnswer =>
      'La otra pestaña no respondió. Ciérrala e inténtalo de nuevo.';

  @override
  String get recoveryContinue => 'Continuar';

  @override
  String get stateLoading => 'Cargando';

  @override
  String get stateErrorTitle => 'No se pudo cargar';

  @override
  String get stateErrorSafe => 'Tus tareas están a salvo en este dispositivo.';

  @override
  String get stateRetry => 'Reintentar';

  @override
  String get inboxSelect => 'Seleccionar';

  @override
  String get inboxPlanThese => 'Planificar estas';

  @override
  String inboxSelectedLabel(String title) {
    return '$title, seleccionada';
  }

  @override
  String get onboardingWelcomeTitle => 'Tu día, como un hilo.';

  @override
  String get onboardingWelcomeBody =>
      'Mira a dónde va el tiempo. Muévelo todo cuando el día cambie.';

  @override
  String get onboardingAgeNote => 'Dottoday es para personas de 13+.';

  @override
  String get onboardingGetStarted => 'Empezar';

  @override
  String get onboardingSignIn => 'Tengo una cuenta';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onboardingDotLabel =>
      'El punto del día: un anillo de cinco partes de colores de un día, con un hilo que baja de él';

  @override
  String get onboardingDayShapeTitle => 'Tu día va de…';

  @override
  String get onboardingDayShapeBody =>
      'Arrastra el sol y la luna. Más adelante puedes ajustar cada día de la semana.';

  @override
  String get onboardingHabitsTitle => '¿Qué llena tus días?';

  @override
  String get onboardingHabitsBody =>
      'Toca los que quieras. Caen en el hilo a una hora que encaja.';

  @override
  String get onboardingFillsDone => 'Así es mi día';

  @override
  String get onboardingSkipForNow => 'Omitir por ahora';

  @override
  String get onboardingFillsHint =>
      'Añade lo tuyo, como pasear al perro a las 7';

  @override
  String get onboardingFillsFieldLabel =>
      'Añade algo que haces casi todos los días y pulsa Intro';

  @override
  String get onboardingFillsAdd => 'Añadir a mi hilo';

  @override
  String get onboardingFillsGroup => 'Cosas que haces casi todos los días';

  @override
  String get onboardingMostDays => 'Casi todos los días';

  @override
  String get onboardingWakeSub => 'El comienzo de tu día';

  @override
  String get onboardingWindSub => 'Hora de bajar el ritmo';

  @override
  String onboardingFillsCount(int count, int max) {
    return '$count de $max';
  }

  @override
  String get onboardingNudgePreview => 'VISTA PREVIA';

  @override
  String get onboardingNudgePreviewLabel => 'Vista previa del recordatorio';

  @override
  String get onboardingNudgeBody =>
      'Un aviso discreto 10 minutos antes de cada tarea. Cámbialo cuando quieras.';

  @override
  String get onboardingAllowNudges => 'Permitir avisos';

  @override
  String onboardingTwoMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dos más, si quieres',
      one: 'Una más, si quieres',
    );
    return '$_temp0';
  }

  @override
  String onboardingTwoMoreBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ambos siguen desactivados hasta que los actives. Cámbialos cuando quieras en Ajustes.',
      one:
          'Sigue desactivada hasta que la actives. Cámbiala cuando quieras en Ajustes.',
    );
    return '$_temp0';
  }

  @override
  String onboardingNudgeIn(String title) {
    return '$title en 10 minutos';
  }

  @override
  String onboardingNudgeAsk(String title) {
    return '¿Quieres esto antes de $title?';
  }

  @override
  String onboardingNudgeSpan(String start, String end) {
    return '$start – $end';
  }

  @override
  String onboardingTaskMeta(String time, String length) {
    return '$time · $length';
  }

  @override
  String onboardingRingsAt(String time) {
    return 'Suena a las $time';
  }

  @override
  String onboardingNudgeAt(String time) {
    return 'Un aviso a las $time';
  }

  @override
  String get firstTodayHint => 'Toca el círculo cuando esté hecho';

  @override
  String get firstSyncTitle => 'Inicia sesión para sincronizar';

  @override
  String get firstSyncBody =>
      'Usa Dottoday en todos tus dispositivos con una copia a salvo.';

  @override
  String get firstSyncSignIn => 'Iniciar sesión';

  @override
  String get firstSyncDismiss => 'Descartar iniciar sesión para sincronizar';

  @override
  String get laterSimplerTitle => '¿Lo quieres más simple?';

  @override
  String get laterSimplerBody =>
      'Prueba Menos: solo el siguiente punto. Un toque para volver.';

  @override
  String get laterSimplerAction => 'Probar Menos';

  @override
  String get laterHabitTitle => 'Conviértelo en hábito';

  @override
  String get laterHabitAction => 'Repetir';

  @override
  String get laterHabitDecide => 'Sugiere; tú decides.';

  @override
  String get laterCloseTitle => 'Cerrar el día';

  @override
  String get laterCloseBody => 'Pasa lo que queda a mañana, con calma.';

  @override
  String laterHabitBody(String title, String days) {
    return '¿Repetir $title cada $days?';
  }

  @override
  String laterHabitChange(String days) {
    return 'Casi todos los días → cada $days';
  }

  @override
  String laterHabitDone(String title, String days) {
    return '$title se repite cada $days';
  }

  @override
  String get onboardingHabitsMax => 'Cinco es más que suficiente para empezar.';

  @override
  String get starterMorningRun => 'Correr por la mañana';

  @override
  String get starterDeepWork => 'Trabajo concentrado';

  @override
  String get starterGym => 'Gimnasio';

  @override
  String get starterRead => 'Leer';

  @override
  String get onboardingNotNow => 'Ahora no';

  @override
  String get onboardingAccountTitle => '¿Sincronizar tus tareas?';

  @override
  String get onboardingAccountBody =>
      'Inicia sesión para usar Dottoday en todos tus dispositivos con una copia segura. O no: todo funciona en este dispositivo sin cuenta.';

  @override
  String get onboardingWithoutAccount => 'Continuar sin cuenta';

  @override
  String get onboardingDoneTitle => 'Tu primer hilo';

  @override
  String get onboardingDoneBody =>
      'Mañana, de Despertar a Desconexión. Añade cosas, muévelas o empieza por hoy.';

  @override
  String get onboardingDoneEmpty =>
      'Mañana, de Despertar a Desconexión, es todo tuyo. Añade la primera tarea cuando quieras.';

  @override
  String get onboardingOpenToday => 'Abrir hoy';

  @override
  String get onboardingTomorrow => 'Mañana';

  @override
  String get onboardingWelcomeBackTitle => 'Hola de nuevo';

  @override
  String get onboardingWelcomeBackBody =>
      'Inicia sesión para traer tus tareas a este dispositivo.';

  @override
  String get accountEmailLabel => 'Correo electrónico';

  @override
  String get accountSendLink => 'Enviarme un enlace';

  @override
  String get accountOtherWays => 'Otras formas de iniciar sesión';

  @override
  String get accountEmailInvalid => 'Eso no parece una dirección de correo.';

  @override
  String get accountCheckMailTitle => 'Revisa tu correo';

  @override
  String accountCheckMailBody(String email) {
    return 'Hemos enviado un enlace de inicio de sesión a $email. Ábrelo en este dispositivo para continuar.';
  }

  @override
  String get accountResend => 'Enviarlo de nuevo';

  @override
  String get accountOtherEmail => 'Usar otro correo';

  @override
  String get accountErrorTitle => 'No se pudo iniciar sesión';

  @override
  String get accountRestoring => 'Trayendo tus tareas a este dispositivo…';

  @override
  String accountRestoreCount(int done, int total) {
    return '$done de $total';
  }

  @override
  String notifStartsIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Empieza en $_temp0';
  }

  @override
  String get notifStartsNow => 'Empieza ahora';

  @override
  String get notifEndsNow => 'Termina ahora';

  @override
  String notifOverdue(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Terminó hace $_temp0. ¿Hecha?';
  }

  @override
  String get notifSnoozed => 'Recordatorio pospuesto';

  @override
  String get notifWindDownTitle => 'Desconexión';

  @override
  String notifWindDownFirst(String title, String time) {
    return 'Mañana empieza con $title a las $time.';
  }

  @override
  String get notifWindDownFree => 'Aún no hay nada planificado para mañana.';

  @override
  String get notifActionDone => 'Hecho';

  @override
  String get notifActionSnooze => 'Posponer 10 min';

  @override
  String get notifActionOpen => 'Abrir';

  @override
  String get notifChannelAlerts => 'Avisos de tareas';

  @override
  String get notifChannelAlertsDetail =>
      'Recordatorios antes, al empezar y después de tus tareas';

  @override
  String get notifChannelAlarms => 'Inicio de tu día';

  @override
  String get notifChannelAlarmsDetail =>
      'Suena como una alarma para la primera tarea del día y cuando empieza una rutina';

  @override
  String get notifChannelSummary => 'Desconexión';

  @override
  String get notifChannelSummaryDetail => 'El vistazo nocturno a mañana';

  @override
  String inAppAlertText(String title, String detail) {
    return '$title · $detail';
  }

  @override
  String get inAppAlertLater => 'Más tarde';

  @override
  String get widgetNextUp => 'A continuación';

  @override
  String get widgetNow => 'Ahora';

  @override
  String widgetUntil(String time) {
    return 'hasta las $time';
  }

  @override
  String get widgetNothingNext => 'Nada más hoy';

  @override
  String get widgetToday => 'Hoy';

  @override
  String widgetInboxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en la bandeja',
      one: '1 en la bandeja',
      zero: 'La bandeja está vacía',
    );
    return '$_temp0';
  }

  @override
  String get menuFile => 'Archivo';

  @override
  String get menuEdit => 'Edición';

  @override
  String get menuView => 'Visualización';

  @override
  String get menuGo => 'Ir';

  @override
  String get menuWindow => 'Ventana';

  @override
  String get menuSettings => 'Ajustes…';

  @override
  String get menuNewTask => 'Nueva tarea';

  @override
  String get menuExport => 'Exportar…';

  @override
  String get menuUndo => 'Deshacer';

  @override
  String get menuMonth => 'Mes';

  @override
  String get menuShortcuts => 'Atajos de teclado';

  @override
  String get menuPreviousDay => 'Día anterior';

  @override
  String get menuGoToDate => 'Ir a la fecha…';

  @override
  String get todayMenuGoToDate => 'Ir a la fecha…';

  @override
  String get menuNextDay => 'Día siguiente';

  @override
  String get menuRedo => 'Rehacer';

  @override
  String get menuCut => 'Cortar';

  @override
  String get menuCopy => 'Copiar';

  @override
  String get menuPaste => 'Pegar';

  @override
  String get menuSelectAll => 'Seleccionar todo';

  @override
  String get menuDelete => 'Eliminar';

  @override
  String get shortcutUndo => 'Deshacer el último cambio';

  @override
  String get shortcutRedo => 'Rehacer lo deshecho';

  @override
  String get exactTitle =>
      'Los recordatorios pueden llegar unos minutos después de su hora';

  @override
  String get exactBody =>
      'Para ahorrar batería, Android puede retener los recordatorios. Permite la hora exacta para que cada uno llegue cuando empiece tu tarea.';

  @override
  String get exactAllow => 'Permitir hora exacta';

  @override
  String get skipToContent => 'Saltar al contenido';

  @override
  String get installText =>
      'Instala Dottoday: se abre como una app y funciona sin conexión';

  @override
  String get installAction => 'Instalar';

  @override
  String get lockCaption => 'BLOQUEO DE LA APP';

  @override
  String get lockToggle => 'Bloquear Dottoday';

  @override
  String get lockToggleDetail => 'Pedir tu cara, huella o código';

  @override
  String get lockWebTitle => 'Usa el bloqueo de tu ordenador';

  @override
  String get lockWebDetail =>
      'En un navegador, Dottoday está tan bloqueado como tu ordenador. Bloquea la pantalla cuando te ausentes; las tareas siguen cifradas en este navegador.';

  @override
  String get lockAfter => 'Bloquear después de';

  @override
  String get lockAfterNow => 'Inmediatamente';

  @override
  String lockAfterMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get lockReason => 'Desbloquear Dottoday';

  @override
  String get lockTitle => 'Dottoday está bloqueado';

  @override
  String get lockUnlock => 'Desbloquear';

  @override
  String get lockUnavailable =>
      'Este dispositivo no tiene código, así que Dottoday no se puede bloquear.';

  @override
  String zoneBannerText(String city) {
    return 'Ahora estás en $city: ¿mantener las horas o moverlas?';
  }

  @override
  String get zoneKeep => 'Mantener horas';

  @override
  String get zoneShift => 'Mover';

  @override
  String zoneKeptSnack(String city) {
    return 'Tareas mantenidas a sus horas en $city';
  }

  @override
  String zoneShiftedSnack(String city) {
    return 'Tareas movidas a la hora de $city';
  }

  @override
  String get syncAgoJustNow => 'hace un momento';

  @override
  String syncAgoMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'hace $minutes min',
      one: 'hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String syncAgoHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'hace $hours h',
      one: 'hace 1 h',
    );
    return '$_temp0';
  }

  @override
  String syncLineSynced(String ago) {
    return 'Sincronizado · $ago';
  }

  @override
  String get syncLineSyncing => 'Sincronizando…';

  @override
  String get syncLineOffline => 'Sin conexión · cambios guardados aquí';

  @override
  String clockFast(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tu reloj va $minutes min adelantado',
      one: 'Tu reloj va 1 min adelantado',
    );
    return '$_temp0: los recordatorios pueden llegar antes';
  }

  @override
  String clockSlow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tu reloj va $minutes min por detrás',
      one: 'Tu reloj va 1 min por detrás',
    );
    return '$_temp0: los recordatorios pueden llegar después de su hora';
  }

  @override
  String get syncClockWaiting =>
      'Los cambios de este dispositivo esperan hasta que el reloj esté en hora; los de tus otros dispositivos siguen llegando.';

  @override
  String get healthTitle => 'Estado de las notificaciones';

  @override
  String get healthCaption => 'Este dispositivo';

  @override
  String get healthIntro =>
      'Lo que decide si tus recordatorios llegan en este dispositivo, leído ahora mismo de sus ajustes.';

  @override
  String get healthAllGood => 'Todo bien';

  @override
  String get healthPermissionOk => 'Las notificaciones están activadas';

  @override
  String get healthPermissionOff => 'Las notificaciones están desactivadas';

  @override
  String get healthPermissionOffDetail =>
      'Dottoday no puede recordarte nada hasta que las permitas.';

  @override
  String get healthExactOk => 'Los recordatorios llegan al minuto';

  @override
  String get healthExactOff =>
      'Los recordatorios pueden llegar unos minutos después de su hora';

  @override
  String get healthExactOffDetail =>
      'Permite “Alarmas y recordatorios” para Dottoday para que lleguen al minuto.';

  @override
  String get healthBatteryOk => 'El ahorro de batería no afecta a Dottoday';

  @override
  String get healthBatteryOff =>
      'El ahorro de batería puede retener los recordatorios';

  @override
  String get healthBatteryOffDetail =>
      'En la lista, elige Dottoday y “No optimizar”.';

  @override
  String get healthDndOff => 'No molestar está desactivado';

  @override
  String get healthDndOn => 'No molestar está activado';

  @override
  String get healthDndOnDetail =>
      'La primera tarea del día sigue sonando; los demás recordatorios llegan en silencio.';

  @override
  String get healthFocus => 'Concentración';

  @override
  String get healthFocusDetail =>
      'El inicio de las tareas es urgente, así que un modo Concentración que permita notificaciones urgentes las deja pasar.';

  @override
  String get healthPushOk => 'Los recordatorios llegan con la pestaña cerrada';

  @override
  String get healthPushOff =>
      'Los recordatorios llegan mientras Dottoday está abierto';

  @override
  String get healthPushOffDetail =>
      'Inicia sesión y permite las notificaciones para que también lleguen con la pestaña cerrada.';

  @override
  String get healthClockOk => 'Tu reloj está en hora';

  @override
  String get healthClockOffDetail =>
      'Activa “Ajuste automático” en los ajustes de fecha y hora.';

  @override
  String get healthFixAllow => 'Permitir';

  @override
  String get healthFixOpen => 'Abrir ajustes';

  @override
  String healthToFix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas por arreglar',
      one: '1 cosa por arreglar',
    );
    return '$_temp0';
  }

  @override
  String get testAlarmTitle => 'Alarma de prueba';

  @override
  String get testAlarmBody => 'Ha llegado. Tus recordatorios también llegarán.';

  @override
  String get testAlarmCaption => 'Comprueba que funciona';

  @override
  String get inAppAlertOk => 'OK';

  @override
  String get testAlarmRow => 'Enviarme una alarma de prueba';

  @override
  String get testAlarmRowDetail =>
      'Comprueba que un recordatorio te llega de verdad';

  @override
  String get testAlarmExplain =>
      'Dottoday enviará una alarma de prueba en 60 segundos para que compruebes que llega.';

  @override
  String get testAlarmSend => 'Enviar';

  @override
  String get testAlarmCancel => 'Cancelar';

  @override
  String get testAlarmAsk => '¿Ha sonado?';

  @override
  String get testAlarmYes => 'Sí';

  @override
  String get testAlarmNo => 'No';

  @override
  String get testAlarmGood => 'Ha llegado. Tus recordatorios también llegarán.';

  @override
  String get testAlarmLookHere =>
      'Las comprobaciones de arriba muestran qué lo impide.';

  @override
  String get testAlarmLookLater =>
      'Encontrarás qué lo impide en Ajustes › Recordatorios › Estado de las notificaciones.';

  @override
  String testAlarmCountdown(int seconds) {
    return 'Sonará en $seconds s…';
  }

  @override
  String settingsSynced(String name, String ago) {
    return '$name · sincronizado $ago';
  }

  @override
  String settingsSyncedNoName(String ago) {
    return 'Sincronizado $ago';
  }

  @override
  String settingsNameAndStatus(String name, String status) {
    return '$name · $status';
  }

  @override
  String get calendarEventUntitled => 'Evento sin título';

  @override
  String get taskLinks => 'Enlaces';

  @override
  String taskLinkOpen(String host) {
    return 'Abrir $host en el navegador';
  }

  @override
  String get taskLinkFailed => 'No se pudo abrir ese enlace';

  @override
  String get calendarsWriteBack => 'Enviar cambios al calendario';

  @override
  String get calendarsWriteBackDetail =>
      'Lo que muevas, redimensiones o renombres aquí va al calendario, también lo anterior. Los eventos periódicos y de todo el día solo cambian aquí.';

  @override
  String bannerWriteBackPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios aún no han llegado a tu calendario',
      one: '1 cambio aún no ha llegado a tu calendario',
    );
    return '$_temp0';
  }

  @override
  String bannerWriteBackClash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos también cambiaron en tu calendario',
      one: 'Este evento también cambió en tu calendario',
    );
    return '$_temp0';
  }

  @override
  String get bannerUseCalendars => 'Usar el del calendario';

  @override
  String taskCalendarSends(String calendar) {
    return 'Los cambios vuelven a $calendar';
  }

  @override
  String taskCalendarStays(String calendar) {
    return 'De $calendar · los cambios se quedan en Dottoday';
  }

  @override
  String get travelTitle => 'Tiempo de trayecto';

  @override
  String travelSuggestDetail(String place, String duration) {
    return 'En $place. ¿Reservar $duration antes para llegar?';
  }

  @override
  String travelSuggestAdd(String duration) {
    return 'Añadir $duration antes';
  }

  @override
  String travelAdded(String title) {
    return 'Tiempo de trayecto añadido antes de “$title”';
  }

  @override
  String get travelNone => 'Ninguno';

  @override
  String travelBefore(String duration) {
    return '$duration antes';
  }

  @override
  String rowTravelMeta(String duration) {
    return '· $duration de trayecto';
  }

  @override
  String rowTravel(String label, String duration) {
    return '$label, $duration de trayecto antes';
  }

  @override
  String get calendarsTravel => 'Tiempo de trayecto';

  @override
  String get calendarsTravelSuggest => 'Sugerir tiempo de trayecto';

  @override
  String get calendarsTravelSuggestDetail =>
      'Antes de eventos con lugar. Se calcula en este dispositivo; no se consulta ningún mapa';

  @override
  String rowFromCalendar(String label) {
    return '$label, de tu calendario';
  }

  @override
  String get pinTitle => 'Fijada';

  @override
  String get pinDetail => 'Se queda en su sitio cuando otras tareas se mueven';

  @override
  String threadOutsideBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas antes de despertar',
      one: '1 tarea antes de despertar',
    );
    return '$_temp0';
  }

  @override
  String threadOutsideAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas después de la desconexión',
      one: '1 tarea después de la desconexión',
    );
    return '$_temp0';
  }

  @override
  String get threadEarlier => 'Antes';

  @override
  String get threadEarlierLabel => 'Antes, tareas hechas';

  @override
  String get threadOutsideBeforePlain => 'Antes de despertar';

  @override
  String get threadOutsideAfterPlain => 'Después de la desconexión';

  @override
  String get threadFoldShow => 'Mostrar';

  @override
  String get threadFoldHide => 'Ocultar';

  @override
  String threadNowTask(String title) {
    return 'Ahora: $title';
  }

  @override
  String get shortcutPickTask => 'Seleccionar la tarea anterior o siguiente';

  @override
  String get shortcutNudgeTask =>
      'Mover las tareas seleccionadas 5 min antes o después';

  @override
  String get shortcutNudgeTaskMore =>
      'Mover las tareas seleccionadas 15 min antes o después';

  @override
  String get shortcutTrashTask =>
      'Mover las tareas seleccionadas a la papelera';

  @override
  String get shortcutOpenTask => 'Abrir la tarea seleccionada';

  @override
  String get shortcutDoneTask => 'Marcar la tarea seleccionada como hecha';

  @override
  String get shortcutKeyDelete => 'Supr';

  @override
  String get shortcutKeySpace => 'Espacio';

  @override
  String get editorEnergy => 'Energía';

  @override
  String get energyLow => 'Baja';

  @override
  String get energyMedium => 'Media';

  @override
  String get energyHigh => 'Alta';

  @override
  String get editorNotesFormat =>
      '**negrita**, *cursiva*, - listas y enlaces funcionan aquí';

  @override
  String navInboxBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bandeja de entrada, $count tareas',
      one: 'Bandeja de entrada, 1 tarea',
    );
    return '$_temp0';
  }

  @override
  String get inboxNudgeTitle => 'Planifica tu bandeja';

  @override
  String inboxNudgeDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tareas esperan en tu bandeja. ¿Un buen momento para darles una hora?',
      one:
          '1 tarea espera en tu bandeja. ¿Un buen momento para darle una hora?',
    );
    return '$_temp0';
  }

  @override
  String get inboxNudgeAction => 'Planificar';

  @override
  String get settingsInboxNudge => 'Aviso: planificar la bandeja';

  @override
  String get settingsInboxNudgeDetail =>
      'Una vez al día desde que te levantas, si la bandeja tiene tareas';

  @override
  String settingsAlertsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get settingsSound => 'Sonido';

  @override
  String get settingsSoundSystem => 'Sonido del sistema';

  @override
  String get settingsSoundDetail =>
      'Para los recordatorios de tareas. Toca uno para oírlo. La primera tarea del día mantiene su alarma.';

  @override
  String get soundDot => 'Punto';

  @override
  String get soundChime => 'Campanilla';

  @override
  String get soundBell => 'Campana';

  @override
  String get soundRipple => 'Onda';

  @override
  String get soundDotAlarm => 'Alarma Punto';

  @override
  String get soundQuietSlip => 'Desliz';

  @override
  String get soundQuietWhisper => 'Susurro';

  @override
  String get soundQuietSoft => 'Suave';

  @override
  String get soundQuietBubble => 'Burbuja';

  @override
  String get soundQuietPull => 'Tirón';

  @override
  String get soundClearLift => 'Impulso';

  @override
  String get soundClearBright => 'Brillo';

  @override
  String get soundClearSmile => 'Sonrisa';

  @override
  String get soundClearEase => 'Calma';

  @override
  String get soundClearTurn => 'Tu turno';

  @override
  String get soundClearSettled => 'Sereno';

  @override
  String get soundClearQuick => 'Rápido';

  @override
  String get soundClearOpening => 'Apertura';

  @override
  String get soundClearSpark => 'Chispa';

  @override
  String get soundClearEmerge => 'Brote';

  @override
  String get soundClearElegant => 'Elegante';

  @override
  String get soundClearDutiful => 'Diligente';

  @override
  String get soundClearInvolved => 'Implicado';

  @override
  String get soundClearAppear => 'Aparición';

  @override
  String get soundClearTap => 'Toque';

  @override
  String get soundStartMorning => 'Mañana';

  @override
  String get soundStartBells => 'Campanas suaves';

  @override
  String get soundStartSunrise => 'Amanecer';

  @override
  String get soundStartSolemn => 'Solemne';

  @override
  String get soundStartStrike => 'Golpe';

  @override
  String get soundStartSwing => 'Vaivén';

  @override
  String get soundStartLovingly => 'Con cariño';

  @override
  String get soundStartGentle => 'Delicado';

  @override
  String get soundStartInsistent => 'Insistente';

  @override
  String get soundStartSlowBell => 'Campana lenta';

  @override
  String get soundStartMusicBox => 'Caja de música';

  @override
  String get soundStartDawnChorus => 'Coro del alba';

  @override
  String get soundStartRain => 'Lluvia';

  @override
  String get soundStartStream => 'Arroyo';

  @override
  String get soundStartWaves => 'Olas';

  @override
  String get soundStartWindChimes => 'Campanillas de viento';

  @override
  String get soundStartForest => 'Bosque';

  @override
  String get soundStartClockBell => 'Timbre de despertador';

  @override
  String get soundStartBeepRise => 'Pitido creciente';

  @override
  String get soundPlayRooster => 'Gallo';

  @override
  String get soundPlayHorse => 'Caballo';

  @override
  String get soundPlayKnock => 'Toc toc';

  @override
  String get soundPlayChick => 'Pollito';

  @override
  String get soundPlayFrog => 'Rana';

  @override
  String get soundPlayDog => 'Perro';

  @override
  String get soundPlayGulls => 'Gaviotas';

  @override
  String get soundPlayDrum => 'Tambor';

  @override
  String get soundDoneSwift => 'Ágil';

  @override
  String get soundDoneChecked => 'Marcado';

  @override
  String get soundDoneDone => 'Hecho';

  @override
  String get soundDoneFinished => 'Terminado';

  @override
  String get soundDoneSucceeded => 'Logrado';

  @override
  String get soundDoneAchieved => 'Conseguido';

  @override
  String notifChannelAlarmsSound(String sound) {
    return 'Inicio de tu día · $sound';
  }

  @override
  String get notifChannelAlertsSilent => 'Avisos de tareas · Sin sonido';

  @override
  String get notifGroupDots => 'Recordatorios de puntos';

  @override
  String get notifGroupStart => 'Inicio del día';

  @override
  String get healthSoundsOk =>
      'Los sonidos de los recordatorios están activados';

  @override
  String healthSoundsMuted(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los sonidos $names están silenciados en los ajustes del sistema',
      one: 'El sonido $names está silenciado en los ajustes del sistema',
    );
    return '$_temp0';
  }

  @override
  String get healthSoundsMutedDetail =>
      'Abre los ajustes de notificaciones de Dottoday y vuelve a activar el sonido.';

  @override
  String get soundsTitle => 'Sonidos';

  @override
  String get soundsIntro =>
      'Los avisos de tareas suenan así, salvo que una tarea tenga el suyo. Toca uno para oírlo.';

  @override
  String get soundsTaskCaption => 'Avisos de tareas';

  @override
  String get soundNone => 'Ninguno';

  @override
  String get soundNoneDetail => 'Se muestra y vibra, sin sonido';

  @override
  String get soundSectionQuiet => 'Suaves';

  @override
  String get soundSectionClear => 'Claros';

  @override
  String get soundSectionPlayful => 'Divertidos';

  @override
  String get soundsMoreCaption => 'Además';

  @override
  String get soundsStart => 'Sonido de inicio';

  @override
  String get soundsStartDetail =>
      'Suena con la primera tarea del día y al empezar una rutina';

  @override
  String get soundsDone => 'Sonido de hecho';

  @override
  String get soundsDoneDetail => 'Al marcar una tarea como hecha';

  @override
  String get soundsInApp => 'Sonidos en la app';

  @override
  String get soundsInAppDetail => 'El sonido de hecho y el tic de Foco';

  @override
  String get soundsEffectsCaption => 'Sonido y vibración';

  @override
  String get soundsHapticsInApp => 'Vibración en la app';

  @override
  String get soundsHapticsInAppDetail =>
      'Una pequeña vibración al arrastrar, soltar y marcar una tarea como hecha';

  @override
  String get soundsEffectsFooter =>
      'Según los ajustes de tu dispositivo, es posible que los sonidos y la vibración no se reproduzcan.';

  @override
  String get soundInsistentNote =>
      'Fuerte y repetido. Úsalo si los sonidos suaves no te llegan.';

  @override
  String get soundsMuted =>
      'Tu dispositivo está en silencio — aún puede vibrar';

  @override
  String soundsCredit(String source, String license) {
    return 'Sonidos de $source ($license).';
  }

  @override
  String soundDefault(String sound) {
    return 'Predeterminado · $sound';
  }

  @override
  String get soundDefaultOption => 'Predeterminado';

  @override
  String get sheetSound => 'Sonido';

  @override
  String get settingsQuietHours => 'Horas de silencio';

  @override
  String get settingsQuietHoursOff =>
      'Los recordatorios llegan en silencio por la noche';

  @override
  String settingsQuietHoursOn(String from, String until) {
    return '$from–$until: los recordatorios llegan en silencio. La primera tarea del día sigue sonando.';
  }

  @override
  String get settingsQuietFrom => 'Desde';

  @override
  String get settingsQuietUntil => 'Hasta';

  @override
  String get settingsDaySummary => 'Resumen del día';

  @override
  String get settingsDaySummaryOff => 'Desactivado';

  @override
  String get settingsDaySummaryDetail =>
      'Al despertar los días que elijas: «Tu día: 6 bloques, el primero a las 08:00».';

  @override
  String get notifDaySummaryTitle => 'Tu día';

  @override
  String notifDaySummaryBody(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloques, el primero a las $time',
      one: '1 bloque, a las $time',
    );
    return '$_temp0';
  }

  @override
  String notifChannelAlertsSound(String sound) {
    return 'Avisos de tareas · $sound';
  }

  @override
  String liveActivityLeft(String time) {
    return 'quedan $time';
  }

  @override
  String liveActivityStartsIn(String time) {
    return 'empieza en $time';
  }

  @override
  String liveActivityCount(int done, int total) {
    return '$done de $total';
  }

  @override
  String liveActivityCountLabel(int done, int total) {
    return '$done de $total hechas hoy';
  }

  @override
  String get privacyThinkingTitle => 'Ayuda para pensar';

  @override
  String get privacyThinkingBody =>
      '«Dividir en pasos» y las sugerencias se calculan en este dispositivo: Apple Intelligence en iPhone y Mac, Gemini Nano en Android, el modelo integrado de Chrome. Si no hay ninguno, Dottoday usa tu propio historial y reglas sencillas. Lo que escribes nunca se envía a un servidor; preguntas y respuestas se quedan en este dispositivo.';

  @override
  String get privacyThinkingOnDevice =>
      'En este dispositivo ahora: el modelo integrado.';

  @override
  String get privacyThinkingRules =>
      'En este dispositivo ahora: tu historial y reglas sencillas.';

  @override
  String get privacyClearThinking => 'Borrar historial de ideas';

  @override
  String get snackThinkingCleared => 'Historial de ideas borrado';

  @override
  String get proposalAccept => 'Aceptar';

  @override
  String get proposalDiscard => 'Descartar';

  @override
  String get proposalNothingSaved => 'No se guarda nada hasta que aceptes';

  @override
  String get proposalLegendNow => 'ahora';

  @override
  String get proposalLegendProposed => 'propuesto';

  @override
  String proposalShiftedLater(String duration) {
    return 'movido +$duration';
  }

  @override
  String proposalShiftedEarlier(String duration) {
    return 'movido −$duration';
  }

  @override
  String proposalShrunk(String duration) {
    return 'acortado a $duration';
  }

  @override
  String proposalGrown(String duration) {
    return 'alargado a $duration';
  }

  @override
  String proposalMovedTo(String when) {
    return 'movido a $when';
  }

  @override
  String get proposalMovedToInbox => 'movido a la bandeja de entrada';

  @override
  String get proposalAdded => 'nuevo';

  @override
  String get proposalUntouched => 'fijado · sin cambios';

  @override
  String proposalSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String get proposalNothing => 'Nada que cambiar';

  @override
  String proposalKeep(String title) {
    return 'Dejar $title como está';
  }

  @override
  String proposalDayTime(String day, String time) {
    return '$day a las $time';
  }

  @override
  String get stepLengthAdd => '+ tiempo';

  @override
  String stepLengthHint(String title) {
    return 'Cambiar cuánto dura $title';
  }

  @override
  String get stepLengthTitle => '¿Cuánto dura este paso?';

  @override
  String get stepLengthNone => 'Sin tiempo';

  @override
  String get editorStepsSum => 'Duración = suma de los pasos';

  @override
  String editorStepsSumTotal(String duration) {
    return 'Los pasos suman $duration';
  }

  @override
  String get editorStepsSumEmpty => 'Da tiempo a un paso para usarlo';

  @override
  String get breakdownAction => 'Dividir en pasos';

  @override
  String get breakdownOnDevice => 'en el dispositivo';

  @override
  String get breakdownUsual => 'lo habitual';

  @override
  String breakdownStepHint(int number) {
    return 'Paso $number';
  }

  @override
  String get breakdownAddStep => 'Añadir un paso';

  @override
  String breakdownDepth(int depth, int max) {
    return 'nivel $depth de $max';
  }

  @override
  String get breakdownSplit => 'Dividir este paso';

  @override
  String get breakdownRemove => 'Quitar el paso';

  @override
  String breakdownShow(String title) {
    return 'Más de $title';
  }

  @override
  String breakdownTotal(String duration) {
    return 'Total $duration · el punto se ajusta';
  }

  @override
  String get breakdownSmallest =>
      'Si no empieza, solo te preguntaremos por el primer paso (Paso más pequeño)';

  @override
  String breakdownWasNow(String before, String after) {
    return 'antes $before → ahora $after';
  }

  @override
  String breakdownJoin(String parent, String step) {
    return '$parent · $step';
  }

  @override
  String breakdownAccepted(String title) {
    return 'Pasos añadidos a $title';
  }

  @override
  String breakdownStepsOnDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0 · se guardan con la tarea';
  }

  @override
  String get focusTitle => 'Foco';

  @override
  String get focusBack => 'Hoy';

  @override
  String focusRange(String range, String length) {
    return '$range · $length';
  }

  @override
  String focusStep(int number, int total) {
    return 'Paso $number de $total';
  }

  @override
  String get focusAllSteps => 'Todos los pasos hechos';

  @override
  String get focusChime => 'Aviso cada 15 min';

  @override
  String get focusDeepWork => 'Trabajo profundo · Foco activado';

  @override
  String get focusDeepWorkAccess => 'Permite que Dottoday active No molestar';

  @override
  String get focusShortcutsTitle =>
      'Activa un modo de concentración con Atajos';

  @override
  String get focusShortcutsBody =>
      'El iPhone y el Mac no dejan que las apps cambien el modo de concentración. En Atajos, crea un atajo con «Empezar a concentrarte» de Dottoday y «Activar modo de concentración», y ejecútalo desde el botón de acción, el centro de control o Siri.';

  @override
  String get focusShortcutsOpen => 'Abrir Atajos';

  @override
  String get focusDeepWorkWeb =>
      'Usa No molestar del ordenador; el navegador no puede cambiarlo';

  @override
  String get focusNextStep => 'Siguiente paso';

  @override
  String get focusBreakThrough =>
      'Los inicios de puntos siguen llegando (urgentes)';

  @override
  String get focusMore => 'Más';

  @override
  String get focusOpenTask => 'Detalles de la tarea';

  @override
  String focusDoneMessage(String title) {
    return '$title hecho';
  }

  @override
  String focusExtendedMessage(String title) {
    return '$title · 15 min más';
  }

  @override
  String get focusOpenHint => 'Abrir foco';

  @override
  String smallestStepTitle(String step, String length) {
    return '¿Solo $step · $length?';
  }

  @override
  String smallestStepTitleShort(String step) {
    return '¿Solo $step?';
  }

  @override
  String get smallestStepStart => 'Empezar';

  @override
  String get unstickPrompt => '¿Qué es lo primerísimo que harías, físicamente?';

  @override
  String get unstickHint => 'p. ej. Abrir la carpeta';

  @override
  String get unstickSave => 'Convertir en el paso 1';

  @override
  String unstickSaved(String title) {
    return 'Paso 1 añadido a $title';
  }

  @override
  String get rebalanceAccept => 'Aceptar plan';

  @override
  String get rebalanceFootnote =>
      'Nada se mueve hasta que aceptes · Deshacer durante 30 s después';

  @override
  String get rebalanceShiftFollowers => 'Desplazar lo siguiente';

  @override
  String get rebalanceAllowShrink => 'Permitir acortar lo opcional';

  @override
  String get rebalancePastWindDown => 'Pasar de la desconexión';

  @override
  String rebalanceRanOver(String title, String duration) {
    return '$title se pasó $duration · aquí hay un plan';
  }

  @override
  String rebalanceLate(String duration) {
    return 'El resto del día $duration más tarde · aquí hay un plan';
  }

  @override
  String rebalanceRunsOver(String title, String duration) {
    return '$title se alarga $duration · aquí hay un plan';
  }

  @override
  String get rebalanceAccepted => 'Plan aceptado';

  @override
  String get calendarMovedTitle => 'Calendario cambiado';

  @override
  String calendarMovedDetail(String title, String time) {
    return '$title pasó a las $time · ¿reajustar?';
  }

  @override
  String get calendarMovedAction => 'Reajustar';

  @override
  String rebalanceMoved(String title, String time) {
    return '$title pasó a las $time · aquí hay un plan';
  }

  @override
  String realityMetaJoin(String text) {
    return '· $text';
  }

  @override
  String realityPlanned(String time) {
    return 'previsto $time';
  }

  @override
  String get realityNotStarted => 'aún sin empezar';

  @override
  String realityTook(String duration) {
    return 'duró $duration';
  }

  @override
  String realityRunning(String duration) {
    return '$duration en curso';
  }

  @override
  String get realityNow => 'ahora';

  @override
  String get realityPlan => 'Plan';

  @override
  String get realityReality => 'Real';

  @override
  String learnUsually(String duration) {
    return 'normalmente $duration';
  }

  @override
  String learnStartsAfter(int minutes) {
    return 'suele empezar ~$minutes min después de lo previsto';
  }

  @override
  String learnStartsBefore(int minutes) {
    return 'suele empezar ~$minutes min antes de lo previsto';
  }

  @override
  String learnInsight(String title, String duration) {
    return '$title suele llevarte $duration · Añadir lo sugerirá';
  }

  @override
  String get learnInsightOk => 'OK';

  @override
  String learnCaption(int total, int done) {
    return 'Tu hilo de la realidad aparece tras unas $total tareas terminadas · $done hasta ahora';
  }

  @override
  String get learnCaptionHide => 'Ocultar hasta mañana';

  @override
  String get learnRealityReady =>
      'La vista de plan y realidad ya está en la cabecera del día';

  @override
  String get realityNothingStartedToday => 'hoy aún no has empezado nada';

  @override
  String learnBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'según las últimas $count veces',
      one: 'según la última vez',
    );
    return '$_temp0 · mediana';
  }

  @override
  String learnEnergyBasedOn(int count) {
    return 'según tus últimas $count tareas exigentes terminadas · cuándo empezaron la mayoría';
  }

  @override
  String learnFromHistory(String value) {
    return '$value, aprendido de tu historial';
  }

  @override
  String get learnExplainHint => 'Muestra cómo se calculó';

  @override
  String get learnReset => 'Restablecer para esta tarea en este dispositivo';

  @override
  String learnResetDone(String title) {
    return 'Aprendizaje de $title restablecido en este dispositivo';
  }

  @override
  String learnResetConfirm(String title) {
    return '¿Olvidar lo aprendido de $title en este dispositivo?';
  }

  @override
  String get learnResetConfirmAction => 'Restablecer';

  @override
  String get learnResetKeep => 'Conservar';

  @override
  String lateUsually(String title, String duration) {
    return '$title suele llevar $duration';
  }

  @override
  String get routinesTitle => 'Rutinas';

  @override
  String get workspacePlan => 'Planificar';

  @override
  String get workspaceCalendarViews => 'Vistas del calendario';

  @override
  String get workspaceDay => 'Día';

  @override
  String get workspaceThreeDays => '3 días';

  @override
  String get workspaceReview => 'Repaso';

  @override
  String get workspaceSearchOrRun => 'Buscar o ejecutar';

  @override
  String get workspaceViewMenu => 'Vista del calendario';

  @override
  String get createTabTask => 'Tarea';

  @override
  String get createTask => 'Crear tarea';

  @override
  String get createTaskShort => 'Crear';

  @override
  String get createNewTask => 'Nueva tarea';

  @override
  String get createMore => 'Más opciones';

  @override
  String get formSteps => 'Pasos';

  @override
  String get formNotesHint => 'Añade notas, enlaces o teléfonos…';

  @override
  String get formNoAlerts => 'Sin avisos';

  @override
  String get formEnergyNone => '—';

  @override
  String get routineDropOnLabel => 'Poner el';

  @override
  String get routineOtherDay => 'Otro día…';

  @override
  String get routineTabHint =>
      'Toca una para ver dónde caen sus pasos. No se añade nada hasta que aceptes.';

  @override
  String get routineEditAll => 'Editar rutinas…';

  @override
  String workspaceTodayCount(int done, int total) {
    return '$done/$total';
  }

  @override
  String get planPanelShow => 'Mostrar el panel Planificar';

  @override
  String get planPanelHide => 'Ocultar el panel Planificar';

  @override
  String get planPanelPin => 'Mantener abierto el panel Planificar';

  @override
  String get planPanelCapture => 'Anotar una tarea';

  @override
  String get planPanelCaptureHint =>
      'Con hora va a la cuadrícula; sin hora espera aquí. Pega una lista para añadir varias.';

  @override
  String get planPanelDumpNote => 'No se añade nada hasta que aceptes';

  @override
  String get routinesSubtitle => 'Trozos de hilo reutilizables';

  @override
  String routineSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String routineSummary(String steps, String duration, String anchor) {
    return '$steps · $duration · $anchor';
  }

  @override
  String get routineStartsWake => 'empieza al despertar';

  @override
  String get routineEndsBed => 'termina en la desconexión';

  @override
  String routineStartsAt(String time) {
    return 'empieza a las $time';
  }

  @override
  String get routineDropToday => 'Poner en hoy';

  @override
  String get routineEdit => 'Editar';

  @override
  String get routineNew => 'Nueva rutina';

  @override
  String get routineNewHint => 'o guarda una selección de cualquier día';

  @override
  String get routineAlarmNote =>
      'El inicio de una rutina suena fuerte, como una alarma';

  @override
  String get routinesEmpty =>
      'Aún no hay rutinas. Elige unas tareas de un día y guárdalas como rutina, o empieza una nueva.';

  @override
  String get routineSaveSelection => 'Guardar como rutina';

  @override
  String get routineName => 'Nombre';

  @override
  String routineSaved(String title) {
    return '«$title» guardada como rutina';
  }

  @override
  String routineDeleted(String title) {
    return '«$title» eliminada';
  }

  @override
  String get routineDelete => 'Eliminar rutina';

  @override
  String get routineEditTitle => 'Editar rutina';

  @override
  String get routineAnchorLabel => 'Cuándo';

  @override
  String get routineAnchorWake => 'Al despertar';

  @override
  String get routineAnchorBed => 'Terminando en la desconexión';

  @override
  String get routineAnchorTime => 'A una hora';

  @override
  String get routineStepsLabel => 'Pasos';

  @override
  String get routineStepHint => 'Nombre del paso';

  @override
  String get routineAddStep => 'Añadir paso';

  @override
  String routineRemoveStep(String title) {
    return 'Quitar $title';
  }

  @override
  String routineMoveUp(String title) {
    return 'Subir $title';
  }

  @override
  String routineStepLength(String title) {
    return 'Duración de $title';
  }

  @override
  String routineMoveDown(String title) {
    return 'Bajar $title';
  }

  @override
  String routineGap(String duration) {
    return '$duration libre';
  }

  @override
  String get routineSave => 'Guardar';

  @override
  String get routineDropTitle => 'Rutina';

  @override
  String routineDropSubtitle(String title, String day, String time) {
    return '$title el $day · desde las $time';
  }

  @override
  String get routineDropAccept => 'Añadir al día';

  @override
  String get routineDropAccepted => 'Rutina añadida';

  @override
  String routineChipLabel(String title) {
    return 'Poner la rutina $title';
  }

  @override
  String get routinesMenu => 'Rutinas…';

  @override
  String get routinesSuggestions => 'Rutinas';

  @override
  String get routineInvalid => 'Pon un nombre a la rutina y al menos un paso';

  @override
  String routinesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rutinas',
      one: '1 rutina',
      zero: 'Sin rutinas',
    );
    return '$_temp0';
  }

  @override
  String routineDropOnDay(String day) {
    return 'Poner en $day';
  }

  @override
  String get routineDropDay => 'Qué día';

  @override
  String get settingsEnergy => 'Sugerencias de energía';

  @override
  String get settingsEnergyDetail =>
      'Sugerir las horas en que sueles terminar las tareas exigentes';

  @override
  String settingsEnergyLocked(int total, int count) {
    return 'Tras $total tareas exigentes terminadas · $count hasta ahora';
  }

  @override
  String settingsEnergyReady(int count) {
    return 'listo: basado en $count tareas terminadas';
  }

  @override
  String get settingsLearning => 'Aprendizaje';

  @override
  String get settingsLearningReality => 'Hilo de la realidad';

  @override
  String settingsLearningRealityPending(int total) {
    return 'Dottoday está aprendiendo cómo van de verdad tus días. Tu hilo de la realidad aparece tras unas $total tareas terminadas.';
  }

  @override
  String get settingsLearningRealityReady =>
      'Listo · Plan / Realidad está en la cabecera de Hoy';

  @override
  String get settingsLearningDurations => 'Duración de las tareas';

  @override
  String settingsLearningDurationsPending(int min) {
    return 'Dottoday está aprendiendo cuánto duran de verdad tus tareas. Cada tarea muestra su duración habitual tras unas $min veces terminada.';
  }

  @override
  String settingsLearningTasksReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Listo para $count tareas',
      one: 'Listo para 1 tarea',
    );
    return '$_temp0';
  }

  @override
  String get settingsLearningSteps => 'Duración de los pasos';

  @override
  String settingsLearningStepsPending(int min) {
    return 'Dottoday está aprendiendo cuánto dura cada paso. El temporizador de un paso usa su duración habitual tras unas $min veces terminado.';
  }

  @override
  String settingsLearningStepsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Listo para $count pasos',
      one: 'Listo para 1 paso',
    );
    return '$_temp0';
  }

  @override
  String settingsLearningProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String settingsLearningProgressLabel(int done, int total) {
    return '$done de $total hasta ahora';
  }

  @override
  String get settingsLearningPrivacy =>
      'El aprendizaje ocurre en tu dispositivo. Tus horas reales de inicio y fin se sincronizan con tu cuenta como el resto de tu plan; los valores aprendidos nunca se suben.';

  @override
  String addEnergyBest(String range) {
    return 'terminas mejor las tareas exigentes $range';
  }

  @override
  String addEnergyTry(String time) {
    return 'Probar $time';
  }

  @override
  String get debugLoadM11Sample => 'Cargar ejemplo M11 (debug)';

  @override
  String get debugM11Loaded => 'Ejemplo M11 cargado';

  @override
  String get proposalOverlaps => 'ya está · se solapa';

  @override
  String get weekReviewTitle => 'Esta semana';

  @override
  String weekReviewDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String weekReviewDotCount(int done, int total) {
    return '$done/$total';
  }

  @override
  String weekReviewDayLabel(String day, int done, int total, String planned) {
    return '$day: $done de $total hechas, $planned planificadas';
  }

  @override
  String weekReviewPlanned(String planned) {
    return '$planned planificadas';
  }

  @override
  String weekReviewPlannedBusiest(String planned) {
    return '$planned · el más ocupado';
  }

  @override
  String weekReviewBusiest(String day) {
    return 'Más ocupado · $day';
  }

  @override
  String weekReviewLightest(String day) {
    return 'Más ligero · $day';
  }

  @override
  String get weekPaceMornings =>
      'Las mañanas fueron casi siempre según el plan.';

  @override
  String get weekPaceAfternoons =>
      'Las tardes fueron casi siempre según el plan.';

  @override
  String get weekPaceAllDone => 'Todo lo que planificaste está hecho.';

  @override
  String get weekPaceQuiet =>
      'Una semana tranquila: no había nada planificado.';

  @override
  String weekLoadBoth(String busiest, String lightest) {
    return 'El $busiest cargó con más; el $lightest respiró.';
  }

  @override
  String weekLoadBusiest(String busiest) {
    return 'El $busiest cargó con más.';
  }

  @override
  String weekCarryAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin terminar · ¿pasarlas a la próxima semana?',
      one: '1 sin terminar · ¿pasarla a la próxima semana?',
    );
    return '$_temp0';
  }

  @override
  String get weekCarryPlace => 'Colocar';

  @override
  String get weekCarryInbox => 'Dejar en la bandeja';

  @override
  String get weekCarryTitle => 'Próxima semana';

  @override
  String weekCarrySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tareas sin terminar, cada una en el primer hueco libre que encaje',
      one: '1 tarea sin terminar, en el primer hueco libre que encaje',
    );
    return '$_temp0';
  }

  @override
  String get weekCarryAccept => 'Colocarlas';

  @override
  String get weekCarryAccepted => 'Colocadas en la próxima semana';

  @override
  String get weekShareTitles => 'Mostrar títulos de tareas';

  @override
  String get weekShareImage => 'Compartir imagen';

  @override
  String weekShareDayTitles(String day, String titles) {
    return '$day · $titles';
  }

  @override
  String get weekReviewNoStreaks => 'Aquí no hay rachas: solo lo que pasó.';

  @override
  String get weekPromptDetail => 'Tu semana en siete puntos';

  @override
  String get weekPromptAction => 'Ver la semana';

  @override
  String get lowEnergyMode => 'Modo baja energía';

  @override
  String get lowEnergyTurnOff => 'Desactivar el modo baja energía';

  @override
  String get settingsLowEnergyDetail =>
      'Hoy solo muestra lo siguiente y los avisos se pausan hasta tu próximo despertar';

  @override
  String lowEnergyCaption(String date) {
    return '$date · Baja energía';
  }

  @override
  String get lowEnergyGreeting => 'Tómatelo con calma';

  @override
  String lowEnergyGreetingName(String name) {
    return 'Tómatelo con calma, $name';
  }

  @override
  String get lowEnergyOn => 'Baja energía · activado';

  @override
  String lowEnergyUntil(String time, String left) {
    return 'hasta las $time · quedan $left';
  }

  @override
  String lowEnergyAt(String time) {
    return 'a las $time';
  }

  @override
  String get lowEnergyNotToday => 'Hoy no';

  @override
  String lowEnergyMovedTomorrow(String title) {
    return '$title pasada a mañana';
  }

  @override
  String lowEnergySkipped(String title) {
    return '$title omitida por hoy';
  }

  @override
  String lowEnergyLater(int count) {
    return 'Más tarde · $count';
  }

  @override
  String get lowEnergyShowLater => 'Mostrar lo de más tarde';

  @override
  String get lowEnergyHideLater => 'Ocultar lo de más tarde';

  @override
  String get lowEnergyPropose => '¿Pasar todo lo opcional a mañana?';

  @override
  String get lowEnergyProposeAction => 'Proponer';

  @override
  String get lowEnergyNudgesOff =>
      'Los avisos están apagados hasta el despertar de mañana';

  @override
  String get lowEnergyNothing => 'Nada más por hoy. Descansa.';

  @override
  String get lowEnergyProposalTitle => 'Mañana';

  @override
  String lowEnergyProposalSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tareas opcionales, cada una en el primer hueco libre de mañana',
      one: '1 tarea opcional, en el primer hueco libre de mañana',
    );
    return '$_temp0';
  }

  @override
  String get lowEnergyProposalAccept => 'Moverlas';

  @override
  String get lowEnergyProposalAccepted => 'Pasadas a mañana';

  @override
  String get journalTitle => 'Días pasados';

  @override
  String get journalEntryDetail => 'Cada día que planificaste, tal como fue';

  @override
  String get journalSearchHint => '¿Cuándo fue la última vez que…?';

  @override
  String journalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días en los últimos 12 meses',
      one: '1 día en los últimos 12 meses',
    );
    return '$_temp0';
  }

  @override
  String journalLast(String date, int ago, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      ago,
      locale: localeName,
      other: 'hace $ago días',
      one: 'ayer',
    );
    String _temp1 = intl.Intl.pluralLogic(
      ago,
      locale: localeName,
      other: 'hace $ago días',
      one: 'ayer',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Última vez: $date · $_temp0 · $count días',
      one: 'Última vez: $date · $_temp1 · una vez',
    );
    return '$_temp2';
  }

  @override
  String journalNoMatch(String query) {
    return 'Nada en los últimos 12 meses coincide con «$query»';
  }

  @override
  String get journalEmpty =>
      'Aún no hay días pasados. Los días que planifiques aparecerán aquí al terminar.';

  @override
  String journalDayLabel(String date, String summary) {
    return '$date, $summary. Abrir el día';
  }

  @override
  String journalMatch(String title, String time) {
    return '$title · $time';
  }

  @override
  String get journalStripTitle => 'Franja del año';

  @override
  String journalStripLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu año en puntos: $count días planificados',
      one: 'Tu año en puntos: 1 día planificado',
    );
    return '$_temp0';
  }

  @override
  String get dumpTitle => 'Vaciar la mente';

  @override
  String get dumpHint => 'Todo lo que tienes en mente, una cosa por línea';

  @override
  String get dumpPlan => 'Planificar';

  @override
  String get dumpNothing =>
      'Aún no hay nada que planificar. Escribe una cosa por línea.';

  @override
  String dumpSubtitle(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas $day, en el primer hueco libre',
      one: '1 tarea $day, en el primer hueco libre',
    );
    return '$_temp0';
  }

  @override
  String get dumpAccepted => 'Añadido desde tu lista';

  @override
  String get dumpEarlier => 'Listas anteriores';

  @override
  String get dumpSearch => 'Buscar en listas anteriores';

  @override
  String get dumpUseAgain => 'Usar de nuevo';

  @override
  String get proposalToInbox => 'sin hueco · a la bandeja';

  @override
  String get releaseNotes100 =>
      'Ver el tiempo: tu próximo punto en la pantalla de bloqueo, widgets, la barra de menús del Mac y Siri, y alarmas que suenan de verdad.\nEmpezar: divide una tarea en pasos pequeños, céntrate en un punto y recibe ayuda suave cuando algo no arranca.\nMantener el control: Reequilibrar muestra un plan antes de mover nada; Plan / Realidad muestra cómo fue el día de verdad.\nRutinas, sugerencias de energía y duraciones aprendidas de tus propios días, en tu dispositivo.\nEsta semana en siete puntos, Días pasados para mirar atrás y el modo baja energía para los días difíciles. Sin nada que mantener.\nComparte una página o una nota a Dottoday desde cualquier app, o vacía la mente con Vaciar la mente.';

  @override
  String get privacyAiAppleOffIos =>
      'Activa Apple Intelligence en Ajustes del iPhone › Apple Intelligence y Siri. Dottoday la usará automáticamente.';

  @override
  String get privacyAiAppleOffMac =>
      'Activa Apple Intelligence en Ajustes del Sistema › Apple Intelligence y Siri. Dottoday la usará automáticamente.';

  @override
  String get privacyAiAppleDownloading =>
      'Apple Intelligence se está preparando en este dispositivo. Puede tardar un rato.';

  @override
  String get privacyAiGoogleDownloadable =>
      'Gemini Nano se puede descargar en este teléfono; se descarga en segundo plano.';

  @override
  String get privacyAiGoogleDownloading =>
      'Gemini Nano se está descargando en este teléfono. Dottoday lo usará en cuanto esté listo.';

  @override
  String get privacyAiChromeDownloadable =>
      'Este navegador puede descargar su modelo de IA integrado. Dottoday lo usará en cuanto esté.';

  @override
  String get privacyAiChromeDownloading =>
      'Este navegador está descargando su modelo de IA integrado. Dottoday lo usará en cuanto esté listo.';

  @override
  String get privacyAiNotEligible =>
      'Este dispositivo no puede ejecutar el modelo integrado. Dottoday usa tu historial y reglas sencillas.';

  @override
  String get privacyAiOpenSettings => 'Abrir Ajustes';

  @override
  String get privacyAiOpenSettingsIos =>
      'Abre la página de Dottoday en Ajustes. Apple no permite que las apps abran Apple Intelligence directamente: vuelve a Ajustes y luego a Apple Intelligence y Siri.';

  @override
  String get thinkingOriginRules => 'reglas sencillas';

  @override
  String get thinkingHintLead => 'Hecho con reglas sencillas';

  @override
  String get thinkingHintApple =>
      'Activa Apple Intelligence para planes más inteligentes';

  @override
  String get thinkingHintAppleReady =>
      'Apple Intelligence se está preparando para planes más inteligentes';

  @override
  String get thinkingHintGoogle =>
      'Gemini Nano hará planes más inteligentes cuando esté en este teléfono';

  @override
  String get thinkingHintChrome =>
      'La IA integrada de tu navegador hará planes más inteligentes cuando esté lista';

  @override
  String get thinkingHintDismiss => 'No volver a mostrar';

  @override
  String get dumpPlansApple =>
      'Planifica con Apple Intelligence en este dispositivo';

  @override
  String get dumpPlansGoogle => 'Planifica con Gemini Nano en este teléfono';

  @override
  String get dumpPlansChrome =>
      'Planifica con la IA integrada de tu navegador, en este dispositivo';

  @override
  String get dumpPlansRules => 'Planifica con reglas sencillas';

  @override
  String get releaseNotes110 =>
      'Dilo: toca el micrófono en «Vaciar la mente» y di lo que tienes en la cabeza — haz una pausa, o di «siguiente», para empezar una tarea nueva. El micrófono también está en las notas de una tarea. Tus palabras se convierten en texto en este dispositivo y no se envían a ningún sitio.\nPregunta a Siri: en el iPhone, Ajustes › Siri y atajos muestra las cinco cosas que puedes pedir, como «Qué sigue en Dottoday».\nSabe quién planifica: Ajustes › Privacidad dice si Apple Intelligence, Gemini Nano o la IA integrada de tu navegador ayuda en este dispositivo, y cómo activarla. Los planes hechos con reglas sencillas ahora lo indican.';

  @override
  String statusHintJoin(String lead, String action) {
    return '$lead · $action';
  }

  @override
  String get settingsSiri => 'Siri y atajos';

  @override
  String get settingsSiriDetail => 'Pregunta a Siri por tu día';

  @override
  String get siriIntro =>
      'Siri puede añadir una tarea, decirte qué sigue y ayudarte con la tarea en curso, sin abrir Dottoday.';

  @override
  String get siriHowTo =>
      'Di «Oye Siri» o mantén pulsado el botón lateral y di una frase.';

  @override
  String get siriPhrasesCaption => 'Lo que puedes decir';

  @override
  String get siriPhraseAdd => 'Añadir una tarea en Dottoday';

  @override
  String get siriPhraseAddDetail =>
      'Siri pregunta qué añadir. Si dices una hora, va a tu día; si no, a la bandeja de entrada.';

  @override
  String get siriPhraseNext => 'Qué sigue en Dottoday';

  @override
  String get siriPhraseNextDetail =>
      'Siri dice qué toca ahora o qué viene después.';

  @override
  String get siriPhraseDone => 'Marcar mi tarea como hecha en Dottoday';

  @override
  String get siriPhraseDoneDetail => 'Marca la tarea en curso.';

  @override
  String get siriPhrasePlus15 => 'Dar 15 minutos más a mi tarea en Dottoday';

  @override
  String get siriPhrasePlus15Detail => 'Da 15 minutos más a la tarea en curso.';

  @override
  String get siriPhraseFocus => 'Empezar a concentrarme en Dottoday';

  @override
  String get siriPhraseFocusDetail =>
      'Abre el modo concentración en la tarea en curso.';

  @override
  String get siriShortcutsCaption => 'Atajos';

  @override
  String get siriShortcutsBody =>
      'Las mismas cinco acciones están en la app Atajos, listas para el botón de acción, el centro de control o tu pantalla de inicio.';

  @override
  String get siriOpenShortcuts => 'Abrir Atajos';

  @override
  String get siriTipTitle => 'Pregunta a Siri «Qué sigue en Dottoday»';

  @override
  String get siriTipShow => 'Muéstrame';

  @override
  String get tipDismiss => 'No volver a mostrar';

  @override
  String get onboardingSiriLine =>
      'También puedes preguntar a Siri «Qué sigue en Dottoday».';

  @override
  String get dictationCommand => 'siguiente';

  @override
  String get micDictate => 'Dictar';

  @override
  String get micStop => 'Detener el dictado';

  @override
  String get micDenied => 'El micrófono está desactivado para Dottoday';

  @override
  String get failureSpeech =>
      'El dictado se ha detenido. Toca el micrófono para seguir.';

  @override
  String get micRationaleTitle => '¿Usar el micrófono?';

  @override
  String get micRationaleBody =>
      'Dottoday solo escucha mientras el botón del micrófono está activado, para convertir tus palabras en texto en este dispositivo.';

  @override
  String get micRationaleContinue => 'Continuar';

  @override
  String get dumpListening =>
      'Haz una pausa, o di «siguiente», para empezar una tarea nueva.';

  @override
  String get dumpHintMic => 'Escribe o toca el micrófono. Una cosa por línea.';

  @override
  String get dumpMicTipTitle => 'Dicta tu lista';

  @override
  String get dumpMicTipBody =>
      'Haz una pausa, o di «siguiente», entre una cosa y otra. «Llamar al dentista … siguiente … comprar leche» se convierte en dos líneas.';

  @override
  String get layoutShowEverything => 'Mostrar todo';

  @override
  String get layoutShowLess => 'Mostrar menos';

  @override
  String get layoutRow => 'Vista';

  @override
  String get layoutMinimal => 'Mínima';

  @override
  String get layoutFull => 'Completa';

  @override
  String laterRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Más tarde · $count',
      zero: 'Más tarde',
    );
    return '$_temp0';
  }

  @override
  String laterRowLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Más tarde, $count tareas en espera',
      one: 'Más tarde, 1 tarea en espera',
      zero: 'Más tarde, nada en espera',
    );
    return '$_temp0';
  }

  @override
  String get moreOptions => 'Más';

  @override
  String get sheetLater => 'Más tarde';

  @override
  String get sheetDelete => 'Eliminar';

  @override
  String get settingsEverythingElse => 'Todo lo demás…';

  @override
  String get settingsRemindDotStarts => 'Avisarme cuando empiece un punto';

  @override
  String get settingsAccountAndSync => 'Cuenta y sincronización';

  @override
  String addWhenChip(String time) {
    return 'A las $time';
  }

  @override
  String get onboardingLayoutTitle => '¿Cuánto quieres ver?';

  @override
  String get onboardingLayoutBody =>
      'Puedes cambiarlo cuando quieras, arriba en Ajustes.';

  @override
  String get onboardingLayoutMinimalTitle => 'Solo el siguiente punto';

  @override
  String get onboardingLayoutMinimalBody =>
      'Lo de ahora y lo siguiente. Añadir, hacer, hecho. Nada que configurar.';

  @override
  String get onboardingLayoutFullTitle => 'El planificador completo';

  @override
  String get onboardingLayoutFullBody =>
      'El hilo entero, la semana y el mes, rutinas, repasos, widgets y todos los ajustes.';

  @override
  String get onboardingFirstTaskTitle => '¿Qué es una cosa para hoy?';

  @override
  String get onboardingFirstTaskBody =>
      'Escríbelo como lo dirías, por ejemplo «llamar a Sam 18:00». Va a tu hilo.';

  @override
  String get onboardingFirstTaskAdd => 'Ponerlo en hoy';

  @override
  String get hintRoutines => '¿Guardar esto como tu mañana?';

  @override
  String get hintBreakDown => '¿Dividirlo en pasos?';

  @override
  String get hintWidget =>
      '¿Quieres el siguiente punto también en tu pantalla de inicio?';

  @override
  String get hintWidgetHow =>
      'Añade el widget de Dottoday desde la lista de widgets de tu pantalla de inicio.';

  @override
  String get hintWeek => '¿Ver tu semana como siete puntos?';

  @override
  String get hintLearned =>
      'Dottoday puede rellenar las duraciones según lo que de verdad tardan las cosas.';

  @override
  String get hintShowMe => 'Muéstramelo';

  @override
  String get settingsWakeUpAlarm => 'Alarma al despertar';

  @override
  String get settingsWakeUpAlarmDetail =>
      'Suena como una alarma al despertar los días que tienes planificados';

  @override
  String get wakeUpTierAlarm => 'El despertador suena como una alarma.';

  @override
  String get wakeUpTierTimeSensitive =>
      'El despertar suena como una notificación urgente.';

  @override
  String get wakeUpTierTimeSensitiveDetail =>
      'Atraviesa los modos Concentración. El modo silencio aún la silencia.';

  @override
  String get wakeUpTierFsiRevoked =>
      'El despertar puede ocupar la pantalla como una alarma. Android necesita que lo permitas.';

  @override
  String get wakeUpTierNoPermission =>
      'El despertar no puede sonar mientras las notificaciones estén desactivadas.';

  @override
  String get wakeUpTierNotAPhone =>
      'Las alarmas al despertar suenan en tu teléfono.';

  @override
  String get notifWakeUpTitle => 'Despertar';

  @override
  String notifWakeUpFirst(String title, String time) {
    return 'Primero: $title a las $time';
  }

  @override
  String get notifWakeUpBody => 'Buenos días.';

  @override
  String get settingsWakeUpOptions => 'Opciones del despertar';

  @override
  String get wakeUpFixUpdate => 'Cómo actualizar';

  @override
  String get wakeUpMoreOptions => 'Más opciones';

  @override
  String get wakeUpRamp => 'Subida de volumen';

  @override
  String get wakeUpRampOff => 'Desactivada';

  @override
  String get wakeUpSnooze => 'Posponer';

  @override
  String get wakeUpSnoozeLength => 'Duración';

  @override
  String get wakeUpSnoozeLimit => 'Máximo de veces';

  @override
  String get wakeUpSnoozeNoLimit => 'Sin límite';

  @override
  String get wakeUpSnoozeRow => 'Posponer';

  @override
  String get wakeUpSoundRow => 'Sonido de la alarma';

  @override
  String get wakeUpStop => 'Ya estoy en pie';

  @override
  String get wakeUpTestLookHere =>
      'Si no sonó, la línea de arriba dice qué lo impide.';

  @override
  String get wakeUpTierAlarmsOff =>
      'El despertar puede sonar como una alarma, pero las alarmas están desactivadas para Dottoday en Ajustes.';

  @override
  String get wakeUpTierNeedsUpdate =>
      'Tu iPhone aún no puede hacer sonar el despertar como una alarma. Necesita iOS 26.';

  @override
  String get wakeUpVary => 'Variar el sonido';

  @override
  String get wakeUpVaryDetail =>
      'Un sonido de alarma distinto cada día, para oírlo bien.';

  @override
  String wakeUpRampSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String wakeUpSnoozeTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'Una vez',
    );
    return '$_temp0';
  }

  @override
  String get wakeUpCardFirst => 'Primero';

  @override
  String get wakeUpCardNext => 'Después';

  @override
  String get wakeUpCardShift => '¿Mover el resto?';

  @override
  String get wakeUpCardStart => 'Empezar el día';

  @override
  String get wakeUpCardLater => 'Más tarde';

  @override
  String get wakeUpCardEmpty => 'Aún no hay nada planificado';

  @override
  String get wakeUpCardPlan => 'Planificar hoy';

  @override
  String get wakeUpCardShowDay => 'Ver mi día';

  @override
  String get wakeUpCardCaption => 'Tarjeta de la mañana';

  @override
  String get wakeUpCardRow => 'Tarjeta de la mañana';

  @override
  String get wakeUpCardRowDetail => 'Tu día en una pantalla al levantarte';

  @override
  String get wakeUpCardOnOpenRow => 'Mostrarla al abrir la app por primera vez';

  @override
  String get wakeUpCardCalendarRow => 'Calendario en la tarjeta';

  @override
  String get wakeUpCardInboxRow => 'Bandeja de entrada en la tarjeta';

  @override
  String get wakeUpLateOfferRow =>
      'Ofrecer mover el día si me levanto después de lo previsto';

  @override
  String get wakeUpLateOfferAfterRow => 'Ofrecer después de';

  @override
  String wakeUpCardGreeting(String date) {
    return 'Buenos días. $date.';
  }

  @override
  String wakeUpCardPlanned(int count, String time) {
    return '$count planificadas · termina a las $time';
  }

  @override
  String wakeUpCardFirstStep(String step, String length) {
    return 'primero: $step · $length';
  }

  @override
  String wakeUpCardFirstStepShort(String step) {
    return 'primero: $step';
  }

  @override
  String wakeUpCardCalendar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos hoy',
      one: '1 evento hoy',
    );
    return '$_temp0';
  }

  @override
  String wakeUpCardInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en la bandeja de entrada',
      one: '1 en la bandeja de entrada',
    );
    return '$_temp0';
  }

  @override
  String wakeUpCardLate(int min) {
    return 'Te levantas $min min después de lo previsto.';
  }

  @override
  String healthLastWakeUp(String rang, String up) {
    return 'Último despertar: sonó a las $rang, en pie a las $up';
  }

  @override
  String healthLastWakeUpUp(String up) {
    return 'Último despertar: en pie a las $up';
  }

  @override
  String healthLastWakeUpRang(String rang) {
    return 'Último despertar: sonó a las $rang';
  }

  @override
  String get wakeUpCheckBody => 'Toca para empezar.';

  @override
  String get wakeUpCheckCaption => 'Comprobar que he empezado';

  @override
  String get wakeUpCheckRow => 'Comprobar que he empezado';

  @override
  String get wakeUpCheckRowDetail =>
      'Un aviso si nada ha empezado unos minutos después de levantarme';

  @override
  String get wakeUpCheckAfterRow => 'Comprobar después de';

  @override
  String get wakeUpCheckAsRow => 'Como';

  @override
  String get wakeUpCheckGentle => 'Aviso suave';

  @override
  String get wakeUpCheckAlarm => 'Alarma';

  @override
  String wakeUpCheckStart(String title) {
    return '¿Empezar $title?';
  }

  @override
  String get settingsSleepTarget => 'Objetivo de sueño';

  @override
  String get settingsSleepTargetOff => 'Desactivado';

  @override
  String get settingsSleepTargetDetail =>
      'La desconexión se adelanta antes de una mañana temprana';

  @override
  String get settingsShowNight => 'Mostrar la noche en el punto del día';

  @override
  String get reviewSleepOffer =>
      'Novedad: dile a Dottoday cuánto quieres dormir y la desconexión se adelantará antes de un despertar temprano.';

  @override
  String get reviewSleepOfferSet => 'Fijar';

  @override
  String get reviewSleepOfferLater => 'No, gracias';

  @override
  String nightLabel(String length) {
    return 'Noche · $length';
  }

  @override
  String reviewNightUntil(String length, String time) {
    return '$length hasta despertar a las $time';
  }

  @override
  String reviewNightIfNow(String length) {
    return '$length si desconectas ahora';
  }

  @override
  String notifWindDownNudge(String length, String title, String time) {
    return 'Desconecta ahora: $length antes de $title a las $time.';
  }

  @override
  String notifWindDownNudgeNoDot(String length, String time) {
    return 'Desconecta ahora: $length antes de las $time.';
  }

  @override
  String timeNextDay(String time) {
    return '$time, al día siguiente';
  }

  @override
  String get settingsAlarmSoundsOn => 'La alarma suena en';

  @override
  String get deviceIphone => 'iPhone';

  @override
  String get deviceIpad => 'iPad';

  @override
  String get deviceAndroidPhone => 'Teléfono Android';

  @override
  String get deviceAndroidTablet => 'Tablet Android';

  @override
  String deviceThis(String device) {
    return 'Este dispositivo ($device)';
  }

  @override
  String get alarmDeviceReady => 'Listo';

  @override
  String alarmDeviceReadyAt(String time) {
    return 'Listo · confirmado a las $time';
  }

  @override
  String get alarmDeviceWaiting => 'Esperando sincronización';

  @override
  String get alarmDeviceAlarmsOff => 'Alarmas desactivadas en ese dispositivo';

  @override
  String get alarmDeviceNone => 'Ningún dispositivo suena';

  @override
  String get alarmDeviceOffline => 'Sin conexión';

  @override
  String get deviceMac => 'Mac';

  @override
  String get deviceWeb => 'Navegador web';

  @override
  String settingsWindDownFrom(String time, String wake) {
    return '$time · según mañana $wake';
  }

  @override
  String todayWindDownFooter(String start, String windDown) {
    return 'Mañana empieza a las $start → desconexión a las $windDown';
  }

  @override
  String onboardingDayAsleep(String length) {
    return '$length de sueño';
  }

  @override
  String get sleepLess => 'Menos sueño';

  @override
  String get sleepMore => 'Más sueño';

  @override
  String get releaseNotes120 =>
      'Alarma al despertar: actívala en Ajustes › Tu día › Despertar y Desconexión (en Mínima, en los propios Ajustes) y tu hora de despertar suena los días que tienes planificados — como una alarma en Android y en iPhones con iOS 26, como notificación urgente en iPhones anteriores. Elige su sonido y posponer en Sonido y posponer, con una alarma de prueba. Nada suena hasta que la actives.\nSonidos: 48 sonidos de recordatorio que combinan bien. Elige uno para todas tus tareas o da a una tarea el suyo; tu primera tarea del día suena con tu sonido de inicio.\nSolo el siguiente punto: un diseño mínimo que puedes elegir cuando quieras, sin perder nada. Hoy muestra tu hilo, la fecha y un menú.\nArrastra una tarea a cualquier parte del día, incluso encima de otra: las tareas que se solapan hacen un pequeño nudo en el hilo.\nLa hora de dormir ahora es Desconexión. Los dos extremos de tu día son puntos, un sol y una luna; toca uno para cambiar su hora.\nLos iconos se rellenan solos: escribe «Gimnasio» y la tarea recibe una mancuerna, entre 524 iconos.\nLa noche: dile a Dottoday cuánto quieres dormir y la desconexión se adelanta antes de una mañana temprana. El punto del día muestra la noche, y el repaso de la desconexión empieza por ella.\nTu mañana en una tarjeta: detén el despertar y la tarjeta muestra tu día y lo empieza con un toque, con un aviso suave si nada ha empezado. Las misiones se aseguran de que estés en pie: unos pasos, una luz, Respirar o elegir lo importante de hoy.\nLo importante de hoy: elige lo que más importa y su punto lleva un anillo, en Hoy, la tarjeta y tus widgets.';

  @override
  String get settingsMissions => 'Misiones';

  @override
  String get missionModeOff => 'Desactivadas';

  @override
  String get missionModeWhenAsked => 'Solo cuando lo pida';

  @override
  String get missionModeAfterSnooze => 'Solo tras posponer';

  @override
  String get missionModeChosenDays => 'Solo los días elegidos';

  @override
  String get missionModeAlways => 'Siempre';

  @override
  String get settingsMissionDays => 'Días';

  @override
  String get settingsMission => 'Misión';

  @override
  String get missionStandUp => 'Levantarse';

  @override
  String get missionWalk => 'Caminar';

  @override
  String get missionLight => 'Luz';

  @override
  String get missionBreathe => 'Respirar';

  @override
  String get missionCatchDot => 'Atrapa el punto';

  @override
  String get missionOneThing => 'Elige lo único de hoy';

  @override
  String get missionOnScreenNote => 'Te despierta, no te levanta';

  @override
  String get settingsMissionSteps => 'Pasos';

  @override
  String get settingsMissionBackup => 'Misión de reserva';

  @override
  String get missionBackupNone => 'Ninguna';

  @override
  String get settingsMissionSkipOffer =>
      'Ofrecer desactivar las misiones tras varios saltos';

  @override
  String get missionNeedsAlarm => 'Necesita un despertador de nivel alarma';

  @override
  String get missionSensorMissing => 'Este teléfono no tiene sensor para ello';

  @override
  String get missionSensorDenied =>
      'Permite el acceso en los ajustes del teléfono para usarla';

  @override
  String get missionOneThingNeeds => 'Necesita al menos dos puntos ese día.';

  @override
  String get missionLineStandUp => 'Levántate y muévete';

  @override
  String missionLineWalk(int count) {
    return 'Camina $count pasos';
  }

  @override
  String get missionLineLight => 'Enciende una luz';

  @override
  String get missionLineBreathe => 'Respira con el anillo';

  @override
  String missionLineCatchDot(int count) {
    return 'Atrapa el punto $count veces';
  }

  @override
  String missionStepsProgress(int done, int target) {
    return '$done de $target pasos';
  }

  @override
  String missionHoldProgress(int done, int target) {
    return '$done de $target s';
  }

  @override
  String get missionLightDark => 'Aún demasiado oscuro';

  @override
  String get missionLightBright => 'Suficiente luz, déjala encendida';

  @override
  String get missionUprightHint => 'Sostén el teléfono en vertical y muévete';

  @override
  String get missionBreatheHold => 'Mantén';

  @override
  String get missionBreatheLetGo => 'Suelta';

  @override
  String missionBreathCount(int done, int total) {
    return 'Respiración $done de $total';
  }

  @override
  String get missionCatchTap => 'Toca el círculo azul';

  @override
  String missionCatchCount(int done, int total) {
    return '$done de $total';
  }

  @override
  String get missionCantNow => 'Ahora no puedo';

  @override
  String get missionCantNowHint => 'Mantén 5 segundos';

  @override
  String get missionOffOffer =>
      'Últimamente las misiones parecen estorbar. ¿Desactivarlas?';

  @override
  String get missionOffOfferTurnOff => 'Desactivar';

  @override
  String get missionOffOfferKeep => 'Mantenerlas';

  @override
  String rowOneThing(String label) {
    return '$label, lo único de hoy';
  }

  @override
  String get oneThingMeta => 'Lo único de hoy';

  @override
  String oneThingMetaJoin(String meta) {
    return '$meta · Lo único de hoy';
  }

  @override
  String get oneThingAsk => '¿Qué importa más hoy?';

  @override
  String get oneThingEveryAnswer => 'Toca una. Cualquier respuesta vale.';

  @override
  String get oneThingToday => 'HOY';

  @override
  String get oneThingInbox => 'BANDEJA DE ENTRADA';

  @override
  String get oneThingMenu => 'Elegir lo único de hoy…';

  @override
  String get oneThingNothing =>
      'Aún no hay nada que elegir. Planea uno o dos puntos primero.';

  @override
  String get oneThingInInbox => 'en tu bandeja de entrada';

  @override
  String get tomorrowMatters => 'Mañana importa: asegúrate de que me levante';

  @override
  String get tomorrowMattersBreathe =>
      'Mañana aún no hay nada que elegir; se usará Respirar.';

  @override
  String get makeSureUpTitle => 'Asegúrate de que esté despierto para esto';

  @override
  String get makeSureUpDetail =>
      'Si es el primer punto del día, esa mañana tiene misión';

  @override
  String get wakeUpRotationTitle => 'Sonidos que alternan';

  @override
  String wakeUpRotationDetail(int min, int max) {
    return 'Elige de $min a $max. Suena uno cada mañana, por turnos.';
  }

  @override
  String get healthWakeUpDnd => 'No molestar silencia tu alarma de Wake Up';

  @override
  String get healthWakeUpDndDetail =>
      'Permite las alarmas en No molestar para que suene.';

  @override
  String get healthWakeUpBattery =>
      'El ahorro de batería puede frenar tu alarma de Wake Up';

  @override
  String get healthWakeUpBatteryDetail =>
      'Deja que Dottoday funcione sin límites de batería para que esté lista tras reiniciar.';

  @override
  String windDownLearnOffer(int usual, int more) {
    return 'Sueles levantarte ~$usual min después de Wake Up. ¿Adelantar Wind Down $more min?';
  }

  @override
  String get windDownLearnMove => 'Adelantar';

  @override
  String get windDownLearnKeep => 'Dejarlo';

  @override
  String get settingsWindDownLearn =>
      'Proponer mover Wind Down según cuándo me levanto';

  @override
  String startNudgeTitle(String title) {
    return '¿Empezar $title?';
  }

  @override
  String get startNudgeBody => 'Toca Empezar cuando quieras.';

  @override
  String get settingsStartNudge => 'Preguntar si un punto no ha empezado';

  @override
  String get settingsStartNudgeDetail =>
      '10 minutos después de su inicio, un aviso suave: «¿Empezar Correr?»';

  @override
  String get wakeUpDiscoveryPromise =>
      'Nuevo: el despertar puede sonar como una alarma, y tu mañana empieza con una tarjeta que muestra tu día.';

  @override
  String get wakeUpDiscoveryTurnOn => 'Activar';

  @override
  String get wakeUpDiscoveryLater => 'Más tarde';

  @override
  String get wakeUpSeeHowItWorks => 'Ver cómo funciona';

  @override
  String get wakeUpHowItWorks => 'Cómo funciona';

  @override
  String get wakeUpExplainRings =>
      'El despertar suena al empezar tu día, como una alarma si tu teléfono lo permite.';

  @override
  String get wakeUpExplainCard =>
      'Cuando lo detienes, una tarjeta muestra tu día y lo empieza con un toque.';

  @override
  String get wakeUpExplainCheck =>
      'Si nada ha empezado unos minutos después, un aviso suave pregunta.';

  @override
  String get wakeUpExplainOff =>
      'Cada uno tiene su interruptor en Ajustes › Tu día › Despertar y Desconexión › Opciones del despertar.';

  @override
  String get wakeUpDiscoveryStartDay =>
      'Toca cuando estés en pie: el hilo de tu día empieza aquí.';

  @override
  String get wakeUpDiscoveryShift =>
      'Esto mueve lo que queda; nada cambia hasta que lo aceptes.';

  @override
  String wakeUpDiscoveryCheckBody(String body) {
    return '$body Puedes cambiarlo o desactivarlo en Ajustes › Despertar.';
  }

  @override
  String get wakeUpDiscoveryMissionOffer =>
      'Últimamente las mañanas empiezan un rato después de la alarma. ¿Un paseo corto o una luz para apagarla?';

  @override
  String get wakeUpDesktopNote =>
      'Esto suena en tu teléfono. Cámbialo allí o aquí; se sincroniza.';

  @override
  String get helpWakeUpQ => '¿Cómo funciona el despertar?';

  @override
  String get wakeUpTierExactOff =>
      'Por ahora el despertar suena como una notificación, que No molestar y el modo silencio pueden callar. Permite «Alarmas y recordatorios» para que suene como una alarma.';

  @override
  String get wakeUpDiscoveryTierGained =>
      'Tu teléfono ya puede hacer sonar el despertar de Dottoday como una alarma. ¿Activarlo?';

  @override
  String get accountContinue => 'Continuar';

  @override
  String get accountSignOutTitle => '¿Cerrar sesión?';

  @override
  String get accountSignOutSyncedBody =>
      'Tus tareas y ajustes quedan ocultos en este dispositivo hasta que vuelvas a iniciar sesión. Todo está sincronizado con tu cuenta.';

  @override
  String accountSignOutPendingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios aún no se han sincronizado',
      one: '1 cambio aún no se ha sincronizado',
      zero: 'La sincronización aún no está confirmada',
    );
    return '$_temp0';
  }

  @override
  String accountSignOutPendingBody(int count, String email) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Están guardados en este dispositivo para $email y aún no han llegado a tu cuenta. Se podrán sincronizar cuando vuelvas a iniciar sesión con esta cuenta.',
      one:
          'Está guardado en este dispositivo para $email y aún no ha llegado a tu cuenta. Se podrá sincronizar cuando vuelvas a iniciar sesión con esta cuenta.',
      zero:
          'Dottoday aún no ha confirmado que todo haya llegado a tu cuenta. Lo que falte está guardado en este dispositivo para $email y se podrá sincronizar cuando vuelvas a iniciar sesión con esta cuenta.',
    );
    return '$_temp0';
  }

  @override
  String get accountSignOutIsolation =>
      'Hasta entonces, nadie más que use Dottoday en este dispositivo puede verlos.';

  @override
  String get accountSignOutKeptHere =>
      'Se quedan en este dispositivo, en esta cuenta.';

  @override
  String get accountStaySignedIn => 'Mantener la sesión';

  @override
  String get accountStaySignedInHint =>
      'Dottoday intentará sincronizarlos ahora.';

  @override
  String get accountSignOutKeep => 'Cerrar sesión y guardarlos aquí';

  @override
  String get accountSignOutEscHint =>
      'Esc cancela y no inicia nada. «Mantener la sesión» intenta sincronizar ahora.';

  @override
  String get signedOutTitle => 'Has cerrado sesión';

  @override
  String get signedOutBody =>
      'Tus tareas se quedan en este dispositivo, en tu cuenta. Vuelven cuando inicies sesión de nuevo con la misma cuenta.';

  @override
  String get signedOutSignIn => 'Iniciar sesión';

  @override
  String get signedOutUseWithout => 'Usar sin cuenta';

  @override
  String get signedOutUseWithoutHint =>
      'Abre el plan de este dispositivo sin cuenta. Cualquiera que use este dispositivo sin cuenta puede verlo.';

  @override
  String get settingsChoiceTitle => '¿Qué ajustes debe usar Dottoday?';

  @override
  String get settingsChoiceBody =>
      'Tu cuenta ya tiene ajustes. Este dispositivo tenía otros antes de iniciar sesión. Tus tareas no se eliminarán.';

  @override
  String get settingsChoiceLegend => 'Ajustes que se usarán';

  @override
  String get settingsChoiceAccount => 'Los ajustes de tu cuenta';

  @override
  String get settingsChoiceDevice => 'Los ajustes de este dispositivo';

  @override
  String get settingsChoiceTimeZone => 'Zona horaria';

  @override
  String get settingsChoiceYourDay => 'Tu día';

  @override
  String settingsChoiceRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get settingsChoiceOnlyDiffer =>
      'Solo se muestran los ajustes que son distintos.';

  @override
  String get settingsChoiceLater => 'Decidir más tarde';

  @override
  String get settingsChoiceLaterHint =>
      'Hasta que elijas, se quedan los ajustes de tu cuenta. Puedes elegir en Ajustes › Cuenta.';

  @override
  String get accountChooseSettings => 'Elegir ajustes';

  @override
  String get accountChooseSettingsBody =>
      'Este dispositivo tenía otros ajustes cuando iniciaste sesión.';

  @override
  String get guestWorkTitle =>
      'Este dispositivo tiene tareas creadas sin cuenta';

  @override
  String guestWorkBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se crearon $count tareas aquí sin cuenta desde que se cerró sesión por última vez en este dispositivo. No están en ninguna cuenta y pueden ser de otra persona.',
      one:
          'Se creó 1 tarea aquí sin cuenta desde que se cerró sesión por última vez en este dispositivo. No está en ninguna cuenta y puede ser de otra persona.',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkLegend => 'Qué pasa con estas tareas';

  @override
  String get guestWorkKeep => 'Empezar con las tareas de tu cuenta';

  @override
  String guestWorkKeepBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estas $count tareas se quedan en este dispositivo, separadas de tu cuenta. Quien lo use sin cuenta aún puede verlas.',
      one:
          'Esta tarea se queda en este dispositivo, separada de tu cuenta. Quien lo use sin cuenta aún puede verla.',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkBring => 'Añadirlas a tu cuenta';

  @override
  String guestWorkBringBody(String email) {
    return 'Solo si son tuyas. Se añaden a $email y se sincronizan con tus otros dispositivos.';
  }

  @override
  String guestWorkMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Estas $count tareas las creé yo',
      one: 'Esta tarea la creé yo',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkNotSure =>
      '¿Tienes dudas? Mantenlas separadas. Puedes revisarlas más tarde usando Dottoday sin cuenta.';

  @override
  String guestNoticeBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tareas de aquí se crearon antes de que alguien cerrara sesión por última vez en este dispositivo, así que no se pueden añadir a una cuenta.',
      one:
          '1 tarea de aquí se creó antes de que alguien cerrara sesión por última vez en este dispositivo, así que no se puede añadir a una cuenta.',
    );
    return '$_temp0';
  }

  @override
  String get guestNoticeCardTitle => 'Empezarás con las tareas de tu cuenta';

  @override
  String guestNoticeCardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Las $count tareas se quedan en este dispositivo, separadas de tu cuenta. Quien lo use sin cuenta aún puede verlas. No se elimina nada.',
      one:
          'La tarea se queda en este dispositivo, separada de tu cuenta. Quien lo use sin cuenta aún puede verla. No se elimina nada.',
    );
    return '$_temp0';
  }

  @override
  String get accountDeleteBodyBrowser =>
      'Esto elimina tu cuenta y todo lo sincronizado con ella. También quita tu copia de este navegador.';

  @override
  String get accountDeleteExportHint =>
      'Exporta ahora, mientras tienes la sesión iniciada. Cuando se elimine la cuenta, ya no se podrá exportar nada de ella aquí.';

  @override
  String get accountDeleteExportHintShort =>
      'Mientras tengas la sesión iniciada. Después no se podrá exportar nada.';

  @override
  String get accountDeleteRemovedDevice => 'Se quitará de este dispositivo';

  @override
  String get accountDeleteRemovedBrowser => 'Se quitará de este navegador';

  @override
  String get accountDeleteRemovedDeviceLead =>
      'Se quitará de este dispositivo:';

  @override
  String get accountDeleteRemovedBrowserLead => 'Se quitará de este navegador:';

  @override
  String accountDeleteTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
    );
    return '$_temp0';
  }

  @override
  String accountDeleteSummary(String tasks) {
    return '$tasks y tus ajustes. No se puede deshacer.';
  }

  @override
  String accountDeleteSummaryPending(String tasks, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios sin sincronizar',
      one: '1 cambio sin sincronizar',
    );
    return '$tasks, tus ajustes y $_temp0. No se puede deshacer.';
  }

  @override
  String accountDeleteTypeWord(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get accountDeleteExported =>
      'Exportado. Ya puedes eliminar tu cuenta.';

  @override
  String get accountDeleteExportBroken =>
      'No pudimos crear una exportación restaurable. Tu cuenta no se ha eliminado.';

  @override
  String get accountDeleteChangedSinceReview =>
      'Llegó algo nuevo para esta cuenta después de empezar, así que no se eliminó nada. Vuelve a exportar para conservarlo y escribe ELIMINAR otra vez.';

  @override
  String get accountDeleteExportClosed =>
      'La exportación se canceló. No podemos confirmar que hayas guardado una copia.';

  @override
  String get accountDeleteExportTooLarge =>
      'Tus datos son demasiado grandes para una exportación que esta app pueda restaurar. Volver a intentarlo no lo solucionará.';

  @override
  String get accountDeleteWithoutCopyQuestion =>
      '¿Eliminar sin una copia guardada? Podrías perder para siempre datos que no se hayan guardado en otro lugar.';

  @override
  String get accountDeleteWithoutCopy => 'Eliminar sin una copia guardada';

  @override
  String get accountDeleteExportRetry => 'Volver a intentar la exportación';

  @override
  String get removalRetryTitle => 'No se terminó de quitar de este navegador';

  @override
  String get removalRetryBody =>
      'Se eliminó una cuenta, pero parte de su copia sigue en este navegador. Hasta que se quite, queda oculta: no se muestra, no se sincroniza ni se añade a ninguna cuenta.';

  @override
  String get removalRetryAction => 'Terminar de quitar';

  @override
  String get removalRetryHint =>
      'Si sigue sin funcionar, borrar los datos de este sitio en los ajustes del navegador también la quita, junto con todo lo demás guardado aquí.';

  @override
  String get removalRetryAgain =>
      'No se pudo terminar de quitar. Inténtalo de nuevo.';

  @override
  String accountTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get menuCalendar => 'Calendario';

  @override
  String get menuNewBrainDump => 'Nueva descarga mental…';

  @override
  String get menuPasteAsTasks => 'Pegar como tareas';

  @override
  String get addMenuPasteList => 'Pegar una lista';

  @override
  String get addMenuLabel => 'Opciones para añadir';

  @override
  String get menuBack => 'Atrás';

  @override
  String get menuShowLess => 'Mostrar menos';

  @override
  String get menuShowEverything => 'Mostrar todo';

  @override
  String get menuCopyDayText => 'Copiar el día como texto';

  @override
  String get shortcutBrainDump => 'Nueva descarga mental';

  @override
  String get shortcutPasteTasks => 'Pegar una lista como tareas';

  @override
  String get shortcutBack => 'Atrás';

  @override
  String get shortcutSearch => 'Buscar';

  @override
  String get shortcutToggleLayout => 'Mostrar menos o todo';

  @override
  String get shortcutCopyDay => 'Copiar el día como texto';

  @override
  String get shortcutMoveTask => 'Mover las tareas elegidas a otro día';

  @override
  String get shortcutFocusTask => 'Concentrarse en la tarea elegida';

  @override
  String get shortcutGoCalendar => 'Ir al calendario';

  @override
  String get shortcutGoSearch => 'Ir a Buscar';

  @override
  String get settingsSingleKeys => 'Atajos de una tecla';

  @override
  String get settingsSingleKeysHint =>
      'Teclas como 1–4, n y t funcionan sin ⌘ ni Ctrl. Desactívalas si molestan al control por voz.';

  @override
  String get menuForward => 'Adelante';

  @override
  String get shortcutForward => 'Adelante';

  @override
  String get settingsAndAccount => 'Ajustes y cuenta';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get calendarOpenDay => 'Abrir el día';

  @override
  String calendarYearPlanned(String year, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$year · $count planificadas',
      one: '$year · 1 planificada',
    );
    return '$_temp0';
  }

  @override
  String calendarMonthPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count planificadas este mes',
      one: '1 planificada este mes',
    );
    return '$_temp0';
  }

  @override
  String get paletteTasks => 'Tareas';

  @override
  String get paletteCommands => 'Comandos';

  @override
  String paletteSearchFor(String query) {
    return 'Buscar «$query»';
  }

  @override
  String paletteSubmenu(String label) {
    return '$label…';
  }

  @override
  String get addDiscardTitle => '¿Descartar esta tarea?';

  @override
  String get addDiscardBody => 'Se perderá lo que has escrito.';

  @override
  String get addDiscard => 'Descartar';

  @override
  String get addKeepEditing => 'Seguir editando';

  @override
  String get paletteFooter =>
      '↑↓ para moverte · ↵ para abrir · Esc para cerrar';

  @override
  String get paletteNothing => 'Nada coincide';

  @override
  String get shortcutSearchOrRun => 'Buscar o ejecutar';

  @override
  String get dayMenuTime => 'Tiempo';

  @override
  String get dayMenuPlan => 'Planificar';

  @override
  String get dayMenuNeedMoreTime => 'Necesito más tiempo';

  @override
  String get menuDayNeedMoreTime => 'Necesito más tiempo';

  @override
  String get dayMenuThenShift => 'Luego mover el resto';

  @override
  String get menuDayThenShift => 'Luego mover el resto';

  @override
  String get dayMenuShiftFromHere => 'Mover el resto desde aquí…';

  @override
  String get menuDayShiftFromHere => 'Mover el resto desde aquí…';

  @override
  String get dayMenuRebalance => 'Reajustar…';

  @override
  String get dayMenuBrainDump => 'Vaciar la mente…';

  @override
  String get menuDayBrainDump => 'Vaciar la mente…';

  @override
  String get dayMenuDropRoutine => 'Poner una rutina…';

  @override
  String get menuDayDropRoutine => 'Poner una rutina…';

  @override
  String get menuDayOneThing => 'Elegir lo único de hoy…';

  @override
  String get menuDayDuplicate => 'Duplicar día…';

  @override
  String get menuDayReview => 'Repasar el día';

  @override
  String get menuDayWeekReview => 'Esta semana';

  @override
  String get menuDayLowEnergy => 'Modo baja energía';

  @override
  String get dayMenuPlanReality => 'Plan / Realidad';

  @override
  String routinesSubtitleCount(String subtitle, String count) {
    return '$subtitle · $count';
  }

  @override
  String reviewColumnCaption(String date) {
    return 'Repaso del día · $date';
  }

  @override
  String reviewWeekRowDetail(String range, int done, int total) {
    return '$range · $done de $total hechas por ahora';
  }

  @override
  String get dumpPutOn => 'Ponerlo en';

  @override
  String dumpTaskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
    );
    return '$_temp0';
  }

  @override
  String dumpEarlierMeta(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '1 línea',
    );
    return '$date · $_temp0';
  }

  @override
  String get settingsYourAccount => 'Tu cuenta';

  @override
  String get settingsSearchHint => 'Buscar en los ajustes';

  @override
  String settingsSearchNone(String query) {
    return 'Ningún ajuste coincide con «$query»';
  }

  @override
  String get settingsYourDaySummary => 'Despertar y Desconexión, aprendizaje';

  @override
  String get settingsPlanningSummary =>
      'Duraciones, ajuste, desplazar, avisos, rutinas';

  @override
  String get settingsRemindersSummary =>
      'Avisos, sonidos, horas tranquilas, estado';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsAppearanceSummary =>
      'Diseño, tema, color de la app, idioma, hora';

  @override
  String get settingsDataAndPrivacy => 'Datos y privacidad';

  @override
  String get settingsDataAndPrivacySummary =>
      'Calendarios, exportación y copias, papelera, bloqueo';

  @override
  String get settingsHelpAndAbout => 'Ayuda e información';

  @override
  String get settingsHelpAndAboutSummary =>
      'Ayuda, novedades, Siri y Atajos, comentarios';

  @override
  String get settingsHelpAndAboutSummaryNoSiri =>
      'Ayuda, novedades, comentarios';

  @override
  String get settingsWakeWindDown => 'Despertar y Desconexión';

  @override
  String get settingsTheTwoEnds => 'Los dos extremos de tu día';

  @override
  String get settingsTheDayItself => 'El día en sí';

  @override
  String get settingsLearnMyDay => 'Aprender mi día';

  @override
  String get settingsLearnMyDaySummary =>
      'Hilo de la realidad, duraciones, energía';

  @override
  String get settingsFormat => 'Formato';

  @override
  String settingsBackTo(String page) {
    return 'Volver a $page';
  }

  @override
  String settingsBackLink(String page) {
    return '‹ $page';
  }

  @override
  String siriPhraseQuoted(String phrase) {
    return '«$phrase»';
  }

  @override
  String get layoutEverything => 'Todo';

  @override
  String get layoutLess => 'Menos';

  @override
  String get layoutRowDetail => 'Mostrar todo o menos';

  @override
  String get settingsThemeAuto => 'Automático';

  @override
  String get settingsAppColour => 'Color de la app';

  @override
  String get settingsEditPalette => 'Editar paleta';

  @override
  String get settingsAppColourNote =>
      'Cambia el color de la app a tu estilo. Las tareas existentes conservan sus colores.';

  @override
  String settingsAppColourInk(String ink, String colour) {
    return 'Los botones y enlaces usan $ink para que el texto siga legible (4,5:1); tu color sigue siendo $colour. Las tareas existentes conservan sus colores.';
  }

  @override
  String get appColourTeal => 'Verde azulado';

  @override
  String get appColourBlush => 'Rubor';

  @override
  String get appColourPeach => 'Melocotón';

  @override
  String get appColourHoney => 'Miel';

  @override
  String get appColourSage => 'Salvia';

  @override
  String get appColourDuskBlue => 'Azul atardecer';

  @override
  String get appColourPine => 'Pino';

  @override
  String get appColourPlum => 'Ciruela';

  @override
  String get appColourInkNavy => 'Azul tinta';

  @override
  String get appColourBlack => 'Negro';

  @override
  String get appColourWhite => 'Blanco';

  @override
  String appColourCustom(String hex) {
    return 'Tu color $hex';
  }

  @override
  String get previewTask => 'Trabajo profundo: hoja de ruta';

  @override
  String get previewNext => 'Después · Almuerzo 12:30';

  @override
  String get previewLabel => 'Vista previa de la app con tus elecciones';

  @override
  String wwdTonight(String day) {
    return 'Esta noche · $day';
  }

  @override
  String wwdWindDownAt(String time) {
    return 'Desconexión $time';
  }

  @override
  String wwdWakeUpAt(String time) {
    return 'Despertar $time';
  }

  @override
  String wwdNightAlarmOn(String duration) {
    return '$duration de noche · alarma activada';
  }

  @override
  String wwdNightAlarmOff(String duration) {
    return '$duration de noche · alarma desactivada';
  }

  @override
  String wwdNight(String duration) {
    return '$duration de noche';
  }

  @override
  String get wwdYourWeek => 'Tu semana';

  @override
  String get wwdWeekdays => 'Entre semana';

  @override
  String get wwdWeekend => 'Fin de semana';

  @override
  String get wwdEveryDay => 'Todos los días';

  @override
  String get wwdDays => 'Días';

  @override
  String wwdDayRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get wwdAlarmOn => 'Alarma activada';

  @override
  String get wwdNoAlarm => 'Sin alarma';

  @override
  String get wwdAddSchedule => 'Añadir un horario';

  @override
  String get wwdWeekFooter =>
      'Cada noche va de la desconexión de ese día al despertar de la mañana siguiente.';

  @override
  String get wwdTheNight => 'La noche';

  @override
  String get wwdRingLikeAlarm => 'Sonar como una alarma';

  @override
  String get wwdAlarmOffLine =>
      'Desactivado: Despertar es un recordatorio normal';

  @override
  String wwdAlarmGradeOn(String device) {
    return 'Calidad de alarma en este $device';
  }

  @override
  String get wwdAlarmFullScreen =>
      'A pantalla completa sobre la pantalla de bloqueo';

  @override
  String get wwdAlarmFooterOn =>
      'Solo se muestra con «Sonar como una alarma» activado. Un sonido y una repetición para todos los horarios; cada horario elige sus propios días de alarma.';

  @override
  String get wwdAlarmFooterOffIos =>
      'Actívalo para que suene a pesar del modo silencio y Concentración al despertar (iOS 26 o posterior). El sonido, la repetición y las misiones aparecen aquí cuando está activado.';

  @override
  String get wwdAlarmFooterOffAndroid =>
      'Actívalo para que suene a pantalla completa sobre la pantalla de bloqueo al despertar. El sonido, la repetición y las misiones aparecen aquí cuando está activado.';

  @override
  String get wwdRemindersFooterOff =>
      'La tarjeta del despertar y la comprobación de inicio siguen a la alarma hasta que las ajustes tú.';

  @override
  String get wwdWakeUpCard => 'Tarjeta del despertar';

  @override
  String wwdCheckAfterValue(String duration) {
    return 'Comprobar después de $duration';
  }

  @override
  String get wwdOn => 'Activado';

  @override
  String get wwdOff => 'Desactivado';

  @override
  String get wwdSendTestAlarm => 'Enviar una alarma de prueba';

  @override
  String get wwdDevicesIntro =>
      'Tu horario se sincroniza en todos los dispositivos. Solo el dispositivo que elijas suena al despertar; los demás se quedan en silencio.';

  @override
  String get wwdCanRing => 'Puede sonar';

  @override
  String get wwdCantRing => 'No puede sonar';

  @override
  String get wwdNeverRings => 'El Mac y la web nunca suenan al despertar';

  @override
  String wwdDeviceAlarmsOff(String device) {
    return 'Alarmas desactivadas para Dottoday · arréglalo en el $device';
  }

  @override
  String wwdLastSeen(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'hace $days días',
      one: 'ayer',
      zero: 'hoy',
    );
    return 'Visto por última vez $_temp0';
  }

  @override
  String get schNew => 'Nuevo horario';

  @override
  String get schAdd => 'Añadir';

  @override
  String get schSave => 'Guardar';

  @override
  String get schDaysCaption => 'Días';

  @override
  String get schTimes => 'Desconexión y despertar';

  @override
  String get schOfNight => 'de noche';

  @override
  String schUnderTarget(String duration, String target) {
    return '$duration por debajo de tu objetivo de $target de sueño';
  }

  @override
  String schOverTarget(String duration, String target) {
    return '$duration por encima de tu objetivo de $target de sueño';
  }

  @override
  String schMatchesTarget(String target) {
    return 'Coincide con tu objetivo de $target de sueño';
  }

  @override
  String get schDragHint =>
      'Arrastra la luna o el sol, o toca una hora para escribirla.';

  @override
  String schFocusHint(String end) {
    return 'Seleccionado: $end; las flechas lo mueven 5 min.';
  }

  @override
  String get schRingDays => 'Sonar estos días';

  @override
  String schRingAt(String days, String time) {
    return '$days a las $time';
  }

  @override
  String get schRingOff => 'Activa primero «Sonar como una alarma»';

  @override
  String get schSoundSnooze => 'Sonido y repetición';

  @override
  String schSoundSnoozeValue(String sound, String length, String limit) {
    return '$sound · $length · hasta $limit';
  }

  @override
  String schSoundNoLimit(String sound, String length) {
    return '$sound · $length · sin límite';
  }

  @override
  String schSoundNoSnooze(String sound) {
    return '$sound · sin repetición';
  }

  @override
  String get schSharedFooter =>
      'El sonido y la repetición son comunes a todos los horarios (Despertar y Desconexión › Alarma al despertar).';

  @override
  String get schRemindDays => 'Recordatorios estos días';

  @override
  String get schRemove => 'Quitar este horario';

  @override
  String schRemoveNote(String times) {
    return 'Sus días vuelven a $times, sin alarma. Podrás deshacerlo.';
  }

  @override
  String schRemoved(String name) {
    return '$name quitado';
  }

  @override
  String get schTakenTitle => 'Este día ya tiene un horario';

  @override
  String get schTakenMessage => '¿Quieres cambiarlo?';

  @override
  String get schChange => 'Cambiar';

  @override
  String schCheckBoth(String action) {
    return 'La desconexión y el despertar no pueden ser a la misma hora. Elige también al menos un día. $action no se activa hasta que ambos estén listos.';
  }

  @override
  String schCheckSame(String action) {
    return 'La desconexión y el despertar no pueden ser a la misma hora. $action no se activa hasta que cambies una.';
  }

  @override
  String schCheckNoDays(String action) {
    return 'Elige al menos un día. $action no se activa hasta entonces.';
  }

  @override
  String schShortNight(String duration) {
    return 'Es una noche de $duration. ¿La mantienes?';
  }

  @override
  String schShortDay(String duration) {
    return 'Quedan $duration de día.';
  }

  @override
  String schAfterMidnight(String time, String days) {
    return 'La desconexión a las $time es después de medianoche, así que cierra el día de $days (en el punto del día, como su noche).';
  }

  @override
  String schDayOf(String day) {
    return '$day';
  }

  @override
  String schAnd(String first, String last) {
    return '$first y $last';
  }

  @override
  String get schAllCovered => 'Los siete días tienen un horario';

  @override
  String schDayInOther(String day, String schedule) {
    return '$day, en $schedule';
  }

  @override
  String settingsFormLabel(String label) {
    return '$label:';
  }

  @override
  String settingsFormOpen(String page) {
    return '$page…';
  }

  @override
  String get planningFormDay => 'Día';

  @override
  String get planningFormNudges => 'Avisos';

  @override
  String get planningFormUnfinished => 'Sin terminar';

  @override
  String get planningFormEnergy => 'Energía';

  @override
  String get settingsOpenRoutines => 'Abrir rutinas';

  @override
  String get remindersAddAlert => 'Añadir…';

  @override
  String remindersRemoveAlert(String alert) {
    return 'Quitar $alert';
  }

  @override
  String get remindersAllSounds => 'Todos los sonidos…';

  @override
  String get healthCheckButton => 'Comprobar…';

  @override
  String get healthThisMac => 'Este Mac';

  @override
  String get healthThisBrowser => 'Este navegador';

  @override
  String soundsPlay(String sound) {
    return 'Reproducir $sound';
  }

  @override
  String get missionsRunOnPhone =>
      'Las misiones se hacen en el teléfono o la tableta que suena al despertar. Esta página las configura para él.';

  @override
  String get missionSensorOnPhone => 'Usa un sensor del teléfono que suena';

  @override
  String get learningFormSuggestions => 'Sugerencias';

  @override
  String get exportFormButton => 'Exportar…';

  @override
  String get exportOnThisMac => 'En este Mac';

  @override
  String get exportInThisBrowser => 'En este navegador';

  @override
  String get accountDeleteFormButton => 'Eliminar cuenta…';

  @override
  String yourDayScheduleLine(String name, String wake, String windDown) {
    return '$name $wake · $windDown';
  }

  @override
  String get settingsFormKeyboard => 'Teclado';

  @override
  String wwdAlarmSoundsOnDevice(String device) {
    return 'La alarma suena en: $device';
  }

  @override
  String get wwdMacNeverRingsLine =>
      'Este Mac nunca suena al despertar. Edita el horario; el teléfono suena.';

  @override
  String get wwdWebNeverRingsLine =>
      'Este navegador nunca suena al despertar. Edita el horario; el teléfono suena.';

  @override
  String get wwdNoAlarmDevice => 'Ningún teléfono elegido';

  @override
  String get wwdColDay => 'Día';

  @override
  String get wwdColSchedule => 'Horario';

  @override
  String get wwdColNight => 'Noche';

  @override
  String wwdColAlarm(String device) {
    return 'Alarma ($device)';
  }

  @override
  String wwdDialHelp(String schedule) {
    return 'Seleccionado: $schedule. Arrastra la luna o el sol, o llega con Tab y usa ← → (5 min), Mayús ← → (30 min).';
  }

  @override
  String get wwdTableFoot =>
      'Cambiar la hora de un día lo separa de su horario, con Deshacer. Haz clic en el nombre de un horario para cambiar sus días, horas y días de alarma.';

  @override
  String wwdDaySplit(String day) {
    return '$day tiene ahora sus propias horas';
  }

  @override
  String wwdDayTime(String field, String day) {
    return '$field, $day';
  }

  @override
  String wwdChangeSchedule(String schedule) {
    return 'Cambiar $schedule';
  }

  @override
  String get wwdFormMorning => 'Mañana';

  @override
  String get wwdMorningCardOn => 'Tarjeta de despertar activada';

  @override
  String get wwdMorningCardOff => 'Tarjeta de despertar desactivada';

  @override
  String wwdMorningCheck(String duration) {
    return 'Comprobar tras $duration';
  }

  @override
  String get wwdMorningNoCheck => 'Sin comprobación';

  @override
  String wakeUpCardMovedTo(String time) {
    return '→ $time';
  }

  @override
  String missionStepsOf(int total) {
    return 'de $total pasos';
  }

  @override
  String get menuShowNow => 'Mostrar Ahora';

  @override
  String nowWindowEnded(int minutes) {
    return 'terminó hace $minutes min';
  }

  @override
  String nowWindowNext(String title) {
    return 'después $title';
  }

  @override
  String get trashDeletedToday => 'Eliminada hoy';

  @override
  String get trashDeletedYesterday => 'Eliminada ayer';

  @override
  String trashDeletedOn(String date) {
    return 'Eliminada el $date';
  }

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan $count días',
      one: 'queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String trashRowDetail(String deleted, String left) {
    return '$deleted · $left';
  }

  @override
  String get syncNowNote =>
      'Sincronizar ahora vuelve a enviar los mismos cambios guardados. No puede crear una segunda copia de una tarea.';

  @override
  String get syncLineBrowser => 'Guardado en este navegador';

  @override
  String get syncLineSessionEnded => 'Sesión terminada';

  @override
  String get syncLineError => 'No se pudo sincronizar';

  @override
  String get syncStatePaused => 'Sincronización en pausa';

  @override
  String get syncArriving => 'Las tareas aparecen a medida que llegan';

  @override
  String get conflictThisDevice => 'Este dispositivo';

  @override
  String get conflictOtherDevice => 'Otro dispositivo';

  @override
  String get conflictInUse => 'en uso ahora';

  @override
  String get syncKeepBoth => 'Conservar ambas';

  @override
  String get conflictKeepBothHint =>
      'Conservar ambas añade las notas del otro dispositivo debajo de las tuyas.';

  @override
  String get conflictFromOther => '— De tu otro dispositivo —';

  @override
  String conflictKeptMine(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'Se conservó el título de este dispositivo',
      'start': 'Se conservó la hora de este dispositivo',
      'duration': 'Se conservó la duración de este dispositivo',
      'notes': 'Se conservó las notas de este dispositivo',
      'colour': 'Se conservó el color de este dispositivo',
      'other': 'Se conservó el cambio de este dispositivo',
    });
    return '$_temp0';
  }

  @override
  String conflictKeptTheirs(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'Se conservó el título del otro dispositivo',
      'start': 'Se conservó la hora del otro dispositivo',
      'duration': 'Se conservó la duración del otro dispositivo',
      'notes': 'Se conservó las notas del otro dispositivo',
      'colour': 'Se conservó el color del otro dispositivo',
      'other': 'Se conservó el cambio del otro dispositivo',
    });
    return '$_temp0';
  }

  @override
  String get conflictKeptBoth => 'Se conservaron ambas versiones de las notas';

  @override
  String get conflictBothUnavailable => 'Conservar ambas no está disponible';

  @override
  String get conflictBothTooLong =>
      'Juntas, estas notas superan el límite de 10.000 caracteres. Puedes copiar cualquiera de las versiones antes de elegir cuál conservar.';

  @override
  String get conflictCopy => 'Copiar';

  @override
  String get conflictCopied => 'Copiado';

  @override
  String conflictCharacters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString caracteres',
      one: '1 carácter',
    );
    return '$_temp0';
  }

  @override
  String get syncDetailsTitle => 'Detalles de sincronización';

  @override
  String get webAllSynced => 'Todos los cambios sincronizados';

  @override
  String webOnAccount(String last) {
    return '$last. Tus tareas están en tu cuenta.';
  }

  @override
  String webSavedWaiting(String last) {
    return 'Guardado en este navegador. $last.';
  }

  @override
  String get webCautionSaved =>
      'Estos cambios están guardados en este navegador, pero aún no se han sincronizado con tu cuenta.';

  @override
  String get webCautionClear =>
      'Si borras los datos de este sitio antes de que se sincronicen, podrías perderlos. Los cambios ya sincronizados con tu cuenta seguirán allí.';

  @override
  String get webInBrowser => 'En este navegador';

  @override
  String get webInBrowserBody =>
      'Dottoday también guarda tus tareas en este navegador para que funcione sin conexión. Los cambios esperan aquí hasta sincronizarse.';

  @override
  String get webStorageKept => 'El almacenamiento del navegador se conserva';

  @override
  String get webStorageKeptBody =>
      'Este navegador aceptó conservar los datos de Dottoday. Eso hace menos probable que se borren automáticamente, pero borrar los datos de este sitio los sigue eliminando. Las tareas sincronizadas siguen en tu cuenta.';

  @override
  String get webStorageKeptShort =>
      'Es menos probable que se borren automáticamente. Borrar los datos de este sitio los sigue eliminando.';

  @override
  String get webStorageNotKept =>
      'El almacenamiento del navegador no se conserva';

  @override
  String get webStorageNotKeptBody =>
      'Este navegador no aceptó conservar los datos de Dottoday, así que puede borrarlos por su cuenta, por ejemplo cuando falta espacio. Las tareas sincronizadas siguen en tu cuenta; los cambios pendientes de sincronizar podrían borrarse.';

  @override
  String get webStorageUnsupported =>
      'No se puede pedir al navegador que conserve los datos';

  @override
  String get webStorageUnsupportedBody =>
      'No se puede pedir a este navegador que conserve los datos de Dottoday, así que puede borrarlos por su cuenta, por ejemplo cuando falta espacio. Las tareas sincronizadas siguen en tu cuenta; los cambios pendientes de sincronizar podrían borrarse.';

  @override
  String get webGuestTitle => 'Sin iniciar sesión';

  @override
  String get webGuestSaved => 'Guardado en este navegador.';

  @override
  String get webGuestLine => 'Sin iniciar sesión · guardado en este navegador';

  @override
  String get webGuestCard => 'Solo guardado en este navegador';

  @override
  String get webGuestCardBody =>
      'Tus tareas solo están guardadas en este navegador. Si borras los datos de este sitio, podrías perderlas.';

  @override
  String get webGuestKeptBody =>
      'Se pidió tras tu primer cambio guardado. Es menos probable que se borren automáticamente. Borrar los datos de este sitio los sigue eliminando.';

  @override
  String get webGuestNotKeptBody =>
      'Este navegador no aceptó conservar los datos de Dottoday, así que puede borrarlos por su cuenta, por ejemplo cuando falta espacio.';

  @override
  String get webGuestUnsupportedBody =>
      'No se puede pedir a este navegador que conserve los datos de Dottoday, así que puede borrarlos por su cuenta, por ejemplo cuando falta espacio.';

  @override
  String get onboardingHelloNow => 'AHORA';

  @override
  String get webKeysTitle => 'Teclado:';

  @override
  String get webKeyAdd => 'añadir';

  @override
  String get webKeySearch => 'buscar';

  @override
  String get webKeyToday => 'hoy';

  @override
  String get webKeyDays => 'días';

  @override
  String get webKeyEverything => 'todo lo demás';

  @override
  String get webKeyHelp => 'ayuda';

  @override
  String rowOverlaps(String label, String title, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: ' y $others más',
      one: ' y 1 más',
      zero: '',
    );
    return '$label, se solapa con $title$_temp0';
  }

  @override
  String gridDaySaid(String day, String today, int count, String planned) {
    String _temp0 = intl.Intl.selectLogic(today, {'yes': ', hoy', 'other': ''});
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
    );
    return '$day$_temp0, $_temp1, $planned planificado';
  }

  @override
  String alertAsAlarm(String alert) {
    return '$alert (alarma)';
  }

  @override
  String get alertKindNotification => 'Notificación';

  @override
  String get alertKindAlarm => 'Alarma';

  @override
  String alertKindTooltip(String alert) {
    return 'Cómo te avisa $alert';
  }

  @override
  String get taskAlarmExplainTitle => '¿Convertirlo en alarma?';

  @override
  String get taskAlarmExplainRings =>
      'Este aviso sonará como una alarma, incluso en silencio y en Concentración.';

  @override
  String get taskAlarmExplainKeeps =>
      'Sigue sonando hasta que la detengas o la pospongas.';

  @override
  String get taskAlarmExplainStop =>
      'Al detenerla, Dottoday abre la tarea: empezarla, posponerla o dejarla por hoy.';

  @override
  String get taskAlarmExplainOff =>
      'Cámbialo en este aviso o desactiva las alarmas de tareas en Ajustes › Recordatorios.';

  @override
  String get taskAlarmExplainConfirm => 'Convertir en alarma';

  @override
  String get taskAlarmExplainKeep => 'Dejarlo como notificación';

  @override
  String get taskAlarmRingsHere => 'Las alarmas suenan en este dispositivo.';

  @override
  String taskAlarmRingsOn(String device) {
    return 'Las alarmas suenan en tu $device. Aquí es una notificación.';
  }

  @override
  String get taskAlarmRingsLoud =>
      'En este iPhone es un aviso fuerte: en silencio, vibra.';

  @override
  String get taskAlarmRingsPhone =>
      'Las alarmas suenan en tu teléfono. Aquí es una notificación.';

  @override
  String get taskAlarmsRow => 'Alarmas de tareas';

  @override
  String get taskAlarmStop => 'Detener';

  @override
  String taskAlarmCardWhen(String time) {
    return '$time · ahora';
  }

  @override
  String get taskAlarmStartNow => 'Empezar ahora';

  @override
  String taskAlarmSnoozeFor(int minutes) {
    return 'Posponer $minutes min';
  }

  @override
  String get taskAlarmNotToday => 'Hoy no';

  @override
  String taskAlarmsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suenan $count avisos',
      one: 'Suena 1 aviso',
      zero: 'Aún no suena ningún aviso',
    );
    return '$_temp0';
  }

  @override
  String get taskAlarmsSwitch => 'Hacer sonar los avisos en Alarma';

  @override
  String get taskAlarmsSound => 'Sonido de alarma';

  @override
  String get taskAlarmsSameAsWakeUp => 'Igual que el despertar';

  @override
  String get taskAlarmsFooter =>
      'Desactivado: los avisos en Alarma llegan como notificaciones y conservan su elección. Las horas de silencio nunca silencian una alarma que hayas puesto.';

  @override
  String get taskAlarmTestTitle => 'Alarma de prueba';

  @override
  String taskAlarmUntil(String time, String length) {
    return 'hasta las $time · $length';
  }

  @override
  String get taskAlarmExplainRingsAndroid =>
      'Este aviso sonará como una alarma y ocupará toda la pantalla, incluso en No molestar.';

  @override
  String get taskAlarmExplainKeepsAndroid =>
      'Suena hasta que la detengas o la pospongas, con Empezar, Posponer y Hoy no ahí mismo.';

  @override
  String get taskAlarmOffAlarms =>
      'Las alarmas están desactivadas para Dottoday en Ajustes, así que esto llega como notificación.';

  @override
  String get taskAlarmOffExact =>
      '«Alarmas y recordatorios» está desactivado, así que esto llega como notificación.';

  @override
  String get taskAlarmOffNotifications =>
      'Las notificaciones están desactivadas, así que esto no puede sonar.';

  @override
  String get taskAlarmOffFullScreen =>
      'Las alarmas a pantalla completa están desactivadas, así que esto llega como notificación.';

  @override
  String get taskAlarmsOffAlarms =>
      'Las alarmas están desactivadas para Dottoday en Ajustes, así que los avisos en Alarma llegan como notificaciones.';

  @override
  String get taskAlarmsOffExact =>
      '«Alarmas y recordatorios» está desactivado, así que los avisos en Alarma llegan como notificaciones.';

  @override
  String get taskAlarmsOffNotifications =>
      'Las notificaciones están desactivadas, así que los avisos en Alarma no pueden sonar.';

  @override
  String get taskAlarmsOffFullScreen =>
      'Las alarmas a pantalla completa están desactivadas, así que los avisos en Alarma llegan como notificaciones.';

  @override
  String taskAlarmDeviceTitle(String device) {
    return '¿Dejar que este $device haga sonar alarmas?';
  }

  @override
  String get taskAlarmDeviceBody =>
      'Tus alarmas de tareas suenan aquí como en tu otro teléfono: en silencio y en Concentración, hasta que las detengas o las pospongas. Después pregunta iOS.';

  @override
  String get taskAlarmDeviceContinue => 'Continuar';

  @override
  String get taskAlarmDeviceNotNow => 'Ahora no';

  @override
  String get taskAlarmsHowItWorks => 'Cómo funcionan las alarmas de tareas';

  @override
  String get taskAlarmsHowDone => 'Listo';

  @override
  String get taskAlarmLoudTitle => '¿Convertirlo en un aviso sonoro?';

  @override
  String get taskAlarmLoudPlays =>
      'Este aviso sonará más largo y más fuerte, y atravesará la mayoría de los modos de concentración.';

  @override
  String get taskAlarmLoudSilent =>
      'Este iPhone no puede sonar en silencio: en silencio vibra. Con iOS 26 suena como una alarma de verdad.';

  @override
  String get taskAlarmLoudConfirm => 'Convertir en aviso sonoro';

  @override
  String get taskIconCategoryPlanning => 'Planificación y ritmo';

  @override
  String get taskIconCategoryHealth => 'Salud y cuerpo';

  @override
  String get taskIconCategoryFitness => 'Fitness y deporte';

  @override
  String get taskIconCategoryFood => 'Comida y bebida';

  @override
  String get taskIconCategoryHome => 'Hogar y tareas';

  @override
  String get taskIconCategoryWork => 'Trabajo y estudios';

  @override
  String get taskIconCategoryTech => 'Tecnología y dispositivos';

  @override
  String get taskIconCategoryTravel => 'Viajes y transporte';

  @override
  String get taskIconCategoryNature => 'Naturaleza y tiempo';

  @override
  String get taskIconCategoryAnimals => 'Animales';

  @override
  String get taskIconCategoryPeople => 'Personas y social';

  @override
  String get taskIconCategoryLeisure => 'Ocio y aficiones';

  @override
  String get taskIconCategoryShopping => 'Compras y dinero';

  @override
  String get taskIconCategoryStyle => 'Ropa y belleza';

  @override
  String get taskIconCategoryFaith => 'Fe y celebraciones';

  @override
  String get taskIconCategorySymbols => 'Símbolos y señales';

  @override
  String get taskIconFocusBlock => 'Bloque de enfoque';

  @override
  String get taskIconDeepWork => 'Trabajo profundo';

  @override
  String get taskIconPlanTheDay => 'Planificar el día';

  @override
  String get taskIconTimeBlock => 'Bloque de tiempo';

  @override
  String get taskIconBuffer => 'Margen';

  @override
  String get taskIconAnytime => 'En cualquier momento';

  @override
  String get taskIconTakeABreak => 'Descanso';

  @override
  String get taskIconMorningRoutine => 'Rutina de mañana';

  @override
  String get taskIconEveningRoutine => 'Rutina de noche';

  @override
  String get taskIconWindDown => 'Desconectar';

  @override
  String get taskIconPowerNap => 'Siesta corta';

  @override
  String get taskIconWeekReview => 'Revisión semanal';

  @override
  String get taskIconInboxZero => 'Bandeja vacía';

  @override
  String get taskIconHabit => 'Hábito';

  @override
  String get taskIconErrands => 'Recados';

  @override
  String get taskIconLowEnergy => 'Poca energía';

  @override
  String get taskIconHighEnergy => 'Mucha energía';

  @override
  String get taskIconScreenFree => 'Sin pantallas';

  @override
  String get taskIconStandUp => 'Reunión diaria';

  @override
  String get taskIconSelfCare => 'Autocuidado';

  @override
  String get taskIconMealPrep => 'Preparar comidas';

  @override
  String get taskIconPayBills => 'Pagar facturas';

  @override
  String get taskIconAllergens => 'Alérgenos';

  @override
  String get taskIconBandage => 'Vendaje';

  @override
  String get taskIconBloodBag => 'Bolsa de sangre';

  @override
  String get taskIconBrain => 'Cerebro';

  @override
  String get taskIconCrutch => 'Muleta';

  @override
  String get taskIconDoctor => 'Médico';

  @override
  String get taskIconEar => 'Oreja';

  @override
  String get taskIconEcg => 'ECG';

  @override
  String get taskIconEyes => 'Ojos';

  @override
  String get taskIconFaceMask => 'Mascarilla';

  @override
  String get taskIconFalling => 'Caída';

  @override
  String get taskIconHead => 'Cabeza';

  @override
  String get taskIconHearingDevice => 'Audífono';

  @override
  String get taskIconHeart => 'Corazón';

  @override
  String get taskIconHospital => 'Hospital';

  @override
  String get taskIconLungs => 'Pulmones';

  @override
  String get taskIconMedicalThermometer => 'Termómetro';

  @override
  String get taskIconMicrobe => 'Microbio';

  @override
  String get taskIconPharmacy => 'Farmacia';

  @override
  String get taskIconMeds => 'Pastilla';

  @override
  String get taskIconPills => 'Pastillas';

  @override
  String get taskIconSleep => 'Dormir';

  @override
  String get taskIconSleepyMoon => 'Luna dormida';

  @override
  String get taskIconStanding => 'De pie';

  @override
  String get taskIconStarOfLife => 'Estrella de la vida';

  @override
  String get taskIconSyringe => 'Jeringa';

  @override
  String get taskIconTherapy => 'Terapia';

  @override
  String get taskIconTooth => 'Diente';

  @override
  String get taskIconToothbrush => 'Cepillo de dientes';

  @override
  String get taskIconVial => 'Vial';

  @override
  String get taskIconWheelchair => 'Silla de ruedas';

  @override
  String get taskIconAmericanFootball => 'Fútbol americano';

  @override
  String get taskIconArchery => 'Tiro con arco';

  @override
  String get taskIconAustralianFootball => 'Fútbol australiano';

  @override
  String get taskIconBaseball => 'Béisbol';

  @override
  String get taskIconBasketball => 'Baloncesto';

  @override
  String get taskIconBowling => 'Bolos';

  @override
  String get taskIconCoreTraining => 'Entrenamiento de core';

  @override
  String get taskIconCricket => 'Críquet';

  @override
  String get taskIconCrossTraining => 'Entrenamiento cruzado';

  @override
  String get taskIconCurling => 'Curling';

  @override
  String get taskIconCycling => 'Ciclismo';

  @override
  String get taskIconDancing => 'Baile';

  @override
  String get taskIconGym => 'Mancuerna';

  @override
  String get taskIconFencing => 'Esgrima';

  @override
  String get taskIconGolf => 'Golf';

  @override
  String get taskIconGymnastics => 'Gimnasia';

  @override
  String get taskIconHandball => 'Balonmano';

  @override
  String get taskIconHelmet => 'Casco';

  @override
  String get taskIconHiit => 'HIIT';

  @override
  String get taskIconHiking => 'Senderismo';

  @override
  String get taskIconHorseRiding => 'Equitación';

  @override
  String get taskIconIceSkates => 'Patines de hielo';

  @override
  String get taskIconJogging => 'Footing';

  @override
  String get taskIconMartialArts => 'Artes marciales';

  @override
  String get taskIconMedal => 'Medalla';

  @override
  String get taskIconPoolSwimming => 'Natación en piscina';

  @override
  String get taskIconRopeJumping => 'Saltar la comba';

  @override
  String get taskIconRowing => 'Remar';

  @override
  String get taskIconRugby => 'Rugby';

  @override
  String get taskIconRun => 'Correr';

  @override
  String get taskIconSailing => 'Navegación a vela';

  @override
  String get taskIconScubaDiving => 'Submarinismo';

  @override
  String get taskIconSkateboard => 'Monopatín';

  @override
  String get taskIconSkating => 'Patinaje';

  @override
  String get taskIconSkiing => 'Esquí';

  @override
  String get taskIconSnowboard => 'Tabla de snowboard';

  @override
  String get taskIconSnowboarding => 'Snowboard';

  @override
  String get taskIconSoccer => 'Fútbol';

  @override
  String get taskIconSoftball => 'Sóftbol';

  @override
  String get taskIconSportcourt => 'Pista deportiva';

  @override
  String get taskIconStairStepper => 'Escaladora';

  @override
  String get taskIconStepping => 'Step';

  @override
  String get taskIconStopwatch => 'Cronómetro';

  @override
  String get taskIconStretching => 'Estiramientos';

  @override
  String get taskIconSwimming => 'Natación';

  @override
  String get taskIconTableTennis => 'Pimpón';

  @override
  String get taskIconTennis => 'Tenis';

  @override
  String get taskIconTrackAndField => 'Atletismo';

  @override
  String get taskIconTrophy => 'Trofeo';

  @override
  String get taskIconVolleyball => 'Voleibol';

  @override
  String get taskIconWalking => 'Caminar';

  @override
  String get taskIconWaterPolo => 'Waterpolo';

  @override
  String get taskIconWeightLifting => 'Halterofilia';

  @override
  String get taskIconYoga => 'Yoga';

  @override
  String get taskIconAlcohol => 'Alcohol';

  @override
  String get taskIconApple => 'Manzana';

  @override
  String get taskIconBeer => 'Cerveza';

  @override
  String get taskIconBurger => 'Hamburguesa';

  @override
  String get taskIconCandy => 'Caramelo';

  @override
  String get taskIconCarrot => 'Zanahoria';

  @override
  String get taskIconCheese => 'Queso';

  @override
  String get taskIconChopsticks => 'Palillos';

  @override
  String get taskIconCoffee => 'Café';

  @override
  String get taskIconCooking => 'Cocinar';

  @override
  String get taskIconCookingStove => 'Hornillo';

  @override
  String get taskIconCup => 'Taza';

  @override
  String get taskIconDumplings => 'Empanadillas';

  @override
  String get taskIconFryingPan => 'Sartén';

  @override
  String get taskIconIceCream => 'Helado';

  @override
  String get taskIconMeal => 'Comida';

  @override
  String get taskIconMicrowave => 'Microondas';

  @override
  String get taskIconMug => 'Taza grande';

  @override
  String get taskIconOven => 'Horno';

  @override
  String get taskIconPizza => 'Pizza';

  @override
  String get taskIconPopcorn => 'Palomitas';

  @override
  String get taskIconSoup => 'Sopa';

  @override
  String get taskIconTakeout => 'Comida para llevar';

  @override
  String get taskIconTray => 'Bandeja';

  @override
  String get taskIconWaterBottle => 'Botella de agua';

  @override
  String get taskIconWater => 'Vaso de agua';

  @override
  String get taskIconWineGlass => 'Copa de vino';

  @override
  String get taskIconWrap => 'Wrap';

  @override
  String get taskIconAirConditioner => 'Aire acondicionado';

  @override
  String get taskIconAirPurifier => 'Purificador de aire';

  @override
  String get taskIconAx => 'Hacha';

  @override
  String get taskIconBathtub => 'Bañera';

  @override
  String get taskIconBed => 'Cama';

  @override
  String get taskIconBlinds => 'Persianas';

  @override
  String get taskIconBookshelf => 'Estantería';

  @override
  String get taskIconBox => 'Caja';

  @override
  String get taskIconBroom => 'Escoba';

  @override
  String get taskIconCeilingFan => 'Ventilador de techo';

  @override
  String get taskIconCeilingLamp => 'Lámpara de techo';

  @override
  String get taskIconChair => 'Silla';

  @override
  String get taskIconChairLounge => 'Tumbona';

  @override
  String get taskIconCouch => 'Sofá';

  @override
  String get taskIconDehumidifier => 'Deshumidificador';

  @override
  String get taskIconDishwasher => 'Lavavajillas';

  @override
  String get taskIconDoor => 'Puerta';

  @override
  String get taskIconDryer => 'Secadora';

  @override
  String get taskIconDuster => 'Plumero';

  @override
  String get taskIconFan => 'Ventilador';

  @override
  String get taskIconFireplace => 'Chimenea';

  @override
  String get taskIconFloorLamp => 'Lámpara de pie';

  @override
  String get taskIconFridge => 'Nevera';

  @override
  String get taskIconGarage => 'Garaje';

  @override
  String get taskIconHammer => 'Martillo';

  @override
  String get taskIconHeater => 'Calefactor';

  @override
  String get taskIconHome => 'Casa';

  @override
  String get taskIconHouseWithFlag => 'Casa con bandera';

  @override
  String get taskIconHumidifier => 'Humidificador';

  @override
  String get taskIconIron => 'Plancha';

  @override
  String get taskIconKey => 'Llave';

  @override
  String get taskIconLaundryBasket => 'Cesto de la ropa';

  @override
  String get taskIconLawnMower => 'Cortacésped';

  @override
  String get taskIconLevel => 'Nivel';

  @override
  String get taskIconLightBulb => 'Bombilla';

  @override
  String get taskIconMop => 'Fregona';

  @override
  String get taskIconPottedPlant => 'Planta en maceta';

  @override
  String get taskIconRake => 'Rastrillo';

  @override
  String get taskIconRecycling => 'Reciclaje';

  @override
  String get taskIconRefrigerator => 'Frigorífico';

  @override
  String get taskIconShadeRoller => 'Estor enrollable';

  @override
  String get taskIconShades => 'Estores';

  @override
  String get taskIconShovel => 'Pala';

  @override
  String get taskIconShower => 'Ducha';

  @override
  String get taskIconSink => 'Fregadero';

  @override
  String get taskIconSnowShovel => 'Pala de nieve';

  @override
  String get taskIconSoap => 'Jabón';

  @override
  String get taskIconStairs => 'Escaleras';

  @override
  String get taskIconTable => 'Mesa';

  @override
  String get taskIconTableLamp => 'Lámpara de mesa';

  @override
  String get taskIconToilet => 'Inodoro';

  @override
  String get taskIconToiletPaper => 'Papel higiénico';

  @override
  String get taskIconTrash => 'Basura';

  @override
  String get taskIconVacuum => 'Aspiradora';

  @override
  String get taskIconWashingMachine => 'Lavadora';

  @override
  String get taskIconWateringCan => 'Regadera';

  @override
  String get taskIconWrench => 'Llave inglesa';

  @override
  String get taskIconAllDayTask => 'Tarea de todo el día';

  @override
  String get taskIconBiology => 'Biología';

  @override
  String get taskIconBlackboard => 'Pizarra';

  @override
  String get taskIconBook => 'Libro';

  @override
  String get taskIconBookmark => 'Marcador';

  @override
  String get taskIconBriefcase => 'Maletín';

  @override
  String get taskIconBuilding => 'Edificio';

  @override
  String get taskIconCalendar => 'Calendario';

  @override
  String get taskIconList => 'Lista de control';

  @override
  String get taskIconChemistry => 'Química';

  @override
  String get taskIconClipboard => 'Portapapeles';

  @override
  String get taskIconCode => 'Código';

  @override
  String get taskIconDeskGlobe => 'Globo terráqueo';

  @override
  String get taskIconDeskLamp => 'Lámpara de escritorio';

  @override
  String get taskIconDocument => 'Documento';

  @override
  String get taskIconEmail => 'Correo electrónico';

  @override
  String get taskIconFile => 'Archivo';

  @override
  String get taskIconFolder => 'Carpeta';

  @override
  String get taskIconHighlighter => 'Subrayador';

  @override
  String get taskIconIdCard => 'Documento de identidad';

  @override
  String get taskIconLanguage => 'Idioma';

  @override
  String get taskIconLaw => 'Derecho';

  @override
  String get taskIconLoupe => 'Lupa';

  @override
  String get taskIconMail => 'Correo';

  @override
  String get taskIconMath => 'Matemáticas';

  @override
  String get taskIconPaperclip => 'Clip';

  @override
  String get taskIconPencil => 'Lápiz';

  @override
  String get taskIconPencilAndRuler => 'Lápiz y regla';

  @override
  String get taskIconPhysics => 'Física';

  @override
  String get taskIconQuote => 'Cita';

  @override
  String get taskIconReminders => 'Recordatorios';

  @override
  String get taskIconRuler => 'Regla';

  @override
  String get taskIconSchool => 'Escuela';

  @override
  String get taskIconScissors => 'Tijeras';

  @override
  String get taskIconSignature => 'Firma';

  @override
  String get taskIconSpreadsheet => 'Hoja de cálculo';

  @override
  String get taskIconStudentDesk => 'Pupitre';

  @override
  String get taskIconTask => 'Tarea';

  @override
  String get taskIconTestTube => 'Tubo de ensayo';

  @override
  String get taskIconWriting => 'Escribir';

  @override
  String get taskIconZip => 'Archivo ZIP';

  @override
  String get taskIconBattery => 'Batería';

  @override
  String get taskIconCaptions => 'Subtítulos';

  @override
  String get taskIconComputerMouse => 'Ratón de ordenador';

  @override
  String get taskIconConnector => 'Conector';

  @override
  String get taskIconCpu => 'CPU';

  @override
  String get taskIconCurlyBraces => 'Llaves';

  @override
  String get taskIconDesktop => 'Ordenador de sobremesa';

  @override
  String get taskIconDial => 'Dial';

  @override
  String get taskIconDisk => 'Disquete';

  @override
  String get taskIconFax => 'Fax';

  @override
  String get taskIconFlashlight => 'Linterna';

  @override
  String get taskIconFlipphone => 'Teléfono de tapa';

  @override
  String get taskIconGears => 'Engranajes';

  @override
  String get taskIconGyroscope => 'Giroscopio';

  @override
  String get taskIconHardDrive => 'Disco duro';

  @override
  String get taskIconHeadphones => 'Auriculares';

  @override
  String get taskIconKeyboard => 'Teclado';

  @override
  String get taskIconLink => 'Enlace';

  @override
  String get taskIconMerge => 'Fusionar';

  @override
  String get taskIconMic => 'Micrófono';

  @override
  String get taskIconCall => 'Teléfono';

  @override
  String get taskIconPlug => 'Enchufe';

  @override
  String get taskIconPower => 'Encendido';

  @override
  String get taskIconPrinter => 'Impresora';

  @override
  String get taskIconScanner => 'Escáner';

  @override
  String get taskIconSdCard => 'Tarjeta SD';

  @override
  String get taskIconSimcard => 'Tarjeta SIM';

  @override
  String get taskIconSpeaker => 'Altavoz';

  @override
  String get taskIconTerminal => 'Terminal';

  @override
  String get taskIconUpload => 'Subir';

  @override
  String get taskIconVideoProjector => 'Proyector';

  @override
  String get taskIconWatch => 'Reloj de pulsera';

  @override
  String get taskIconWeb => 'Web';

  @override
  String get taskIconWifi => 'Wifi';

  @override
  String get taskIconWifiRouter => 'Router wifi';

  @override
  String get taskIconWindows => 'Windows';

  @override
  String get taskIconTravel => 'Avión';

  @override
  String get taskIconArrival => 'Llegada';

  @override
  String get taskIconArriving => 'Llegando';

  @override
  String get taskIconBackpack => 'Mochila';

  @override
  String get taskIconBeach => 'Playa';

  @override
  String get taskIconBike => 'Bicicleta';

  @override
  String get taskIconBoat => 'Barco';

  @override
  String get taskIconBus => 'Autobús';

  @override
  String get taskIconCablecar => 'Teleférico';

  @override
  String get taskIconCar => 'Coche';

  @override
  String get taskIconCase => 'Estuche';

  @override
  String get taskIconChineseCastle => 'Castillo chino';

  @override
  String get taskIconColosseum => 'Coliseo';

  @override
  String get taskIconCompass => 'Brújula';

  @override
  String get taskIconDeparture => 'Salida';

  @override
  String get taskIconDoubledeckerBus => 'Autobús de dos pisos';

  @override
  String get taskIconElectricCar => 'Coche eléctrico';

  @override
  String get taskIconEngine => 'Motor';

  @override
  String get taskIconFerry => 'Ferri';

  @override
  String get taskIconGasStation => 'Gasolinera';

  @override
  String get taskIconGlobe => 'Globo';

  @override
  String get taskIconGlobeAmericas => 'Globo América';

  @override
  String get taskIconGlobeAsia => 'Globo Asia';

  @override
  String get taskIconGlobeAsiaPacific => 'Globo Asia-Pacífico';

  @override
  String get taskIconGlobeEuropeAfrica => 'Globo Europa-África';

  @override
  String get taskIconLeaving => 'Saliendo';

  @override
  String get taskIconLifePreserver => 'Salvavidas';

  @override
  String get taskIconLightrail => 'Tranvía';

  @override
  String get taskIconLocation => 'Ubicación';

  @override
  String get taskIconLodge => 'Cabaña';

  @override
  String get taskIconMap => 'Mapa';

  @override
  String get taskIconMotorcycle => 'Moto';

  @override
  String get taskIconOilCan => 'Aceitera';

  @override
  String get taskIconRoad => 'Carretera';

  @override
  String get taskIconRocket => 'Cohete espacial';

  @override
  String get taskIconRollingSuitcase => 'Maleta de ruedas';

  @override
  String get taskIconScooter => 'Patinete';

  @override
  String get taskIconShip => 'Buque';

  @override
  String get taskIconSignpost => 'Poste indicador';

  @override
  String get taskIconSkiLift => 'Telesquí';

  @override
  String get taskIconSteeringWheel => 'Volante';

  @override
  String get taskIconSubway => 'Metro';

  @override
  String get taskIconSuitcase => 'Maleta';

  @override
  String get taskIconSuitcaseCart => 'Carro de equipaje';

  @override
  String get taskIconTent => 'Tienda de campaña';

  @override
  String get taskIconTrain => 'Tren';

  @override
  String get taskIconTruck => 'Camión';

  @override
  String get taskIconWindshield => 'Parabrisas';

  @override
  String get taskIconBarometer => 'Barómetro';

  @override
  String get taskIconCloud => 'Nube';

  @override
  String get taskIconDrizzle => 'Llovizna';

  @override
  String get taskIconFlame => 'Llama';

  @override
  String get taskIconFlower => 'Flor';

  @override
  String get taskIconFlowers => 'Flores';

  @override
  String get taskIconFog => 'Niebla';

  @override
  String get taskIconFossil => 'Fósil';

  @override
  String get taskIconHail => 'Granizo';

  @override
  String get taskIconLeaf => 'Hoja';

  @override
  String get taskIconMoon => 'Luna';

  @override
  String get taskIconMoonHaze => 'Luna con neblina';

  @override
  String get taskIconMountain => 'Montaña';

  @override
  String get taskIconMushroom => 'Seta';

  @override
  String get taskIconPalmTree => 'Palmera';

  @override
  String get taskIconPartialSun => 'Parcialmente soleado';

  @override
  String get taskIconPlant => 'Planta';

  @override
  String get taskIconRain => 'Lluvia';

  @override
  String get taskIconRainbow => 'Arcoíris';

  @override
  String get taskIconSeedling => 'Brote';

  @override
  String get taskIconSleet => 'Aguanieve';

  @override
  String get taskIconSnow => 'Nieve';

  @override
  String get taskIconSnowflake => 'Copo de nieve';

  @override
  String get taskIconSnowman => 'Muñeco de nieve';

  @override
  String get taskIconStorm => 'Tormenta';

  @override
  String get taskIconSun => 'Sol';

  @override
  String get taskIconSunHaze => 'Sol con neblina';

  @override
  String get taskIconSunrise => 'Amanecer';

  @override
  String get taskIconSunset => 'Atardecer';

  @override
  String get taskIconTemperature => 'Temperatura';

  @override
  String get taskIconThunderstorm => 'Tormenta eléctrica';

  @override
  String get taskIconTree => 'Árbol';

  @override
  String get taskIconUmbrella => 'Paraguas';

  @override
  String get taskIconWaves => 'Olas';

  @override
  String get taskIconWind => 'Viento';

  @override
  String get taskIconAnt => 'Hormiga';

  @override
  String get taskIconBird => 'Pájaro';

  @override
  String get taskIconBug => 'Bicho';

  @override
  String get taskIconCat => 'Gato';

  @override
  String get taskIconChicken => 'Gallina';

  @override
  String get taskIconDog => 'Perro';

  @override
  String get taskIconFish => 'Pez';

  @override
  String get taskIconHamster => 'Hámster';

  @override
  String get taskIconHorse => 'Caballo';

  @override
  String get taskIconMouse => 'Ratón';

  @override
  String get taskIconPet => 'Pata';

  @override
  String get taskIconPetFoodBowl => 'Comedero';

  @override
  String get taskIconPig => 'Cerdo';

  @override
  String get taskIconRabbit => 'Conejo';

  @override
  String get taskIconTortoise => 'Tortuga';

  @override
  String get taskIconWalkingCat => 'Gato caminando';

  @override
  String get taskIconWalkingDog => 'Pasear al perro';

  @override
  String get taskIconBaby => 'Bebé';

  @override
  String get taskIconBabyBottle => 'Biberón';

  @override
  String get taskIconBallotBox => 'Urna';

  @override
  String get taskIconBrokenHeart => 'Corazón roto';

  @override
  String get taskIconCouple => 'Pareja';

  @override
  String get taskIconFamily => 'Familia';

  @override
  String get taskIconPeople => 'Grupo';

  @override
  String get taskIconHand => 'Mano';

  @override
  String get taskIconHandshake => 'Apretón de manos';

  @override
  String get taskIconMessage => 'Mensaje';

  @override
  String get taskIconPerson => 'Persona';

  @override
  String get taskIconSignLanguage => 'Lengua de signos';

  @override
  String get taskIconSmile => 'Sonrisa';

  @override
  String get taskIconStroller => 'Cochecito';

  @override
  String get taskIconTwoPersons => 'Dos personas';

  @override
  String get taskIconWaving => 'Saludar';

  @override
  String get taskIconAmplifier => 'Amplificador';

  @override
  String get taskIconAperture => 'Apertura';

  @override
  String get taskIconBinoculars => 'Prismáticos';

  @override
  String get taskIconCamera => 'Cámara';

  @override
  String get taskIconCheckerboard => 'Tablero de damas';

  @override
  String get taskIconChess => 'Ajedrez';

  @override
  String get taskIconClub => 'Tréboles';

  @override
  String get taskIconDice => 'Dados';

  @override
  String get taskIconDrums => 'Batería (instrumento)';

  @override
  String get taskIconEyedropper => 'Cuentagotas';

  @override
  String get taskIconFilm => 'Película';

  @override
  String get taskIconFishing => 'Pesca';

  @override
  String get taskIconGaming => 'Videojuegos';

  @override
  String get taskIconGuitar => 'Guitarra';

  @override
  String get taskIconHorn => 'Trompa';

  @override
  String get taskIconHunting => 'Caza';

  @override
  String get taskIconMagazine => 'Revista';

  @override
  String get taskIconMagic => 'Magia';

  @override
  String get taskIconMetronome => 'Metrónomo';

  @override
  String get taskIconMovie => 'Cine';

  @override
  String get taskIconMovieClapper => 'Claqueta';

  @override
  String get taskIconMusic => 'Música';

  @override
  String get taskIconNewspaper => 'Periódico';

  @override
  String get taskIconPaintPalette => 'Paleta de pintura';

  @override
  String get taskIconPaintbrush => 'Pincel';

  @override
  String get taskIconPhoto => 'Foto';

  @override
  String get taskIconPiano => 'Piano';

  @override
  String get taskIconPlayground => 'Parque infantil';

  @override
  String get taskIconPuzzle => 'Puzle';

  @override
  String get taskIconRadio => 'Radio';

  @override
  String get taskIconRecordingTape => 'Casete';

  @override
  String get taskIconSewingMachine => 'Máquina de coser';

  @override
  String get taskIconSinging => 'Cantar';

  @override
  String get taskIconSpade => 'Picas';

  @override
  String get taskIconSwatchPalette => 'Muestrario de colores';

  @override
  String get taskIconTheater => 'Teatro';

  @override
  String get taskIconTicket => 'Entrada';

  @override
  String get taskIconTuning => 'Afinador';

  @override
  String get taskIconTv => 'TV';

  @override
  String get taskIconBag => 'Bolsa';

  @override
  String get taskIconBanknote => 'Billete';

  @override
  String get taskIconBarcode => 'Código de barras';

  @override
  String get taskIconBasket => 'Cesta';

  @override
  String get taskIconBitcoin => 'Bitcoin';

  @override
  String get taskIconCart => 'Carrito';

  @override
  String get taskIconCoin => 'Moneda';

  @override
  String get taskIconCreditcard => 'Tarjeta de crédito';

  @override
  String get taskIconEuro => 'Euro';

  @override
  String get taskIconGift => 'Regalo';

  @override
  String get taskIconGiftcard => 'Tarjeta regalo';

  @override
  String get taskIconMoney => 'Dinero';

  @override
  String get taskIconParcel => 'Paquete';

  @override
  String get taskIconStorefront => 'Tienda';

  @override
  String get taskIconTag => 'Etiqueta';

  @override
  String get taskIconWalletPass => 'Pase de Wallet';

  @override
  String get taskIconClothesHanger => 'Percha';

  @override
  String get taskIconDiamond => 'Diamante';

  @override
  String get taskIconDress => 'Vestido';

  @override
  String get taskIconGlasses => 'Gafas';

  @override
  String get taskIconHairDresser => 'Peluquería';

  @override
  String get taskIconHairdryer => 'Secador';

  @override
  String get taskIconHat => 'Sombrero';

  @override
  String get taskIconJacket => 'Chaqueta';

  @override
  String get taskIconMustache => 'Bigote';

  @override
  String get taskIconPurse => 'Bolso';

  @override
  String get taskIconRazor => 'Maquinilla';

  @override
  String get taskIconRing => 'Anillo';

  @override
  String get taskIconShoe => 'Zapato';

  @override
  String get taskIconShoes => 'Zapatos';

  @override
  String get taskIconSkinCare => 'Cuidado de la piel';

  @override
  String get taskIconSunglasses => 'Gafas de sol';

  @override
  String get taskIconTShirt => 'Camiseta';

  @override
  String get taskIconTrousers => 'Pantalones';

  @override
  String get taskIconWinterJacket => 'Chaqueta de invierno';

  @override
  String get taskIconBalloons => 'Globos';

  @override
  String get taskIconBirthday => 'Cumpleaños';

  @override
  String get taskIconBuddhism => 'Budismo';

  @override
  String get taskIconCandle => 'Vela';

  @override
  String get taskIconChristmasTree => 'Árbol de Navidad';

  @override
  String get taskIconChurch => 'Iglesia';

  @override
  String get taskIconCross => 'Cruz';

  @override
  String get taskIconFireworks => 'Fuegos artificiales';

  @override
  String get taskIconGhost => 'Fantasma';

  @override
  String get taskIconGravestone => 'Lápida';

  @override
  String get taskIconHalloween => 'Halloween';

  @override
  String get taskIconHinduism => 'Hinduismo';

  @override
  String get taskIconIslam => 'Islam';

  @override
  String get taskIconJudaism => 'Judaísmo';

  @override
  String get taskIconMosque => 'Mezquita';

  @override
  String get taskIconParty => 'Fiesta';

  @override
  String get taskIconPray => 'Rezar';

  @override
  String get taskIconTaoism => 'Taoísmo';

  @override
  String get taskIconAlarm => 'Alarma';

  @override
  String get taskIconBarChart => 'Gráfico de barras';

  @override
  String get taskIconBell => 'Campana';

  @override
  String get taskIconBolt => 'Rayo';

  @override
  String get taskIconBubble => 'Bocadillo';

  @override
  String get taskIconBubbles => 'Burbujas';

  @override
  String get taskIconClock => 'Reloj';

  @override
  String get taskIconCrown => 'Corona';

  @override
  String get taskIconCube => 'Cubo';

  @override
  String get taskIconDanger => 'Peligro';

  @override
  String get taskIconError => 'Error';

  @override
  String get taskIconExplosion => 'Explosión';

  @override
  String get taskIconFemaleSymbol => 'Símbolo femenino';

  @override
  String get taskIconFilters => 'Filtros';

  @override
  String get taskIconFlag => 'Bandera';

  @override
  String get taskIconHashtag => 'Hashtag';

  @override
  String get taskIconHazardSign => 'Señal de peligro';

  @override
  String get taskIconHourglass => 'Reloj de arena';

  @override
  String get taskIconLineChart => 'Gráfico de líneas';

  @override
  String get taskIconLineChartDown => 'Gráfico a la baja';

  @override
  String get taskIconLineChartUp => 'Gráfico al alza';

  @override
  String get taskIconLocked => 'Bloqueado';

  @override
  String get taskIconMaleSymbol => 'Símbolo masculino';

  @override
  String get taskIconMegaphone => 'Megáfono';

  @override
  String get taskIconMenu => 'Menú';

  @override
  String get taskIconMinus => 'Menos';

  @override
  String get taskIconNonBinarySymbol => 'Símbolo no binario';

  @override
  String get taskIconPeace => 'Paz';

  @override
  String get taskIconPieChart => 'Gráfico circular';

  @override
  String get taskIconPin => 'Chincheta';

  @override
  String get taskIconPlus => 'Más';

  @override
  String get taskIconQrCode => 'Código QR';

  @override
  String get taskIconQuestion => 'Pregunta';

  @override
  String get taskIconSearch => 'Buscar';

  @override
  String get taskIconShield => 'Escudo';

  @override
  String get taskIconSkull => 'Calavera';

  @override
  String get taskIconSpeed => 'Velocidad';

  @override
  String get taskIconStar => 'Estrella';

  @override
  String get taskIconTarget => 'Diana';

  @override
  String get taskIconThumbsDown => 'Pulgar abajo';

  @override
  String get taskIconThumbsUp => 'Pulgar arriba';

  @override
  String get taskIconTimer => 'Temporizador';

  @override
  String get taskIconTransgenderSymbol => 'Símbolo transgénero';

  @override
  String get taskIconTransparentCube => 'Cubo transparente';

  @override
  String get taskIconUnlock => 'Desbloquear';

  @override
  String get taskIconWarning => 'Advertencia';

  @override
  String get taskIconWrongWaySign => 'Dirección prohibida';

  @override
  String get taskIconCircle => 'Simple';
}
