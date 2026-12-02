// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Dottoday';

  @override
  String get navShowSidebar => 'Seitenleiste zeigen';

  @override
  String get navHideSidebar => 'Seitenleiste ausblenden';

  @override
  String get navMenu => 'Menü';

  @override
  String get failureStorage =>
      'Konnte auf diesem Gerät nicht speichern. Versuch es noch mal.';

  @override
  String get failureNetworkOffline =>
      'Du bist offline. Änderungen werden auf diesem Gerät gespeichert und später synchronisiert.';

  @override
  String get failureNetworkTimeout =>
      'Der Server hat zu lange gebraucht. Versuch es noch mal.';

  @override
  String get failureNetworkServer =>
      'Der Server hatte ein Problem. Deine Daten sind auf diesem Gerät sicher.';

  @override
  String get failureAuth =>
      'Deine Sitzung ist abgelaufen. Melde dich erneut an, um weiter zu synchronisieren.';

  @override
  String get failureValidationRequired => 'Das darf nicht leer sein.';

  @override
  String get failureValidationTooLong => 'Das ist zu lang. Versuch es kürzer.';

  @override
  String get failureValidationOutOfRange =>
      'Dieser Wert liegt außerhalb des erlaubten Bereichs.';

  @override
  String get failureValidationInvalidFormat =>
      'Das sieht nicht richtig aus. Prüf das Format.';

  @override
  String get failureValidationTooLarge => 'Diese Datei ist zu groß.';

  @override
  String get failureNotFound => 'Dieses Element gibt es nicht mehr.';

  @override
  String get failureConflict =>
      'Dieses Element wurde auf einem anderen Gerät geändert. Wähle, welche Version du behalten möchtest.';

  @override
  String get failurePermissionNotifications =>
      'Mitteilungen für Dottoday sind aus. Du kannst sie in den Systemeinstellungen einschalten.';

  @override
  String get failurePermissionCalendar =>
      'Dottoday kann deine Kalender nicht sehen. Du kannst den Zugriff in den Systemeinstellungen erlauben.';

  @override
  String get failureUndoExpired =>
      'Das lässt sich nicht mehr rückgängig machen. Gelöschte Aufgaben bleiben 30 Tage im Papierkorb.';

  @override
  String get failureUnexpected =>
      'Etwas ist schiefgelaufen. Versuch es noch mal.';

  @override
  String get navToday => 'Heute';

  @override
  String get navNow => 'Jetzt';

  @override
  String nowSummary(String now, String windDown) {
    return 'Jetzt $now · Feierabend um $windDown';
  }

  @override
  String get nowAlsoNow => 'Auch jetzt';

  @override
  String get nowNext => 'Danach';

  @override
  String get nowOrbCaption => 'Min. übrig';

  @override
  String get nowOrbHoursCaption => 'übrig';

  @override
  String get nowOrbFree => 'frei';

  @override
  String get nowHours => 'Std.';

  @override
  String get nowOpenDay => 'Ein freier Tag';

  @override
  String nowFreeUntil(String time) {
    return 'Frei bis zum Feierabend um $time.';
  }

  @override
  String get nowAddToDay => 'Zum Tag hinzufügen';

  @override
  String get nowOneThing => 'Eine Sache reicht. Oder füge eine Liste ein.';

  @override
  String get nowFocusHint => 'Öffnet den Fokus';

  @override
  String horizonLabel(String wake, String windDown, String now) {
    return 'Tageshorizont, $wake bis $windDown, jetzt $now';
  }

  @override
  String get horizonOpensToday => 'Öffnet Heute';

  @override
  String nowAt(String time) {
    return 'Jetzt · $time';
  }

  @override
  String nowDateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String nowWindDown(String time) {
    return 'Ausklingen um $time';
  }

  @override
  String nowMore(String count) {
    return '· $count weitere';
  }

  @override
  String get nowAddField =>
      'Aufgabe hinzufügen · mehrere Zeilen für viele einfügen';

  @override
  String get addMinimalTitle => 'Neue Aufgabe';

  @override
  String get addMinimalTitleAndroid => 'Aufgabe hinzufügen';

  @override
  String get addWhatAndWhen => 'Was und wann';

  @override
  String get addClear => 'Löschen';

  @override
  String addWhenDay(String day, String time) {
    return '$day $time';
  }

  @override
  String addLandsAt(String range) {
    return 'Landet um $range';
  }

  @override
  String get addFreeNoOverlap => 'frei, keine Überschneidung';

  @override
  String get addSeveralLines =>
      'Mehrere Zeilen? Du siehst zuerst einen Plan. Nichts wird hinzugefügt, bevor du zustimmst.';

  @override
  String get addSeveralLinesShort => 'Mehrere Zeilen öffnen zuerst einen Plan';

  @override
  String get taskMStarts => 'Beginnt';

  @override
  String get taskMCaption => 'Aufgabe';

  @override
  String get taskMMoreHint =>
      'Vollständiger Editor · Erinnerungen, Wiederholen, Schritte, Notizen, Farbe und Symbol';

  @override
  String get taskMShorter => '15 Min. kürzer';

  @override
  String get taskMLonger => '15 Min. länger';

  @override
  String get dayColumnHide => 'Tagesspalte ausblenden';

  @override
  String get dayColumnShow => 'Tagesspalte einblenden';

  @override
  String get dayColumnHint =>
      'Klicke auf eine Aufgabe, und sie öffnet sich in dieser Spalte. Schließe sie, und der Tag kehrt zurück.';

  @override
  String get nowDotOpen => 'Öffnen';

  @override
  String get nowDotMarkDone => 'Als erledigt markieren';

  @override
  String get nowDotMoveTo => 'Verschieben nach …';

  @override
  String get navInbox => 'Eingang';

  @override
  String get navInboxTab => 'Eingang';

  @override
  String get navWeek => 'Woche';

  @override
  String get navSearch => 'Suche';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get quickAddTooltip => 'Aufgabe hinzufügen';

  @override
  String get sheetClose => 'Schließen';

  @override
  String get timeInputLabel => 'Uhrzeit';

  @override
  String get timeInputHint => 'z. B. 9:30 oder 14 Uhr';

  @override
  String get timeInputInvalid => 'Gib eine Uhrzeit wie 9:30 oder 14 Uhr ein';

  @override
  String get timeInputPick => 'Uhrzeit wählen';

  @override
  String get timeInputDone => 'Fertig';

  @override
  String get durationLabel => 'Dauer';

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
  String get durationCustom => 'Eigene';

  @override
  String get durationCustomHint => 'z. B. 40 min oder 1h30';

  @override
  String get durationCustomInvalid => '5 min bis 24 h, z. B. 40 min oder 1h30';

  @override
  String get colorCoral => 'Koralle';

  @override
  String get colorAmber => 'Bernstein';

  @override
  String get colorMint => 'Grün';

  @override
  String get colorTeal => 'Petrol';

  @override
  String get colorSky => 'Himmelblau';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorViolet => 'Violett';

  @override
  String get colorRose => 'Rosé';

  @override
  String get colorSlate => 'Schiefer';

  @override
  String get colorBrown => 'Braun';

  @override
  String get colorPlum => 'Pflaume';

  @override
  String get colorOlive => 'Oliv';

  @override
  String get colorCustom => 'Eigene Farbe';

  @override
  String get undoAction => 'Rückgängig';

  @override
  String get syncLocalOnly => 'Auf diesem Gerät';

  @override
  String get syncSynced => 'Synchronisiert';

  @override
  String get syncSyncing => 'Synchronisiert …';

  @override
  String get syncOffline => 'Offline';

  @override
  String get syncError => 'Sync-Problem';

  @override
  String timelineNow(String time) {
    return 'Jetzt, $time';
  }

  @override
  String timelineBeforeHours(String time) {
    return 'Vor $time';
  }

  @override
  String timelineAfterHours(String time) {
    return 'Nach $time';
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
      other: '$count weitere Blöcke',
      one: '1 weiterer Block',
    );
    return '$_temp0';
  }

  @override
  String get timelineAllDay => 'Ganztägig';

  @override
  String blockTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String blockSemantics(String title, String start, String end) {
    return '$title, $start bis $end';
  }

  @override
  String get timelineMenu => 'Weitere Optionen';

  @override
  String get debugLoadDemoDay => 'Demo-Tag laden (Debug)';

  @override
  String get debugDemoDayLoaded => 'Demo-Tag geladen';

  @override
  String get semanticsSeparator => ', ';

  @override
  String get blockDone => 'erledigt';

  @override
  String get blockNotDoneYet => 'noch nicht erledigt';

  @override
  String blockSubtasks(int done, int total) {
    return '$done von $total Unteraufgaben erledigt';
  }

  @override
  String blockSubtasksShort(int done, int total) {
    return '$done/$total';
  }

  @override
  String get blockRecurring => 'wiederkehrend';

  @override
  String get blockPinned => 'angeheftet';

  @override
  String get blockFromCalendar => 'aus deinem Kalender';

  @override
  String blockAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hinweise',
      one: '1 Hinweis',
    );
    return '$_temp0';
  }

  @override
  String get blockStartsBefore => 'geht vom Vortag weiter';

  @override
  String get blockEndsAfter => 'geht in den nächsten Tag weiter';

  @override
  String blockMarkDone(String title) {
    return '$title als erledigt markieren';
  }

  @override
  String blockMarkNotDone(String title) {
    return '$title als nicht erledigt markieren';
  }

  @override
  String get undoMarkedDone => 'Als erledigt markiert';

  @override
  String get undoMarkedNotDone => 'Als nicht erledigt markiert';

  @override
  String dotUpcoming(String title) {
    return '$title, anstehend';
  }

  @override
  String dotLive(String title) {
    return '$title, läuft';
  }

  @override
  String dotLiveLeft(String title, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'noch $minutes Minuten',
      one: 'noch 1 Minute',
    );
    return '$title, läuft, $_temp0';
  }

  @override
  String dotDone(String title) {
    return '$title, erledigt';
  }

  @override
  String dotSkipped(String title) {
    return '$title, übersprungen';
  }

  @override
  String dotMissed(String title) {
    return '$title, nicht erledigt';
  }

  @override
  String get dotMarkDoneHint => 'Als erledigt markieren';

  @override
  String get dotMarkNotDoneHint => 'Als nicht erledigt markieren';

  @override
  String get dotOpenHint => 'Öffnen';

  @override
  String threadOverlapShare(String first, String second, String share) {
    return '$first und $second $share';
  }

  @override
  String threadOverlapShareTime(String duration) {
    return 'teilen sich $duration';
  }

  @override
  String threadOverlapRange(String range) {
    return 'Überschneidung · $range';
  }

  @override
  String rowLabel(String title, String range) {
    return '$title, $range';
  }

  @override
  String rowMissed(String label) {
    return '$label, nicht erledigt';
  }

  @override
  String rowPinned(String label) {
    return '$label, angeheftet';
  }

  @override
  String rowRepeats(String label) {
    return '$label, wiederholt sich';
  }

  @override
  String get rowMissedMeta => '· nicht erledigt';

  @override
  String threadWake(String time) {
    return 'Aufstehen · $time';
  }

  @override
  String threadBed(String time) {
    return 'Abendruhe · $time';
  }

  @override
  String get capEditHint => 'Uhrzeit ändern';

  @override
  String get capEveryDay => 'Jeden Tag';

  @override
  String capEveryWeekday(String weekday) {
    return 'Jeden $weekday';
  }

  @override
  String threadFree(String duration) {
    return '$duration frei';
  }

  @override
  String threadAddHere(String duration) {
    return '$duration frei · hier hinzufügen';
  }

  @override
  String threadAddHereLabel(String duration, String time) {
    return '$duration frei ab $time. Hier eine Aufgabe hinzufügen';
  }

  @override
  String liveSubtasks(int done, int total) {
    return '$done von $total';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'noch $minutes min',
      one: 'noch 1 min',
    );
    return '$_temp0';
  }

  @override
  String liveNowLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'noch $minutes min',
      one: 'noch 1 min',
    );
    return 'Jetzt, $_temp0';
  }

  @override
  String get liveDone => 'Erledigt';

  @override
  String get liveExtend => '+15 min';

  @override
  String get liveShiftRest => 'Rest verschieben';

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
    return 'Tag zu $percent % vorbei';
  }

  @override
  String get weekStripShowMonth => 'Monat anzeigen';

  @override
  String get weekStripHideMonth => 'Monat ausblenden';

  @override
  String get dayCardTodaySuffix => ' · Heute';

  @override
  String dayCardSummary(int done, int total, String planned) {
    return '$done von $total erledigt · $planned geplant';
  }

  @override
  String dayCardNothing(String free) {
    return 'Nichts geplant · $free frei';
  }

  @override
  String dayPagerPosition(int position, int count) {
    return 'Tag $position von $count';
  }

  @override
  String monthMore(int count) {
    return '+$count weitere';
  }

  @override
  String monthDoneOf(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get monthLightDay => 'Ruhiger Tag';

  @override
  String monthMissedItem(String title) {
    return '$title · nicht erledigt';
  }

  @override
  String monthNowItem(String title) {
    return '$title · jetzt';
  }

  @override
  String threadTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get debugConceptPreview => 'Konzept-A-Vorschau (Debug)';

  @override
  String todayGreeting(String part) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Guten Morgen',
      'afternoon': 'Guten Tag',
      'other': 'Guten Abend',
    });
    return '$_temp0';
  }

  @override
  String todayGreetingName(String part, String name) {
    String _temp0 = intl.Intl.selectLogic(part, {
      'morning': 'Guten Morgen, $name',
      'afternoon': 'Guten Tag, $name',
      'other': 'Guten Abend, $name',
    });
    return '$_temp0';
  }

  @override
  String get todayEmpty =>
      'Nichts geplant · zieh die Leiste zum Planen oder tippe auf +';

  @override
  String get todayAllDay => 'Ganztägig';

  @override
  String monthFooterPlanned(String month, int count, int days) {
    return '$month · $count von $days Tagen geplant';
  }

  @override
  String monthDaysPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage geplant',
      one: '1 Tag geplant',
    );
    return '$_temp0';
  }

  @override
  String monthNav(String previous, String current, String next) {
    return '$previous · $current · $next';
  }

  @override
  String get monthPrevious => 'Vorheriger Monat';

  @override
  String get monthNext => 'Nächster Monat';

  @override
  String get todayPill => 'Heute';

  @override
  String monthCellLabel(String day, int done, int total) {
    return '$day, $done von $total erledigt';
  }

  @override
  String get emptyAddToDay => 'Zu diesem Tag hinzufügen';

  @override
  String emptyPullInbox(int count) {
    return 'Aus dem Eingang holen · $count';
  }

  @override
  String get emptyCopyDay => 'Tag kopieren …';

  @override
  String get emptyDayBody =>
      'Ein freier Tag. Füge hinzu, was zählt, setze eine Routine ein oder hol etwas aus dem Eingang.';

  @override
  String get emptyAddTask => 'Aufgabe hinzufügen';

  @override
  String get emptyDropRoutine => 'Routine einplanen';

  @override
  String get copyDayTitle => 'Welchen Tag kopieren?';

  @override
  String copyDayDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben kopiert',
      one: '1 Aufgabe kopiert',
    );
    return '$_temp0';
  }

  @override
  String get copyDayNothing => 'An diesem Tag gibt es nichts zu kopieren';

  @override
  String snackDone(String title) {
    return '$title erledigt';
  }

  @override
  String snackNotDone(String title) {
    return '$title wieder geöffnet';
  }

  @override
  String snackExtended(String title, String time) {
    return '$title endet jetzt um $time';
  }

  @override
  String snackShifted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben verschoben',
      one: '1 Aufgabe verschoben',
    );
    return '$_temp0';
  }

  @override
  String snackShiftedPartial(int count, String pin) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben verschoben · gestoppt bei $pin (angeheftet)',
      one: '1 Aufgabe verschoben · gestoppt bei $pin (angeheftet)',
      zero: 'Nichts verschoben: $pin ist angeheftet',
    );
    return '$_temp0';
  }

  @override
  String sheetMetaDay(String day, String range, String duration) {
    return '$day · $range · $duration';
  }

  @override
  String get sheetToday => 'Heute';

  @override
  String get sheetTomorrow => 'Morgen';

  @override
  String get sheetInbox => 'Eingang';

  @override
  String get sheetDone => 'Erledigt';

  @override
  String get sheetUndone => 'Nicht erledigt';

  @override
  String get sheetExtend => '+15 min';

  @override
  String get sheetShift => 'Verschieben';

  @override
  String get sheetMove => 'Verlegen';

  @override
  String get sheetEdit => 'Bearbeiten';

  @override
  String sheetSubtasks(int done, int total) {
    return 'Unteraufgaben · $done von $total';
  }

  @override
  String get sheetSubtasksNone => 'Unteraufgaben';

  @override
  String get sheetAddSubtask => '+ Neu';

  @override
  String get sheetNewSubtask => 'Neue Unteraufgabe';

  @override
  String get sheetAlerts => 'Hinweise';

  @override
  String get sheetRepeat => 'Wiederholen';

  @override
  String get sheetLook => 'Farbe und Symbol';

  @override
  String get sheetNever => 'Nie';

  @override
  String get sheetNoAlerts => 'Keine';

  @override
  String get sheetNotFound => 'Diese Aufgabe ist nicht mehr da';

  @override
  String get alertAtStart => 'zu Beginn';

  @override
  String get alertAtEnd => 'am Ende';

  @override
  String alertBefore(int minutes) {
    return '$minutes min vorher';
  }

  @override
  String alertOverdue(int minutes) {
    return '$minutes min nach Ende';
  }

  @override
  String alertJoin(String first, String rest) {
    return '$first · $rest';
  }

  @override
  String get repeatDaily => 'Täglich';

  @override
  String get repeatWeekdays => 'Werktags';

  @override
  String repeatWeekly(String days) {
    return 'Wöchentlich am $days';
  }

  @override
  String get repeatMonthly => 'Monatlich';

  @override
  String get repeatYearly => 'Jährlich';

  @override
  String get repeatCustom => 'Eigene';

  @override
  String listJoin(String first, String rest) {
    return '$first, $rest';
  }

  @override
  String sheetLeftSuffix(String left) {
    return ' · $left';
  }

  @override
  String get colourIconCaption => 'Farbe und Symbol';

  @override
  String get colourIconMore => 'Alle Symbole';

  @override
  String get editorCaption => 'Aufgabe bearbeiten';

  @override
  String get editorTitleHint => 'Was steht an?';

  @override
  String get editorWhen => 'Wann';

  @override
  String get editorStart => 'Beginn';

  @override
  String editorEndsAt(String time) {
    return '→ $time';
  }

  @override
  String get editorDuration => 'Dauer';

  @override
  String get editorNotes => 'Notizen';

  @override
  String get editorNotesHint => 'Notizen hinzufügen';

  @override
  String get editorSave => 'Speichern';

  @override
  String get editorMoveToInbox => 'In den Eingang';

  @override
  String get editorDelete => 'Aufgabe löschen';

  @override
  String editorDeleteConfirm(String title) {
    return '“$title” löschen?';
  }

  @override
  String get editorDeleteBody =>
      'Sie kommt für 30 Tage in den Papierkorb. Du kannst es direkt danach rückgängig machen.';

  @override
  String get editorCancel => 'Abbrechen';

  @override
  String snackDeleted(String title) {
    return '$title gelöscht';
  }

  @override
  String snackMovedToInbox(String title) {
    return '$title in den Eingang verschoben';
  }

  @override
  String get editorPickDay => 'Tag wählen';

  @override
  String dragDropAt(String time) {
    return '→ $time';
  }

  @override
  String snackMoved(String title, String time) {
    return '$title auf $time verschoben';
  }

  @override
  String snackMovedDay(String title, String day) {
    return '$title auf $day verschoben';
  }

  @override
  String get shiftChipLabel => 'Spätere mitverschieben';

  @override
  String get shiftChipCalendar => 'Auch Kalendertermine';

  @override
  String snackMovedShifted(String title, String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$title auf $time verschoben · $count spätere Aufgaben mitverschoben',
      one: '$title auf $time verschoben · 1 spätere Aufgabe mitverschoben',
      zero: '$title auf $time verschoben',
    );
    return '$_temp0';
  }

  @override
  String snackMovedShiftedPartial(String title, String time, String pin) {
    return '$title auf $time verschoben · gestoppt bei $pin (angeheftet)';
  }

  @override
  String get selectAction => 'Auswählen';

  @override
  String selectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
      one: '1 ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get selectionClose => 'Auswahl beenden';

  @override
  String get selectionMove => 'Verschieben';

  @override
  String get selectionMoveTitle => 'Verschieben nach';

  @override
  String get selectionDuplicate => 'Duplizieren';

  @override
  String get selectionColour => 'Farbe';

  @override
  String get selectionDelete => 'Löschen';

  @override
  String selectionDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben löschen?',
      one: '1 Aufgabe löschen?',
    );
    return '$_temp0';
  }

  @override
  String snackManyMoved(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben auf $day verschoben',
      one: '1 Aufgabe auf $day verschoben',
    );
    return '$_temp0';
  }

  @override
  String snackManyDuplicated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben dupliziert',
      one: '1 Aufgabe dupliziert',
    );
    return '$_temp0';
  }

  @override
  String snackManyRecoloured(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Farbe von $count Aufgaben geändert',
      one: 'Farbe von 1 Aufgabe geändert',
    );
    return '$_temp0';
  }

  @override
  String snackManyDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben in den Papierkorb verschoben',
      one: '1 Aufgabe in den Papierkorb verschoben',
    );
    return '$_temp0';
  }

  @override
  String get inboxSchedule => 'Einplanen';

  @override
  String get inboxTrash => 'In den Papierkorb';

  @override
  String inboxRowLabel(String title, String length) {
    return '$title, $length';
  }

  @override
  String inboxSummary(int count, String work) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht eingeplant',
      one: '1 nicht eingeplant',
    );
    return '$_temp0 · $work Arbeit';
  }

  @override
  String get inboxAddHint => 'Mama morgen 15 Uhr anrufen 20 min';

  @override
  String get inboxAddLabel => 'Aufgabe hinzufügen';

  @override
  String get inboxFilterAll => 'Alle';

  @override
  String get inboxFilterUnder30 => 'Unter 30 min';

  @override
  String get inboxFilterFits => 'Passt heute';

  @override
  String inboxNextSlot(String range, String title) {
    return 'Nächste freie Zeit heute: $range · passt für $title';
  }

  @override
  String get inboxPlace => 'Einsetzen';

  @override
  String inboxCompleted(int count) {
    return 'Erledigt · $count';
  }

  @override
  String get inboxEmpty => 'Eingang ist leer';

  @override
  String get inboxEmptyBody =>
      'Aufgaben ohne Uhrzeit warten hier. Tippe auf + oder füge eine Liste ein, um mehrere hinzuzufügen.';

  @override
  String get inboxNoMatch => 'Nichts passt zu diesem Filter';

  @override
  String get inboxUntitled => 'Neue Aufgabe';

  @override
  String inboxScheduleTitle(String title) {
    return '$title einplanen';
  }

  @override
  String whenMoveTitle(String title) {
    return '$title verschieben';
  }

  @override
  String whenKeepsLength(String when) {
    return '$when · behält die Dauer';
  }

  @override
  String whenFromInbox(String length) {
    return 'Aus dem Eingang · $length';
  }

  @override
  String get whenFreeTime => 'Freie Zeit';

  @override
  String get whenPickDay => 'Oder Tag und Uhrzeit wählen';

  @override
  String get whenDate => 'Datum…';

  @override
  String whenMoveTo(String time) {
    return 'Auf $time verschieben';
  }

  @override
  String whenPlaceAt(String time) {
    return 'Um $time einplanen';
  }

  @override
  String whenRangeFree(String range) {
    return '$range · frei';
  }

  @override
  String whenRangeOverlaps(String range, String title) {
    return '$range · überschneidet sich mit $title';
  }

  @override
  String get whenBarLabel => 'Startzeit';

  @override
  String inboxScheduleToday(String range) {
    return 'Heute, $range';
  }

  @override
  String inboxScheduleTomorrow(String range) {
    return 'Morgen, $range';
  }

  @override
  String get inboxScheduleNone =>
      'Heute und morgen ist keine Zeit frei. Schaff Platz unter Heute oder zieh die Aufgabe aus der Woche hinein.';

  @override
  String snackScheduled(String title, String when) {
    return '$title eingeplant für $when';
  }

  @override
  String snackAddedInbox(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben hinzugefügt',
      one: '$title zum Eingang hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String snackAddedTimed(String title, String when) {
    return '$title hinzugefügt für $when';
  }

  @override
  String snackTrashed(String title) {
    return '$title in den Papierkorb verschoben';
  }

  @override
  String get addTitleLabel => 'Titel';

  @override
  String get addTypeTimeHint =>
      'Gib auch eine Zeit ein: ‘Einkaufen 17 Uhr 1 h’';

  @override
  String addRemoveToken(String token) {
    return '“$token” entfernen';
  }

  @override
  String get addSuggestions => 'Vorschläge';

  @override
  String get addFromHabits => 'aus deinen Gewohnheiten';

  @override
  String addHabitUsual(String range, String length) {
    return 'meist $range · $length';
  }

  @override
  String addHabitNoTime(String length) {
    return 'keine feste Zeit · $length';
  }

  @override
  String addHabitLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String get addToInbox => 'Lieber in den Eingang';

  @override
  String get addBack => 'Zurück';

  @override
  String addWhenOnDay(String day, String time) {
    return '$day, $time';
  }

  @override
  String get pickerLabel => 'Beginn';

  @override
  String addWhenSummary(String day, String range, String length) {
    return '$day · $range · $length';
  }

  @override
  String get addTimeCaption => 'Uhrzeit';

  @override
  String get addDurationCaption => 'Dauer';

  @override
  String addFreeUntil(String time) {
    return 'Frei bis $time · keine Überschneidung';
  }

  @override
  String addOverlaps(int count, String title, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Überschneidet sich mit $title und $others weiteren',
      one: 'Überschneidet sich mit $title',
    );
    return '$_temp0 · du kannst sie trotzdem hinzufügen';
  }

  @override
  String addLandsOn(String day, String range) {
    return 'Landet am $day um $range';
  }

  @override
  String get addSlotFree => 'die Zeit ist frei';

  @override
  String addSlotBusy(String title) {
    return 'überschneidet sich mit $title';
  }

  @override
  String get addAdd => 'Hinzufügen';

  @override
  String get addAnother => 'Noch eine';

  @override
  String durationChipMinutes(int minutes) {
    return '$minutes';
  }

  @override
  String durationChipHours(String hours) {
    return '$hours h';
  }

  @override
  String get inboxPickTime => 'Zeit wählen …';

  @override
  String get durationSheetTitle => 'Dauer';

  @override
  String get durationTypeLabel => 'Oder Dauer eingeben';

  @override
  String durationEnds(String time) {
    return 'endet $time';
  }

  @override
  String durationFitsBefore(String title, String time) {
    return 'Passt noch vor $title um $time';
  }

  @override
  String durationFitsWindDown(String time) {
    return 'Passt vor die Abendruhe um $time';
  }

  @override
  String durationRunsInto(String title, String time) {
    return 'Reicht in $title um $time';
  }

  @override
  String durationPastWindDown(String time) {
    return 'Reicht über die Abendruhe um $time';
  }

  @override
  String get durationPresets => 'Vorlagen';

  @override
  String get durationReset => 'Zurücksetzen';

  @override
  String get durationAddPreset => 'Vorlage';

  @override
  String get durationAddPresetLabel => 'Diese Dauer als Vorlage behalten';

  @override
  String durationRemovePreset(String length) {
    return 'Vorlage $length entfernen';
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
  String get addMoreTime => 'Weitere Zeitoptionen';

  @override
  String get addMoreDuration => 'Weitere Dauern';

  @override
  String get timeMenuChangeDay => 'Tag ändern';

  @override
  String get timeMenuPickWeek => 'Aus der Woche wählen';

  @override
  String get timeMenuAllDay => 'Ganztägig machen';

  @override
  String get timeMenuTimed => 'Uhrzeit festlegen';

  @override
  String get timeMenuInbox => 'In den Eingang';

  @override
  String get timeMenuZone => 'Zeitzone';

  @override
  String get timeMenuType => 'Uhrzeit eingeben';

  @override
  String get zoneSearch => 'Stadt oder Zone suchen';

  @override
  String get weekPrevious => 'Vorherige Woche';

  @override
  String get weekNext => 'Nächste Woche';

  @override
  String get addAllDay => 'Ganztägig';

  @override
  String get addLandsOnEdit => 'Ändern';

  @override
  String addLandsOnAllDay(String day) {
    return 'Landet am $day · ganztägig';
  }

  @override
  String pasteAsk(int count) {
    return '$count Aufgaben hinzufügen?';
  }

  @override
  String pasteAdd(int count) {
    return '$count hinzufügen';
  }

  @override
  String get pasteKeep => 'Als eine behalten';

  @override
  String get searchSubtitle => 'Alles, was du geplant hast';

  @override
  String get searchFieldLabel => 'Titel, Notizen und Unteraufgaben durchsuchen';

  @override
  String get searchClear => 'Suche löschen';

  @override
  String searchRingLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
      zero: 'Keine Ergebnisse',
    );
    return '$_temp0';
  }

  @override
  String get searchFilterAll => 'Alle';

  @override
  String get searchFilterToday => 'Heute';

  @override
  String get searchFilterWeek => 'Diese Woche';

  @override
  String get searchFilterInbox => 'Eingang';

  @override
  String get searchFilterDone => 'Erledigt';

  @override
  String get searchFilterColour => 'Farbe';

  @override
  String get searchFilterIcon => 'Symbol';

  @override
  String get searchPickColour => 'Eine Farbe zeigen';

  @override
  String get searchPickIcon => 'Ein Symbol zeigen';

  @override
  String searchGroupToday(String weekday) {
    return '$weekday · Heute';
  }

  @override
  String get searchGroupInbox => 'Eingang';

  @override
  String searchMetaDay(String day, String range) {
    return '$day · $range';
  }

  @override
  String searchMetaDone(String when) {
    return '$when · Erledigt';
  }

  @override
  String searchMetaMissed(String when) {
    return '$when · nicht erledigt';
  }

  @override
  String searchMetaInbox(String length) {
    return 'Eingang · $length';
  }

  @override
  String searchRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String get searchRecent => 'Zuletzt';

  @override
  String searchRecentLabel(String query) {
    return 'Erneut nach $query suchen';
  }

  @override
  String get searchEmpty =>
      'Finde alles, was du geplant hast: Titel, Notizen und Unteraufgaben, auch erledigte.';

  @override
  String searchNoResults(String query) {
    return 'Keine Treffer für “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Versuch weniger Wörter oder einen anderen Filter.';

  @override
  String get searchShowAll => 'Alle zeigen';

  @override
  String searchDayLabel(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String settingsLocalOnly(String name) {
    return '$name · auf diesem Gerät';
  }

  @override
  String get settingsLocalOnlyNoName => 'Auf diesem Gerät';

  @override
  String settingsAvatarLabel(String name) {
    return 'Konto: $name';
  }

  @override
  String settingsAwake(String length) {
    return '$length wach';
  }

  @override
  String get settingsWakeUp => 'Aufstehen';

  @override
  String get settingsWindDown => 'Abendruhe';

  @override
  String get settingsSameEveryDay => 'Jeden Tag gleich';

  @override
  String settingsCustomDays(String days) {
    return '$days';
  }

  @override
  String get settingsWeekStarts => 'Woche beginnt am';

  @override
  String get settingsTimeFormat => 'Zeitformat';

  @override
  String settingsTimeSystem(String example) {
    return 'Gerät ($example)';
  }

  @override
  String get settingsTime12 => '12 h';

  @override
  String get settingsTime24 => '24 h';

  @override
  String get settingsPlanning => 'Planung';

  @override
  String get settingsDefaultDuration => 'Standarddauer';

  @override
  String get settingsSnap => 'Raster';

  @override
  String settingsSnapValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get settingsShiftLater => 'Spätere mitverschieben';

  @override
  String get settingsShiftAsk => 'Jedes Mal fragen';

  @override
  String get settingsShiftAlways => 'Immer';

  @override
  String get settingsShiftNever => 'Nie';

  @override
  String get settingsShowFree => 'Freie Zeit zeigen';

  @override
  String get settingsShowFreeDetail => 'Gepunktete Lücken auf dem Faden';

  @override
  String get settingsLateNudge => 'Hinweis bei Verspätung';

  @override
  String get settingsLateNudgeDetail =>
      'Bietet an, den Rest des Tages zu verschieben';

  @override
  String get settingsRoll => 'Offenes auf morgen schieben';

  @override
  String get settingsRollDetail => 'Sonst geht es zurück in den Eingang';

  @override
  String get settingsReminders => 'Erinnerungen';

  @override
  String get settingsTaskStarts => 'Aufgabenbeginn';

  @override
  String get settingsAlertNone => 'Kein Hinweis';

  @override
  String get settingsAlertAtStart => 'Zu Beginn';

  @override
  String settingsAlertBefore(int minutes) {
    return '$minutes min vorher';
  }

  @override
  String get settingsWindDownReminder => 'Erinnerung zur Abendruhe';

  @override
  String get settingsWindDownReminderDetail =>
      'Zur Abendruhe, mit der ersten Aufgabe von morgen';

  @override
  String get settingsLook => 'Aussehen';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeSystem => 'Wie dieses Gerät';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsAccent => 'Akzent';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsData => 'Daten';

  @override
  String get settingsTrash => 'Papierkorb';

  @override
  String get settingsTrashDetail => 'Gelöschte Aufgaben bleiben 30 Tage';

  @override
  String get settingsTrashEmpty => 'Papierkorb ist leer';

  @override
  String get settingsRestore => 'Wiederherstellen';

  @override
  String settingsRestored(String title) {
    return '$title wiederhergestellt';
  }

  @override
  String get trashDeleteNow => 'Jetzt löschen';

  @override
  String trashDeleteNowTitle(String title) {
    return '„$title“ jetzt löschen?';
  }

  @override
  String get trashDeleteNowBody =>
      'Danach lässt es sich nicht mehr wiederherstellen.';

  @override
  String get trashDeleteNowAction => 'Löschen';

  @override
  String get trashEmptyTitle => 'Papierkorb leeren?';

  @override
  String trashEmptyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben werden gelöscht.',
      one: '1 Aufgabe wird gelöscht.',
    );
    return '$_temp0 Danach lassen sie sich nicht mehr wiederherstellen.';
  }

  @override
  String get trashEmptyAction => 'Papierkorb leeren';

  @override
  String get trashEmptied => 'Papierkorb geleert';

  @override
  String get settingsAbout => 'Über';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsWhatsNew => 'Neuigkeiten';

  @override
  String changelogVersion(String version) {
    return 'Version $version';
  }

  @override
  String changelogInstalled(String version) {
    return 'Version $version · auf diesem Gerät';
  }

  @override
  String get changelogIntro =>
      'Was sich in jeder Version von Dottoday geändert hat.';

  @override
  String get releaseNotes010 =>
      'Plane deinen Tag an einem Faden: Zieh eine Aufgabe, um sie zu verschieben, zieh ihren Rand, um ihre Dauer zu ändern, und verschieb alles danach in einem Zug.\nFüge eine Aufgabe mit zwei Tipps hinzu, gib Zeiten in normalen Worten ein oder füge eine Liste ein, um mehrere auf einmal anzulegen.\nWiederkehrende Aufgaben, Erinnerungen mit Vorlauf und deine Kalender auf der Zeitleiste.\nSync zwischen iPhone, Android, Mac und Web, mit sichtbarem Status und ohne Datenverlust.\nExportiere alles als JSON, CSV oder Kalenderdatei und spiel ein Backup wieder ein.\nSende Feedback aus den Einstellungen und lies nach jedem Update hier die Neuigkeiten.';

  @override
  String whatsNewBanner(String version) {
    return 'Dottoday $version ist da';
  }

  @override
  String get whatsNewOpen => 'Neuigkeiten ansehen';

  @override
  String get settingsFeedback => 'Feedback senden';

  @override
  String get settingsFeedbackIntro =>
      'Öffnet einen Entwurf in deiner Mail-App, den du von dort sendest. Inhalte deiner Aufgaben sind nicht enthalten.';

  @override
  String get settingsFeedbackDiagnostics => 'Diagnosedaten anhängen';

  @override
  String get settingsFeedbackDiagnosticsHint =>
      'App-Version, Gerätetyp, Sync-Status und wie viele Aufgaben du hast – nie, was darin steht.';

  @override
  String get settingsFeedbackDiagnosticsFailed =>
      'Diagnosedaten konnten nicht gelesen werden, die E-Mail geht ohne sie raus.';

  @override
  String get settingsFeedbackPreview => 'Wird am Ende deiner E-Mail angefügt:';

  @override
  String get settingsFeedbackWrite => 'E-Mail schreiben';

  @override
  String get settingsFeedbackSubject => 'Feedback zu Dottoday';

  @override
  String get settingsFeedbackNoMail =>
      'Auf diesem Gerät ist keine Mail-App eingerichtet.';

  @override
  String settingsAccentLabel(String name) {
    return 'Akzent $name';
  }

  @override
  String get dayCardYesterdaySuffix => ' · Gestern';

  @override
  String get dayCardTomorrowSuffix => ' · Morgen';

  @override
  String spreadPlanned(int count) {
    return '$count geplant';
  }

  @override
  String spreadSubtitle(String date, int done, int total) {
    return '$date · $done von $total erledigt';
  }

  @override
  String get spreadPreviousDay => 'Vorheriger Tag';

  @override
  String get spreadNextDay => 'Nächster Tag';

  @override
  String threadDropInbox(String duration) {
    return '$duration frei · Aufgabe aus dem Eingang hier ablegen';
  }

  @override
  String get runningLate => 'Ich bin spät dran';

  @override
  String runningLateBy(int minutes) {
    return '+$minutes min';
  }

  @override
  String snackRunningLate(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben um $minutes min nach hinten verschoben',
      one: '1 Aufgabe um $minutes min nach hinten verschoben',
      zero: 'Nichts mehr zu verschieben',
    );
    return '$_temp0';
  }

  @override
  String snackRunningLatePartial(int count, int minutes, String pinned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben um $minutes min nach hinten verschoben',
      one: '1 Aufgabe um $minutes min nach hinten verschoben',
    );
    return '$_temp0 · $pinned bleibt, wo es ist';
  }

  @override
  String get spreadNothing => 'Nichts geplant';

  @override
  String threadFreeFits(String duration, String title) {
    return '$duration frei · $title passt';
  }

  @override
  String inboxFitsToday(String time) {
    return 'Passt heute $time';
  }

  @override
  String inboxFitsDay(String day, String time) {
    return 'Passt $day $time';
  }

  @override
  String get inboxFitsNone => 'Diese Woche kein Platz';

  @override
  String inboxAddedMeta(String duration, String when) {
    return '$duration · hinzugefügt $when';
  }

  @override
  String get inboxAddedToday => 'heute';

  @override
  String get inboxAddedYesterday => 'gestern';

  @override
  String inboxSortLabel(String order) {
    return 'Sortieren: $order';
  }

  @override
  String get inboxSortAdded => 'hinzugefügt';

  @override
  String get inboxSortDuration => 'Dauer';

  @override
  String get inboxSortFit => 'erste freie Zeit';

  @override
  String get inboxAutoPlan => 'Woche automatisch planen';

  @override
  String snackAutoPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben diese Woche eingeplant',
      one: '1 Aufgabe diese Woche eingeplant',
      zero: 'Diese Woche passt nichts',
    );
    return '$_temp0';
  }

  @override
  String snackAutoPlannedPartial(int count, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben eingeplant',
      one: '1 Aufgabe eingeplant',
    );
    return '$_temp0 · $left noch im Eingang';
  }

  @override
  String get inboxDropToday => 'Auf heute ziehen';

  @override
  String inboxDropTodayFree(String duration) {
    return '$duration frei';
  }

  @override
  String inboxDropHint(String keys) {
    return 'Zieh eine Aufgabe auf eine gepunktete Lücke oder drück $keys in einer Zeile, um sie in die erste passende Lücke zu setzen.';
  }

  @override
  String inboxUnscheduledCount(int count) {
    return '$count nicht eingeplant';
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
    return '$planned geplant von $awake wach';
  }

  @override
  String weekBusiest(String day, String planned) {
    return 'Am vollsten · $day · $planned';
  }

  @override
  String weekLightest(String day, String planned) {
    return 'Am ruhigsten · $day · $planned';
  }

  @override
  String weekFree(String free) {
    return 'Frei · $free ungeplant';
  }

  @override
  String weekDone(int done, int total) {
    return 'Erledigt · $done von $total';
  }

  @override
  String get weekBusiestTag => 'Am vollsten';

  @override
  String get weekLightestTag => 'Am ruhigsten';

  @override
  String get weekTitle => 'Diese Woche';

  @override
  String weekSubtitle(String range, int done, int total, String planned) {
    return '$range · $done von $total erledigt · $planned geplant';
  }

  @override
  String weekDayFree(String free) {
    return '$free frei';
  }

  @override
  String weekTodayDay(String day) {
    return '$day · Heute';
  }

  @override
  String gridDayDone(String count) {
    return '$count erledigt';
  }

  @override
  String gridTodayCount(String done, String total, String planned) {
    return '$done von $total · $planned';
  }

  @override
  String get gridMoveEarlier => 'Früher legen';

  @override
  String get gridMoveLater => 'Später legen';

  @override
  String get gridMoveDayBefore => 'Auf den Vortag legen';

  @override
  String get gridMoveDayAfter => 'Auf den Folgetag legen';

  @override
  String inspectorRegion(Object title) {
    return 'Inspektor: $title';
  }

  @override
  String inspectorExtendChip(int minutes) {
    return '+$minutes';
  }

  @override
  String inspectorExtendLabel(int minutes) {
    return 'Aufgabe um $minutes Minuten verlängern';
  }

  @override
  String get inspectorShiftRest => 'Rest verschieben';

  @override
  String get inspectorDate => 'Datum';

  @override
  String get inspectorEnd => 'Ende';

  @override
  String get inspectorAddAlert => 'Hinweis hinzufügen';

  @override
  String inspectorOverlaps(String other, String range) {
    return 'Überschneidet sich mit $other $range';
  }

  @override
  String get inspectorShow => 'Inspektor einblenden';

  @override
  String get inspectorHide => 'Inspektor ausblenden';

  @override
  String get weekViewWeek => 'Woche';

  @override
  String get weekViewMonth => 'Monat';

  @override
  String get weekToday => 'Heute';

  @override
  String weekDropAt(String day, String range) {
    return '$day · $range';
  }

  @override
  String weekCardLeft(int minutes) {
    return 'noch $minutes min';
  }

  @override
  String weekCardSkipped(String range) {
    return '$range · übersprungen';
  }

  @override
  String weekRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String monthStats(int done, int missed, int ahead) {
    return '$done erledigt · $missed nicht erledigt · $ahead anstehend';
  }

  @override
  String monthStatsBusiest(String stats, String day) {
    return '$stats · vollster Tag $day';
  }

  @override
  String get editorClose => 'Schließen';

  @override
  String get editorEscKey => 'esc';

  @override
  String get shortcutsTitle => 'Tastaturkurzbefehle';

  @override
  String get shortcutsEverywhere => 'Überall';

  @override
  String get shortcutsTodaySection => 'Heute';

  @override
  String get shortcutsWeekMonth => 'Woche und Monat';

  @override
  String get shortcutsInbox => 'Eingang';

  @override
  String get shortcutsEditor => 'Aufgabe bearbeiten';

  @override
  String get shortcutAdd => 'Aufgabe hinzufügen';

  @override
  String get shortcutGoToday => 'Zu Heute';

  @override
  String get shortcutGoNow => 'Zu „Jetzt“ gehen';

  @override
  String get shortcutGoInbox => 'Zum Eingang';

  @override
  String get shortcutGoWeek => 'Zur Woche';

  @override
  String get shortcutGoMonth => 'Zum Monat';

  @override
  String get shortcutShowKeys => 'Diese Kurzbefehle zeigen';

  @override
  String get shortcutPrevDay => 'Vorheriger Tag';

  @override
  String get shortcutNextDay => 'Nächster Tag';

  @override
  String get shortcutBackToday => 'Zurück zu heute';

  @override
  String get shortcutGoToDate => 'Zu einem Datum gehen';

  @override
  String get shortcutDoneLive => 'Aktuelle Aufgabe als erledigt markieren';

  @override
  String get shortcutPrevPeriod => 'Vorherige Woche bzw. vorheriger Monat';

  @override
  String get shortcutNextPeriod => 'Nächste Woche bzw. nächster Monat';

  @override
  String get shortcutThisPeriod => 'Diese Woche bzw. dieser Monat';

  @override
  String get shortcutPlaceFirst =>
      'Ausgewählte Aufgabe in die erste freie Lücke setzen';

  @override
  String get shortcutAutoPlan => 'Woche automatisch planen';

  @override
  String get shortcutSave => 'Sichern und schließen';

  @override
  String get shortcutDone => 'Als erledigt markieren';

  @override
  String get shortcutClose => 'Schließen';

  @override
  String get repeatTitle => 'Wiederholen';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Tage',
      one: 'Jeden Tag',
    );
    return '$_temp0';
  }

  @override
  String get repeatEveryWeekday => 'Jeden Werktag';

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Wochen',
      one: 'Jede Woche',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeksOn(int count, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Wochen am $days',
      one: 'Jede Woche am $days',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonthsOnDay(int count, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate am $day.',
      one: 'Jeden Monat am $day.',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonthsOnNth(int count, String nth, String weekday) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate am $nth $weekday',
      one: 'Jeden Monat am $nth $weekday',
    );
    return '$_temp0';
  }

  @override
  String repeatNth(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '1': 'ersten',
      '2': 'zweiten',
      '3': 'dritten',
      '4': 'vierten',
      'other': 'letzten',
    });
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Jahre',
      one: 'Jedes Jahr',
    );
    return '$_temp0';
  }

  @override
  String repeatTimes(String summary, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: 'einmal',
    );
    return '$summary · $_temp0';
  }

  @override
  String repeatUntil(String summary, String date) {
    return '$summary · bis $date';
  }

  @override
  String get repeatChoiceDaily => 'Jeden Tag';

  @override
  String get repeatChoiceWeekly => 'Jede Woche';

  @override
  String get repeatChoiceMonthly => 'Jeden Monat';

  @override
  String get repeatChoiceYearly => 'Jedes Jahr';

  @override
  String get repeatChoiceCustom => 'Eigene';

  @override
  String repeatOnDay(int day) {
    return 'Am $day.';
  }

  @override
  String repeatOnNth(String nth, String weekday) {
    return 'Am $nth $weekday';
  }

  @override
  String get repeatEvery => 'Alle';

  @override
  String repeatUnitDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wochen',
      one: 'Woche',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Monate',
      one: 'Monat',
    );
    return '$_temp0';
  }

  @override
  String get repeatIntervalLess => 'Weniger';

  @override
  String get repeatIntervalMore => 'Mehr';

  @override
  String get repeatEnds => 'Endet';

  @override
  String get repeatEndsNever => 'Nie';

  @override
  String get repeatEndsAfter => 'Nach';

  @override
  String get repeatEndsOn => 'An einem Datum';

  @override
  String repeatEndsAfterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: '1-mal',
    );
    return '$_temp0';
  }

  @override
  String get repeatDone => 'Fertig';

  @override
  String get scopeTitleEdit => 'Was ändern?';

  @override
  String get scopeTitleDelete => 'Was löschen?';

  @override
  String get scopeThis => 'Nur diese';

  @override
  String get scopeFollowing => 'Diese und folgende';

  @override
  String get scopeAll => 'Alle';

  @override
  String get scopeAllDetail => 'Vergangene bleiben, wie sie waren';

  @override
  String snackSeriesChanged(String title) {
    return '$title geändert';
  }

  @override
  String snackSeriesNotSent(String calendar) {
    return 'Nur in Dottoday geändert. $calendar war nicht erreichbar.';
  }

  @override
  String seriesDeleteCalendarTitle(String calendar) {
    return 'Auch aus $calendar löschen?';
  }

  @override
  String get seriesDeleteOnlyHere => 'Nur in Dottoday';

  @override
  String seriesDeleteFromCalendar(String calendar) {
    return 'Auch aus $calendar löschen';
  }

  @override
  String get seriesDeleteFromCalendarDetail =>
      'Alle Wiederholungen verschwinden, auf all deinen Geräten. Rückgängig hier stellt sie nicht wieder her.';

  @override
  String snackSeriesDeletedThere(String title, String calendar) {
    return '$title hier und aus $calendar gelöscht';
  }

  @override
  String snackSeriesNotDeletedThere(String calendar) {
    return 'In Dottoday gelöscht. $calendar war nicht erreichbar.';
  }

  @override
  String snackSeriesDeleted(String title) {
    return '$title gelöscht';
  }

  @override
  String snackRepeatSet(String title, String summary) {
    return '$title wiederholt sich: $summary';
  }

  @override
  String snackRepeatStopped(String title) {
    return '$title wiederholt sich nicht mehr';
  }

  @override
  String get alertsTitle => 'Hinweise';

  @override
  String get alertsAdd => 'Hinweis hinzufügen';

  @override
  String get alertsMax => 'Bis zu 5 Hinweise';

  @override
  String alertsRemove(String alert) {
    return '$alert entfernen';
  }

  @override
  String get alertsWindDown => 'Erinnerung zur Abendruhe';

  @override
  String get alertsWindDownDetail =>
      'Jeden Abend, mit der ersten Aufgabe von morgen';

  @override
  String get alertsDone => 'Fertig';

  @override
  String snackAlertsSaved(String title) {
    return 'Hinweise für $title aktualisiert';
  }

  @override
  String subtaskRemove(String title) {
    return '$title entfernen';
  }

  @override
  String subtaskMenu(String title) {
    return 'Optionen für $title';
  }

  @override
  String get subtaskSetTime => 'Dauer festlegen';

  @override
  String get taskPullUp =>
      'Nach oben ziehen für Datum, Erinnerungen, Schritte und Notizen';

  @override
  String editorSavedAt(String time) {
    return 'Gespeichert · $time';
  }

  @override
  String get editorTimeSheet => 'Zeit und Dauer';

  @override
  String subtaskReorder(String title) {
    return '$title umsortieren';
  }

  @override
  String get subtaskMoveUp => 'Nach oben';

  @override
  String get subtaskMoveDown => 'Nach unten';

  @override
  String subtaskRename(String title) {
    return '$title umbenennen';
  }

  @override
  String get subtaskNow => 'jetzt';

  @override
  String get subtaskEveryTime => 'Diese Liste jedes Mal verwenden';

  @override
  String snackSubtaskRemoved(String title) {
    return '$title entfernt';
  }

  @override
  String snackListEveryTime(String title) {
    return '$title bekommt jedes Mal diese Liste';
  }

  @override
  String get colourIconTitle => 'Farbe und Symbol';

  @override
  String get colourIconDone => 'Fertig';

  @override
  String get lookPaletteLabel => 'Farbe, wischen für mehr';

  @override
  String get lookAllColours => 'Alle Farben';

  @override
  String get lookCurrent => 'Aktuell';

  @override
  String get lookSuggested => 'Vorgeschlagen';

  @override
  String get lookRecent => 'Zuletzt';

  @override
  String get lookRecentlyUsed => 'Zuletzt verwendet';

  @override
  String lookAllIcons(String count) {
    return 'Alle Symbole · $count durchsuchen';
  }

  @override
  String get lookHint =>
      'Farben wischen; nach oben ziehen oder Alle Symbole für die ganze Sammlung.';

  @override
  String lookSearch(String count) {
    return '$count Symbole durchsuchen';
  }

  @override
  String lookTitleOf(String icon, String colour) {
    return '$icon · $colour';
  }

  @override
  String get lookPreviewStates => 'Geplant · läuft · erledigt';

  @override
  String get lookRingSame => 'Ring = deine Farbe (schon 3:1)';

  @override
  String lookRingAdjusted(String hex) {
    return 'Ring auf $hex angepasst, damit er sichtbar bleibt (3:1)';
  }

  @override
  String get lookAhead => 'Geplant';

  @override
  String get lookInProgress => 'Läuft';

  @override
  String get lookDone => 'Erledigt';

  @override
  String get lookColourSlider => 'Farbe';

  @override
  String get lookShadeSlider => 'Ton';

  @override
  String get lookDottodayColours => 'Dottoday-Farben';

  @override
  String get lookYourColours => 'Deine Farben';

  @override
  String get lookEdit => 'Bearbeiten';

  @override
  String get lookAddColour => 'In Deine Farben sichern';

  @override
  String lookRemoveColour(String colour) {
    return '$colour entfernen';
  }

  @override
  String get lookHexLabel => 'Hex-Farbe';

  @override
  String get lookIcon => 'Symbol';

  @override
  String get lookAllIconsOpen => 'Alle Symbole …';

  @override
  String get lookCustomColour => 'Eigene Farbe';

  @override
  String get lookCustomColourOpen => 'Eigene Farbe …';

  @override
  String get lookFieldLabel => 'Sättigung und Helligkeit';

  @override
  String get lookHueSlider => 'Farbton';

  @override
  String get lookEyedropper => 'Farbe vom Bildschirm aufnehmen';

  @override
  String get lookUseAndSave => 'Verwenden und sichern';

  @override
  String get lookShowColours => 'Farben einblenden …';

  @override
  String get lookMoreColours => 'Weitere Farben …';

  @override
  String get iconSearchHint => 'Symbole suchen';

  @override
  String iconSearchEmpty(String query) {
    return 'Keine Symbole für „$query“';
  }

  @override
  String get subtaskRenameTitle => 'Unteraufgabe umbenennen';

  @override
  String get subtaskRenameSave => 'Umbenennen';

  @override
  String editorZone(String city) {
    return 'Zeitzone · $city';
  }

  @override
  String get todayMenuLate => 'Ich bin spät dran …';

  @override
  String get todayMenuReview => 'Tag durchsehen';

  @override
  String get lateAmount => 'Wie viel später';

  @override
  String get lateShiftRest => 'Rest verschieben';

  @override
  String lateShiftPreview(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben rücken $minutes min nach hinten',
      one: '1 Aufgabe rückt $minutes min nach hinten',
      zero: 'Nichts mehr zu verschieben',
    );
    return '$_temp0';
  }

  @override
  String lateShiftPreviewPartial(int count, int minutes, String pinned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben rücken $minutes min nach hinten',
      one: '1 Aufgabe rückt $minutes min nach hinten',
    );
    return '$_temp0 · $pinned bleibt, wo es ist';
  }

  @override
  String lateSkip(String title) {
    return '“$title” überspringen';
  }

  @override
  String get lateSkipDetail =>
      'Gibt die Zeit frei, sonst verschiebt sich nichts';

  @override
  String lateShorten(String title) {
    return '“$title” kürzen';
  }

  @override
  String lateShortenDetail(int minutes, String end) {
    return 'Beginnt $minutes min später, endet weiter um $end';
  }

  @override
  String lateShortenTooShort(int minutes) {
    return 'Zu kurz, um $minutes min abzugeben';
  }

  @override
  String get lateNothingLeft => 'Heute steht nichts mehr an';

  @override
  String snackSkippedTask(String title) {
    return '“$title” übersprungen';
  }

  @override
  String snackShortened(String title, int minutes) {
    return '“$title” beginnt $minutes min später';
  }

  @override
  String get reviewTitle => 'Tagesrückblick';

  @override
  String reviewSummary(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get reviewAskTomorrow => 'Den Rest auf morgen verschieben?';

  @override
  String get reviewAskInbox => 'Den Rest in den Eingang legen?';

  @override
  String reviewMoveTomorrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auf morgen verschieben',
      one: '1 auf morgen verschieben',
    );
    return '$_temp0';
  }

  @override
  String reviewSendInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in den Eingang',
      one: '1 in den Eingang',
    );
    return '$_temp0';
  }

  @override
  String reviewStaying(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count weitere bleiben: Sie wiederholen sich oder stammen aus einem Kalender',
      one:
          '1 weitere bleibt: Sie wiederholt sich oder stammt aus einem Kalender',
    );
    return '$_temp0';
  }

  @override
  String get reviewAllDone => 'Nichts mehr zu verschieben';

  @override
  String snackRolled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben auf morgen verschoben',
      one: '1 Aufgabe auf morgen verschoben',
    );
    return '$_temp0';
  }

  @override
  String snackSentToInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben in den Eingang gelegt',
      one: '1 Aufgabe in den Eingang gelegt',
    );
    return '$_temp0';
  }

  @override
  String get promptNotNow => 'Nicht jetzt';

  @override
  String get lateNudgeTitle => 'Mehr Zeit nötig?';

  @override
  String lateNudgeDetail(String title, int minutes) {
    return '“$title” endete vor $minutes min';
  }

  @override
  String get lateNudgeAction => 'Aufholen';

  @override
  String get todayMenuDuplicate => 'Tag duplizieren …';

  @override
  String get todayMenuCopyText => 'Tag als Text kopieren';

  @override
  String get duplicateDayTitle => 'Auf welchen Tag kopieren?';

  @override
  String get snackDayCopied => 'Tag als Text kopiert';

  @override
  String inboxDoneOn(String date) {
    return 'Erledigt $date';
  }

  @override
  String inboxNotDone(String title) {
    return '“$title” als nicht erledigt markieren';
  }

  @override
  String get inboxClearCompleted => 'Erledigte entfernen';

  @override
  String snackBackInInbox(String title) {
    return '“$title” ist wieder im Eingang';
  }

  @override
  String snackClearedCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erledigte Aufgaben in den Papierkorb verschoben',
      one: '1 erledigte Aufgabe in den Papierkorb verschoben',
    );
    return '$_temp0';
  }

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsCalendars => 'Kalender';

  @override
  String get settingsCalendarsDetail => 'Termine auf deiner Zeitleiste';

  @override
  String get settingsExport => 'Exportieren';

  @override
  String get settingsExportDetail => 'Deine Daten, frei mitzunehmen';

  @override
  String get settingsHelp => 'Hilfe';

  @override
  String get settingsPrivacy => 'Datenschutz';

  @override
  String get settingsAboutApp => 'Über Dottoday';

  @override
  String get settingsBack => 'Zurück zu den Einstellungen';

  @override
  String get accountProfile => 'Profil';

  @override
  String get accountName => 'Name';

  @override
  String get accountNameNone => 'Nicht festgelegt';

  @override
  String get accountNameTitle => 'Dein Name';

  @override
  String get accountNameSave => 'Sichern';

  @override
  String get accountSync => 'Sync';

  @override
  String get accountLocalBody =>
      'Alles liegt auf diesem Gerät. Melde dich an, um zwischen deinen Geräten zu synchronisieren und eine sichere Kopie zu behalten.';

  @override
  String get accountApple => 'Mit Apple fortfahren';

  @override
  String get accountGoogle => 'Mit Google fortfahren';

  @override
  String get accountEmail => 'Mit E-Mail fortfahren';

  @override
  String get accountComingSoon =>
      'Die Anmeldung kommt mit Sync in einem späteren Update. Bis dahin verlässt nichts dieses Gerät.';

  @override
  String accountSignedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get accountSignOut => 'Abmelden';

  @override
  String get accountSignOutEverywhere => 'Überall abmelden';

  @override
  String get accountSignedOutHereOnly =>
      'Du bist auf diesem Gerät abgemeldet. Deine anderen Geräte konnten nicht abgemeldet werden, weil du offline bist. Um sie abzumelden, melde dich wieder an und wähle „Überall abmelden“, wenn du online bist.';

  @override
  String get accountHeldTasks =>
      'Einige Aufgaben auf diesem Gerät stammen aus einem anderen Konto. Sie sind auf diesem Gerät beiseitegelegt und werden nicht synchronisiert.';

  @override
  String get accountDelete => 'Konto löschen';

  @override
  String get accountDeleteTitle => 'Dein Konto löschen?';

  @override
  String get accountDeleteExportFirst => 'Erst meine Daten exportieren';

  @override
  String get accountDeleteBody =>
      'Dadurch werden dein Konto und alles damit Synchronisierte gelöscht. Auch deine Kopie auf diesem Gerät wird entfernt.';

  @override
  String get accountDeleteWord => 'LÖSCHEN';

  @override
  String get calendarsIntro =>
      'Deine Kalendertermine auf der Zeitleiste, neben deinen Aufgaben.';

  @override
  String get calendarsConnected => 'Verbunden';

  @override
  String get calendarsNone => 'Noch keine Kalender verbunden';

  @override
  String get calendarsConnect => 'Kalender verbinden';

  @override
  String get calendarsOnline => 'Google und Microsoft';

  @override
  String get calendarsOnlineIntro =>
      'Einmal verbunden, erscheinen sie auf jedem Gerät, auf dem du angemeldet bist. Ist ein Kalender auch auf diesem Gerät, schalte einen der beiden aus.';

  @override
  String get calendarsOnlineSignIn =>
      'Melde dich an, um Google oder Microsoft zu verbinden';

  @override
  String get calendarsConnectGoogle => 'Google Kalender verbinden';

  @override
  String get calendarsConnectMicrosoft => 'Microsoft Outlook verbinden';

  @override
  String get calendarsReconnect => 'Neu verbinden';

  @override
  String get calendarsReconnectDetail =>
      'Dottoday erreicht dieses Konto erst wieder, wenn du es neu verbindest';

  @override
  String get calendarsUnreachable => 'Dieses Konto war gerade nicht erreichbar';

  @override
  String get calendarsDisconnect => 'Trennen';

  @override
  String calendarsDisconnectTitle(String account) {
    return '$account trennen?';
  }

  @override
  String get calendarsDisconnectBody =>
      'Die Termine verschwinden auf jedem Gerät von deiner Zeitleiste. Termine mit deinen Unteraufgaben oder Notizen kommen in den Papierkorb.';

  @override
  String get calendarsShifting => 'Wenn sich der Tag verschiebt';

  @override
  String get calendarsMoveEvents => 'Auch Kalendertermine verschieben';

  @override
  String get calendarsMoveEventsDetail =>
      'Wenn du den Rest verschiebst. Geteilte und wiederkehrende Termine bleiben, wo sie sind.';

  @override
  String get calendarsAsk =>
      'Dottoday fragt dein Gerät einmal, ob es deine Kalender sehen darf. Danach wählst du, welche angezeigt werden.';

  @override
  String get calendarsOnDevice => 'Auf diesem Gerät';

  @override
  String get calendarsNoneOnDevice => 'Keine Kalender auf diesem Gerät';

  @override
  String get calendarsReadOnly => 'Nur lesen';

  @override
  String get calendarDeniedTitle => 'Kalenderzugriff ist aus';

  @override
  String get calendarDeniedBody =>
      'Dottoday kann deine Termine erst zeigen, wenn der Kalenderzugriff in den Geräteeinstellungen erlaubt ist.';

  @override
  String get calendarSettingsPath =>
      'Öffne die Einstellungen deines Geräts, such Dottoday und erlaube den Zugriff auf Kalender.';

  @override
  String get exportIntro =>
      'Deine Aufgaben gehören dir. Exportiere sie jederzeit, mit oder ohne Konto.';

  @override
  String get exportFormats => 'Formate';

  @override
  String get exportJson => 'Alles (JSON)';

  @override
  String get exportJsonDetail => 'Eine vollständige Kopie zum Wiederherstellen';

  @override
  String get exportCsv => 'Aufgaben (CSV)';

  @override
  String get exportCsvDetail => 'Öffnet sich in jeder Tabellenkalkulation';

  @override
  String get exportIcs => 'Kalender (.ics)';

  @override
  String get exportIcsDetail => 'Für andere Kalender-Apps';

  @override
  String get exportPlain =>
      'Exportdateien sind nicht verschlüsselt: Wer die Datei hat, kann deine Aufgaben lesen. Importierte Kalendertermine bleiben in ihrem Kalender und sind nicht enthalten.';

  @override
  String get exportDone => 'Exportiert';

  @override
  String get exportHandOffFailed =>
      'Konnte die Datei nicht sichern oder teilen. Es wurde nichts geändert.';

  @override
  String get exportRestore => 'Wiederherstellen';

  @override
  String get exportImport => 'Backup importieren …';

  @override
  String get exportImportDetail => 'Eine aus Dottoday exportierte JSON-Datei';

  @override
  String get exportImportTitle =>
      'Deine Aufgaben durch dieses Backup ersetzen?';

  @override
  String exportImportBody(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
      zero: 'keine Aufgaben',
    );
    return 'Diese Datei vom $date enthält $_temp0. Alles, was hier ist, aber nicht darin, kommt in den Papierkorb. Vorher wird ein Backup des aktuellen Stands angelegt.';
  }

  @override
  String get exportImportAction => 'Ersetzen';

  @override
  String get exportCancel => 'Abbrechen';

  @override
  String get exportImported => 'Backup importiert';

  @override
  String get exportNotBackup =>
      'Das ist kein Dottoday-Backup oder es stammt aus einer neueren Version von Dottoday. Es wurde nichts geändert.';

  @override
  String get exportTooLarge =>
      'Diese Datei ist größer als 25 MB und zu groß zum Importieren. Es wurde nichts geändert.';

  @override
  String get exportTooLargeToRestore =>
      'Dieser Export ist zu groß, um ihn mit dem aktuellen Importformat in Dottoday wiederherzustellen. Es wurde kein wiederherstellbarer Export erstellt.';

  @override
  String get importStorageFull =>
      'Es ist nicht genug Speicherplatz frei, um diese Sicherung zu importieren. Es wurde nichts geändert. Gib etwas Speicherplatz frei und versuche es erneut.';

  @override
  String get backupNotRestorable =>
      'Dieser Vorgang kann nicht fortgesetzt werden, weil Dottoday keine Sicherung erstellen kann, die sich wiederherstellen lässt. Deine vorhandenen Daten wurden nicht geändert.';

  @override
  String exportSetIntro(int count) {
    return 'Deine Daten sind groß, daher werden sie als $count Dateien gespeichert. Bewahre sie zusammen auf: Zum Wiederherstellen brauchst du jede einzelne.';
  }

  @override
  String exportSetDone(int count) {
    return 'Als $count Dateien exportiert';
  }

  @override
  String get exportCheckFiles => 'Meine Dateien prüfen…';

  @override
  String get exportCheckFilesDetail =>
      'Wähle alle Dateien aus, um zu bestätigen, dass sie vollständig sind';

  @override
  String exportCheckAll(int count) {
    return 'Alle $count Dateien sind da und vollständig.';
  }

  @override
  String exportCheckMissing(int missing, int count) {
    return 'Fehlende Dateien: $missing von $count. Wähle das Manifest und jeden Teil aus.';
  }

  @override
  String get exportCheckWrong =>
      'Diese Dateien gehören nicht zu diesem Export. Wähle die Dateien aus, die du gerade gespeichert hast.';

  @override
  String exportDownloadTitle(int count) {
    return '$count Dateien herunterladen';
  }

  @override
  String get exportDownload => 'Herunterladen';

  @override
  String get exportDownloaded => 'Heruntergeladen';

  @override
  String get exportDownloadNote =>
      'Dein Browser fragt eventuell, ob mehrere Downloads erlaubt sind.';

  @override
  String get importAddTitle => 'Rest dieser Sicherung hinzufügen';

  @override
  String importAddedCount(int added, int total) {
    return '$added von $total Dateien hinzugefügt.';
  }

  @override
  String get importAddFiles => 'Dateien hinzufügen…';

  @override
  String get importPartForeign =>
      'Diese Datei gehört nicht zu dieser Sicherung. Es wurde nichts geändert.';

  @override
  String accountDeleteExportUncertain(int count) {
    return 'Deine Daten wurden als $count Dateien übergeben. Wir können nicht bestätigen, dass du alle gespeichert hast. Prüfe deine Dateien oder exportiere erneut.';
  }

  @override
  String accountDeleteWithoutCopySetQuestion(int count) {
    return 'Ohne bestätigte Kopie löschen? Wir können nicht bestätigen, dass alle $count Dateien gespeichert wurden. Daten, die nicht anderswo gespeichert sind, können dauerhaft verloren gehen.';
  }

  @override
  String get exportBackups => 'Auf diesem Gerät';

  @override
  String get exportBackupsNote =>
      'Dottoday legt jeden Tag ein Backup an (die letzten 7) und eines vor jedem Import oder jeder Wiederherstellung – verschlüsselt und nur auf diesem Gerät.';

  @override
  String get exportBackupsNone =>
      'Noch keine Backups. Das erste wird beim nächsten Öffnen von Dottoday angelegt.';

  @override
  String get exportBackupDaily => 'Tägliches Backup';

  @override
  String get exportBackupPreImport => 'Vor einem Import';

  @override
  String get exportBackupPreRestore => 'Vor einer Wiederherstellung';

  @override
  String get exportRestoreTitle => 'Zu diesem Backup zurückkehren?';

  @override
  String exportRestoreBody(String date) {
    return 'Deine Aufgaben werden auf den Stand vom $date zurückgesetzt. Alles Neuere kommt in den Papierkorb. Vorher wird ein Backup des aktuellen Stands angelegt.';
  }

  @override
  String get exportRestoreAction => 'Wiederherstellen';

  @override
  String get exportRestored => 'Backup wiederhergestellt';

  @override
  String get helpIntro =>
      'Schnelle Antworten. Noch etwas? Sende unten Feedback.';

  @override
  String get helpMoveQ => 'Wie verschiebe ich eine Aufgabe?';

  @override
  String get helpMoveA =>
      'Zieh sie am Faden entlang an jede Stelle, auch über eine andere Aufgabe. Öffne sie › Dauer, um die Länge zu ändern. Lange drücken, um mehrere auszuwählen.';

  @override
  String get helpLateQ => 'Ich bin spät dran. Kann sich alles verschieben?';

  @override
  String get helpLateA =>
      'Ja: ⋯ › Ich bin spät dran verschiebt den Rest des Tages um 5, 15 oder 30 Minuten und stoppt an angehefteten Aufgaben. Du kannst die aktuelle Aufgabe auch überspringen oder kürzen.';

  @override
  String get helpRepeatQ => 'Wie funktionieren wiederkehrende Aufgaben?';

  @override
  String get helpRepeatA =>
      'Öffne eine Aufgabe › Wiederholen. Häkchen und Unteraufgaben gehören zum jeweiligen Tag, die nächste beginnt also frisch.';

  @override
  String get helpPasteQ => 'Kann ich viele Aufgaben auf einmal hinzufügen?';

  @override
  String get helpPasteA =>
      'Füge eine Liste in Hinzufügen oder das Eingangsfeld ein: Jede Zeile wird eine Aufgabe.';

  @override
  String get helpKeysQ => 'Gibt es Tastaturkurzbefehle?';

  @override
  String get helpKeysA =>
      'Drück auf dem Mac oder im Browser ⌘/ (sonst Strg+/), um alle zu sehen.';

  @override
  String get privacyLocalTitle => 'Auf deinem Gerät';

  @override
  String get privacyLocalBody =>
      'Aufgaben werden verschlüsselt auf diesem Gerät gespeichert, und die App funktioniert komplett offline.';

  @override
  String get privacyTrackTitle => 'Kein Tracking';

  @override
  String get privacyTrackBody =>
      'Keine Werbung, keine Analysen, keine Tracker von Dritten.';

  @override
  String get privacySyncTitle => 'Wenn du dich anmeldest';

  @override
  String get privacySyncBody =>
      'Sync sendet deine Aufgaben über eine verschlüsselte Verbindung an dein eigenes Konto und sonst nirgendwohin.';

  @override
  String get privacySearchTitle => 'Suchen';

  @override
  String get privacySearchBody =>
      'Letzte Suchen bleiben auf diesem Gerät und werden nie synchronisiert oder exportiert.';

  @override
  String get privacyClearSearches => 'Letzte Suchen löschen';

  @override
  String get privacyCrashTitle => 'Absturzberichte';

  @override
  String get privacyCrashBody =>
      'Stürzt die App ab, sendet sie die Art des Fehlers und die Stelle in der App. Nie deine Aufgaben, Notizen oder dein Konto.';

  @override
  String get privacyPolicyOpen => 'Datenschutzerklärung lesen';

  @override
  String get snackSearchesCleared => 'Letzte Suchen gelöscht';

  @override
  String get aboutLicences => 'Open-Source-Lizenzen';

  @override
  String get settingsSync => 'Sync';

  @override
  String get syncTitle => 'Sync';

  @override
  String get syncLocalOnlyBody =>
      'Deine Aufgaben sind nur auf diesem Gerät. Melde dich an, um sie zwischen deinen Geräten zu synchronisieren.';

  @override
  String get syncSignIn => 'Anmelden …';

  @override
  String get syncJustNow => 'Gerade eben synchronisiert';

  @override
  String syncMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Vor $minutes min synchronisiert',
      one: 'Vor 1 min synchronisiert',
    );
    return '$_temp0';
  }

  @override
  String syncAt(String when) {
    return 'Zuletzt synchronisiert $when';
  }

  @override
  String get syncNever => 'Noch nicht synchronisiert';

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen warten auf Sync',
      one: '1 Änderung wartet auf Sync',
      zero: 'Nichts wartet auf Sync',
    );
    return '$_temp0';
  }

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncStateSynced => 'Auf dem neuesten Stand';

  @override
  String get syncStateSyncing => 'Synchronisiert …';

  @override
  String get syncStateOffline =>
      'Offline. Änderungen werden hier gespeichert und synchronisiert, sobald du wieder online bist.';

  @override
  String get syncStateError =>
      'Konnte nicht synchronisieren. Deine Änderungen sind hier sicher; es wird erneut versucht.';

  @override
  String get syncConflicts => 'Auf zwei Geräten geändert';

  @override
  String get syncConflictHint =>
      'Die Änderung des anderen Geräts gilt, bis du wählst.';

  @override
  String syncConflictField(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'Titel',
      'start': 'Uhrzeit',
      'duration': 'Dauer',
      'notes': 'Notizen',
      'colour': 'Farbe',
      'status': 'Erledigt oder nicht',
      'other': 'Ein Detail',
    });
    return '$_temp0';
  }

  @override
  String get syncKeepMine => 'Meine behalten';

  @override
  String get syncKeepTheirs => 'Andere behalten';

  @override
  String get bannerOffline => 'Offline · hier funktioniert weiter alles';

  @override
  String bannerConflicts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen brauchen dich',
      one: '1 Änderung braucht dich',
    );
    return '$_temp0';
  }

  @override
  String get bannerReview => 'Ansehen';

  @override
  String get notifDeniedTitle => 'Mitteilungen sind aus';

  @override
  String get notifDeniedBody =>
      'Dottoday kann dich erst erinnern, wenn Mitteilungen in den Geräteeinstellungen erlaubt sind.';

  @override
  String get notifOpenSettings => 'Einstellungen öffnen';

  @override
  String get notifSettingsPath =>
      'Öffne die Einstellungen deines Geräts › Mitteilungen › Dottoday und erlaube Mitteilungen.';

  @override
  String syncSummary(String last, String pending) {
    return '$last · $pending';
  }

  @override
  String syncConflictHeading(String title, String field) {
    return '$title · $field';
  }

  @override
  String get recoveryLockedTitle => 'Dottoday kann deine Aufgaben nicht öffnen';

  @override
  String get recoveryLockedBody =>
      'Deine Aufgaben auf diesem Gerät sind mit einem Schlüssel gesperrt, der fehlt oder sich geändert hat. Das kann nach dem Wiederherstellen eines Geräts oder dem Leeren des Schlüsselbunds passieren.';

  @override
  String get recoveryFreshBody =>
      'Neu beginnen legt die alte Datei beiseite (sie wird nie gelöscht) und öffnet einen leeren Planer. Deine Aufgaben kommen zurück, wenn du dich zum Synchronisieren anmeldest oder einen Export importierst.';

  @override
  String get recoveryStartFresh => 'Neu beginnen';

  @override
  String get recoveryConfirm =>
      'Mit einem leeren Planer beginnen? Die alte Datei bleibt auf diesem Gerät.';

  @override
  String get recoveryConfirmYes => 'Ja, neu beginnen';

  @override
  String recoveryKept(String where) {
    return 'Deine alte Datei liegt unter $where';
  }

  @override
  String get recoveryTabTitle => 'Dottoday ist in einem anderen Tab geöffnet';

  @override
  String get recoveryTabBody =>
      'Damit deine Aufgaben sicher bleiben, kann immer nur ein Tab sie nutzen.';

  @override
  String get recoveryUseHere => 'Hier verwenden';

  @override
  String get recoveryMovedTitle =>
      'Dottoday ist in einen anderen Tab gewechselt';

  @override
  String get recoveryMovedBody =>
      'Du nutzt Dottoday jetzt in einem anderen Tab. Deine Aufgaben sind gespeichert.';

  @override
  String get recoveryNoAnswer =>
      'Der andere Tab hat nicht geantwortet. Schließ ihn und versuch es noch mal.';

  @override
  String get recoveryContinue => 'Weiter';

  @override
  String get stateLoading => 'Wird geladen';

  @override
  String get stateErrorTitle => 'Das konnte nicht geladen werden';

  @override
  String get stateErrorSafe => 'Deine Aufgaben sind auf diesem Gerät sicher.';

  @override
  String get stateRetry => 'Noch mal versuchen';

  @override
  String get inboxSelect => 'Auswählen';

  @override
  String get inboxPlanThese => 'Diese einplanen';

  @override
  String inboxSelectedLabel(String title) {
    return '$title, ausgewählt';
  }

  @override
  String get onboardingWelcomeTitle => 'Dein Tag als Faden.';

  @override
  String get onboardingWelcomeBody =>
      'Sieh, wohin die Zeit geht. Verschieb alles, wenn sich der Tag verschiebt.';

  @override
  String get onboardingAgeNote => 'Dottoday ist für Menschen ab 13+.';

  @override
  String get onboardingGetStarted => 'Los geht’s';

  @override
  String get onboardingSignIn => 'Ich habe ein Konto';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingBack => 'Zurück';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String onboardingStepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get onboardingDotLabel =>
      'Der Tagespunkt: ein Ring aus fünf farbigen Teilen eines Tages, mit einem Faden, der von ihm nach unten läuft';

  @override
  String get onboardingDayShapeTitle => 'Dein Tag geht von …';

  @override
  String get onboardingDayShapeBody =>
      'Zieh die Sonne und den Mond. Jeden Wochentag kannst du später feinjustieren.';

  @override
  String get onboardingHabitsTitle => 'Was füllt deine Tage?';

  @override
  String get onboardingHabitsBody =>
      'Tippe an, was passt. Es landet zu einer passenden Zeit auf dem Faden.';

  @override
  String get onboardingFillsDone => 'So sieht mein Tag aus';

  @override
  String get onboardingSkipForNow => 'Jetzt überspringen';

  @override
  String get onboardingFillsHint =>
      'Eigenes hinzufügen, z. B. Gassi gehen 19 Uhr';

  @override
  String get onboardingFillsFieldLabel =>
      'Füge etwas hinzu, das du an den meisten Tagen tust, und drücke Return';

  @override
  String get onboardingFillsAdd => 'Zu meinem Faden hinzufügen';

  @override
  String get onboardingFillsGroup => 'Was du an den meisten Tagen tust';

  @override
  String get onboardingMostDays => 'An den meisten Tagen';

  @override
  String get onboardingWakeSub => 'Beginn deines Tages';

  @override
  String get onboardingWindSub => 'Zeit, runterzufahren';

  @override
  String onboardingFillsCount(int count, int max) {
    return '$count von $max';
  }

  @override
  String get onboardingNudgePreview => 'VORSCHAU';

  @override
  String get onboardingNudgePreviewLabel => 'Vorschau der Erinnerung';

  @override
  String get onboardingNudgeBody =>
      'Ein leiser Hinweis 10 Minuten vor jeder Aufgabe. Jederzeit änderbar.';

  @override
  String get onboardingAllowNudges => 'Hinweise erlauben';

  @override
  String onboardingTwoMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch zwei, wenn du magst',
      one: 'Noch eins, wenn du magst',
    );
    return '$_temp0';
  }

  @override
  String onboardingTwoMoreBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Beide bleiben aus, bis du sie einschaltest. Jederzeit in den Einstellungen änderbar.',
      one:
          'Bleibt aus, bis du es einschaltest. Jederzeit in den Einstellungen änderbar.',
    );
    return '$_temp0';
  }

  @override
  String onboardingNudgeIn(String title) {
    return '$title in 10 Minuten';
  }

  @override
  String onboardingNudgeAsk(String title) {
    return 'Möchtest du das vor $title?';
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
    return 'Klingelt um $time';
  }

  @override
  String onboardingNudgeAt(String time) {
    return 'Ein Hinweis um $time';
  }

  @override
  String get firstTodayHint => 'Tippe auf den Kreis, wenn es erledigt ist';

  @override
  String get firstSyncTitle => 'Anmelden zum Synchronisieren';

  @override
  String get firstSyncBody =>
      'Nutze Dottoday auf all deinen Geräten, mit einer sicheren Kopie.';

  @override
  String get firstSyncSignIn => 'Anmelden';

  @override
  String get firstSyncDismiss => 'Anmelden zum Synchronisieren ausblenden';

  @override
  String get laterSimplerTitle => 'Lieber einfacher?';

  @override
  String get laterSimplerBody =>
      'Probier Weniger: nur der nächste Punkt. Ein Tipp, und alles ist zurück.';

  @override
  String get laterSimplerAction => 'Weniger testen';

  @override
  String get laterHabitTitle => 'Mach es zur Gewohnheit';

  @override
  String get laterHabitAction => 'Wiederholen';

  @override
  String get laterHabitDecide => 'Es schlägt vor, du entscheidest.';

  @override
  String get laterCloseTitle => 'Den Tag abschließen';

  @override
  String get laterCloseBody => 'Verschieb, was übrig ist, sanft auf morgen.';

  @override
  String laterHabitBody(String title, String days) {
    return '$title jeden $days wiederholen?';
  }

  @override
  String laterHabitChange(String days) {
    return 'An den meisten Tagen → jeden $days';
  }

  @override
  String laterHabitDone(String title, String days) {
    return '$title wiederholt sich jeden $days';
  }

  @override
  String get onboardingHabitsMax => 'Fünf sind für den Anfang genug.';

  @override
  String get starterMorningRun => 'Morgenlauf';

  @override
  String get starterDeepWork => 'Konzentriertes Arbeiten';

  @override
  String get starterGym => 'Fitnessstudio';

  @override
  String get starterRead => 'Lesen';

  @override
  String get onboardingNotNow => 'Nicht jetzt';

  @override
  String get onboardingAccountTitle => 'Aufgaben synchron halten?';

  @override
  String get onboardingAccountBody =>
      'Melde dich an, um Dottoday auf all deinen Geräten mit einer sicheren Kopie zu nutzen. Oder nicht: Auf diesem Gerät funktioniert alles auch ohne Konto.';

  @override
  String get onboardingWithoutAccount => 'Ohne Konto weiter';

  @override
  String get onboardingDoneTitle => 'Dein erster Faden';

  @override
  String get onboardingDoneBody =>
      'Morgen, vom Aufstehen bis zur Abendruhe. Füg etwas hinzu, verschieb Dinge oder fang mit heute an.';

  @override
  String get onboardingDoneEmpty =>
      'Morgen, vom Aufstehen bis zur Abendruhe, gehört ganz dir. Füg die erste Aufgabe hinzu, wann du willst.';

  @override
  String get onboardingOpenToday => 'Heute öffnen';

  @override
  String get onboardingTomorrow => 'Morgen';

  @override
  String get onboardingWelcomeBackTitle => 'Willkommen zurück';

  @override
  String get onboardingWelcomeBackBody =>
      'Melde dich an, um deine Aufgaben auf dieses Gerät zu holen.';

  @override
  String get accountEmailLabel => 'E-Mail';

  @override
  String get accountSendLink => 'Link senden';

  @override
  String get accountOtherWays => 'Andere Anmeldemöglichkeiten';

  @override
  String get accountEmailInvalid =>
      'Das sieht nicht nach einer E-Mail-Adresse aus.';

  @override
  String get accountCheckMailTitle => 'Schau in deine E-Mails';

  @override
  String accountCheckMailBody(String email) {
    return 'Wir haben einen Anmeldelink an $email gesendet. Öffne ihn auf diesem Gerät, um weiterzumachen.';
  }

  @override
  String get accountResend => 'Erneut senden';

  @override
  String get accountOtherEmail => 'Andere E-Mail verwenden';

  @override
  String get accountErrorTitle => 'Konnte dich nicht anmelden';

  @override
  String get accountRestoring => 'Deine Aufgaben kommen auf dieses Gerät …';

  @override
  String accountRestoreCount(int done, int total) {
    return '$done von $total';
  }

  @override
  String notifStartsIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return 'Beginnt in $_temp0';
  }

  @override
  String get notifStartsNow => 'Beginnt jetzt';

  @override
  String get notifEndsNow => 'Endet jetzt';

  @override
  String notifOverdue(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return 'Vor $_temp0 geendet. Erledigt?';
  }

  @override
  String get notifSnoozed => 'Geschlummerte Erinnerung';

  @override
  String get notifWindDownTitle => 'Abendruhe';

  @override
  String notifWindDownFirst(String title, String time) {
    return 'Morgen beginnt mit $title um $time.';
  }

  @override
  String get notifWindDownFree => 'Für morgen ist noch nichts geplant.';

  @override
  String get notifActionDone => 'Erledigt';

  @override
  String get notifActionSnooze => '10 min schlummern';

  @override
  String get notifActionOpen => 'Öffnen';

  @override
  String get notifChannelAlerts => 'Aufgabenhinweise';

  @override
  String get notifChannelAlertsDetail =>
      'Erinnerungen vor, zu Beginn und nach deinen Aufgaben';

  @override
  String get notifChannelAlarms => 'Start in den Tag';

  @override
  String get notifChannelAlarmsDetail =>
      'Klingelt wie ein Wecker bei der ersten Aufgabe des Tages und wenn eine Routine beginnt';

  @override
  String get notifChannelSummary => 'Abendruhe';

  @override
  String get notifChannelSummaryDetail => 'Der abendliche Blick auf morgen';

  @override
  String inAppAlertText(String title, String detail) {
    return '$title · $detail';
  }

  @override
  String get inAppAlertLater => 'Später';

  @override
  String get widgetNextUp => 'Als Nächstes';

  @override
  String get widgetNow => 'Jetzt';

  @override
  String widgetUntil(String time) {
    return 'bis $time';
  }

  @override
  String get widgetNothingNext => 'Heute steht nichts mehr an';

  @override
  String get widgetToday => 'Heute';

  @override
  String widgetInboxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count im Eingang',
      one: '1 im Eingang',
      zero: 'Eingang ist leer',
    );
    return '$_temp0';
  }

  @override
  String get menuFile => 'Ablage';

  @override
  String get menuEdit => 'Bearbeiten';

  @override
  String get menuView => 'Darstellung';

  @override
  String get menuGo => 'Gehe zu';

  @override
  String get menuWindow => 'Fenster';

  @override
  String get menuSettings => 'Einstellungen …';

  @override
  String get menuNewTask => 'Neue Aufgabe';

  @override
  String get menuExport => 'Exportieren …';

  @override
  String get menuUndo => 'Rückgängig';

  @override
  String get menuMonth => 'Monat';

  @override
  String get menuShortcuts => 'Tastaturkurzbefehle';

  @override
  String get menuPreviousDay => 'Vorheriger Tag';

  @override
  String get menuGoToDate => 'Gehe zu Datum …';

  @override
  String get todayMenuGoToDate => 'Gehe zu Datum …';

  @override
  String get menuNextDay => 'Nächster Tag';

  @override
  String get menuRedo => 'Wiederholen';

  @override
  String get menuCut => 'Ausschneiden';

  @override
  String get menuCopy => 'Kopieren';

  @override
  String get menuPaste => 'Einsetzen';

  @override
  String get menuSelectAll => 'Alles auswählen';

  @override
  String get menuDelete => 'Löschen';

  @override
  String get shortcutUndo => 'Letzte Änderung widerrufen';

  @override
  String get shortcutRedo => 'Widerrufenes wiederholen';

  @override
  String get exactTitle =>
      'Erinnerungen kommen eventuell ein paar Minuten nach ihrer Zeit';

  @override
  String get exactBody =>
      'Um Akku zu sparen, kann Android Erinnerungen zurückhalten. Erlaube genaue Zeitplanung, damit jede kommt, wenn deine Aufgabe beginnt.';

  @override
  String get exactAllow => 'Genaue Zeitplanung erlauben';

  @override
  String get skipToContent => 'Zum Inhalt springen';

  @override
  String get installText =>
      'Dottoday installieren: öffnet sich wie eine App und funktioniert offline';

  @override
  String get installAction => 'Installieren';

  @override
  String get lockCaption => 'APP-SPERRE';

  @override
  String get lockToggle => 'Dottoday sperren';

  @override
  String get lockToggleDetail => 'Gesicht, Fingerabdruck oder Code abfragen';

  @override
  String get lockWebTitle => 'Nutzt die Sperre deines Computers';

  @override
  String get lockWebDetail =>
      'Im Browser ist Dottoday so gesperrt wie dein Computer. Sperr deinen Bildschirm, wenn du weggehst; Aufgaben bleiben in diesem Browser verschlüsselt.';

  @override
  String get lockAfter => 'Sperren nach';

  @override
  String get lockAfterNow => 'Sofort';

  @override
  String lockAfterMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get lockReason => 'Dottoday entsperren';

  @override
  String get lockTitle => 'Dottoday ist gesperrt';

  @override
  String get lockUnlock => 'Entsperren';

  @override
  String get lockUnavailable =>
      'Dieses Gerät hat keinen Code, daher kann Dottoday nicht gesperrt werden.';

  @override
  String zoneBannerText(String city) {
    return 'Du bist jetzt in $city – Zeiten behalten oder verschieben?';
  }

  @override
  String get zoneKeep => 'Zeiten behalten';

  @override
  String get zoneShift => 'Verschieben';

  @override
  String zoneKeptSnack(String city) {
    return 'Aufgaben behalten ihre Zeiten in $city';
  }

  @override
  String zoneShiftedSnack(String city) {
    return 'Aufgaben auf die Zeit in $city verschoben';
  }

  @override
  String get syncAgoJustNow => 'gerade eben';

  @override
  String syncAgoMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'vor $minutes min',
      one: 'vor 1 min',
    );
    return '$_temp0';
  }

  @override
  String syncAgoHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'vor $hours h',
      one: 'vor 1 h',
    );
    return '$_temp0';
  }

  @override
  String syncLineSynced(String ago) {
    return 'Synchronisiert · $ago';
  }

  @override
  String get syncLineSyncing => 'Synchronisiert …';

  @override
  String get syncLineOffline => 'Offline · Änderungen hier gespeichert';

  @override
  String clockFast(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Deine Uhr geht $minutes min vor',
      one: 'Deine Uhr geht 1 min vor',
    );
    return '$_temp0 – Erinnerungen kommen eventuell zu früh';
  }

  @override
  String clockSlow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Deine Uhr geht $minutes min nach',
      one: 'Deine Uhr geht 1 min nach',
    );
    return '$_temp0 – Erinnerungen kommen eventuell nach ihrer Zeit';
  }

  @override
  String get syncClockWaiting =>
      'Änderungen von diesem Gerät warten, bis die Uhr stimmt; Änderungen von deinen anderen Geräten kommen weiter an.';

  @override
  String get healthTitle => 'Mitteilungs-Check';

  @override
  String get healthCaption => 'Dieses Gerät';

  @override
  String get healthIntro =>
      'Was darüber entscheidet, ob deine Erinnerungen auf diesem Gerät ankommen – gerade aus den Einstellungen gelesen.';

  @override
  String get healthAllGood => 'Alles gut';

  @override
  String get healthPermissionOk => 'Mitteilungen sind an';

  @override
  String get healthPermissionOff => 'Mitteilungen sind aus';

  @override
  String get healthPermissionOffDetail =>
      'Dottoday kann dich erst erinnern, wenn du sie erlaubst.';

  @override
  String get healthExactOk => 'Erinnerungen kommen auf die Minute';

  @override
  String get healthExactOff =>
      'Erinnerungen kommen eventuell ein paar Minuten nach ihrer Zeit';

  @override
  String get healthExactOffDetail =>
      'Erlaube “Wecker & Erinnerungen” für Dottoday, damit sie auf die Minute kommen.';

  @override
  String get healthBatteryOk => 'Energiesparen lässt Dottoday in Ruhe';

  @override
  String get healthBatteryOff => 'Energiesparen kann Erinnerungen zurückhalten';

  @override
  String get healthBatteryOffDetail =>
      'Wähle in der Liste Dottoday und “Nicht optimieren”.';

  @override
  String get healthDndOff => 'Nicht stören ist aus';

  @override
  String get healthDndOn => 'Nicht stören ist an';

  @override
  String get healthDndOnDetail =>
      'Die erste Aufgabe des Tages klingelt trotzdem; andere Erinnerungen kommen leise.';

  @override
  String get healthFocus => 'Fokus';

  @override
  String get healthFocusDetail =>
      'Aufgabenbeginne sind zeitkritisch – ein Fokus, der zeitkritische Mitteilungen erlaubt, lässt sie durch.';

  @override
  String get healthPushOk => 'Erinnerungen kommen auch bei geschlossenem Tab';

  @override
  String get healthPushOff =>
      'Erinnerungen kommen, solange Dottoday geöffnet ist';

  @override
  String get healthPushOffDetail =>
      'Melde dich an und erlaube Mitteilungen, damit sie auch bei geschlossenem Tab kommen.';

  @override
  String get healthClockOk => 'Deine Uhr stimmt';

  @override
  String get healthClockOffDetail =>
      'Schalte “Automatisch einstellen” in deinen Datums- und Uhrzeiteinstellungen ein.';

  @override
  String get healthFixAllow => 'Erlauben';

  @override
  String get healthFixOpen => 'Einstellungen öffnen';

  @override
  String healthToFix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte zu beheben',
      one: '1 Punkt zu beheben',
    );
    return '$_temp0';
  }

  @override
  String get testAlarmTitle => 'Testalarm';

  @override
  String get testAlarmBody =>
      'Er ist angekommen. Deine Erinnerungen werden es auch.';

  @override
  String get testAlarmCaption => 'Prüfen, ob es klappt';

  @override
  String get inAppAlertOk => 'OK';

  @override
  String get testAlarmRow => 'Testalarm senden';

  @override
  String get testAlarmRowDetail =>
      'Prüfen, ob eine Erinnerung dich wirklich erreicht';

  @override
  String get testAlarmExplain =>
      'Dottoday sendet in 60 Sekunden einen Testalarm, damit du prüfen kannst, ob er ankommt.';

  @override
  String get testAlarmSend => 'Senden';

  @override
  String get testAlarmCancel => 'Abbrechen';

  @override
  String get testAlarmAsk => 'Hat es geklingelt?';

  @override
  String get testAlarmYes => 'Ja';

  @override
  String get testAlarmNo => 'Nein';

  @override
  String get testAlarmGood =>
      'Er ist angekommen. Deine Erinnerungen werden es auch.';

  @override
  String get testAlarmLookHere => 'Die Prüfungen oben zeigen, was im Weg ist.';

  @override
  String get testAlarmLookLater =>
      'Was im Weg ist, findest du unter Einstellungen › Erinnerungen › Mitteilungs-Check.';

  @override
  String testAlarmCountdown(int seconds) {
    return 'Klingelt in $seconds s …';
  }

  @override
  String settingsSynced(String name, String ago) {
    return '$name · synchronisiert $ago';
  }

  @override
  String settingsSyncedNoName(String ago) {
    return 'Synchronisiert $ago';
  }

  @override
  String settingsNameAndStatus(String name, String status) {
    return '$name · $status';
  }

  @override
  String get calendarEventUntitled => 'Termin ohne Titel';

  @override
  String get taskLinks => 'Links';

  @override
  String taskLinkOpen(String host) {
    return '$host im Browser öffnen';
  }

  @override
  String get taskLinkFailed => 'Konnte den Link nicht öffnen';

  @override
  String get calendarsWriteBack => 'Änderungen zurückschreiben';

  @override
  String get calendarsWriteBackDetail =>
      'Was du hier verschiebst, in der Dauer änderst oder umbenennst, geht an den Kalender, auch frühere Änderungen. Wiederkehrende und ganztägige Termine ändern sich nur hier.';

  @override
  String bannerWriteBackPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen sind noch nicht in deinem Kalender angekommen',
      one: '1 Änderung ist noch nicht in deinem Kalender angekommen',
    );
    return '$_temp0';
  }

  @override
  String bannerWriteBackClash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine wurden auch in deinem Kalender geändert',
      one: 'Dieser Termin wurde auch in deinem Kalender geändert',
    );
    return '$_temp0';
  }

  @override
  String get bannerUseCalendars => 'Kalenderversion nehmen';

  @override
  String taskCalendarSends(String calendar) {
    return 'Änderungen gehen zurück an $calendar';
  }

  @override
  String taskCalendarStays(String calendar) {
    return 'Aus $calendar · Änderungen bleiben in Dottoday';
  }

  @override
  String get travelTitle => 'Wegzeit';

  @override
  String travelSuggestDetail(String place, String duration) {
    return 'In $place. $duration davor für den Weg einplanen?';
  }

  @override
  String travelSuggestAdd(String duration) {
    return '$duration davor hinzufügen';
  }

  @override
  String travelAdded(String title) {
    return 'Wegzeit vor “$title” hinzugefügt';
  }

  @override
  String get travelNone => 'Keine';

  @override
  String travelBefore(String duration) {
    return '$duration davor';
  }

  @override
  String rowTravelMeta(String duration) {
    return '· $duration Weg';
  }

  @override
  String rowTravel(String label, String duration) {
    return '$label, $duration Wegzeit davor';
  }

  @override
  String get calendarsTravel => 'Wegzeit';

  @override
  String get calendarsTravelSuggest => 'Wegzeit vorschlagen';

  @override
  String get calendarsTravelSuggestDetail =>
      'Vor Terminen mit Ort. Auf diesem Gerät berechnet, ohne Kartenabfrage';

  @override
  String rowFromCalendar(String label) {
    return '$label, aus deinem Kalender';
  }

  @override
  String get pinTitle => 'Angeheftet';

  @override
  String get pinDetail =>
      'Bleibt stehen, wenn sich andere Aufgaben verschieben';

  @override
  String threadOutsideBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben vor dem Aufstehen',
      one: '1 Aufgabe vor dem Aufstehen',
    );
    return '$_temp0';
  }

  @override
  String threadOutsideAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben nach der Abendruhe',
      one: '1 Aufgabe nach der Abendruhe',
    );
    return '$_temp0';
  }

  @override
  String get threadEarlier => 'Vorhin';

  @override
  String get threadEarlierLabel => 'Vorhin, erledigte Aufgaben';

  @override
  String get threadOutsideBeforePlain => 'Vor dem Aufstehen';

  @override
  String get threadOutsideAfterPlain => 'Nach der Abendruhe';

  @override
  String get threadFoldShow => 'Anzeigen';

  @override
  String get threadFoldHide => 'Ausblenden';

  @override
  String threadNowTask(String title) {
    return 'Jetzt: $title';
  }

  @override
  String get shortcutPickTask => 'Vorherige oder nächste Aufgabe auswählen';

  @override
  String get shortcutNudgeTask =>
      'Ausgewählte Aufgaben 5 Min. früher oder später';

  @override
  String get shortcutNudgeTaskMore =>
      'Ausgewählte Aufgaben 15 Min. früher oder später';

  @override
  String get shortcutTrashTask => 'Ausgewählte Aufgaben in den Papierkorb';

  @override
  String get shortcutOpenTask => 'Ausgewählte Aufgabe öffnen';

  @override
  String get shortcutDoneTask => 'Ausgewählte Aufgabe erledigen';

  @override
  String get shortcutKeyDelete => 'Entf';

  @override
  String get shortcutKeySpace => 'Leertaste';

  @override
  String get editorEnergy => 'Energie';

  @override
  String get energyLow => 'Niedrig';

  @override
  String get energyMedium => 'Mittel';

  @override
  String get energyHigh => 'Hoch';

  @override
  String get editorNotesFormat =>
      '**fett**, *kursiv*, - Listen und Links funktionieren hier';

  @override
  String navInboxBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eingang, $count Aufgaben',
      one: 'Eingang, 1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get inboxNudgeTitle => 'Plane deinen Eingang';

  @override
  String inboxNudgeDetail(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Aufgaben warten im Eingang. Ein guter Moment, ihnen eine Zeit zu geben?',
      one:
          '1 Aufgabe wartet im Eingang. Ein guter Moment, ihr eine Zeit zu geben?',
    );
    return '$_temp0';
  }

  @override
  String get inboxNudgeAction => 'Planen';

  @override
  String get settingsInboxNudge => 'Hinweis: Eingang planen';

  @override
  String get settingsInboxNudgeDetail =>
      'Einmal am Tag ab dem Aufstehen, wenn im Eingang Aufgaben liegen';

  @override
  String settingsAlertsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get settingsSound => 'Ton';

  @override
  String get settingsSoundSystem => 'Systemton';

  @override
  String get settingsSoundDetail =>
      'Für Erinnerungen an Aufgaben. Tippe auf einen, um ihn zu hören. Die erste Aufgabe des Tages behält ihren Wecker.';

  @override
  String get soundDot => 'Punkt';

  @override
  String get soundChime => 'Klang';

  @override
  String get soundBell => 'Glocke';

  @override
  String get soundRipple => 'Welle';

  @override
  String get soundDotAlarm => 'Punkt-Wecker';

  @override
  String get soundQuietSlip => 'Hauch';

  @override
  String get soundQuietWhisper => 'Flüstern';

  @override
  String get soundQuietSoft => 'Sanft';

  @override
  String get soundQuietBubble => 'Blase';

  @override
  String get soundQuietPull => 'Zug';

  @override
  String get soundClearLift => 'Aufschwung';

  @override
  String get soundClearBright => 'Hell';

  @override
  String get soundClearSmile => 'Lächeln';

  @override
  String get soundClearEase => 'Ruhe';

  @override
  String get soundClearTurn => 'Dran';

  @override
  String get soundClearSettled => 'Gelassen';

  @override
  String get soundClearQuick => 'Flink';

  @override
  String get soundClearOpening => 'Auftakt';

  @override
  String get soundClearSpark => 'Funke';

  @override
  String get soundClearEmerge => 'Aufgehen';

  @override
  String get soundClearElegant => 'Anmutig';

  @override
  String get soundClearDutiful => 'Pflichtbewusst';

  @override
  String get soundClearInvolved => 'Beteiligt';

  @override
  String get soundClearAppear => 'Erscheinen';

  @override
  String get soundClearTap => 'Tipp';

  @override
  String get soundStartMorning => 'Morgen';

  @override
  String get soundStartBells => 'Sanfte Glocken';

  @override
  String get soundStartSunrise => 'Sonnenaufgang';

  @override
  String get soundStartSolemn => 'Feierlich';

  @override
  String get soundStartStrike => 'Schlag';

  @override
  String get soundStartSwing => 'Schwung';

  @override
  String get soundStartLovingly => 'Liebevoll';

  @override
  String get soundStartGentle => 'Behutsam';

  @override
  String get soundStartInsistent => 'Beharrlich';

  @override
  String get soundStartSlowBell => 'Langsame Glocke';

  @override
  String get soundStartMusicBox => 'Spieluhr';

  @override
  String get soundStartDawnChorus => 'Morgenchor';

  @override
  String get soundStartRain => 'Regen';

  @override
  String get soundStartStream => 'Bach';

  @override
  String get soundStartWaves => 'Brandung';

  @override
  String get soundStartWindChimes => 'Windspiel';

  @override
  String get soundStartForest => 'Wald';

  @override
  String get soundStartClockBell => 'Weckerglocke';

  @override
  String get soundStartBeepRise => 'Steigender Piepton';

  @override
  String get soundPlayRooster => 'Hahn';

  @override
  String get soundPlayHorse => 'Pferd';

  @override
  String get soundPlayKnock => 'Klopfen';

  @override
  String get soundPlayChick => 'Küken';

  @override
  String get soundPlayFrog => 'Frosch';

  @override
  String get soundPlayDog => 'Hund';

  @override
  String get soundPlayGulls => 'Möwen';

  @override
  String get soundPlayDrum => 'Trommel';

  @override
  String get soundDoneSwift => 'Zügig';

  @override
  String get soundDoneChecked => 'Abgehakt';

  @override
  String get soundDoneDone => 'Fertig';

  @override
  String get soundDoneFinished => 'Geschafft';

  @override
  String get soundDoneSucceeded => 'Gelungen';

  @override
  String get soundDoneAchieved => 'Erreicht';

  @override
  String notifChannelAlarmsSound(String sound) {
    return 'Start in den Tag · $sound';
  }

  @override
  String get notifChannelAlertsSilent => 'Aufgabenhinweise · Ohne Ton';

  @override
  String get notifGroupDots => 'Punkt-Erinnerungen';

  @override
  String get notifGroupStart => 'Tagesstart';

  @override
  String get healthSoundsOk => 'Erinnerungstöne sind an';

  @override
  String healthSoundsMuted(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die Töne für $names sind in den Systemeinstellungen stumm',
      one: 'Der Ton für $names ist in den Systemeinstellungen stumm',
    );
    return '$_temp0';
  }

  @override
  String get healthSoundsMutedDetail =>
      'Öffne die Mitteilungseinstellungen von Dottoday und schalte den Ton wieder ein.';

  @override
  String get soundsTitle => 'Töne';

  @override
  String get soundsIntro =>
      'Aufgabenhinweise spielen diesen Ton, außer eine Aufgabe hat einen eigenen. Tippe, um ihn zu hören.';

  @override
  String get soundsTaskCaption => 'Aufgabenhinweise';

  @override
  String get soundNone => 'Kein Ton';

  @override
  String get soundNoneDetail => 'Zeigt an und vibriert, ohne Ton';

  @override
  String get soundSectionQuiet => 'Leise';

  @override
  String get soundSectionClear => 'Klar';

  @override
  String get soundSectionPlayful => 'Verspielt';

  @override
  String get soundsMoreCaption => 'Außerdem';

  @override
  String get soundsStart => 'Startton';

  @override
  String get soundsStartDetail =>
      'Klingelt bei der ersten Aufgabe des Tages und wenn eine Routine beginnt';

  @override
  String get soundsDone => 'Fertig-Ton';

  @override
  String get soundsDoneDetail => 'Wenn du eine Aufgabe abhakst';

  @override
  String get soundsInApp => 'Töne in der App';

  @override
  String get soundsInAppDetail => 'Fertig-Ton und Fokus-Takt';

  @override
  String get soundsEffectsCaption => 'Töne und Haptik';

  @override
  String get soundsHapticsInApp => 'Haptik in der App';

  @override
  String get soundsHapticsInAppDetail =>
      'Ein spürbares Tippen beim Ziehen, Ablegen und Abhaken';

  @override
  String get soundsEffectsFooter =>
      'Je nach Einstellungen deines Geräts sind Töne und Haptik eventuell nicht zu hören oder zu spüren.';

  @override
  String get soundInsistentNote =>
      'Laut und wiederholt. Für dich, wenn leisere Töne dich nicht erreichen.';

  @override
  String get soundsMuted =>
      'Dein Gerät ist stumm – Vibration kann trotzdem kommen';

  @override
  String soundsCredit(String source, String license) {
    return 'Töne von $source ($license).';
  }

  @override
  String soundDefault(String sound) {
    return 'Standard · $sound';
  }

  @override
  String get soundDefaultOption => 'Standard';

  @override
  String get sheetSound => 'Ton';

  @override
  String get settingsQuietHours => 'Ruhezeit';

  @override
  String get settingsQuietHoursOff => 'Erinnerungen kommen nachts lautlos';

  @override
  String settingsQuietHoursOn(String from, String until) {
    return '$from–$until: Erinnerungen kommen lautlos. Die erste Aufgabe des Tages klingelt trotzdem.';
  }

  @override
  String get settingsQuietFrom => 'Von';

  @override
  String get settingsQuietUntil => 'Bis';

  @override
  String get settingsDaySummary => 'Tagesüberblick am Morgen';

  @override
  String get settingsDaySummaryOff => 'Aus';

  @override
  String get settingsDaySummaryDetail =>
      'Beim Aufstehen an den gewählten Tagen: „Dein Tag: 6 Blöcke, der erste um 08:00“.';

  @override
  String get notifDaySummaryTitle => 'Dein Tag';

  @override
  String notifDaySummaryBody(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Blöcke, der erste um $time',
      one: '1 Block, um $time',
    );
    return '$_temp0';
  }

  @override
  String notifChannelAlertsSound(String sound) {
    return 'Aufgabenhinweise · $sound';
  }

  @override
  String liveActivityLeft(String time) {
    return 'noch $time';
  }

  @override
  String liveActivityStartsIn(String time) {
    return 'beginnt in $time';
  }

  @override
  String liveActivityCount(int done, int total) {
    return '$done von $total';
  }

  @override
  String liveActivityCountLabel(int done, int total) {
    return '$done von $total heute erledigt';
  }

  @override
  String get privacyThinkingTitle => 'Hilfe beim Planen';

  @override
  String get privacyThinkingBody =>
      '„In Schritte teilen“ und Vorschläge entstehen auf diesem Gerät: Apple Intelligence auf iPhone und Mac, Gemini Nano auf Android, das eingebaute Modell in Chrome. Wo keins verfügbar ist, nutzt Dottoday deinen eigenen Verlauf und einfache Regeln. Was du eingibst, wird nie an einen Server gesendet; Fragen und Antworten bleiben auf diesem Gerät.';

  @override
  String get privacyThinkingOnDevice =>
      'Auf diesem Gerät gerade: das eingebaute Modell.';

  @override
  String get privacyThinkingRules =>
      'Auf diesem Gerät gerade: dein Verlauf und einfache Regeln.';

  @override
  String get privacyClearThinking => 'Planungsverlauf löschen';

  @override
  String get snackThinkingCleared => 'Planungsverlauf gelöscht';

  @override
  String get proposalAccept => 'Übernehmen';

  @override
  String get proposalDiscard => 'Verwerfen';

  @override
  String get proposalNothingSaved =>
      'Nichts wird gespeichert, bevor du übernimmst';

  @override
  String get proposalLegendNow => 'jetzt';

  @override
  String get proposalLegendProposed => 'Vorschlag';

  @override
  String proposalShiftedLater(String duration) {
    return 'verschoben +$duration';
  }

  @override
  String proposalShiftedEarlier(String duration) {
    return 'verschoben −$duration';
  }

  @override
  String proposalShrunk(String duration) {
    return 'gekürzt auf $duration';
  }

  @override
  String proposalGrown(String duration) {
    return 'verlängert auf $duration';
  }

  @override
  String proposalMovedTo(String when) {
    return 'verschoben auf $when';
  }

  @override
  String get proposalMovedToInbox => 'in den Eingang verschoben';

  @override
  String get proposalAdded => 'neu';

  @override
  String get proposalUntouched => 'fixiert · unverändert';

  @override
  String proposalSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String get proposalNothing => 'Nichts zu ändern';

  @override
  String proposalKeep(String title) {
    return '$title so lassen';
  }

  @override
  String proposalDayTime(String day, String time) {
    return '$day $time';
  }

  @override
  String get stepLengthAdd => '+ Zeit';

  @override
  String stepLengthHint(String title) {
    return 'Ändern, wie lange $title dauert';
  }

  @override
  String get stepLengthTitle => 'Wie lange dauert dieser Schritt?';

  @override
  String get stepLengthNone => 'Keine Zeit';

  @override
  String get editorStepsSum => 'Dauer = Summe der Schritte';

  @override
  String editorStepsSumTotal(String duration) {
    return 'Die Schritte ergeben $duration';
  }

  @override
  String get editorStepsSumEmpty =>
      'Gib einem Schritt eine Zeit, um das zu nutzen';

  @override
  String get breakdownAction => 'In Schritte teilen';

  @override
  String get breakdownOnDevice => 'auf dem Gerät';

  @override
  String get breakdownUsual => 'wie üblich';

  @override
  String breakdownStepHint(int number) {
    return 'Schritt $number';
  }

  @override
  String get breakdownAddStep => 'Schritt hinzufügen';

  @override
  String breakdownDepth(int depth, int max) {
    return 'Ebene $depth von $max';
  }

  @override
  String get breakdownSplit => 'Diesen Schritt teilen';

  @override
  String get breakdownRemove => 'Schritt entfernen';

  @override
  String breakdownShow(String title) {
    return 'Mehr zu $title';
  }

  @override
  String breakdownTotal(String duration) {
    return 'Gesamt $duration · der Punkt wächst mit';
  }

  @override
  String get breakdownSmallest =>
      'Bleibt das liegen, fragen wir nur nach dem ersten Schritt (Kleinster Schritt)';

  @override
  String breakdownWasNow(String before, String after) {
    return 'vorher $before → jetzt $after';
  }

  @override
  String breakdownJoin(String parent, String step) {
    return '$parent · $step';
  }

  @override
  String breakdownAccepted(String title) {
    return 'Schritte zu $title hinzugefügt';
  }

  @override
  String breakdownStepsOnDraft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0 · wird mit der Aufgabe gespeichert';
  }

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusBack => 'Heute';

  @override
  String focusRange(String range, String length) {
    return '$range · $length';
  }

  @override
  String focusStep(int number, int total) {
    return 'Schritt $number von $total';
  }

  @override
  String get focusAllSteps => 'Alle Schritte erledigt';

  @override
  String get focusChime => 'Alle 15 Min. ein Ton';

  @override
  String get focusDeepWork => 'Konzentriert · Fokus an';

  @override
  String get focusDeepWorkAccess =>
      'Erlaube Dottoday, „Nicht stören“ einzuschalten';

  @override
  String get focusShortcutsTitle => 'Fokus mit Kurzbefehlen einschalten';

  @override
  String get focusShortcutsBody =>
      'iPhone und Mac lassen Apps den Fokus nicht wechseln. Erstelle in Kurzbefehle einen Kurzbefehl mit „Fokus starten“ von Dottoday und „Fokus festlegen“ und starte ihn über die Aktionstaste, das Kontrollzentrum oder Siri.';

  @override
  String get focusShortcutsOpen => 'Kurzbefehle öffnen';

  @override
  String get focusDeepWorkWeb =>
      'Nutze „Nicht stören“ deines Computers; der Browser kann es nicht ändern';

  @override
  String get focusNextStep => 'Nächster Schritt';

  @override
  String get focusBreakThrough =>
      'Punkt-Starts kommen trotz Fokus durch (zeitkritisch)';

  @override
  String get focusMore => 'Mehr';

  @override
  String get focusOpenTask => 'Aufgabendetails';

  @override
  String focusDoneMessage(String title) {
    return '$title erledigt';
  }

  @override
  String focusExtendedMessage(String title) {
    return '$title · 15 Min. mehr';
  }

  @override
  String get focusOpenHint => 'Fokus öffnen';

  @override
  String smallestStepTitle(String step, String length) {
    return 'Nur $step · $length?';
  }

  @override
  String smallestStepTitleShort(String step) {
    return 'Nur $step?';
  }

  @override
  String get smallestStepStart => 'Starten';

  @override
  String get unstickPrompt =>
      'Was wäre das allererste, was du ganz konkret tun würdest?';

  @override
  String get unstickHint => 'z. B. Ordner öffnen';

  @override
  String get unstickSave => 'Als Schritt 1 speichern';

  @override
  String unstickSaved(String title) {
    return 'Schritt 1 zu $title hinzugefügt';
  }

  @override
  String get rebalanceAccept => 'Plan übernehmen';

  @override
  String get rebalanceFootnote =>
      'Nichts wird verschoben, bis du zustimmst · danach 30 s Rückgängig';

  @override
  String get rebalanceShiftFollowers => 'Folgende verschieben';

  @override
  String get rebalanceAllowShrink => 'Optionale kürzen erlauben';

  @override
  String get rebalancePastWindDown => 'Über die Abendruhe hinaus';

  @override
  String rebalanceRanOver(String title, String duration) {
    return '$title hat $duration überzogen · hier ein Plan';
  }

  @override
  String rebalanceLate(String duration) {
    return 'Der Rest des Tages $duration später · hier ein Plan';
  }

  @override
  String rebalanceRunsOver(String title, String duration) {
    return '$title dauert $duration länger · hier ein Plan';
  }

  @override
  String get rebalanceAccepted => 'Plan übernommen';

  @override
  String get calendarMovedTitle => 'Kalender geändert';

  @override
  String calendarMovedDetail(String title, String time) {
    return '$title auf $time verschoben · neu planen?';
  }

  @override
  String get calendarMovedAction => 'Neu planen';

  @override
  String rebalanceMoved(String title, String time) {
    return '$title auf $time verschoben · hier ein Plan';
  }

  @override
  String realityMetaJoin(String text) {
    return '· $text';
  }

  @override
  String realityPlanned(String time) {
    return 'geplant $time';
  }

  @override
  String get realityNotStarted => 'noch nicht begonnen';

  @override
  String realityTook(String duration) {
    return 'dauerte $duration';
  }

  @override
  String realityRunning(String duration) {
    return 'seit $duration';
  }

  @override
  String get realityNow => 'jetzt';

  @override
  String get realityPlan => 'Plan';

  @override
  String get realityReality => 'Wirklich';

  @override
  String learnUsually(String duration) {
    return 'meist $duration';
  }

  @override
  String learnStartsAfter(int minutes) {
    return 'beginnt meist ~$minutes Min. nach Plan';
  }

  @override
  String learnStartsBefore(int minutes) {
    return 'beginnt meist ~$minutes Min. vor Plan';
  }

  @override
  String learnInsight(String title, String duration) {
    return '$title dauert bei dir meist $duration · Hinzufügen schlägt das vor';
  }

  @override
  String get learnInsightOk => 'OK';

  @override
  String learnCaption(int total, int done) {
    return 'Dein Realitätsfaden erscheint nach etwa $total erledigten Aufgaben · bisher $done';
  }

  @override
  String get learnCaptionHide => 'Bis morgen ausblenden';

  @override
  String get learnRealityReady =>
      'Die Ansicht Plan und Realität ist jetzt oben im Tag';

  @override
  String get realityNothingStartedToday => 'heute noch nichts begonnen';

  @override
  String learnBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'auf Grundlage der letzten $count Male',
      one: 'auf Grundlage des letzten Mals',
    );
    return '$_temp0 · Median';
  }

  @override
  String learnEnergyBasedOn(int count) {
    return 'auf Grundlage deiner letzten $count erledigten anspruchsvollen Aufgaben · wann die meisten begannen';
  }

  @override
  String learnFromHistory(String value) {
    return '$value, aus deinem Verlauf gelernt';
  }

  @override
  String get learnExplainHint => 'Zeigt, wie das ermittelt wurde';

  @override
  String get learnReset => 'Für diese Aufgabe auf diesem Gerät zurücksetzen';

  @override
  String learnResetDone(String title) {
    return 'Gelerntes für $title auf diesem Gerät zurückgesetzt';
  }

  @override
  String learnResetConfirm(String title) {
    return 'Vergessen, was $title gezeigt hat – auf diesem Gerät?';
  }

  @override
  String get learnResetConfirmAction => 'Zurücksetzen';

  @override
  String get learnResetKeep => 'Behalten';

  @override
  String lateUsually(String title, String duration) {
    return '$title dauert meist $duration';
  }

  @override
  String get routinesTitle => 'Routinen';

  @override
  String get workspacePlan => 'Planen';

  @override
  String get workspaceCalendarViews => 'Kalenderansichten';

  @override
  String get workspaceDay => 'Tag';

  @override
  String get workspaceThreeDays => '3 Tage';

  @override
  String get workspaceReview => 'Rückblick';

  @override
  String get workspaceSearchOrRun => 'Suchen oder ausführen';

  @override
  String get workspaceViewMenu => 'Kalenderansicht';

  @override
  String get createTabTask => 'Aufgabe';

  @override
  String get createTask => 'Aufgabe erstellen';

  @override
  String get createTaskShort => 'Erstellen';

  @override
  String get createNewTask => 'Neue Aufgabe';

  @override
  String get createMore => 'Weitere Optionen';

  @override
  String get formSteps => 'Schritte';

  @override
  String get formNotesHint => 'Notizen, Links oder Telefonnummern hinzufügen…';

  @override
  String get formNoAlerts => 'Keine Erinnerungen';

  @override
  String get formEnergyNone => '—';

  @override
  String get routineDropOnLabel => 'Einfügen am';

  @override
  String get routineOtherDay => 'Anderer Tag…';

  @override
  String get routineTabHint =>
      'Tippe auf eine, um zu sehen, wo ihre Schritte landen. Nichts wird hinzugefügt, bis du zustimmst.';

  @override
  String get routineEditAll => 'Routinen bearbeiten…';

  @override
  String workspaceTodayCount(int done, int total) {
    return '$done/$total';
  }

  @override
  String get planPanelShow => 'Planungsbereich einblenden';

  @override
  String get planPanelHide => 'Planungsbereich ausblenden';

  @override
  String get planPanelPin => 'Planungsbereich offen lassen';

  @override
  String get planPanelCapture => 'Aufgabe notieren';

  @override
  String get planPanelCaptureHint =>
      'Mit Uhrzeit landet sie im Raster, ohne wartet sie hier. Füge eine Liste ein für mehrere.';

  @override
  String get planPanelDumpNote => 'Nichts wird hinzugefügt, bevor du zustimmst';

  @override
  String get routinesSubtitle => 'Wiederverwendbare Fadenstücke';

  @override
  String routineSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String routineSummary(String steps, String duration, String anchor) {
    return '$steps · $duration · $anchor';
  }

  @override
  String get routineStartsWake => 'beginnt beim Aufstehen';

  @override
  String get routineEndsBed => 'endet zur Abendruhe';

  @override
  String routineStartsAt(String time) {
    return 'beginnt um $time';
  }

  @override
  String get routineDropToday => 'Auf heute legen';

  @override
  String get routineEdit => 'Bearbeiten';

  @override
  String get routineNew => 'Neue Routine';

  @override
  String get routineNewHint => 'oder Auswahl eines Tages speichern';

  @override
  String get routineAlarmNote => 'Routine-Starts klingeln laut wie ein Wecker';

  @override
  String get routinesEmpty =>
      'Noch keine Routinen. Wähle ein paar Aufgaben an einem Tag und speichere sie als Routine, oder beginne eine neue.';

  @override
  String get routineSaveSelection => 'Als Routine speichern';

  @override
  String get routineName => 'Name';

  @override
  String routineSaved(String title) {
    return '„$title“ als Routine gespeichert';
  }

  @override
  String routineDeleted(String title) {
    return '„$title“ gelöscht';
  }

  @override
  String get routineDelete => 'Routine löschen';

  @override
  String get routineEditTitle => 'Routine bearbeiten';

  @override
  String get routineAnchorLabel => 'Wann';

  @override
  String get routineAnchorWake => 'Beim Aufstehen';

  @override
  String get routineAnchorBed => 'Endet zur Abendruhe';

  @override
  String get routineAnchorTime => 'Zu einer Uhrzeit';

  @override
  String get routineStepsLabel => 'Schritte';

  @override
  String get routineStepHint => 'Name des Schritts';

  @override
  String get routineAddStep => 'Schritt hinzufügen';

  @override
  String routineRemoveStep(String title) {
    return '$title entfernen';
  }

  @override
  String routineMoveUp(String title) {
    return '$title nach oben';
  }

  @override
  String routineStepLength(String title) {
    return 'Dauer von $title';
  }

  @override
  String routineMoveDown(String title) {
    return '$title nach unten';
  }

  @override
  String routineGap(String duration) {
    return '$duration frei';
  }

  @override
  String get routineSave => 'Speichern';

  @override
  String get routineDropTitle => 'Routine';

  @override
  String routineDropSubtitle(String title, String day, String time) {
    return '$title am $day · ab $time';
  }

  @override
  String get routineDropAccept => 'Zum Tag hinzufügen';

  @override
  String get routineDropAccepted => 'Routine hinzugefügt';

  @override
  String routineChipLabel(String title) {
    return 'Routine $title einplanen';
  }

  @override
  String get routinesMenu => 'Routinen…';

  @override
  String get routinesSuggestions => 'Routinen';

  @override
  String get routineInvalid =>
      'Gib der Routine einen Namen und mindestens einen Schritt';

  @override
  String routinesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Routinen',
      one: '1 Routine',
      zero: 'Keine Routinen',
    );
    return '$_temp0';
  }

  @override
  String routineDropOnDay(String day) {
    return 'Auf $day legen';
  }

  @override
  String get routineDropDay => 'Welcher Tag';

  @override
  String get settingsEnergy => 'Energie-Vorschläge';

  @override
  String get settingsEnergyDetail =>
      'Zeiten vorschlagen, zu denen du anspruchsvolle Aufgaben meist erledigst';

  @override
  String settingsEnergyLocked(int total, int count) {
    return 'Nach $total erledigten anspruchsvollen Aufgaben · bisher $count';
  }

  @override
  String settingsEnergyReady(int count) {
    return 'bereit – auf Grundlage von $count erledigten Aufgaben';
  }

  @override
  String get settingsLearning => 'Lernen';

  @override
  String get settingsLearningReality => 'Realitätsfaden';

  @override
  String settingsLearningRealityPending(int total) {
    return 'Dottoday lernt, wie deine Tage wirklich verlaufen. Dein Realitätsfaden erscheint nach etwa $total erledigten Aufgaben.';
  }

  @override
  String get settingsLearningRealityReady =>
      'Bereit · Plan / Realität steht oben in „Heute“';

  @override
  String get settingsLearningDurations => 'Aufgabendauer';

  @override
  String settingsLearningDurationsPending(int min) {
    return 'Dottoday lernt, wie lange deine Aufgaben wirklich dauern. Jede Aufgabe zeigt ihre übliche Dauer, nachdem du sie etwa $min-mal erledigt hast.';
  }

  @override
  String settingsLearningTasksReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bereit für $count Aufgaben',
      one: 'Bereit für 1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get settingsLearningSteps => 'Dauer der Schritte';

  @override
  String settingsLearningStepsPending(int min) {
    return 'Dottoday lernt, wie lange jeder Schritt dauert. Der Timer eines Schritts nutzt seine übliche Dauer, nachdem du ihn etwa $min-mal erledigt hast.';
  }

  @override
  String settingsLearningStepsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bereit für $count Schritte',
      one: 'Bereit für 1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String settingsLearningProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String settingsLearningProgressLabel(int done, int total) {
    return 'bisher $done von $total';
  }

  @override
  String get settingsLearningPrivacy =>
      'Das Lernen passiert auf deinem Gerät. Deine tatsächlichen Start- und Endzeiten werden wie der Rest deines Plans mit deinem Konto synchronisiert; die gelernten Werte selbst werden nie hochgeladen.';

  @override
  String addEnergyBest(String range) {
    return 'anspruchsvolle Aufgaben erledigst du am besten $range';
  }

  @override
  String addEnergyTry(String time) {
    return '$time ausprobieren';
  }

  @override
  String get debugLoadM11Sample => 'M11-Beispiel laden (Debug)';

  @override
  String get debugM11Loaded => 'M11-Beispiel geladen';

  @override
  String get proposalOverlaps => 'schon da · überschneidet sich';

  @override
  String get weekReviewTitle => 'Diese Woche';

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
    return '$day: $done von $total erledigt, $planned geplant';
  }

  @override
  String weekReviewPlanned(String planned) {
    return '$planned geplant';
  }

  @override
  String weekReviewPlannedBusiest(String planned) {
    return '$planned · am vollsten';
  }

  @override
  String weekReviewBusiest(String day) {
    return 'Am vollsten · $day';
  }

  @override
  String weekReviewLightest(String day) {
    return 'Am ruhigsten · $day';
  }

  @override
  String get weekPaceMornings => 'Die Vormittage liefen meist nach Plan.';

  @override
  String get weekPaceAfternoons => 'Die Nachmittage liefen meist nach Plan.';

  @override
  String get weekPaceAllDone => 'Alles, was du geplant hattest, ist erledigt.';

  @override
  String get weekPaceQuiet => 'Eine ruhige Woche: nichts war geplant.';

  @override
  String weekLoadBoth(String busiest, String lightest) {
    return 'Am $busiest war am meisten los, am $lightest war Luft.';
  }

  @override
  String weekLoadBusiest(String busiest) {
    return 'Am $busiest war am meisten los.';
  }

  @override
  String weekCarryAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offen · in die nächste Woche legen?',
      one: '1 offen · in die nächste Woche legen?',
    );
    return '$_temp0';
  }

  @override
  String get weekCarryPlace => 'Einplanen';

  @override
  String get weekCarryInbox => 'In den Eingang';

  @override
  String get weekCarryTitle => 'Nächste Woche';

  @override
  String weekCarrySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offene Aufgaben, jede in die erste freie Zeit, die passt',
      one: '1 offene Aufgabe, in die erste freie Zeit, die passt',
    );
    return '$_temp0';
  }

  @override
  String get weekCarryAccept => 'Einplanen';

  @override
  String get weekCarryAccepted => 'In die nächste Woche gelegt';

  @override
  String get weekShareTitles => 'Aufgabentitel zeigen';

  @override
  String get weekShareImage => 'Bild teilen';

  @override
  String weekShareDayTitles(String day, String titles) {
    return '$day · $titles';
  }

  @override
  String get weekReviewNoStreaks =>
      'Keine Serien hier – nur, was passiert ist.';

  @override
  String get weekPromptDetail => 'Deine Woche in sieben Punkten';

  @override
  String get weekPromptAction => 'Woche ansehen';

  @override
  String get lowEnergyMode => 'Energiesparmodus';

  @override
  String get lowEnergyTurnOff => 'Energiesparmodus ausschalten';

  @override
  String get settingsLowEnergyDetail =>
      'Heute zeigt nur das Nächste, und Hinweise pausieren bis zu deinem nächsten Aufwachen';

  @override
  String lowEnergyCaption(String date) {
    return '$date · Energiesparmodus';
  }

  @override
  String get lowEnergyGreeting => 'Mach langsam';

  @override
  String lowEnergyGreetingName(String name) {
    return 'Mach langsam, $name';
  }

  @override
  String get lowEnergyOn => 'Energiesparmodus · an';

  @override
  String lowEnergyUntil(String time, String left) {
    return 'bis $time · noch $left';
  }

  @override
  String lowEnergyAt(String time) {
    return 'um $time';
  }

  @override
  String get lowEnergyNotToday => 'Heute nicht';

  @override
  String lowEnergyMovedTomorrow(String title) {
    return '$title auf morgen verschoben';
  }

  @override
  String lowEnergySkipped(String title) {
    return '$title heute ausgelassen';
  }

  @override
  String lowEnergyLater(int count) {
    return 'Später · $count';
  }

  @override
  String get lowEnergyShowLater => 'Spätere zeigen';

  @override
  String get lowEnergyHideLater => 'Spätere ausblenden';

  @override
  String get lowEnergyPropose => 'Alles Optionale auf morgen legen?';

  @override
  String get lowEnergyProposeAction => 'Vorschlagen';

  @override
  String get lowEnergyNudgesOff => 'Hinweise sind bis zum Aufwachen morgen aus';

  @override
  String get lowEnergyNothing => 'Heute nichts mehr. Erhol dich gut.';

  @override
  String get lowEnergyProposalTitle => 'Morgen';

  @override
  String lowEnergyProposalSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count optionale Aufgaben, jede in die erste freie Zeit morgen',
      one: '1 optionale Aufgabe, in die erste freie Zeit morgen',
    );
    return '$_temp0';
  }

  @override
  String get lowEnergyProposalAccept => 'Verschieben';

  @override
  String get lowEnergyProposalAccepted => 'Auf morgen verschoben';

  @override
  String get journalTitle => 'Vergangene Tage';

  @override
  String get journalEntryDetail => 'Jeder geplante Tag, wie er gelaufen ist';

  @override
  String get journalSearchHint => 'Wann habe ich zuletzt…';

  @override
  String journalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage in den letzten 12 Monaten',
      one: '1 Tag in den letzten 12 Monaten',
    );
    return '$_temp0';
  }

  @override
  String journalLast(String date, int ago, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      ago,
      locale: localeName,
      other: 'vor $ago Tagen',
      one: 'gestern',
    );
    String _temp1 = intl.Intl.pluralLogic(
      ago,
      locale: localeName,
      other: 'vor $ago Tagen',
      one: 'gestern',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zuletzt: $date · $_temp0 · an $count Tagen',
      one: 'Zuletzt: $date · $_temp1 · einmal',
    );
    return '$_temp2';
  }

  @override
  String journalNoMatch(String query) {
    return 'In den letzten 12 Monaten passt nichts zu „$query“';
  }

  @override
  String get journalEmpty =>
      'Noch keine vergangenen Tage. Geplante Tage erscheinen hier, sobald sie vorbei sind.';

  @override
  String journalDayLabel(String date, String summary) {
    return '$date, $summary. Tag öffnen';
  }

  @override
  String journalMatch(String title, String time) {
    return '$title · $time';
  }

  @override
  String get journalStripTitle => 'Jahresstreifen';

  @override
  String journalStripLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dein Jahr in Punkten: $count Tage geplant',
      one: 'Dein Jahr in Punkten: 1 Tag geplant',
    );
    return '$_temp0';
  }

  @override
  String get dumpTitle => 'Kopf leeren';

  @override
  String get dumpHint => 'Alles, was dir durch den Kopf geht, eins pro Zeile';

  @override
  String get dumpPlan => 'Einplanen';

  @override
  String get dumpNothing =>
      'Noch nichts zum Einplanen. Schreib eins pro Zeile.';

  @override
  String dumpSubtitle(int count, String day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben am $day, in die erste freie Zeit',
      one: '1 Aufgabe am $day, in die erste freie Zeit',
    );
    return '$_temp0';
  }

  @override
  String get dumpAccepted => 'Aus deinem Kopf übernommen';

  @override
  String get dumpEarlier => 'Frühere Listen';

  @override
  String get dumpSearch => 'Frühere Listen durchsuchen';

  @override
  String get dumpUseAgain => 'Wiederverwenden';

  @override
  String get proposalToInbox => 'kein Platz · in den Eingang';

  @override
  String get releaseNotes100 =>
      'Zeit sehen: dein nächster Punkt auf dem Sperrbildschirm, in Widgets, in der Mac-Menüleiste und mit Siri, und Wecker, die wirklich klingeln.\nAnfangen: Zerleg Aufgaben in kleine Schritte, konzentrier dich auf einen Punkt, und sanfte Hilfe, wenn etwas nicht losgeht.\nDie Kontrolle behalten: Neu planen zeigt erst einen Plan, bevor sich etwas bewegt; Plan / Wirklichkeit zeigt, wie der Tag wirklich lief.\nRoutinen, Energie-Vorschläge und Dauern, gelernt aus deinen eigenen Tagen, auf deinem Gerät.\nDiese Woche in sieben Punkten, Vergangene Tage zum Zurückschauen und der Energiesparmodus für schwere Tage. Ohne Druck.\nTeile eine Seite oder Notiz aus jeder App mit Dottoday, oder leere deinen Kopf mit Kopf leeren.';

  @override
  String get privacyAiAppleOffIos =>
      'Schalte Apple Intelligence in den iPhone-Einstellungen › Apple Intelligence & Siri ein. Dottoday nutzt sie dann automatisch.';

  @override
  String get privacyAiAppleOffMac =>
      'Schalte Apple Intelligence in den Systemeinstellungen › Apple Intelligence & Siri ein. Dottoday nutzt sie dann automatisch.';

  @override
  String get privacyAiAppleDownloading =>
      'Apple Intelligence wird auf diesem Gerät vorbereitet. Das kann eine Weile dauern.';

  @override
  String get privacyAiGoogleDownloadable =>
      'Gemini Nano kann auf dieses Telefon geladen werden; das passiert im Hintergrund.';

  @override
  String get privacyAiGoogleDownloading =>
      'Gemini Nano wird auf dieses Telefon geladen. Dottoday nutzt es, sobald es bereit ist.';

  @override
  String get privacyAiChromeDownloadable =>
      'Dieser Browser kann sein eingebautes KI-Modell laden. Dottoday nutzt es, sobald es da ist.';

  @override
  String get privacyAiChromeDownloading =>
      'Dieser Browser lädt gerade sein eingebautes KI-Modell. Dottoday nutzt es, sobald es bereit ist.';

  @override
  String get privacyAiNotEligible =>
      'Dieses Gerät kann das eingebaute Modell nicht ausführen. Dottoday nutzt deinen Verlauf und einfache Regeln.';

  @override
  String get privacyAiOpenSettings => 'Einstellungen öffnen';

  @override
  String get privacyAiOpenSettingsIos =>
      'Öffnet die Seite von Dottoday in den Einstellungen. Apple erlaubt Apps nicht, Apple Intelligence direkt zu öffnen: Geh zurück zu den Einstellungen, dann zu Apple Intelligence & Siri.';

  @override
  String get thinkingOriginRules => 'einfache Regeln';

  @override
  String get thinkingHintLead => 'Mit einfachen Regeln erstellt';

  @override
  String get thinkingHintApple =>
      'Schalte Apple Intelligence für klügere Pläne ein';

  @override
  String get thinkingHintAppleReady =>
      'Apple Intelligence wird für klügere Pläne vorbereitet';

  @override
  String get thinkingHintGoogle =>
      'Gemini Nano macht klügere Pläne, sobald es auf diesem Telefon ist';

  @override
  String get thinkingHintChrome =>
      'Die eingebaute KI deines Browsers macht klügere Pläne, sobald sie bereit ist';

  @override
  String get thinkingHintDismiss => 'Nicht mehr zeigen';

  @override
  String get dumpPlansApple => 'Plant mit Apple Intelligence auf diesem Gerät';

  @override
  String get dumpPlansGoogle => 'Plant mit Gemini Nano auf diesem Telefon';

  @override
  String get dumpPlansChrome =>
      'Plant mit der eingebauten KI deines Browsers, auf diesem Gerät';

  @override
  String get dumpPlansRules => 'Plant mit einfachen Regeln';

  @override
  String get releaseNotes110 =>
      'Einfach sprechen: Tipp in „Kopf leeren“ auf das Mikrofon und sag, was dir durch den Kopf geht — mach eine Pause oder sag „weiter“, um eine neue Aufgabe anzufangen. Das Mikrofon gibt es auch in den Notizen einer Aufgabe. Deine Worte werden auf diesem Gerät zu Text und nirgendwohin gesendet.\nSiri fragen: Auf dem iPhone zeigt Einstellungen › Siri & Kurzbefehle die fünf Dinge, die du fragen kannst, etwa „Was kommt als Nächstes in Dottoday“.\nWissen, wer plant: Einstellungen › Datenschutz sagt, ob Apple Intelligence, Gemini Nano oder die eingebaute KI deines Browsers auf diesem Gerät hilft und wie du sie einschaltest. Pläne aus einfachen Regeln sagen das jetzt.';

  @override
  String statusHintJoin(String lead, String action) {
    return '$lead · $action';
  }

  @override
  String get settingsSiri => 'Siri & Kurzbefehle';

  @override
  String get settingsSiriDetail => 'Frag Siri nach deinem Tag';

  @override
  String get siriIntro =>
      'Siri kann eine Aufgabe hinzufügen, sagen, was als Nächstes kommt, und bei deiner aktuellen Aufgabe helfen — ohne Dottoday zu öffnen.';

  @override
  String get siriHowTo =>
      'Sag „Hey Siri“ oder halte die Seitentaste gedrückt und sag dann einen Satz.';

  @override
  String get siriPhrasesCaption => 'Was du sagen kannst';

  @override
  String get siriPhraseAdd => 'Aufgabe in Dottoday hinzufügen';

  @override
  String get siriPhraseAddDetail =>
      'Siri fragt, was du hinzufügen willst. Mit Uhrzeit kommt es auf deinen Tag, sonst in den Eingang.';

  @override
  String get siriPhraseNext => 'Was kommt als Nächstes in Dottoday';

  @override
  String get siriPhraseNextDetail =>
      'Siri sagt, was gerade dran ist oder was als Nächstes kommt.';

  @override
  String get siriPhraseDone => 'Meine Aufgabe in Dottoday erledigen';

  @override
  String get siriPhraseDoneDetail => 'Hakt die aktuelle Aufgabe ab.';

  @override
  String get siriPhrasePlus15 =>
      'Meiner Aufgabe in Dottoday 15 Minuten mehr geben';

  @override
  String get siriPhrasePlus15Detail =>
      'Gibt der aktuellen Aufgabe 15 Minuten mehr.';

  @override
  String get siriPhraseFocus => 'Fokus in Dottoday starten';

  @override
  String get siriPhraseFocusDetail =>
      'Öffnet den Fokus für die aktuelle Aufgabe.';

  @override
  String get siriShortcutsCaption => 'Kurzbefehle';

  @override
  String get siriShortcutsBody =>
      'Dieselben fünf Aktionen gibt es in der Kurzbefehle-App, bereit für die Aktionstaste, das Kontrollzentrum oder deinen Home-Bildschirm.';

  @override
  String get siriOpenShortcuts => 'Kurzbefehle öffnen';

  @override
  String get siriTipTitle => 'Frag Siri „Was kommt als Nächstes in Dottoday“';

  @override
  String get siriTipShow => 'Zeig mir';

  @override
  String get tipDismiss => 'Nicht mehr zeigen';

  @override
  String get onboardingSiriLine =>
      'Du kannst Siri auch fragen: „Was kommt als Nächstes in Dottoday“.';

  @override
  String get dictationCommand => 'weiter';

  @override
  String get micDictate => 'Diktieren';

  @override
  String get micStop => 'Diktieren beenden';

  @override
  String get micDenied => 'Das Mikrofon ist für Dottoday aus';

  @override
  String get failureSpeech =>
      'Das Diktieren wurde beendet. Tipp auf das Mikrofon, um weiterzumachen.';

  @override
  String get micRationaleTitle => 'Mikrofon verwenden?';

  @override
  String get micRationaleBody =>
      'Dottoday hört nur zu, solange die Mikrofontaste an ist, und macht deine Worte auf diesem Gerät zu Text.';

  @override
  String get micRationaleContinue => 'Weiter';

  @override
  String get dumpListening =>
      'Mach eine Pause oder sag „weiter“, um eine neue Aufgabe anzufangen.';

  @override
  String get dumpHintMic => 'Tippe oder nutze das Mikrofon. Eins pro Zeile.';

  @override
  String get dumpMicTipTitle => 'Sprich deine Liste';

  @override
  String get dumpMicTipBody =>
      'Mach eine Pause oder sag „weiter“ zwischen den Dingen. „Zahnarzt anrufen … weiter … Milch kaufen“ wird zu zwei Zeilen.';

  @override
  String get layoutShowEverything => 'Alles zeigen';

  @override
  String get layoutShowLess => 'Weniger zeigen';

  @override
  String get layoutRow => 'Ansicht';

  @override
  String get layoutMinimal => 'Minimal';

  @override
  String get layoutFull => 'Vollständig';

  @override
  String laterRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Später · $count',
      zero: 'Später',
    );
    return '$_temp0';
  }

  @override
  String laterRowLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Später, $count Aufgaben warten',
      one: 'Später, 1 Aufgabe wartet',
      zero: 'Später, nichts wartet',
    );
    return '$_temp0';
  }

  @override
  String get moreOptions => 'Mehr';

  @override
  String get sheetLater => 'Später';

  @override
  String get sheetDelete => 'Löschen';

  @override
  String get settingsEverythingElse => 'Alles andere …';

  @override
  String get settingsRemindDotStarts => 'Erinnern, wenn ein Punkt beginnt';

  @override
  String get settingsAccountAndSync => 'Konto und Sync';

  @override
  String addWhenChip(String time) {
    return 'Um $time';
  }

  @override
  String get onboardingLayoutTitle => 'Wie viel möchten Sie sehen?';

  @override
  String get onboardingLayoutBody =>
      'Sie können das jederzeit oben in den Einstellungen ändern.';

  @override
  String get onboardingLayoutMinimalTitle => 'Nur der nächste Punkt';

  @override
  String get onboardingLayoutMinimalBody =>
      'Was jetzt dran ist und was als Nächstes kommt. Hinzufügen, machen, erledigt. Nichts einzurichten.';

  @override
  String get onboardingLayoutFullTitle => 'Der ganze Planer';

  @override
  String get onboardingLayoutFullBody =>
      'Der ganze Faden, Woche und Monat, Routinen, Rückblicke, Widgets und jede Einstellung.';

  @override
  String get onboardingFirstTaskTitle => 'Was ist eine Sache für heute?';

  @override
  String get onboardingFirstTaskBody =>
      'Schreiben Sie es, wie Sie es sagen würden, etwa „Sam anrufen 18 Uhr“. Es kommt auf Ihren Faden.';

  @override
  String get onboardingFirstTaskAdd => 'Auf heute legen';

  @override
  String get hintRoutines => 'Das als Ihren Morgen speichern?';

  @override
  String get hintBreakDown => 'In Schritte aufteilen?';

  @override
  String get hintWidget => 'Den nächsten Punkt auch auf dem Home-Bildschirm?';

  @override
  String get hintWidgetHow =>
      'Fügen Sie das Dottoday-Widget aus der Widget-Liste Ihres Home-Bildschirms hinzu.';

  @override
  String get hintWeek => 'Ihre Woche als sieben Punkte sehen?';

  @override
  String get hintLearned =>
      'Dottoday kann Zeiten danach vorschlagen, wie lange Dinge wirklich dauern.';

  @override
  String get hintShowMe => 'Zeigen';

  @override
  String get settingsWakeUpAlarm => 'Aufstehen-Wecker';

  @override
  String get settingsWakeUpAlarmDetail =>
      'Klingelt wie ein Wecker zum Aufstehen an geplanten Tagen';

  @override
  String get wakeUpTierAlarm => 'Der Wecker zum Aufstehen ist an.';

  @override
  String get wakeUpTierTimeSensitive =>
      'Aufstehen klingelt als zeitkritische Mitteilung.';

  @override
  String get wakeUpTierTimeSensitiveDetail =>
      'Sie kommt durch jeden Fokus. Der Stumm-Schalter macht sie leise.';

  @override
  String get wakeUpTierFsiRevoked =>
      'Aufstehen kann den Bildschirm wie ein Wecker füllen. Android braucht dafür deine Erlaubnis.';

  @override
  String get wakeUpTierNoPermission =>
      'Aufstehen kann nicht klingeln, solange Mitteilungen aus sind.';

  @override
  String get wakeUpTierNotAPhone =>
      'Der Wecker zum Aufstehen klingelt auf deinem Handy.';

  @override
  String get notifWakeUpTitle => 'Aufstehen';

  @override
  String notifWakeUpFirst(String title, String time) {
    return 'Zuerst: $title um $time';
  }

  @override
  String get notifWakeUpBody => 'Guten Morgen.';

  @override
  String get settingsWakeUpOptions => 'Aufstehen-Optionen';

  @override
  String get wakeUpFixUpdate => 'So aktualisierst du';

  @override
  String get wakeUpMoreOptions => 'Weitere Optionen';

  @override
  String get wakeUpRamp => 'Lauter werden';

  @override
  String get wakeUpRampOff => 'Aus';

  @override
  String get wakeUpSnooze => 'Schlummern';

  @override
  String get wakeUpSnoozeLength => 'Schlummerdauer';

  @override
  String get wakeUpSnoozeLimit => 'Höchstens';

  @override
  String get wakeUpSnoozeNoLimit => 'Unbegrenzt';

  @override
  String get wakeUpSnoozeRow => 'Schlummern';

  @override
  String get wakeUpSoundRow => 'Weckton';

  @override
  String get wakeUpStop => 'Bin wach';

  @override
  String get wakeUpTestLookHere =>
      'Wenn nichts geklingelt hat, steht oben, was im Weg ist.';

  @override
  String get wakeUpTierAlarmsOff =>
      'Aufstehen kann wie ein Wecker klingeln, aber Wecker sind für Dottoday in den Einstellungen aus.';

  @override
  String get wakeUpTierNeedsUpdate =>
      'Dein iPhone kann Aufstehen noch nicht wie einen Wecker klingeln lassen. Dafür braucht es iOS 26.';

  @override
  String get wakeUpVary => 'Ton abwechseln';

  @override
  String get wakeUpVaryDetail =>
      'Jeden Tag ein anderer Weckton, damit du ihn gut hörst.';

  @override
  String wakeUpRampSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String wakeUpSnoozeTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: 'Einmal',
    );
    return '$_temp0';
  }

  @override
  String get wakeUpCardFirst => 'Zuerst';

  @override
  String get wakeUpCardNext => 'Danach';

  @override
  String get wakeUpCardShift => 'Den Rest verschieben?';

  @override
  String get wakeUpCardStart => 'Tag beginnen';

  @override
  String get wakeUpCardLater => 'Später';

  @override
  String get wakeUpCardEmpty => 'Noch nichts geplant';

  @override
  String get wakeUpCardPlan => 'Heute planen';

  @override
  String get wakeUpCardShowDay => 'Meinen Tag zeigen';

  @override
  String get wakeUpCardCaption => 'Morgenkarte';

  @override
  String get wakeUpCardRow => 'Morgenkarte';

  @override
  String get wakeUpCardRowDetail =>
      'Dein Tag auf einen Blick, wenn du aufstehst';

  @override
  String get wakeUpCardOnOpenRow => 'Beim ersten Öffnen der App zeigen';

  @override
  String get wakeUpCardCalendarRow => 'Kalender auf der Karte';

  @override
  String get wakeUpCardInboxRow => 'Eingang auf der Karte';

  @override
  String get wakeUpLateOfferRow =>
      'Anbieten, den Tag zu verschieben, wenn ich nach Plan aufstehe';

  @override
  String get wakeUpLateOfferAfterRow => 'Anbieten nach';

  @override
  String wakeUpCardGreeting(String date) {
    return 'Guten Morgen. $date.';
  }

  @override
  String wakeUpCardPlanned(int count, String time) {
    return '$count geplant · Ende $time';
  }

  @override
  String wakeUpCardFirstStep(String step, String length) {
    return 'zuerst: $step · $length';
  }

  @override
  String wakeUpCardFirstStepShort(String step) {
    return 'zuerst: $step';
  }

  @override
  String wakeUpCardCalendar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine heute',
      one: '1 Termin heute',
    );
    return '$_temp0';
  }

  @override
  String wakeUpCardInbox(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count im Eingang',
      one: '1 im Eingang',
    );
    return '$_temp0';
  }

  @override
  String wakeUpCardLate(int min) {
    return 'Du bist $min Min. nach Plan auf.';
  }

  @override
  String healthLastWakeUp(String rang, String up) {
    return 'Letztes Aufstehen: geklingelt $rang, auf $up';
  }

  @override
  String healthLastWakeUpUp(String up) {
    return 'Letztes Aufstehen: auf $up';
  }

  @override
  String healthLastWakeUpRang(String rang) {
    return 'Letztes Aufstehen: geklingelt $rang';
  }

  @override
  String get wakeUpCheckBody => 'Zum Starten tippen.';

  @override
  String get wakeUpCheckCaption => 'Prüfen, ob ich angefangen habe';

  @override
  String get wakeUpCheckRow => 'Prüfen, ob ich angefangen habe';

  @override
  String get wakeUpCheckRowDetail =>
      'Ein Anstoß, wenn ein paar Minuten nach dem Aufstehen noch nichts begonnen hat';

  @override
  String get wakeUpCheckAfterRow => 'Prüfen nach';

  @override
  String get wakeUpCheckAsRow => 'Als';

  @override
  String get wakeUpCheckGentle => 'Sanfter Hinweis';

  @override
  String get wakeUpCheckAlarm => 'Wecker';

  @override
  String wakeUpCheckStart(String title) {
    return '$title beginnen?';
  }

  @override
  String get settingsSleepTarget => 'Schlafziel';

  @override
  String get settingsSleepTargetOff => 'Aus';

  @override
  String get settingsSleepTargetDetail =>
      'Die Abendruhe rückt vor einem frühen Morgen nach vorn';

  @override
  String get settingsShowNight => 'Die Nacht auf dem Tagespunkt zeigen';

  @override
  String get reviewSleepOffer =>
      'Neu: Sag Dottoday, wie viel Schlaf du willst, und die Abendruhe rückt vor einem frühen Aufstehen nach vorn.';

  @override
  String get reviewSleepOfferSet => 'Festlegen';

  @override
  String get reviewSleepOfferLater => 'Nein danke';

  @override
  String nightLabel(String length) {
    return 'Nacht · $length';
  }

  @override
  String reviewNightUntil(String length, String time) {
    return '$length bis zum Aufstehen um $time';
  }

  @override
  String reviewNightIfNow(String length) {
    return '$length, wenn du jetzt zur Ruhe kommst';
  }

  @override
  String notifWindDownNudge(String length, String title, String time) {
    return 'Jetzt zur Ruhe kommen: $length bis $title um $time.';
  }

  @override
  String notifWindDownNudgeNoDot(String length, String time) {
    return 'Jetzt zur Ruhe kommen: $length bis $time.';
  }

  @override
  String timeNextDay(String time) {
    return '$time, am nächsten Tag';
  }

  @override
  String get settingsAlarmSoundsOn => 'Wecker klingelt auf';

  @override
  String get deviceIphone => 'iPhone';

  @override
  String get deviceIpad => 'iPad';

  @override
  String get deviceAndroidPhone => 'Android-Smartphone';

  @override
  String get deviceAndroidTablet => 'Android-Tablet';

  @override
  String deviceThis(String device) {
    return 'Dieses Gerät ($device)';
  }

  @override
  String get alarmDeviceReady => 'Bereit';

  @override
  String alarmDeviceReadyAt(String time) {
    return 'Bereit · bestätigt $time';
  }

  @override
  String get alarmDeviceWaiting => 'Wartet auf Abgleich';

  @override
  String get alarmDeviceAlarmsOff => 'Wecker auf diesem Gerät aus';

  @override
  String get alarmDeviceNone => 'Kein Gerät klingelt';

  @override
  String get alarmDeviceOffline => 'Offline';

  @override
  String get deviceMac => 'Mac';

  @override
  String get deviceWeb => 'Webbrowser';

  @override
  String settingsWindDownFrom(String time, String wake) {
    return '$time · nach morgen $wake';
  }

  @override
  String todayWindDownFooter(String start, String windDown) {
    return 'Morgen geht\'s um $start los → Abendruhe $windDown';
  }

  @override
  String onboardingDayAsleep(String length) {
    return '$length Schlaf';
  }

  @override
  String get sleepLess => 'Weniger Schlaf';

  @override
  String get sleepMore => 'Mehr Schlaf';

  @override
  String get releaseNotes120 =>
      'Aufstehen-Wecker: Schalte ihn unter Einstellungen › Dein Tag › Aufstehen und Abendruhe ein (in Minimal direkt unter Einstellungen), und deine Aufstehzeit klingelt an geplanten Tagen — auf Android und auf iPhones mit iOS 26 wie ein Wecker, auf älteren iPhones als zeitkritische Mitteilung. Ton und Schlummern wählst du unter Ton und Schlummern, mit einem Testwecker. Nichts klingelt, bevor du ihn einschaltest.\nTöne: 48 Erinnerungstöne, die gut zusammenpassen. Wähle einen für alle Aufgaben oder gib einer Aufgabe ihren eigenen; deine erste Aufgabe des Tages klingelt mit deinem Start-Ton.\nNur der nächste Punkt: ein minimales Layout, jederzeit wählbar, ohne dass etwas verloren geht. Heute zeigt deinen Faden, das Datum und ein Menü.\nZieh eine Aufgabe irgendwohin auf den Tag, auch auf eine andere: Überschneidungen knüpfen einen kleinen Knoten in den Faden.\nAus Schlafenszeit wird Abendruhe. Die beiden Enden deines Tages sind Punkte, eine Sonne und ein Mond; tipp einen an, um seine Zeit zu ändern.\nIcons füllen sich selbst: Schreib „Fitnessstudio“, und die Aufgabe bekommt eine Hantel — aus 524 Icons.\nDie Nacht: Sag Dottoday, wie viel Schlaf du willst, und die Abendruhe rückt vor einem frühen Morgen nach vorn. Der Tagespunkt zeigt die Nacht, und der Rückblick zur Abendruhe beginnt mit ihr.\nDein Morgen auf einer Karte: Stopp den Aufstehen-Wecker, und die Karte zeigt deinen Tag und startet ihn mit einem Tipp, mit einer sanften Nachfrage, wenn nichts begonnen hat. Missionen sorgen dafür, dass du auf bist: ein paar Schritte, Licht, Atmen oder die eine Sache für heute wählen.\nDie eine Sache heute: Wähl, was am meisten zählt, und ihr Punkt bekommt einen Ring, auf Heute, der Karte und deinen Widgets.';

  @override
  String get settingsMissions => 'Missionen';

  @override
  String get missionModeOff => 'Aus';

  @override
  String get missionModeWhenAsked => 'Nur wenn ich frage';

  @override
  String get missionModeAfterSnooze => 'Nur nach dem Schlummern';

  @override
  String get missionModeChosenDays => 'Nur an gewählten Tagen';

  @override
  String get missionModeAlways => 'Jedes Mal';

  @override
  String get settingsMissionDays => 'Tage';

  @override
  String get settingsMission => 'Mission';

  @override
  String get missionStandUp => 'Aufstehen';

  @override
  String get missionWalk => 'Gehen';

  @override
  String get missionLight => 'Licht';

  @override
  String get missionBreathe => 'Atmen';

  @override
  String get missionCatchDot => 'Fang den Punkt';

  @override
  String get missionOneThing => 'Wähle das Eine für heute';

  @override
  String get missionOnScreenNote =>
      'Weckt dich, bringt dich nicht aus dem Bett';

  @override
  String get settingsMissionSteps => 'Schritte';

  @override
  String get settingsMissionBackup => 'Ersatzmission';

  @override
  String get missionBackupNone => 'Keine';

  @override
  String get settingsMissionSkipOffer =>
      'Nach mehrmaligem Überspringen anbieten, Missionen auszuschalten';

  @override
  String get missionNeedsAlarm => 'Braucht einen Wecker in Alarmqualität';

  @override
  String get missionSensorMissing => 'Dieses Telefon hat keinen Sensor dafür';

  @override
  String get missionSensorDenied =>
      'Erlaube den Zugriff in den Telefoneinstellungen, um sie zu nutzen';

  @override
  String get missionOneThingNeeds =>
      'Braucht an dem Tag mindestens zwei Punkte.';

  @override
  String get missionLineStandUp => 'Steh auf und beweg dich';

  @override
  String missionLineWalk(int count) {
    return 'Geh $count Schritte';
  }

  @override
  String get missionLineLight => 'Mach ein Licht an';

  @override
  String get missionLineBreathe => 'Atme mit dem Ring';

  @override
  String missionLineCatchDot(int count) {
    return 'Fang den Punkt $count-mal';
  }

  @override
  String missionStepsProgress(int done, int target) {
    return '$done von $target Schritten';
  }

  @override
  String missionHoldProgress(int done, int target) {
    return '$done von $target s';
  }

  @override
  String get missionLightDark => 'Noch zu dunkel';

  @override
  String get missionLightBright => 'Hell genug, lass es an';

  @override
  String get missionUprightHint => 'Halte das Telefon aufrecht und beweg dich';

  @override
  String get missionBreatheHold => 'Halten';

  @override
  String get missionBreatheLetGo => 'Loslassen';

  @override
  String missionBreathCount(int done, int total) {
    return 'Atemzug $done von $total';
  }

  @override
  String get missionCatchTap => 'Tippe auf den blauen Kreis';

  @override
  String missionCatchCount(int done, int total) {
    return '$done von $total';
  }

  @override
  String get missionCantNow => 'Gerade nicht';

  @override
  String get missionCantNowHint => '5 Sekunden halten';

  @override
  String get missionOffOffer =>
      'Missionen scheinen in letzter Zeit zu stören. Ausschalten?';

  @override
  String get missionOffOfferTurnOff => 'Ausschalten';

  @override
  String get missionOffOfferKeep => 'Behalten';

  @override
  String rowOneThing(String label) {
    return '$label, dein Eines für heute';
  }

  @override
  String get oneThingMeta => 'Dein Eines für heute';

  @override
  String oneThingMetaJoin(String meta) {
    return '$meta · Dein Eines für heute';
  }

  @override
  String get oneThingAsk => 'Was zählt heute am meisten?';

  @override
  String get oneThingEveryAnswer => 'Tipp auf eins. Jede Antwort ist richtig.';

  @override
  String get oneThingToday => 'HEUTE';

  @override
  String get oneThingInbox => 'EINGANG';

  @override
  String get oneThingMenu => 'Das Eine für heute wählen…';

  @override
  String get oneThingNothing =>
      'Noch nichts zum Wählen. Plane zuerst ein, zwei Punkte.';

  @override
  String get oneThingInInbox => 'im Eingang';

  @override
  String get tomorrowMatters => 'Morgen zählt: sorg dafür, dass ich aufstehe';

  @override
  String get tomorrowMattersBreathe =>
      'Morgen gibt es noch nichts zum Wählen; stattdessen kommt Atmen.';

  @override
  String get makeSureUpTitle => 'Sorg dafür, dass ich dafür wach bin';

  @override
  String get makeSureUpDetail =>
      'Ist es der erste Punkt des Tages, hat der Morgen eine Mission';

  @override
  String get wakeUpRotationTitle => 'Wechselnde Töne';

  @override
  String wakeUpRotationDetail(int min, int max) {
    return 'Wähle $min bis $max. Jeden Morgen spielt einer, der Reihe nach.';
  }

  @override
  String get healthWakeUpDnd => '„Nicht stören“ lässt deinen Wecker stumm';

  @override
  String get healthWakeUpDndDetail =>
      'Erlaube Wecker bei „Nicht stören“, damit er klingelt.';

  @override
  String get healthWakeUpBattery =>
      'Energiesparen kann deinen Wecker verzögern';

  @override
  String get healthWakeUpBatteryDetail =>
      'Lass Dottoday ohne Akku-Einschränkung laufen, damit er nach einem Neustart bereit ist.';

  @override
  String windDownLearnOffer(int usual, int more) {
    return 'Du stehst meist ~$usual Min. nach Wake Up auf. Wind Down $more Min. früher legen?';
  }

  @override
  String get windDownLearnMove => 'Verschieben';

  @override
  String get windDownLearnKeep => 'Lassen';

  @override
  String get settingsWindDownLearn =>
      'Anbieten, Wind Down danach zu richten, wann ich aufstehe';

  @override
  String startNudgeTitle(String title) {
    return '$title starten?';
  }

  @override
  String get startNudgeBody => 'Tipp auf Starten, wenn du so weit bist.';

  @override
  String get settingsStartNudge =>
      'Nachfragen, wenn ein Punkt nicht begonnen hat';

  @override
  String get settingsStartNudgeDetail =>
      '10 Minuten nach Beginn ein sanfter Hinweis: „Laufen starten?“';

  @override
  String get wakeUpDiscoveryPromise =>
      'Neu: Aufstehen kann wie ein Wecker klingeln, und dein Morgen beginnt mit einer Karte, die deinen Tag zeigt.';

  @override
  String get wakeUpDiscoveryTurnOn => 'Einschalten';

  @override
  String get wakeUpDiscoveryLater => 'Später';

  @override
  String get wakeUpSeeHowItWorks => 'So funktioniert\'s';

  @override
  String get wakeUpHowItWorks => 'So funktioniert\'s';

  @override
  String get wakeUpExplainRings =>
      'Aufstehen klingelt zu Beginn deines Tages, wie ein Wecker, wo dein Telefon es erlaubt.';

  @override
  String get wakeUpExplainCard =>
      'Wenn du ihn stoppst, zeigt eine Karte deinen Tag und startet ihn mit einem Tipp.';

  @override
  String get wakeUpExplainCheck =>
      'Hat ein paar Minuten später nichts begonnen, fragt eine sanfte Nachricht nach.';

  @override
  String get wakeUpExplainOff =>
      'Jedes hat einen eigenen Schalter unter Einstellungen › Dein Tag › Aufstehen und Abendruhe › Aufstehen-Optionen.';

  @override
  String get wakeUpDiscoveryStartDay =>
      'Tippe, wenn du auf bist — der Faden deines Tages beginnt hier.';

  @override
  String get wakeUpDiscoveryShift =>
      'Das verschiebt, was übrig ist; nichts ändert sich, bevor du zustimmst.';

  @override
  String wakeUpDiscoveryCheckBody(String body) {
    return '$body Du kannst das unter Einstellungen › Aufstehen ändern oder ausschalten.';
  }

  @override
  String get wakeUpDiscoveryMissionOffer =>
      'Die Morgen beginnen zuletzt eine Weile nach dem Wecker. Ein kurzer Gang oder Licht, um ihn auszuschalten?';

  @override
  String get wakeUpDesktopNote =>
      'Das klingelt auf deinem Telefon. Ändere es dort oder hier; es wird synchronisiert.';

  @override
  String get helpWakeUpQ => 'Wie funktioniert Aufstehen?';

  @override
  String get wakeUpTierExactOff =>
      'Aufstehen klingelt vorerst als Mitteilung, die „Bitte nicht stören“ und der Lautlos-Modus stummschalten können. Erlaube „Wecker und Erinnerungen“, damit es wie ein Wecker klingelt.';

  @override
  String get wakeUpDiscoveryTierGained =>
      'Dein Telefon kann den Weckruf von Dottoday jetzt wie einen Wecker klingeln lassen. Einschalten?';

  @override
  String get accountContinue => 'Weiter';

  @override
  String get accountSignOutTitle => 'Abmelden?';

  @override
  String get accountSignOutSyncedBody =>
      'Deine Aufgaben und Einstellungen sind auf diesem Gerät ausgeblendet, bis du dich wieder anmeldest. Alles ist mit deinem Konto synchronisiert.';

  @override
  String accountSignOutPendingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen sind noch nicht synchronisiert',
      one: '1 Änderung ist noch nicht synchronisiert',
      zero: 'Die Synchronisierung ist noch nicht bestätigt',
    );
    return '$_temp0';
  }

  @override
  String accountSignOutPendingBody(int count, String email) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sie sind auf diesem Gerät für $email gespeichert und noch nicht in deinem Konto angekommen. Sie können synchronisiert werden, wenn du dich wieder mit diesem Konto anmeldest.',
      one:
          'Sie ist auf diesem Gerät für $email gespeichert und noch nicht in deinem Konto angekommen. Sie kann synchronisiert werden, wenn du dich wieder mit diesem Konto anmeldest.',
      zero:
          'Dottoday hat noch nicht bestätigt, dass alles in deinem Konto angekommen ist. Was fehlt, ist auf diesem Gerät für $email gespeichert und kann synchronisiert werden, wenn du dich wieder mit diesem Konto anmeldest.',
    );
    return '$_temp0';
  }

  @override
  String get accountSignOutIsolation =>
      'Bis dahin kann niemand sonst, der Dottoday auf diesem Gerät nutzt, sie sehen.';

  @override
  String get accountSignOutKeptHere =>
      'Sie bleiben auf diesem Gerät unter diesem Konto.';

  @override
  String get accountStaySignedIn => 'Angemeldet bleiben';

  @override
  String get accountStaySignedInHint =>
      'Dottoday versucht jetzt, sie zu synchronisieren.';

  @override
  String get accountSignOutKeep => 'Abmelden und hier behalten';

  @override
  String get accountSignOutEscHint =>
      'Esc bricht ab und startet nichts. „Angemeldet bleiben“ versucht jetzt zu synchronisieren.';

  @override
  String get signedOutTitle => 'Du bist abgemeldet';

  @override
  String get signedOutBody =>
      'Deine Aufgaben bleiben auf diesem Gerät unter deinem Konto. Sie kommen zurück, wenn du dich wieder mit demselben Konto anmeldest.';

  @override
  String get signedOutSignIn => 'Anmelden';

  @override
  String get signedOutUseWithout => 'Ohne Konto nutzen';

  @override
  String get signedOutUseWithoutHint =>
      'Öffnet den Plan dieses Geräts ohne Konto. Alle, die dieses Gerät ohne Konto nutzen, können ihn sehen.';

  @override
  String get settingsChoiceTitle =>
      'Welche Einstellungen soll Dottoday verwenden?';

  @override
  String get settingsChoiceBody =>
      'Dein Konto hat schon Einstellungen. Dieses Gerät hatte vor der Anmeldung andere. Deine Aufgaben werden nicht gelöscht.';

  @override
  String get settingsChoiceLegend => 'Zu verwendende Einstellungen';

  @override
  String get settingsChoiceAccount => 'Einstellungen deines Kontos';

  @override
  String get settingsChoiceDevice => 'Einstellungen dieses Geräts';

  @override
  String get settingsChoiceTimeZone => 'Zeitzone';

  @override
  String get settingsChoiceYourDay => 'Dein Tag';

  @override
  String settingsChoiceRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get settingsChoiceOnlyDiffer =>
      'Es werden nur die Einstellungen gezeigt, die sich unterscheiden.';

  @override
  String get settingsChoiceLater => 'Später entscheiden';

  @override
  String get settingsChoiceLaterHint =>
      'Bis du wählst, bleiben die Einstellungen deines Kontos. Du kannst unter Einstellungen › Konto wählen.';

  @override
  String get accountChooseSettings => 'Einstellungen wählen';

  @override
  String get accountChooseSettingsBody =>
      'Dieses Gerät hatte bei der Anmeldung andere Einstellungen.';

  @override
  String get guestWorkTitle => 'Auf diesem Gerät gibt es Aufgaben ohne Konto';

  @override
  String guestWorkBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Aufgaben wurden hier seit der letzten Abmeldung ohne Konto erstellt. Sie sind in keinem Konto und gehören vielleicht jemand anderem.',
      one:
          '1 Aufgabe wurde hier seit der letzten Abmeldung ohne Konto erstellt. Sie ist in keinem Konto und gehört vielleicht jemand anderem.',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkLegend => 'Was mit diesen Aufgaben passiert';

  @override
  String get guestWorkKeep => 'Mit den Aufgaben deines Kontos starten';

  @override
  String guestWorkKeepBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Diese $count Aufgaben bleiben auf diesem Gerät, getrennt von deinem Konto. Wer es ohne Konto nutzt, kann sie weiter sehen.',
      one:
          'Diese Aufgabe bleibt auf diesem Gerät, getrennt von deinem Konto. Wer es ohne Konto nutzt, kann sie weiter sehen.',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkBring => 'In dein Konto übernehmen';

  @override
  String guestWorkBringBody(String email) {
    return 'Nur wenn sie dir gehören. Sie werden zu $email hinzugefügt und mit deinen anderen Geräten synchronisiert.';
  }

  @override
  String guestWorkMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ich habe diese $count Aufgaben selbst erstellt',
      one: 'Ich habe diese Aufgabe selbst erstellt',
    );
    return '$_temp0';
  }

  @override
  String get guestWorkNotSure =>
      'Nicht sicher? Lass sie getrennt. Du kannst sie später ansehen, wenn du Dottoday ohne Konto nutzt.';

  @override
  String guestNoticeBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Aufgaben hier wurden vor der letzten Abmeldung auf diesem Gerät erstellt und können deshalb keinem Konto hinzugefügt werden.',
      one:
          '1 Aufgabe hier wurde vor der letzten Abmeldung auf diesem Gerät erstellt und kann deshalb keinem Konto hinzugefügt werden.',
    );
    return '$_temp0';
  }

  @override
  String get guestNoticeCardTitle =>
      'Du startest mit den Aufgaben deines Kontos';

  @override
  String guestNoticeCardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die $count Aufgaben bleiben auf diesem Gerät, getrennt von deinem Konto. Wer es ohne Konto nutzt, kann sie weiter sehen. Nichts wird gelöscht.',
      one:
          'Die Aufgabe bleibt auf diesem Gerät, getrennt von deinem Konto. Wer es ohne Konto nutzt, kann sie weiter sehen. Nichts wird gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get accountDeleteBodyBrowser =>
      'Dadurch werden dein Konto und alles damit Synchronisierte gelöscht. Auch deine Kopie in diesem Browser wird entfernt.';

  @override
  String get accountDeleteExportHint =>
      'Exportiere jetzt, solange du angemeldet bist. Ist das Konto gelöscht, lässt sich hier nichts mehr daraus exportieren.';

  @override
  String get accountDeleteExportHintShort =>
      'Solange du angemeldet bist. Danach lässt sich nichts mehr exportieren.';

  @override
  String get accountDeleteRemovedDevice => 'Von diesem Gerät entfernt';

  @override
  String get accountDeleteRemovedBrowser => 'Aus diesem Browser entfernt';

  @override
  String get accountDeleteRemovedDeviceLead => 'Von diesem Gerät entfernt:';

  @override
  String get accountDeleteRemovedBrowserLead => 'Aus diesem Browser entfernt:';

  @override
  String accountDeleteTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String accountDeleteSummary(String tasks) {
    return '$tasks und deine Einstellungen. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String accountDeleteSummaryPending(String tasks, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht synchronisierte Änderungen',
      one: '1 nicht synchronisierte Änderung',
    );
    return '$tasks, deine Einstellungen und $_temp0. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String accountDeleteTypeWord(String word) {
    return 'Gib $word ein, um zu bestätigen';
  }

  @override
  String get accountDeleteExported =>
      'Exportiert. Du kannst dein Konto jetzt löschen.';

  @override
  String get accountDeleteExportBroken =>
      'Wir konnten keinen wiederherstellbaren Export erstellen. Dein Konto wurde nicht gelöscht.';

  @override
  String get accountDeleteChangedSinceReview =>
      'Seit du begonnen hast, ist für dieses Konto etwas Neues eingegangen, daher wurde nichts gelöscht. Exportiere erneut, um es zu behalten, und gib dann noch einmal LÖSCHEN ein.';

  @override
  String get accountDeleteExportClosed =>
      'Der Export wurde abgebrochen. Wir können nicht bestätigen, dass du eine Kopie gespeichert hast.';

  @override
  String get accountDeleteExportTooLarge =>
      'Deine Daten sind zu umfangreich für einen Export, den diese App wiederherstellen kann. Ein neuer Versuch ändert daran nichts.';

  @override
  String get accountDeleteWithoutCopyQuestion =>
      'Ohne gespeicherte Kopie löschen? Du verlierst möglicherweise dauerhaft Daten, die nirgendwo sonst gespeichert sind.';

  @override
  String get accountDeleteWithoutCopy => 'Ohne gespeicherte Kopie löschen';

  @override
  String get accountDeleteExportRetry => 'Export erneut versuchen';

  @override
  String get removalRetryTitle =>
      'Das Entfernen aus diesem Browser wurde nicht abgeschlossen';

  @override
  String get removalRetryBody =>
      'Ein Konto wurde gelöscht, aber ein Teil seiner Kopie ist noch in diesem Browser. Bis sie entfernt ist, bleibt sie verborgen: Sie wird nicht angezeigt, nicht synchronisiert und keinem Konto hinzugefügt.';

  @override
  String get removalRetryAction => 'Entfernen abschließen';

  @override
  String get removalRetryHint =>
      'Klappt es weiterhin nicht, entfernt auch das Löschen der Websitedaten in den Browsereinstellungen die Kopie, zusammen mit allem anderen, das hier gespeichert ist.';

  @override
  String get removalRetryAgain =>
      'Das Entfernen konnte nicht abgeschlossen werden. Versuch es noch mal.';

  @override
  String accountTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get menuCalendar => 'Kalender';

  @override
  String get menuNewBrainDump => 'Neuer Gedankenspeicher …';

  @override
  String get menuPasteAsTasks => 'Als Aufgaben einfügen';

  @override
  String get addMenuPasteList => 'Liste einfügen';

  @override
  String get addMenuLabel => 'Optionen zum Hinzufügen';

  @override
  String get menuBack => 'Zurück';

  @override
  String get menuShowLess => 'Weniger anzeigen';

  @override
  String get menuShowEverything => 'Alles anzeigen';

  @override
  String get menuCopyDayText => 'Tag als Text kopieren';

  @override
  String get shortcutBrainDump => 'Neuer Gedankenspeicher';

  @override
  String get shortcutPasteTasks => 'Eine Liste als Aufgaben einfügen';

  @override
  String get shortcutBack => 'Zurück';

  @override
  String get shortcutSearch => 'Suchen';

  @override
  String get shortcutToggleLayout => 'Weniger oder alles anzeigen';

  @override
  String get shortcutCopyDay => 'Den Tag als Text kopieren';

  @override
  String get shortcutMoveTask =>
      'Die gewählten Aufgaben auf einen anderen Tag verschieben';

  @override
  String get shortcutFocusTask => 'Auf die gewählte Aufgabe fokussieren';

  @override
  String get shortcutGoCalendar => 'Zum Kalender';

  @override
  String get shortcutGoSearch => 'Zur Suche';

  @override
  String get settingsSingleKeys => 'Kurzbefehle mit einer Taste';

  @override
  String get settingsSingleKeysHint =>
      'Tasten wie 1–4, n und t funktionieren ohne ⌘ oder Strg. Schalte sie aus, wenn sie die Sprachsteuerung stören.';

  @override
  String get menuForward => 'Vorwärts';

  @override
  String get shortcutForward => 'Vorwärts';

  @override
  String get settingsAndAccount => 'Einstellungen und Konto';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get calendarOpenDay => 'Tag öffnen';

  @override
  String calendarYearPlanned(String year, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$year · $count geplant',
      one: '$year · 1 geplant',
    );
    return '$_temp0';
  }

  @override
  String calendarMonthPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geplant diesen Monat',
      one: '1 geplant diesen Monat',
    );
    return '$_temp0';
  }

  @override
  String get paletteTasks => 'Aufgaben';

  @override
  String get paletteCommands => 'Befehle';

  @override
  String paletteSearchFor(String query) {
    return 'Nach „$query“ suchen';
  }

  @override
  String paletteSubmenu(String label) {
    return '$label …';
  }

  @override
  String get addDiscardTitle => 'Diese Aufgabe verwerfen?';

  @override
  String get addDiscardBody => 'Was du eingegeben hast, geht verloren.';

  @override
  String get addDiscard => 'Verwerfen';

  @override
  String get addKeepEditing => 'Weiter bearbeiten';

  @override
  String get paletteFooter => '↑↓ wählen · ↵ öffnen · Esc schließen';

  @override
  String get paletteNothing => 'Nichts passt';

  @override
  String get shortcutSearchOrRun => 'Suchen oder ausführen';

  @override
  String get dayMenuTime => 'Zeit';

  @override
  String get dayMenuPlan => 'Planen';

  @override
  String get dayMenuNeedMoreTime => 'Mehr Zeit nötig';

  @override
  String get menuDayNeedMoreTime => 'Mehr Zeit nötig';

  @override
  String get dayMenuThenShift => 'Dann den Rest verschieben';

  @override
  String get menuDayThenShift => 'Dann den Rest verschieben';

  @override
  String get dayMenuShiftFromHere => 'Rest ab hier verschieben…';

  @override
  String get menuDayShiftFromHere => 'Rest ab hier verschieben…';

  @override
  String get dayMenuRebalance => 'Neu planen…';

  @override
  String get dayMenuBrainDump => 'Kopf leeren…';

  @override
  String get menuDayBrainDump => 'Kopf leeren…';

  @override
  String get dayMenuDropRoutine => 'Routine einplanen…';

  @override
  String get menuDayDropRoutine => 'Routine einplanen…';

  @override
  String get menuDayOneThing => 'Das Eine für heute wählen…';

  @override
  String get menuDayDuplicate => 'Tag duplizieren…';

  @override
  String get menuDayReview => 'Tag durchsehen';

  @override
  String get menuDayWeekReview => 'Diese Woche';

  @override
  String get menuDayLowEnergy => 'Energiesparmodus';

  @override
  String get dayMenuPlanReality => 'Plan / Realität';

  @override
  String routinesSubtitleCount(String subtitle, String count) {
    return '$subtitle · $count';
  }

  @override
  String reviewColumnCaption(String date) {
    return 'Tagesrückblick · $date';
  }

  @override
  String reviewWeekRowDetail(String range, int done, int total) {
    return '$range · bisher $done von $total erledigt';
  }

  @override
  String get dumpPutOn => 'Eintragen für';

  @override
  String dumpTaskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String dumpEarlierMeta(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen',
      one: '1 Zeile',
    );
    return '$date · $_temp0';
  }

  @override
  String get settingsYourAccount => 'Ihr Konto';

  @override
  String get settingsSearchHint => 'Einstellungen durchsuchen';

  @override
  String settingsSearchNone(String query) {
    return 'Keine Einstellung passt zu „$query“';
  }

  @override
  String get settingsYourDaySummary => 'Aufwachen und Ausklang, Lernen';

  @override
  String get settingsPlanningSummary =>
      'Dauern, Raster, Verschieben, Hinweise, Routinen';

  @override
  String get settingsRemindersSummary => 'Hinweise, Töne, Ruhezeiten, Zustand';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsAppearanceSummary =>
      'Layout, Design, App-Farbe, Sprache, Zeit';

  @override
  String get settingsDataAndPrivacy => 'Daten und Datenschutz';

  @override
  String get settingsDataAndPrivacySummary =>
      'Kalender, Export und Backups, Papierkorb, App-Sperre';

  @override
  String get settingsHelpAndAbout => 'Hilfe und Info';

  @override
  String get settingsHelpAndAboutSummary =>
      'Hilfe, Neuigkeiten, Siri und Kurzbefehle, Feedback';

  @override
  String get settingsHelpAndAboutSummaryNoSiri =>
      'Hilfe, Neuigkeiten, Feedback';

  @override
  String get settingsWakeWindDown => 'Aufstehen und Abendruhe';

  @override
  String get settingsTheTwoEnds => 'Die beiden Enden deines Tages';

  @override
  String get settingsTheDayItself => 'Der Tag selbst';

  @override
  String get settingsLearnMyDay => 'Meinen Tag lernen';

  @override
  String get settingsLearnMyDaySummary => 'Realitätsfaden, Dauern, Energie';

  @override
  String get settingsFormat => 'Format';

  @override
  String settingsBackTo(String page) {
    return 'Zurück zu $page';
  }

  @override
  String settingsBackLink(String page) {
    return '‹ $page';
  }

  @override
  String siriPhraseQuoted(String phrase) {
    return '„$phrase“';
  }

  @override
  String get layoutEverything => 'Alles';

  @override
  String get layoutLess => 'Weniger';

  @override
  String get layoutRowDetail => 'Alles zeigen oder weniger';

  @override
  String get settingsThemeAuto => 'Automatisch';

  @override
  String get settingsAppColour => 'App-Farbe';

  @override
  String get settingsEditPalette => 'Palette bearbeiten';

  @override
  String get settingsAppColourNote =>
      'Ändert die Farbe der App nach deinem Geschmack. Bestehende Aufgaben behalten ihre Farben.';

  @override
  String settingsAppColourInk(String ink, String colour) {
    return 'Schaltflächen und Links nutzen $ink, damit Text lesbar bleibt (4,5:1); deine Farbe bleibt $colour. Bestehende Aufgaben behalten ihre Farben.';
  }

  @override
  String get appColourTeal => 'Petrol';

  @override
  String get appColourBlush => 'Rosé';

  @override
  String get appColourPeach => 'Pfirsich';

  @override
  String get appColourHoney => 'Honig';

  @override
  String get appColourSage => 'Salbei';

  @override
  String get appColourDuskBlue => 'Abendblau';

  @override
  String get appColourPine => 'Kiefer';

  @override
  String get appColourPlum => 'Pflaume';

  @override
  String get appColourInkNavy => 'Tintenblau';

  @override
  String get appColourBlack => 'Schwarz';

  @override
  String get appColourWhite => 'Weiß';

  @override
  String appColourCustom(String hex) {
    return 'Deine Farbe $hex';
  }

  @override
  String get previewTask => 'Fokusarbeit: Roadmap';

  @override
  String get previewNext => 'Danach · Mittagessen 12:30';

  @override
  String get previewLabel => 'Vorschau der App mit deiner Auswahl';

  @override
  String wwdTonight(String day) {
    return 'Heute Nacht · $day';
  }

  @override
  String wwdWindDownAt(String time) {
    return 'Abendruhe $time';
  }

  @override
  String wwdWakeUpAt(String time) {
    return 'Aufstehen $time';
  }

  @override
  String wwdNightAlarmOn(String duration) {
    return '$duration Nacht · Wecker an';
  }

  @override
  String wwdNightAlarmOff(String duration) {
    return '$duration Nacht · Wecker aus';
  }

  @override
  String wwdNight(String duration) {
    return '$duration Nacht';
  }

  @override
  String get wwdYourWeek => 'Deine Woche';

  @override
  String get wwdWeekdays => 'Werktage';

  @override
  String get wwdWeekend => 'Wochenende';

  @override
  String get wwdEveryDay => 'Jeden Tag';

  @override
  String get wwdDays => 'Tage';

  @override
  String wwdDayRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get wwdAlarmOn => 'Wecker an';

  @override
  String get wwdNoAlarm => 'Kein Wecker';

  @override
  String get wwdAddSchedule => 'Zeitplan hinzufügen';

  @override
  String get wwdWeekFooter =>
      'Jede Nacht reicht von der Abendruhe eines Tages bis zum Aufstehen am nächsten Morgen.';

  @override
  String get wwdTheNight => 'Die Nacht';

  @override
  String get wwdRingLikeAlarm => 'Wie ein Wecker klingeln';

  @override
  String get wwdAlarmOffLine => 'Aus: Aufstehen ist eine normale Erinnerung';

  @override
  String wwdAlarmGradeOn(String device) {
    return 'Wecker-Qualität auf diesem $device';
  }

  @override
  String get wwdAlarmFullScreen => 'Vollbild über dem Sperrbildschirm';

  @override
  String get wwdAlarmFooterOn =>
      'Nur sichtbar, wenn „Wie ein Wecker klingeln“ an ist. Ein Ton und eine Schlummerfunktion für alle Zeitpläne; jeder Zeitplan wählt seine eigenen Wecktage.';

  @override
  String get wwdAlarmFooterOffIos =>
      'Schalte es ein, damit es beim Aufstehen trotz Stumm und Fokus klingelt (ab iOS 26). Ton, Schlummern und Missionen erscheinen hier, wenn es an ist.';

  @override
  String get wwdAlarmFooterOffAndroid =>
      'Schalte es ein, damit es beim Aufstehen im Vollbild über dem Sperrbildschirm klingelt. Ton, Schlummern und Missionen erscheinen hier, wenn es an ist.';

  @override
  String get wwdRemindersFooterOff =>
      'Aufstehen-Karte und Startprüfung folgen dem Wecker, bis du sie selbst einstellst.';

  @override
  String get wwdWakeUpCard => 'Aufstehen-Karte';

  @override
  String wwdCheckAfterValue(String duration) {
    return 'Prüfen nach $duration';
  }

  @override
  String get wwdOn => 'An';

  @override
  String get wwdOff => 'Aus';

  @override
  String get wwdSendTestAlarm => 'Testalarm senden';

  @override
  String get wwdDevicesIntro =>
      'Dein Zeitplan wird auf alle Geräte synchronisiert. Nur das gewählte Gerät klingelt zum Aufstehen; die anderen bleiben still.';

  @override
  String get wwdCanRing => 'Kann klingeln';

  @override
  String get wwdCantRing => 'Kann nicht klingeln';

  @override
  String get wwdNeverRings => 'Mac und Web klingeln nie zum Aufstehen';

  @override
  String wwdDeviceAlarmsOff(String device) {
    return 'Wecker für Dottoday aus · auf dem $device beheben';
  }

  @override
  String wwdLastSeen(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'vor $days Tagen',
      one: 'gestern',
      zero: 'heute',
    );
    return 'Zuletzt gesehen $_temp0';
  }

  @override
  String get schNew => 'Neuer Zeitplan';

  @override
  String get schAdd => 'Hinzufügen';

  @override
  String get schSave => 'Sichern';

  @override
  String get schDaysCaption => 'Tage';

  @override
  String get schTimes => 'Abendruhe und Aufstehen';

  @override
  String get schOfNight => 'Nacht';

  @override
  String schUnderTarget(String duration, String target) {
    return '$duration unter deinem Schlafziel von $target';
  }

  @override
  String schOverTarget(String duration, String target) {
    return '$duration über deinem Schlafziel von $target';
  }

  @override
  String schMatchesTarget(String target) {
    return 'Entspricht deinem Schlafziel von $target';
  }

  @override
  String get schDragHint =>
      'Zieh den Mond oder die Sonne, oder tippe auf eine Zeit, um sie einzugeben.';

  @override
  String schFocusHint(String end) {
    return 'Ausgewählt: $end – die Pfeiltasten verschieben um 5 Min.';
  }

  @override
  String get schRingDays => 'An diesen Tagen klingeln';

  @override
  String schRingAt(String days, String time) {
    return '$days um $time';
  }

  @override
  String get schRingOff => 'Schalte zuerst „Wie ein Wecker klingeln“ ein';

  @override
  String get schSoundSnooze => 'Ton und Schlummern';

  @override
  String schSoundSnoozeValue(String sound, String length, String limit) {
    return '$sound · $length · bis zu $limit';
  }

  @override
  String schSoundNoLimit(String sound, String length) {
    return '$sound · $length · ohne Limit';
  }

  @override
  String schSoundNoSnooze(String sound) {
    return '$sound · kein Schlummern';
  }

  @override
  String get schSharedFooter =>
      'Ton und Schlummern gelten für alle Zeitpläne (Aufstehen und Abendruhe › Aufstehen-Wecker).';

  @override
  String get schRemindDays => 'Erinnerungen an diesen Tagen';

  @override
  String get schRemove => 'Diesen Zeitplan entfernen';

  @override
  String schRemoveNote(String times) {
    return 'Seine Tage gehen zurück auf $times, ohne Wecker. Du kannst es rückgängig machen.';
  }

  @override
  String schRemoved(String name) {
    return '$name entfernt';
  }

  @override
  String get schTakenTitle => 'Dieser Tag hat schon einen Zeitplan';

  @override
  String get schTakenMessage => 'Möchtest du ihn ändern?';

  @override
  String get schChange => 'Ändern';

  @override
  String schCheckBoth(String action) {
    return 'Abendruhe und Aufstehen können nicht zur selben Zeit sein. Wähle auch mindestens einen Tag. $action bleibt aus, bis beides passt.';
  }

  @override
  String schCheckSame(String action) {
    return 'Abendruhe und Aufstehen können nicht zur selben Zeit sein. $action bleibt aus, bis du eine Zeit änderst.';
  }

  @override
  String schCheckNoDays(String action) {
    return 'Wähle mindestens einen Tag. $action bleibt bis dahin aus.';
  }

  @override
  String schShortNight(String duration) {
    return 'Das ist eine Nacht von $duration. Beibehalten?';
  }

  @override
  String schShortDay(String duration) {
    return 'Damit bleiben $duration Tag.';
  }

  @override
  String schAfterMidnight(String time, String days) {
    return 'Abendruhe um $time ist nach Mitternacht und beendet daher den Tag von $days (auf dem Tagespunkt als deren Abend).';
  }

  @override
  String schDayOf(String day) {
    return '$day';
  }

  @override
  String schAnd(String first, String last) {
    return '$first und $last';
  }

  @override
  String get schAllCovered => 'Alle sieben Tage haben einen Zeitplan';

  @override
  String schDayInOther(String day, String schedule) {
    return '$day, im Zeitplan $schedule';
  }

  @override
  String settingsFormLabel(String label) {
    return '$label:';
  }

  @override
  String settingsFormOpen(String page) {
    return '$page …';
  }

  @override
  String get planningFormDay => 'Tag';

  @override
  String get planningFormNudges => 'Hinweise';

  @override
  String get planningFormUnfinished => 'Unerledigt';

  @override
  String get planningFormEnergy => 'Energie';

  @override
  String get settingsOpenRoutines => 'Routinen öffnen';

  @override
  String get remindersAddAlert => 'Hinzufügen …';

  @override
  String remindersRemoveAlert(String alert) {
    return '$alert entfernen';
  }

  @override
  String get remindersAllSounds => 'Alle Töne …';

  @override
  String get healthCheckButton => 'Prüfen …';

  @override
  String get healthThisMac => 'Dieser Mac';

  @override
  String get healthThisBrowser => 'Dieser Browser';

  @override
  String soundsPlay(String sound) {
    return '$sound abspielen';
  }

  @override
  String get missionsRunOnPhone =>
      'Missionen laufen auf dem Telefon oder Tablet, das den Wecker klingeln lässt. Hier stellst du sie dafür ein.';

  @override
  String get missionSensorOnPhone =>
      'Nutzt einen Sensor des klingelnden Telefons';

  @override
  String get learningFormSuggestions => 'Vorschläge';

  @override
  String get exportFormButton => 'Exportieren …';

  @override
  String get exportOnThisMac => 'Auf diesem Mac';

  @override
  String get exportInThisBrowser => 'In diesem Browser';

  @override
  String get accountDeleteFormButton => 'Konto löschen …';

  @override
  String yourDayScheduleLine(String name, String wake, String windDown) {
    return '$name $wake · $windDown';
  }

  @override
  String get settingsFormKeyboard => 'Tastatur';

  @override
  String wwdAlarmSoundsOnDevice(String device) {
    return 'Wecker klingelt auf: $device';
  }

  @override
  String get wwdMacNeverRingsLine =>
      'Dieser Mac klingelt nie zum Aufwachen. Er bearbeitet den Plan; das Telefon klingelt.';

  @override
  String get wwdWebNeverRingsLine =>
      'Dieser Browser klingelt nie zum Aufwachen. Er bearbeitet den Plan; das Telefon klingelt.';

  @override
  String get wwdNoAlarmDevice => 'Noch kein Telefon gewählt';

  @override
  String get wwdColDay => 'Tag';

  @override
  String get wwdColSchedule => 'Plan';

  @override
  String get wwdColNight => 'Nacht';

  @override
  String wwdColAlarm(String device) {
    return 'Wecker ($device)';
  }

  @override
  String wwdDialHelp(String schedule) {
    return 'Ausgewählt: $schedule. Ziehe Mond oder Sonne, oder wähle sie mit Tab und nutze ← → (5 Min.), Umschalt ← → (30 Min.).';
  }

  @override
  String get wwdTableFoot =>
      'Änderst du die Zeit eines Tages, löst er sich aus seinem Plan, mit Rückgängig. Klicke auf den Namen eines Plans, um Tage, Zeiten und Weckertage zu ändern.';

  @override
  String wwdDaySplit(String day) {
    return '$day hat jetzt eigene Zeiten';
  }

  @override
  String wwdDayTime(String field, String day) {
    return '$field, $day';
  }

  @override
  String wwdChangeSchedule(String schedule) {
    return '$schedule ändern';
  }

  @override
  String get wwdFormMorning => 'Morgen';

  @override
  String get wwdMorningCardOn => 'Aufwachkarte an';

  @override
  String get wwdMorningCardOff => 'Aufwachkarte aus';

  @override
  String wwdMorningCheck(String duration) {
    return 'Prüfen nach $duration';
  }

  @override
  String get wwdMorningNoCheck => 'Keine Startprüfung';

  @override
  String wakeUpCardMovedTo(String time) {
    return '→ $time';
  }

  @override
  String missionStepsOf(int total) {
    return 'von $total Schritten';
  }

  @override
  String get menuShowNow => 'Jetzt anzeigen';

  @override
  String nowWindowEnded(int minutes) {
    return 'endete vor $minutes min';
  }

  @override
  String nowWindowNext(String title) {
    return 'danach $title';
  }

  @override
  String get trashDeletedToday => 'Heute gelöscht';

  @override
  String get trashDeletedYesterday => 'Gestern gelöscht';

  @override
  String trashDeletedOn(String date) {
    return 'Gelöscht am $date';
  }

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch $count Tage',
      one: 'noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String trashRowDetail(String deleted, String left) {
    return '$deleted · $left';
  }

  @override
  String get syncNowNote =>
      '„Jetzt synchronisieren“ sendet dieselben gespeicherten Änderungen erneut. Dabei entsteht nie eine zweite Kopie einer Aufgabe.';

  @override
  String get syncLineBrowser => 'In diesem Browser gespeichert';

  @override
  String get syncLineSessionEnded => 'Sitzung abgelaufen';

  @override
  String get syncLineError => 'Konnte nicht synchronisieren';

  @override
  String get syncStatePaused => 'Sync pausiert';

  @override
  String get syncArriving => 'Aufgaben erscheinen, sobald sie ankommen';

  @override
  String get conflictThisDevice => 'Dieses Gerät';

  @override
  String get conflictOtherDevice => 'Anderes Gerät';

  @override
  String get conflictInUse => 'jetzt in Verwendung';

  @override
  String get syncKeepBoth => 'Beide behalten';

  @override
  String get conflictKeepBothHint =>
      '„Beide behalten“ fügt die Notizen des anderen Geräts unter deinen an.';

  @override
  String get conflictFromOther => '— Von deinem anderen Gerät —';

  @override
  String conflictKeptMine(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'Behalten: Titel dieses Geräts',
      'start': 'Behalten: Zeit dieses Geräts',
      'duration': 'Behalten: Dauer dieses Geräts',
      'notes': 'Behalten: Notizen dieses Geräts',
      'colour': 'Behalten: Farbe dieses Geräts',
      'other': 'Behalten: Änderung dieses Geräts',
    });
    return '$_temp0';
  }

  @override
  String conflictKeptTheirs(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'title': 'Behalten: Titel des anderen Geräts',
      'start': 'Behalten: Zeit des anderen Geräts',
      'duration': 'Behalten: Dauer des anderen Geräts',
      'notes': 'Behalten: Notizen des anderen Geräts',
      'colour': 'Behalten: Farbe des anderen Geräts',
      'other': 'Behalten: Änderung des anderen Geräts',
    });
    return '$_temp0';
  }

  @override
  String get conflictKeptBoth => 'Beide Fassungen der Notizen behalten';

  @override
  String get conflictBothUnavailable => '„Beide behalten“ ist nicht verfügbar';

  @override
  String get conflictBothTooLong =>
      'Zusammen überschreiten diese Notizen die Grenze von 10.000 Zeichen. Du kannst jede Fassung kopieren, bevor du wählst, welche du behältst.';

  @override
  String get conflictCopy => 'Kopieren';

  @override
  String get conflictCopied => 'Kopiert';

  @override
  String conflictCharacters(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zeichen',
      one: '1 Zeichen',
    );
    return '$_temp0';
  }

  @override
  String get syncDetailsTitle => 'Sync-Details';

  @override
  String get webAllSynced => 'Alle Änderungen synchronisiert';

  @override
  String webOnAccount(String last) {
    return '$last. Deine Aufgaben sind in deinem Konto.';
  }

  @override
  String webSavedWaiting(String last) {
    return 'In diesem Browser gespeichert. $last.';
  }

  @override
  String get webCautionSaved =>
      'Diese Änderungen sind in diesem Browser gespeichert, aber noch nicht mit deinem Konto synchronisiert.';

  @override
  String get webCautionClear =>
      'Wenn du die Daten dieser Website löschst, bevor sie synchronisiert sind, könnten sie verloren gehen. Bereits mit deinem Konto synchronisierte Änderungen bleiben dort.';

  @override
  String get webInBrowser => 'In diesem Browser';

  @override
  String get webInBrowserBody =>
      'Dottoday speichert deine Aufgaben auch in diesem Browser, damit es offline funktioniert. Änderungen warten hier, bis sie synchronisiert sind.';

  @override
  String get webStorageKept => 'Browser-Speicher wird behalten';

  @override
  String get webStorageKeptBody =>
      'Dieser Browser hat zugestimmt, die Daten von Dottoday zu behalten. Das macht ein automatisches Entfernen unwahrscheinlicher, aber das Löschen der Website-Daten entfernt sie trotzdem. Synchronisierte Aufgaben bleiben in deinem Konto.';

  @override
  String get webStorageKeptShort =>
      'Automatisches Entfernen ist unwahrscheinlicher. Das Löschen der Website-Daten entfernt sie trotzdem.';

  @override
  String get webStorageNotKept => 'Browser-Speicher wird nicht behalten';

  @override
  String get webStorageNotKeptBody =>
      'Dieser Browser hat nicht zugestimmt, die Daten von Dottoday zu behalten, und kann sie selbst entfernen, zum Beispiel bei wenig Speicherplatz. Synchronisierte Aufgaben bleiben in deinem Konto; noch nicht synchronisierte Änderungen könnten entfernt werden.';

  @override
  String get webStorageUnsupported =>
      'Browser-Speicher kann nicht angefragt werden';

  @override
  String get webStorageUnsupportedBody =>
      'Dieser Browser kann nicht gebeten werden, die Daten von Dottoday zu behalten, und kann sie selbst entfernen, zum Beispiel bei wenig Speicherplatz. Synchronisierte Aufgaben bleiben in deinem Konto; noch nicht synchronisierte Änderungen könnten entfernt werden.';

  @override
  String get webGuestTitle => 'Nicht angemeldet';

  @override
  String get webGuestSaved => 'In diesem Browser gespeichert.';

  @override
  String get webGuestLine => 'Nicht angemeldet · in diesem Browser gespeichert';

  @override
  String get webGuestCard => 'Nur in diesem Browser gespeichert';

  @override
  String get webGuestCardBody =>
      'Deine Aufgaben sind nur in diesem Browser gespeichert. Wenn du die Daten dieser Website löschst, könnten sie verloren gehen.';

  @override
  String get webGuestKeptBody =>
      'Nach deiner ersten gespeicherten Änderung angefragt. Automatisches Entfernen ist unwahrscheinlicher. Das Löschen der Website-Daten entfernt sie trotzdem.';

  @override
  String get webGuestNotKeptBody =>
      'Dieser Browser hat nicht zugestimmt, die Daten von Dottoday zu behalten, und kann sie selbst entfernen, zum Beispiel bei wenig Speicherplatz.';

  @override
  String get webGuestUnsupportedBody =>
      'Dieser Browser kann nicht gebeten werden, die Daten von Dottoday zu behalten, und kann sie selbst entfernen, zum Beispiel bei wenig Speicherplatz.';

  @override
  String get onboardingHelloNow => 'JETZT';

  @override
  String get webKeysTitle => 'Tastatur:';

  @override
  String get webKeyAdd => 'hinzufügen';

  @override
  String get webKeySearch => 'suchen';

  @override
  String get webKeyToday => 'heute';

  @override
  String get webKeyDays => 'Tage';

  @override
  String get webKeyEverything => 'alles andere';

  @override
  String get webKeyHelp => 'Hilfe';

  @override
  String rowOverlaps(String label, String title, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: ' und $others weiteren',
      one: ' und 1 weiteren',
      zero: '',
    );
    return '$label, überschneidet sich mit $title$_temp0';
  }

  @override
  String gridDaySaid(String day, String today, int count, String planned) {
    String _temp0 = intl.Intl.selectLogic(today, {
      'yes': ', heute',
      'other': '',
    });
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$day$_temp0, $_temp1, $planned geplant';
  }

  @override
  String alertAsAlarm(String alert) {
    return '$alert (Alarm)';
  }

  @override
  String get alertKindNotification => 'Mitteilung';

  @override
  String get alertKindAlarm => 'Alarm';

  @override
  String alertKindTooltip(String alert) {
    return 'Wie $alert dich erinnert';
  }

  @override
  String get taskAlarmExplainTitle => 'Als Alarm einstellen?';

  @override
  String get taskAlarmExplainRings =>
      'Diese Erinnerung klingelt wie ein Wecker, auch im Stummmodus und im Fokus.';

  @override
  String get taskAlarmExplainKeeps =>
      'Er klingelt weiter, bis du ihn stoppst oder schlummern lässt.';

  @override
  String get taskAlarmExplainStop =>
      'Wenn du ihn stoppst, öffnet Dottoday die Aufgabe: starten, schlummern oder für heute lassen.';

  @override
  String get taskAlarmExplainOff =>
      'Stell es bei dieser Erinnerung zurück oder schalte Aufgaben-Alarme unter Einstellungen › Erinnerungen aus.';

  @override
  String get taskAlarmExplainConfirm => 'Zum Alarm machen';

  @override
  String get taskAlarmExplainKeep => 'Als Mitteilung lassen';

  @override
  String get taskAlarmRingsHere => 'Alarme klingeln auf diesem Gerät.';

  @override
  String taskAlarmRingsOn(String device) {
    return 'Alarme klingeln auf deinem $device. Hier ist es eine Mitteilung.';
  }

  @override
  String get taskAlarmRingsLoud =>
      'Auf diesem iPhone ist es stattdessen ein lauter Hinweis: im Stummmodus vibriert es.';

  @override
  String get taskAlarmRingsPhone =>
      'Alarme klingeln auf deinem Telefon. Hier ist es eine Mitteilung.';

  @override
  String get taskAlarmsRow => 'Aufgaben-Alarme';

  @override
  String get taskAlarmStop => 'Stopp';

  @override
  String taskAlarmCardWhen(String time) {
    return '$time · jetzt';
  }

  @override
  String get taskAlarmStartNow => 'Jetzt starten';

  @override
  String taskAlarmSnoozeFor(int minutes) {
    return '$minutes Min. schlummern';
  }

  @override
  String get taskAlarmNotToday => 'Heute nicht';

  @override
  String taskAlarmsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erinnerungen klingeln',
      one: '1 Erinnerung klingelt',
      zero: 'Noch klingelt keine Erinnerung',
    );
    return '$_temp0';
  }

  @override
  String get taskAlarmsSwitch =>
      'Auf Alarm gestellte Erinnerungen klingeln lassen';

  @override
  String get taskAlarmsSound => 'Alarmton';

  @override
  String get taskAlarmsSameAsWakeUp => 'Wie der Aufstehen-Wecker';

  @override
  String get taskAlarmsFooter =>
      'Aus: Auf Alarm gestellte Erinnerungen kommen als Mitteilungen und behalten ihre Wahl. Ruhezeiten machen einen gestellten Alarm nie stumm.';

  @override
  String get taskAlarmTestTitle => 'Testalarm';

  @override
  String taskAlarmUntil(String time, String length) {
    return 'bis $time · $length';
  }

  @override
  String get taskAlarmExplainRingsAndroid =>
      'Diese Erinnerung klingelt wie ein Wecker und füllt den Bildschirm, auch bei „Bitte nicht stören“.';

  @override
  String get taskAlarmExplainKeepsAndroid =>
      'Er klingelt, bis du ihn stoppst oder schlummern lässt, mit Starten, Schlummern und Heute nicht direkt dabei.';

  @override
  String get taskAlarmOffAlarms =>
      'Wecker sind für Dottoday in den Einstellungen aus, daher kommt dies als Mitteilung.';

  @override
  String get taskAlarmOffExact =>
      '„Wecker und Erinnerungen“ ist aus, daher kommt dies als Mitteilung.';

  @override
  String get taskAlarmOffNotifications =>
      'Mitteilungen sind aus, daher kann dies nicht klingeln.';

  @override
  String get taskAlarmOffFullScreen =>
      'Vollbild-Wecker sind aus, daher kommt dies als Mitteilung.';

  @override
  String get taskAlarmsOffAlarms =>
      'Wecker sind für Dottoday in den Einstellungen aus, daher kommen auf Alarm gestellte Erinnerungen als Mitteilungen.';

  @override
  String get taskAlarmsOffExact =>
      '„Wecker und Erinnerungen“ ist aus, daher kommen auf Alarm gestellte Erinnerungen als Mitteilungen.';

  @override
  String get taskAlarmsOffNotifications =>
      'Mitteilungen sind aus, daher können auf Alarm gestellte Erinnerungen nicht klingeln.';

  @override
  String get taskAlarmsOffFullScreen =>
      'Vollbild-Wecker sind aus, daher kommen auf Alarm gestellte Erinnerungen als Mitteilungen.';

  @override
  String taskAlarmDeviceTitle(String device) {
    return 'Darf dieses $device Alarme klingeln lassen?';
  }

  @override
  String get taskAlarmDeviceBody =>
      'Deine Aufgaben-Alarme klingeln hier wie auf deinem anderen Telefon: auch im Stummmodus und im Fokus, bis du sie stoppst oder schlummern lässt. Danach fragt iOS.';

  @override
  String get taskAlarmDeviceContinue => 'Weiter';

  @override
  String get taskAlarmDeviceNotNow => 'Nicht jetzt';

  @override
  String get taskAlarmsHowItWorks => 'So funktionieren Aufgaben-Alarme';

  @override
  String get taskAlarmsHowDone => 'Fertig';

  @override
  String get taskAlarmLoudTitle => 'Zu einer lauten Erinnerung machen?';

  @override
  String get taskAlarmLoudPlays =>
      'Diese Erinnerung spielt einen längeren, lauteren Ton, der die meisten Fokus-Modi durchdringt.';

  @override
  String get taskAlarmLoudSilent =>
      'Dieses iPhone kann im Stumm-Modus nicht klingeln: Dann vibriert es. Mit iOS 26 klingelt es wie ein echter Wecker.';

  @override
  String get taskAlarmLoudConfirm => 'Laute Erinnerung';

  @override
  String get taskIconCategoryPlanning => 'Planung & Rhythmus';

  @override
  String get taskIconCategoryHealth => 'Gesundheit & Körper';

  @override
  String get taskIconCategoryFitness => 'Fitness & Sport';

  @override
  String get taskIconCategoryFood => 'Essen & Trinken';

  @override
  String get taskIconCategoryHome => 'Zuhause & Haushalt';

  @override
  String get taskIconCategoryWork => 'Arbeit & Lernen';

  @override
  String get taskIconCategoryTech => 'Technik & Geräte';

  @override
  String get taskIconCategoryTravel => 'Reisen & Verkehr';

  @override
  String get taskIconCategoryNature => 'Natur & Wetter';

  @override
  String get taskIconCategoryAnimals => 'Tiere';

  @override
  String get taskIconCategoryPeople => 'Menschen & Soziales';

  @override
  String get taskIconCategoryLeisure => 'Freizeit & Hobbys';

  @override
  String get taskIconCategoryShopping => 'Einkaufen & Geld';

  @override
  String get taskIconCategoryStyle => 'Kleidung & Beauty';

  @override
  String get taskIconCategoryFaith => 'Glaube & Feste';

  @override
  String get taskIconCategorySymbols => 'Symbole & Zeichen';

  @override
  String get taskIconFocusBlock => 'Fokusblock';

  @override
  String get taskIconDeepWork => 'Konzentriertes Arbeiten';

  @override
  String get taskIconPlanTheDay => 'Tag planen';

  @override
  String get taskIconTimeBlock => 'Zeitblock';

  @override
  String get taskIconBuffer => 'Puffer';

  @override
  String get taskIconAnytime => 'Jederzeit';

  @override
  String get taskIconTakeABreak => 'Pause';

  @override
  String get taskIconMorningRoutine => 'Morgenroutine';

  @override
  String get taskIconEveningRoutine => 'Abendroutine';

  @override
  String get taskIconWindDown => 'Runterkommen';

  @override
  String get taskIconPowerNap => 'Powernap';

  @override
  String get taskIconWeekReview => 'Wochenrückblick';

  @override
  String get taskIconInboxZero => 'Leerer Eingang';

  @override
  String get taskIconHabit => 'Gewohnheit';

  @override
  String get taskIconErrands => 'Besorgungen';

  @override
  String get taskIconLowEnergy => 'Wenig Energie';

  @override
  String get taskIconHighEnergy => 'Viel Energie';

  @override
  String get taskIconScreenFree => 'Bildschirmfrei';

  @override
  String get taskIconStandUp => 'Stand-up';

  @override
  String get taskIconSelfCare => 'Selbstfürsorge';

  @override
  String get taskIconMealPrep => 'Essensvorbereitung';

  @override
  String get taskIconPayBills => 'Rechnungen zahlen';

  @override
  String get taskIconAllergens => 'Allergene';

  @override
  String get taskIconBandage => 'Pflaster';

  @override
  String get taskIconBloodBag => 'Blutbeutel';

  @override
  String get taskIconBrain => 'Gehirn';

  @override
  String get taskIconCrutch => 'Krücke';

  @override
  String get taskIconDoctor => 'Arzt';

  @override
  String get taskIconEar => 'Ohr';

  @override
  String get taskIconEcg => 'EKG';

  @override
  String get taskIconEyes => 'Augen';

  @override
  String get taskIconFaceMask => 'Mund-Nasen-Schutz';

  @override
  String get taskIconFalling => 'Sturz';

  @override
  String get taskIconHead => 'Kopf';

  @override
  String get taskIconHearingDevice => 'Hörgerät';

  @override
  String get taskIconHeart => 'Herz';

  @override
  String get taskIconHospital => 'Krankenhaus';

  @override
  String get taskIconLungs => 'Lunge';

  @override
  String get taskIconMedicalThermometer => 'Fieberthermometer';

  @override
  String get taskIconMicrobe => 'Mikrobe';

  @override
  String get taskIconPharmacy => 'Apotheke';

  @override
  String get taskIconMeds => 'Tablette';

  @override
  String get taskIconPills => 'Tabletten';

  @override
  String get taskIconSleep => 'Schlafen';

  @override
  String get taskIconSleepyMoon => 'Schlafmond';

  @override
  String get taskIconStanding => 'Stehen';

  @override
  String get taskIconStarOfLife => 'Star of Life';

  @override
  String get taskIconSyringe => 'Spritze';

  @override
  String get taskIconTherapy => 'Therapie';

  @override
  String get taskIconTooth => 'Zahn';

  @override
  String get taskIconToothbrush => 'Zahnbürste';

  @override
  String get taskIconVial => 'Fläschchen';

  @override
  String get taskIconWheelchair => 'Rollstuhl';

  @override
  String get taskIconAmericanFootball => 'American Football';

  @override
  String get taskIconArchery => 'Bogenschießen';

  @override
  String get taskIconAustralianFootball => 'Australian Football';

  @override
  String get taskIconBaseball => 'Baseball';

  @override
  String get taskIconBasketball => 'Basketball';

  @override
  String get taskIconBowling => 'Bowling';

  @override
  String get taskIconCoreTraining => 'Rumpftraining';

  @override
  String get taskIconCricket => 'Cricket';

  @override
  String get taskIconCrossTraining => 'Crosstraining';

  @override
  String get taskIconCurling => 'Curling';

  @override
  String get taskIconCycling => 'Radfahren';

  @override
  String get taskIconDancing => 'Tanzen';

  @override
  String get taskIconGym => 'Hantel';

  @override
  String get taskIconFencing => 'Fechten';

  @override
  String get taskIconGolf => 'Golf';

  @override
  String get taskIconGymnastics => 'Turnen';

  @override
  String get taskIconHandball => 'Handball';

  @override
  String get taskIconHelmet => 'Helm';

  @override
  String get taskIconHiit => 'HIIT';

  @override
  String get taskIconHiking => 'Wandern';

  @override
  String get taskIconHorseRiding => 'Reiten';

  @override
  String get taskIconIceSkates => 'Schlittschuhe';

  @override
  String get taskIconJogging => 'Joggen';

  @override
  String get taskIconMartialArts => 'Kampfsport';

  @override
  String get taskIconMedal => 'Medaille';

  @override
  String get taskIconPoolSwimming => 'Schwimmen im Becken';

  @override
  String get taskIconRopeJumping => 'Seilspringen';

  @override
  String get taskIconRowing => 'Rudern';

  @override
  String get taskIconRugby => 'Rugby';

  @override
  String get taskIconRun => 'Laufen';

  @override
  String get taskIconSailing => 'Segeln';

  @override
  String get taskIconScubaDiving => 'Tauchen';

  @override
  String get taskIconSkateboard => 'Skateboard';

  @override
  String get taskIconSkating => 'Eislaufen';

  @override
  String get taskIconSkiing => 'Skifahren';

  @override
  String get taskIconSnowboard => 'Snowboard';

  @override
  String get taskIconSnowboarding => 'Snowboarden';

  @override
  String get taskIconSoccer => 'Fußball';

  @override
  String get taskIconSoftball => 'Softball';

  @override
  String get taskIconSportcourt => 'Sportplatz';

  @override
  String get taskIconStairStepper => 'Stepper';

  @override
  String get taskIconStepping => 'Step-Aerobic';

  @override
  String get taskIconStopwatch => 'Stoppuhr';

  @override
  String get taskIconStretching => 'Dehnen';

  @override
  String get taskIconSwimming => 'Schwimmen';

  @override
  String get taskIconTableTennis => 'Tischtennis';

  @override
  String get taskIconTennis => 'Tennis';

  @override
  String get taskIconTrackAndField => 'Leichtathletik';

  @override
  String get taskIconTrophy => 'Pokal';

  @override
  String get taskIconVolleyball => 'Volleyball';

  @override
  String get taskIconWalking => 'Gehen';

  @override
  String get taskIconWaterPolo => 'Wasserball';

  @override
  String get taskIconWeightLifting => 'Gewichtheben';

  @override
  String get taskIconYoga => 'Yoga';

  @override
  String get taskIconAlcohol => 'Alkohol';

  @override
  String get taskIconApple => 'Apfel';

  @override
  String get taskIconBeer => 'Bier';

  @override
  String get taskIconBurger => 'Burger';

  @override
  String get taskIconCandy => 'Bonbon';

  @override
  String get taskIconCarrot => 'Karotte';

  @override
  String get taskIconCheese => 'Käse';

  @override
  String get taskIconChopsticks => 'Essstäbchen';

  @override
  String get taskIconCoffee => 'Kaffee';

  @override
  String get taskIconCooking => 'Kochen';

  @override
  String get taskIconCookingStove => 'Campingkocher';

  @override
  String get taskIconCup => 'Tasse';

  @override
  String get taskIconDumplings => 'Teigtaschen';

  @override
  String get taskIconFryingPan => 'Bratpfanne';

  @override
  String get taskIconIceCream => 'Eis';

  @override
  String get taskIconMeal => 'Mahlzeit';

  @override
  String get taskIconMicrowave => 'Mikrowelle';

  @override
  String get taskIconMug => 'Becher';

  @override
  String get taskIconOven => 'Backofen';

  @override
  String get taskIconPizza => 'Pizza';

  @override
  String get taskIconPopcorn => 'Popcorn';

  @override
  String get taskIconSoup => 'Suppe';

  @override
  String get taskIconTakeout => 'Essen zum Mitnehmen';

  @override
  String get taskIconTray => 'Tablett';

  @override
  String get taskIconWaterBottle => 'Wasserflasche';

  @override
  String get taskIconWater => 'Wasserglas';

  @override
  String get taskIconWineGlass => 'Weinglas';

  @override
  String get taskIconWrap => 'Wrap';

  @override
  String get taskIconAirConditioner => 'Klimaanlage';

  @override
  String get taskIconAirPurifier => 'Luftreiniger';

  @override
  String get taskIconAx => 'Axt';

  @override
  String get taskIconBathtub => 'Badewanne';

  @override
  String get taskIconBed => 'Bett';

  @override
  String get taskIconBlinds => 'Jalousie';

  @override
  String get taskIconBookshelf => 'Bücherregal';

  @override
  String get taskIconBox => 'Karton';

  @override
  String get taskIconBroom => 'Besen';

  @override
  String get taskIconCeilingFan => 'Deckenventilator';

  @override
  String get taskIconCeilingLamp => 'Deckenlampe';

  @override
  String get taskIconChair => 'Stuhl';

  @override
  String get taskIconChairLounge => 'Liegestuhl';

  @override
  String get taskIconCouch => 'Sofa';

  @override
  String get taskIconDehumidifier => 'Luftentfeuchter';

  @override
  String get taskIconDishwasher => 'Geschirrspüler';

  @override
  String get taskIconDoor => 'Tür';

  @override
  String get taskIconDryer => 'Trockner';

  @override
  String get taskIconDuster => 'Staubwedel';

  @override
  String get taskIconFan => 'Ventilator';

  @override
  String get taskIconFireplace => 'Kamin';

  @override
  String get taskIconFloorLamp => 'Stehlampe';

  @override
  String get taskIconFridge => 'Kühlschrank';

  @override
  String get taskIconGarage => 'Garage';

  @override
  String get taskIconHammer => 'Hammer';

  @override
  String get taskIconHeater => 'Heizung';

  @override
  String get taskIconHome => 'Haus';

  @override
  String get taskIconHouseWithFlag => 'Haus mit Flagge';

  @override
  String get taskIconHumidifier => 'Luftbefeuchter';

  @override
  String get taskIconIron => 'Bügeleisen';

  @override
  String get taskIconKey => 'Schlüssel';

  @override
  String get taskIconLaundryBasket => 'Wäschekorb';

  @override
  String get taskIconLawnMower => 'Rasenmäher';

  @override
  String get taskIconLevel => 'Wasserwaage';

  @override
  String get taskIconLightBulb => 'Glühbirne';

  @override
  String get taskIconMop => 'Wischmopp';

  @override
  String get taskIconPottedPlant => 'Topfpflanze';

  @override
  String get taskIconRake => 'Rechen';

  @override
  String get taskIconRecycling => 'Recycling';

  @override
  String get taskIconRefrigerator => 'Kühl-Gefrier-Kombi';

  @override
  String get taskIconShadeRoller => 'Rollo';

  @override
  String get taskIconShades => 'Rollos';

  @override
  String get taskIconShovel => 'Schaufel';

  @override
  String get taskIconShower => 'Dusche';

  @override
  String get taskIconSink => 'Spüle';

  @override
  String get taskIconSnowShovel => 'Schneeschaufel';

  @override
  String get taskIconSoap => 'Seife';

  @override
  String get taskIconStairs => 'Treppe';

  @override
  String get taskIconTable => 'Tisch';

  @override
  String get taskIconTableLamp => 'Tischlampe';

  @override
  String get taskIconToilet => 'Toilette';

  @override
  String get taskIconToiletPaper => 'Toilettenpapier';

  @override
  String get taskIconTrash => 'Müll';

  @override
  String get taskIconVacuum => 'Staubsauger';

  @override
  String get taskIconWashingMachine => 'Waschmaschine';

  @override
  String get taskIconWateringCan => 'Gießkanne';

  @override
  String get taskIconWrench => 'Schraubenschlüssel';

  @override
  String get taskIconAllDayTask => 'Ganztägige Aufgabe';

  @override
  String get taskIconBiology => 'Biologie';

  @override
  String get taskIconBlackboard => 'Tafel';

  @override
  String get taskIconBook => 'Buch';

  @override
  String get taskIconBookmark => 'Lesezeichen';

  @override
  String get taskIconBriefcase => 'Aktentasche';

  @override
  String get taskIconBuilding => 'Gebäude';

  @override
  String get taskIconCalendar => 'Kalender';

  @override
  String get taskIconList => 'Checkliste';

  @override
  String get taskIconChemistry => 'Chemie';

  @override
  String get taskIconClipboard => 'Klemmbrett';

  @override
  String get taskIconCode => 'Code';

  @override
  String get taskIconDeskGlobe => 'Tischglobus';

  @override
  String get taskIconDeskLamp => 'Schreibtischlampe';

  @override
  String get taskIconDocument => 'Dokument';

  @override
  String get taskIconEmail => 'E-Mail';

  @override
  String get taskIconFile => 'Datei';

  @override
  String get taskIconFolder => 'Ordner';

  @override
  String get taskIconHighlighter => 'Textmarker';

  @override
  String get taskIconIdCard => 'Ausweis';

  @override
  String get taskIconLanguage => 'Sprache';

  @override
  String get taskIconLaw => 'Recht';

  @override
  String get taskIconLoupe => 'Lupe';

  @override
  String get taskIconMail => 'Post';

  @override
  String get taskIconMath => 'Mathe';

  @override
  String get taskIconPaperclip => 'Büroklammer';

  @override
  String get taskIconPencil => 'Bleistift';

  @override
  String get taskIconPencilAndRuler => 'Bleistift und Lineal';

  @override
  String get taskIconPhysics => 'Physik';

  @override
  String get taskIconQuote => 'Zitat';

  @override
  String get taskIconReminders => 'Erinnerungen';

  @override
  String get taskIconRuler => 'Lineal';

  @override
  String get taskIconSchool => 'Schule';

  @override
  String get taskIconScissors => 'Schere';

  @override
  String get taskIconSignature => 'Unterschrift';

  @override
  String get taskIconSpreadsheet => 'Tabelle';

  @override
  String get taskIconStudentDesk => 'Schulbank';

  @override
  String get taskIconTask => 'Aufgabe';

  @override
  String get taskIconTestTube => 'Reagenzglas';

  @override
  String get taskIconWriting => 'Schreiben';

  @override
  String get taskIconZip => 'ZIP-Archiv';

  @override
  String get taskIconBattery => 'Akku';

  @override
  String get taskIconCaptions => 'Untertitel';

  @override
  String get taskIconComputerMouse => 'Computermaus';

  @override
  String get taskIconConnector => 'Anschluss';

  @override
  String get taskIconCpu => 'CPU';

  @override
  String get taskIconCurlyBraces => 'Geschweifte Klammern';

  @override
  String get taskIconDesktop => 'Desktop-PC';

  @override
  String get taskIconDial => 'Drehregler';

  @override
  String get taskIconDisk => 'Diskette';

  @override
  String get taskIconFax => 'Fax';

  @override
  String get taskIconFlashlight => 'Taschenlampe';

  @override
  String get taskIconFlipphone => 'Klapphandy';

  @override
  String get taskIconGears => 'Zahnräder';

  @override
  String get taskIconGyroscope => 'Gyroskop';

  @override
  String get taskIconHardDrive => 'Festplatte';

  @override
  String get taskIconHeadphones => 'Kopfhörer';

  @override
  String get taskIconKeyboard => 'Tastatur';

  @override
  String get taskIconLink => 'Link';

  @override
  String get taskIconMerge => 'Zusammenführen';

  @override
  String get taskIconMic => 'Mikrofon';

  @override
  String get taskIconCall => 'Telefon';

  @override
  String get taskIconPlug => 'Stecker';

  @override
  String get taskIconPower => 'Ein/Aus';

  @override
  String get taskIconPrinter => 'Drucker';

  @override
  String get taskIconScanner => 'Scanner';

  @override
  String get taskIconSdCard => 'SD-Karte';

  @override
  String get taskIconSimcard => 'SIM-Karte';

  @override
  String get taskIconSpeaker => 'Lautsprecher';

  @override
  String get taskIconTerminal => 'Terminal';

  @override
  String get taskIconUpload => 'Hochladen';

  @override
  String get taskIconVideoProjector => 'Beamer';

  @override
  String get taskIconWatch => 'Armbanduhr';

  @override
  String get taskIconWeb => 'Web';

  @override
  String get taskIconWifi => 'WLAN';

  @override
  String get taskIconWifiRouter => 'WLAN-Router';

  @override
  String get taskIconWindows => 'Windows';

  @override
  String get taskIconTravel => 'Flugzeug';

  @override
  String get taskIconArrival => 'Ankunft';

  @override
  String get taskIconArriving => 'Ankommen';

  @override
  String get taskIconBackpack => 'Rucksack';

  @override
  String get taskIconBeach => 'Strand';

  @override
  String get taskIconBike => 'Fahrrad';

  @override
  String get taskIconBoat => 'Boot';

  @override
  String get taskIconBus => 'Bus';

  @override
  String get taskIconCablecar => 'Seilbahn';

  @override
  String get taskIconCar => 'Auto';

  @override
  String get taskIconCase => 'Tragekoffer';

  @override
  String get taskIconChineseCastle => 'Chinesische Burg';

  @override
  String get taskIconColosseum => 'Kolosseum';

  @override
  String get taskIconCompass => 'Kompass';

  @override
  String get taskIconDeparture => 'Abflug';

  @override
  String get taskIconDoubledeckerBus => 'Doppeldeckerbus';

  @override
  String get taskIconElectricCar => 'Elektroauto';

  @override
  String get taskIconEngine => 'Motor';

  @override
  String get taskIconFerry => 'Fähre';

  @override
  String get taskIconGasStation => 'Tankstelle';

  @override
  String get taskIconGlobe => 'Globus';

  @override
  String get taskIconGlobeAmericas => 'Globus Amerika';

  @override
  String get taskIconGlobeAsia => 'Globus Asien';

  @override
  String get taskIconGlobeAsiaPacific => 'Globus Asien-Pazifik';

  @override
  String get taskIconGlobeEuropeAfrica => 'Globus Europa-Afrika';

  @override
  String get taskIconLeaving => 'Abreise';

  @override
  String get taskIconLifePreserver => 'Rettungsring';

  @override
  String get taskIconLightrail => 'Stadtbahn';

  @override
  String get taskIconLocation => 'Standort';

  @override
  String get taskIconLodge => 'Hütte';

  @override
  String get taskIconMap => 'Karte';

  @override
  String get taskIconMotorcycle => 'Motorrad';

  @override
  String get taskIconOilCan => 'Ölkanne';

  @override
  String get taskIconRoad => 'Straße';

  @override
  String get taskIconRocket => 'Rakete';

  @override
  String get taskIconRollingSuitcase => 'Rollkoffer';

  @override
  String get taskIconScooter => 'Roller';

  @override
  String get taskIconShip => 'Schiff';

  @override
  String get taskIconSignpost => 'Wegweiser';

  @override
  String get taskIconSkiLift => 'Skilift';

  @override
  String get taskIconSteeringWheel => 'Lenkrad';

  @override
  String get taskIconSubway => 'U-Bahn';

  @override
  String get taskIconSuitcase => 'Koffer';

  @override
  String get taskIconSuitcaseCart => 'Gepäckwagen';

  @override
  String get taskIconTent => 'Zelt';

  @override
  String get taskIconTrain => 'Zug';

  @override
  String get taskIconTruck => 'Lkw';

  @override
  String get taskIconWindshield => 'Windschutzscheibe';

  @override
  String get taskIconBarometer => 'Barometer';

  @override
  String get taskIconCloud => 'Wolke';

  @override
  String get taskIconDrizzle => 'Nieselregen';

  @override
  String get taskIconFlame => 'Flamme';

  @override
  String get taskIconFlower => 'Blume';

  @override
  String get taskIconFlowers => 'Blumen';

  @override
  String get taskIconFog => 'Nebel';

  @override
  String get taskIconFossil => 'Fossil';

  @override
  String get taskIconHail => 'Hagel';

  @override
  String get taskIconLeaf => 'Blatt';

  @override
  String get taskIconMoon => 'Mond';

  @override
  String get taskIconMoonHaze => 'Mond mit Dunst';

  @override
  String get taskIconMountain => 'Berg';

  @override
  String get taskIconMushroom => 'Pilz';

  @override
  String get taskIconPalmTree => 'Palme';

  @override
  String get taskIconPartialSun => 'Teilweise sonnig';

  @override
  String get taskIconPlant => 'Pflanze';

  @override
  String get taskIconRain => 'Regen';

  @override
  String get taskIconRainbow => 'Regenbogen';

  @override
  String get taskIconSeedling => 'Setzling';

  @override
  String get taskIconSleet => 'Schneeregen';

  @override
  String get taskIconSnow => 'Schnee';

  @override
  String get taskIconSnowflake => 'Schneeflocke';

  @override
  String get taskIconSnowman => 'Schneemann';

  @override
  String get taskIconStorm => 'Sturm';

  @override
  String get taskIconSun => 'Sonne';

  @override
  String get taskIconSunHaze => 'Sonne mit Dunst';

  @override
  String get taskIconSunrise => 'Sonnenaufgang';

  @override
  String get taskIconSunset => 'Sonnenuntergang';

  @override
  String get taskIconTemperature => 'Temperatur';

  @override
  String get taskIconThunderstorm => 'Gewitter';

  @override
  String get taskIconTree => 'Baum';

  @override
  String get taskIconUmbrella => 'Regenschirm';

  @override
  String get taskIconWaves => 'Wellen';

  @override
  String get taskIconWind => 'Wind';

  @override
  String get taskIconAnt => 'Ameise';

  @override
  String get taskIconBird => 'Vogel';

  @override
  String get taskIconBug => 'Käfer';

  @override
  String get taskIconCat => 'Katze';

  @override
  String get taskIconChicken => 'Huhn';

  @override
  String get taskIconDog => 'Hund';

  @override
  String get taskIconFish => 'Fisch';

  @override
  String get taskIconHamster => 'Hamster';

  @override
  String get taskIconHorse => 'Pferd';

  @override
  String get taskIconMouse => 'Maus';

  @override
  String get taskIconPet => 'Pfote';

  @override
  String get taskIconPetFoodBowl => 'Futternapf';

  @override
  String get taskIconPig => 'Schwein';

  @override
  String get taskIconRabbit => 'Kaninchen';

  @override
  String get taskIconTortoise => 'Schildkröte';

  @override
  String get taskIconWalkingCat => 'Laufende Katze';

  @override
  String get taskIconWalkingDog => 'Gassi gehen';

  @override
  String get taskIconBaby => 'Baby';

  @override
  String get taskIconBabyBottle => 'Babyflasche';

  @override
  String get taskIconBallotBox => 'Wahlurne';

  @override
  String get taskIconBrokenHeart => 'Gebrochenes Herz';

  @override
  String get taskIconCouple => 'Paar';

  @override
  String get taskIconFamily => 'Familie';

  @override
  String get taskIconPeople => 'Gruppe';

  @override
  String get taskIconHand => 'Hand';

  @override
  String get taskIconHandshake => 'Handschlag';

  @override
  String get taskIconMessage => 'Nachricht';

  @override
  String get taskIconPerson => 'Person';

  @override
  String get taskIconSignLanguage => 'Gebärdensprache';

  @override
  String get taskIconSmile => 'Lächeln';

  @override
  String get taskIconStroller => 'Kinderwagen';

  @override
  String get taskIconTwoPersons => 'Zwei Personen';

  @override
  String get taskIconWaving => 'Winken';

  @override
  String get taskIconAmplifier => 'Verstärker';

  @override
  String get taskIconAperture => 'Blende';

  @override
  String get taskIconBinoculars => 'Fernglas';

  @override
  String get taskIconCamera => 'Kamera';

  @override
  String get taskIconCheckerboard => 'Damebrett';

  @override
  String get taskIconChess => 'Schach';

  @override
  String get taskIconClub => 'Kreuz (Spielkarte)';

  @override
  String get taskIconDice => 'Würfel';

  @override
  String get taskIconDrums => 'Schlagzeug';

  @override
  String get taskIconEyedropper => 'Pipette';

  @override
  String get taskIconFilm => 'Film';

  @override
  String get taskIconFishing => 'Angeln';

  @override
  String get taskIconGaming => 'Gaming';

  @override
  String get taskIconGuitar => 'Gitarre';

  @override
  String get taskIconHorn => 'Horn';

  @override
  String get taskIconHunting => 'Jagd';

  @override
  String get taskIconMagazine => 'Zeitschrift';

  @override
  String get taskIconMagic => 'Zauberei';

  @override
  String get taskIconMetronome => 'Metronom';

  @override
  String get taskIconMovie => 'Kino';

  @override
  String get taskIconMovieClapper => 'Filmklappe';

  @override
  String get taskIconMusic => 'Musik';

  @override
  String get taskIconNewspaper => 'Zeitung';

  @override
  String get taskIconPaintPalette => 'Malpalette';

  @override
  String get taskIconPaintbrush => 'Pinsel';

  @override
  String get taskIconPhoto => 'Foto';

  @override
  String get taskIconPiano => 'Klavier';

  @override
  String get taskIconPlayground => 'Spielplatz';

  @override
  String get taskIconPuzzle => 'Puzzle';

  @override
  String get taskIconRadio => 'Radio';

  @override
  String get taskIconRecordingTape => 'Kassette';

  @override
  String get taskIconSewingMachine => 'Nähmaschine';

  @override
  String get taskIconSinging => 'Singen';

  @override
  String get taskIconSpade => 'Pik (Spielkarte)';

  @override
  String get taskIconSwatchPalette => 'Farbmuster';

  @override
  String get taskIconTheater => 'Theater';

  @override
  String get taskIconTicket => 'Ticket';

  @override
  String get taskIconTuning => 'Stimmgerät';

  @override
  String get taskIconTv => 'TV';

  @override
  String get taskIconBag => 'Tasche';

  @override
  String get taskIconBanknote => 'Geldschein';

  @override
  String get taskIconBarcode => 'Barcode';

  @override
  String get taskIconBasket => 'Korb';

  @override
  String get taskIconBitcoin => 'Bitcoin';

  @override
  String get taskIconCart => 'Einkaufswagen';

  @override
  String get taskIconCoin => 'Münze';

  @override
  String get taskIconCreditcard => 'Kreditkarte';

  @override
  String get taskIconEuro => 'Euro';

  @override
  String get taskIconGift => 'Geschenk';

  @override
  String get taskIconGiftcard => 'Geschenkkarte';

  @override
  String get taskIconMoney => 'Geld';

  @override
  String get taskIconParcel => 'Paket';

  @override
  String get taskIconStorefront => 'Geschäft';

  @override
  String get taskIconTag => 'Etikett';

  @override
  String get taskIconWalletPass => 'Wallet-Karte';

  @override
  String get taskIconClothesHanger => 'Kleiderbügel';

  @override
  String get taskIconDiamond => 'Diamant';

  @override
  String get taskIconDress => 'Kleid';

  @override
  String get taskIconGlasses => 'Brille';

  @override
  String get taskIconHairDresser => 'Friseur';

  @override
  String get taskIconHairdryer => 'Föhn';

  @override
  String get taskIconHat => 'Hut';

  @override
  String get taskIconJacket => 'Jacke';

  @override
  String get taskIconMustache => 'Schnurrbart';

  @override
  String get taskIconPurse => 'Handtasche';

  @override
  String get taskIconRazor => 'Rasierer';

  @override
  String get taskIconRing => 'Ring';

  @override
  String get taskIconShoe => 'Schuh';

  @override
  String get taskIconShoes => 'Schuhe';

  @override
  String get taskIconSkinCare => 'Hautpflege';

  @override
  String get taskIconSunglasses => 'Sonnenbrille';

  @override
  String get taskIconTShirt => 'T-Shirt';

  @override
  String get taskIconTrousers => 'Hose';

  @override
  String get taskIconWinterJacket => 'Winterjacke';

  @override
  String get taskIconBalloons => 'Luftballons';

  @override
  String get taskIconBirthday => 'Geburtstag';

  @override
  String get taskIconBuddhism => 'Buddhismus';

  @override
  String get taskIconCandle => 'Kerze';

  @override
  String get taskIconChristmasTree => 'Weihnachtsbaum';

  @override
  String get taskIconChurch => 'Kirche';

  @override
  String get taskIconCross => 'Kreuz';

  @override
  String get taskIconFireworks => 'Feuerwerk';

  @override
  String get taskIconGhost => 'Geist';

  @override
  String get taskIconGravestone => 'Grabstein';

  @override
  String get taskIconHalloween => 'Halloween';

  @override
  String get taskIconHinduism => 'Hinduismus';

  @override
  String get taskIconIslam => 'Islam';

  @override
  String get taskIconJudaism => 'Judentum';

  @override
  String get taskIconMosque => 'Moschee';

  @override
  String get taskIconParty => 'Party';

  @override
  String get taskIconPray => 'Beten';

  @override
  String get taskIconTaoism => 'Taoismus';

  @override
  String get taskIconAlarm => 'Wecker';

  @override
  String get taskIconBarChart => 'Balkendiagramm';

  @override
  String get taskIconBell => 'Glocke';

  @override
  String get taskIconBolt => 'Blitz';

  @override
  String get taskIconBubble => 'Sprechblase';

  @override
  String get taskIconBubbles => 'Blasen';

  @override
  String get taskIconClock => 'Uhr';

  @override
  String get taskIconCrown => 'Krone';

  @override
  String get taskIconCube => 'Kubus';

  @override
  String get taskIconDanger => 'Gefahr';

  @override
  String get taskIconError => 'Fehler';

  @override
  String get taskIconExplosion => 'Explosion';

  @override
  String get taskIconFemaleSymbol => 'Weiblich-Symbol';

  @override
  String get taskIconFilters => 'Filter';

  @override
  String get taskIconFlag => 'Flagge';

  @override
  String get taskIconHashtag => 'Hashtag';

  @override
  String get taskIconHazardSign => 'Gefahrenzeichen';

  @override
  String get taskIconHourglass => 'Sanduhr';

  @override
  String get taskIconLineChart => 'Liniendiagramm';

  @override
  String get taskIconLineChartDown => 'Diagramm fallend';

  @override
  String get taskIconLineChartUp => 'Diagramm steigend';

  @override
  String get taskIconLocked => 'Gesperrt';

  @override
  String get taskIconMaleSymbol => 'Männlich-Symbol';

  @override
  String get taskIconMegaphone => 'Megafon';

  @override
  String get taskIconMenu => 'Menü';

  @override
  String get taskIconMinus => 'Minus';

  @override
  String get taskIconNonBinarySymbol => 'Nichtbinär-Symbol';

  @override
  String get taskIconPeace => 'Frieden';

  @override
  String get taskIconPieChart => 'Kreisdiagramm';

  @override
  String get taskIconPin => 'Stecknadel';

  @override
  String get taskIconPlus => 'Plus';

  @override
  String get taskIconQrCode => 'QR-Code';

  @override
  String get taskIconQuestion => 'Frage';

  @override
  String get taskIconSearch => 'Suche';

  @override
  String get taskIconShield => 'Schild';

  @override
  String get taskIconSkull => 'Totenkopf';

  @override
  String get taskIconSpeed => 'Tempo';

  @override
  String get taskIconStar => 'Stern';

  @override
  String get taskIconTarget => 'Zielscheibe';

  @override
  String get taskIconThumbsDown => 'Daumen runter';

  @override
  String get taskIconThumbsUp => 'Daumen hoch';

  @override
  String get taskIconTimer => 'Timer';

  @override
  String get taskIconTransgenderSymbol => 'Transgender-Symbol';

  @override
  String get taskIconTransparentCube => 'Transparenter Würfel';

  @override
  String get taskIconUnlock => 'Entsperren';

  @override
  String get taskIconWarning => 'Warnung';

  @override
  String get taskIconWrongWaySign => 'Einfahrt verboten';

  @override
  String get taskIconCircle => 'Schlicht';
}
