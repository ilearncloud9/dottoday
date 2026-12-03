# M21 QA ledger (Prompt H)

Every unticked box of `E_IMPLEMENTATION_HANDOFF.md` on 2026-11-28 (121 lines), what it needs, and each run. A box is ticked in the handoff only after its run or test (plan M21.1). Line numbers are the handoff's on 2026-11-28.

## Totals (2026-11-28)

| Group | Boxes |
|---|---|
| Built; run here | 71 |
| Proven by a test | 16 |
| Built in the fix round (ED-504) | 10 |
| Needs owner hardware or OS versions | 16 |
| Superseded | 4 |
| Owner decision (ED-504) | 4 |

Available here: iOS 18.6 and 26.5 simulators, Android API 37 emulators (phone, tablet), the Mac app, Chromium (built-in browser) and Safari. Not here: iOS 16/17 runtimes, Firefox, Windows (NVDA), real devices.

## Runs

| Date | Target | What | Result |
|---|---|---|---|
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Inactive tabs (140) | Before #979791; after #6E6E73 on icons and labels |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Hold + (135) | Opens Create task, as a tap. Owner: keep as built |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Cancel with a title typed (222) | Before: closed, text lost. After: Apple's action sheet "Discard this task?", ink buttons |
| 2026-11-28 | Android emulator API 37 | + tap (174) | Opens New task directly. Owner: keep as built |
| 2026-11-28 | Android emulator API 37 | Toolbar gap (173) | Before 48 dp from the edge (gesture), 24 dp above the bar (3-button); after 24 and 16 |
| 2026-11-28 | Android emulator API 37 | ✕, Esc and a drag with a title typed (222) | Dialog on ✕ and Esc; a drag closes and the next + opens with the text |
| 2026-11-28 | Android emulator API 37 | Restart on a navigation-mode change | App restarted as Android does; an error logged inside flutter_local_notifications (open finding) |
| 2026-11-28 | Mac app (debug) | ⌘K "time" (261) | Before: nothing. After: +15 min · Need More Time, and Need More Time… listing +5 / +15 / +30 / Then Shift the Rest |
| 2026-11-28 | Mac app (debug), dark | Thread on the Day canvas (328) | Before #6B6369 (2.65:1); after #7B7279 (3.32:1) |
| 2026-11-28 | Mac app (debug), dark, custom App colour | Sidebar | Icons nearly invisible on the dark sidebar (open finding) |
| 2026-11-28 | Chromium, 390 × 844 | Page before Flutter starts (322) | Before white in dark mode; after #171416 for system dark and for Dark picked in the app, #FBF7F1 otherwise |
| 2026-11-28 | Android emulator Chrome | Mobile web keyboard (311) | Not run: Chrome's first-run screen asks to accept Google's terms; not accepted for the owner |
| 2026-11-28 | flutter test (full) | Suite | 8,720 passed; 5 Supabase setups failed (Docker off) |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Calendar tab (139) | PASS: no Day control |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Quick tap on Day ▾ (159) | PASS: the native menu opens |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Day ▾ menu (136, 146) | Every G2-9 command and group present; FAIL: order reversed when it opens upward (rules §859/§942 want fixed order); "This week" where ED-099 named it "Week in review" |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Day ▾ on tomorrow (147) | PASS: Time items off; Need more time an item, not a submenu |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Increase Contrast (143, 148, IC part) | PASS: native bar solid with its outline, capsules and Day ▾ outlined, thread and card edge stronger. Reduce Transparency can't be set in the Simulator from here |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Dark mode | PASS: inactive tabs #C7BEC4 |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Text at ~200 % and 310 % (150) | FAIL: the week strip cuts its numbers (23–29 read "2") |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Evening prompts | FAIL: the Day review card (and Close the day on 26.5) covers Day ▾ |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Create task title, return key (202) | FAIL: return adds a new line instead of creating the task (the field allows 3 lines) |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Drag with the keyboard up (205) | PASS: the keyboard hides first; sheet and draft stay |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Step, Return (206) | PASS: the step is added |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Step field with the keyboard up (211) | FAIL: the field stays behind the keyboard |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | No "Add another" (223) | PASS |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Live arc and icon (237) | PASS: ring shade #338ED1 (sky), not the fill |
| 2026-11-28 | iPhone 16 Pro simulator, iOS 18.6 | Colour and icon sheet (243, 277) | PASS: half height, task above re-colours live; amber ink tick, coral white tick |
| 2026-11-28 | iPhone 17 Pro simulator, iOS 26.5 | Full tab capsule (133) | FAIL: 250 pt wide, 63 pt from the left; the spike measured 292 pt, 21 / 6 / 21 (ED-131 F1). + 21 from the right and 6 from the capsule: PASS |
| 2026-11-29 | iPhone 16 Pro simulator, iOS 18.6 | Deep links (156, 157) | PASS: inbox, calendar, day/2026-12-02, settings/appearance and add open their screens and tabs; an unknown task id opens Today (by design); a bad settings page is ignored; links that arrive while Create task is open leave the draft alone |
| 2026-11-29 | iPhone 16 Pro simulator, iOS 18.6 | Less bar (149) | PASS: + 21 / 21, capsule 21 to 312 pt, 6 pt to the +, centres level |
| 2026-11-29 | iPhone 16 Pro simulator, iOS 18.6 | Rotation and larger text (150) | PASS: landscape keeps 21 / 6 / 21 (capsule 21 to 784, + 790 to 853), inline tabs; at accessibility-large the content scrolls clear of Day ▾ and the bar keeps its geometry. Other iPhone sizes not run (no access to the 16e simulator) |
| 2026-11-29 | iPhone 16 Pro simulator, iOS 18.6 | Large Content Viewer (155) | Not checked: its pop-up shows only while the finger is down, which a screenshot cannot catch. Full Keyboard Access needs a device (ED-133) |
| 2026-11-29 | iPhone 16 Pro simulator, iOS 18.6 | Status bar after Create task | FAIL: closing the Full Create task sheet leaves the status bar white on the cream ground (time, Wi-Fi and battery unreadable) until something else redraws it |
| 2026-11-29 | iPhone 17 Pro simulator, iOS 26.5 | Less capsule (149) | FAIL: 250 pt wide, 63 pt from the left (ED-132: Apple's three-tab width, 274 pt measured). Full and Less get the same 250 pt; before Flutter draws, the native bar is full width, so our own layout narrows it. + 21 / 6: PASS |
| 2026-11-29 | iPhone 17 Pro simulator, iOS 26.5 | Sign in to sync card | FAIL: it covers Day ▾ (as the evening cards, E-R2-23 §4) |
| 2026-11-29 | iPad simulator (834 × 1210), iOS 26.5 | Navigation (304) | PASS: iPadOS top tabs with the sidebar button and the + top right; landscape shows the native sidebar with Settings at its foot |
| 2026-11-29 | iPad simulator, iOS 26.5 | Need more time (262, 259) | PASS: Time · Plan · Day menu with +5 / +15 / +30 and Then shift the rest; +15 tapped twice quickly extends once (5:30 to 5:45) |
| 2026-11-29 | iPad simulator, iOS 26.5 | Docking and resizing (291, 286) | PASS: at 1210 the editor docks; at 834 it floats; a typed note survives both turns. FAIL: after docked to floating the floating panel has lost its … and Done row |
| 2026-11-29 | iPad simulator, iOS 26.5 | Toolbar beside the docked editor (325) | FAIL: wraps to two rows at normal text (ED-393: one line at every width). Two "Day ▾" controls side by side (the folded view pop-up and the Day menu) |
| 2026-11-29 | iPad simulator, iOS 26.5 | Modal backdrop (276) | FAIL: the native tab bar and + stay above the dimmed backdrop and keep working behind onboarding and the floating task panel (a tap on Inbox switched the screen behind onboarding); the toast also draws over the panel |
| 2026-11-29 | iPad simulator, iOS 26.5 | Onboarding card | Note: phone-height card with empty space above Back; the step's main button needs a scroll |
| 2026-11-29 | iPad simulator, iOS 26.5 | Return in the title | FAIL: as on iPhone, a new line instead of creating the task |
| 2026-11-29 | iPad simulator, iOS 26.5 | Earlier fold (272, 267) | Partly: a past open task stays out of any fold ("not done"); the Earlier fold itself not seen at 5 AM, when everything sits under "before Wake Up" |
| 2026-11-29 | Android phone emulator API 37 | Bar (172, 175) | PASS: frosted over the content on Android 12+; one rounded highlight behind the current icon and label. FAIL: with high-contrast text on (also after a restart) the bar stays frosted: Flutter reports high contrast only on iOS and the app's own reader answers only on iOS, macOS and the web |
| 2026-11-29 | Android phone emulator API 37 | Create task (224, 205) | PASS: the header names the mode (New task, Brain dump); Back closes the keyboard first, then asks "Discard this task?" with the typed text kept. FAIL: Enter in the title adds a new line; the selected "✓ Brain dump" segment wraps to two lines; the line over the title wraps "min" alone |
| 2026-11-29 | Android phone emulator API 37 | Need more time chips (260) | PASS: 44 dp minimum (measured 43 with antialiasing); at 2.0 font scale the label moves above and the three chips fit one row |
| 2026-11-29 | Android phone emulator API 37 | Landscape (288) | PASS: 915 × 412 keeps the phone layout and bar |
| 2026-11-29 | Android phone emulator API 37 | Keyboard (173) | FAIL: the bar rides up above the keyboard instead of hiding |
| 2026-11-29 | Android phone emulator API 37 | Sign in to sync card | FAIL: covers Day ▾ and, in landscape, most of the day |
| 2026-11-29 | Android phone emulator API 37 | Inbox filters | Note: the row scrolls but cuts its last chip mid-word beside "Sort: added", with no fade (same on iPhone) |
| 2026-11-29 | Android tablet emulator API 37, dark, 1280 dp | Shell (304, 291) | PASS: drawer with Settings at its foot, Plan panel, one-line toolbar. FAIL: the toolbar ignores the status bar inset (the system icons sit on the inspector button); onboarding's "Skip for now" is cut in half by the card's bottom edge |
| 2026-11-29 | Mac app (debug), 1280 × 800 | Menus (254) | PASS: Title Case except "Show Plan panel" (View). Day menu still "This Week" (ED-099). The Edit menu has Undo, Redo, Delete and Copy Day as Text, with no Cut, Copy, Paste or Select All (no decision covers it: owner question) |
| 2026-11-29 | Mac app (debug) | Narrow toolbar (297) | PASS: at 1000 the view tabs fold into a pop-up and Search to its icon with ⌘K; at 840 the date drops its year; one line throughout. The folded view pop-up and the Day menu both read "Day ▾" side by side (owner question) |
| 2026-11-29 | Mac app (debug) | Plan panel (324) and Week (295) | PASS: View › Show Plan panel opens it as a split pane beside the day; Week at 1280 opens with Today in view |
| 2026-11-29 | Mac app (debug) | Now mini window (61) | PASS: Window › Show Now opens the floating Now panel ("Nothing else today · Wind Down at 10:35 PM") |
| 2026-11-29 | Mac app (debug) | Right-click menus (60) | Not verified: a synthetic right-click (CGEvent) opened nothing on an Inbox row or a Week block, while synthetic left clicks work; needs a real right-click |
| 2026-11-29 | Mac app (debug), light | Sidebar (183, 191) | PASS: warm-tinted vibrancy, icons readable. FAIL: over this Mac's darker wallpaper the vibrancy reads #D4D2CE and the secondary text #6A6273 is 3.86:1 (191 needs ≥ 4.5 on other wallpapers; 4.75 on #EFE7DB). Dark with the custom green App colour: icons still nearly invisible (open since 2026-11-28) |
| 2026-11-29 | Mac app (debug) | Keyboard (188) | Partly: Tab moves through the sidebar; focus shows as a grey row fill, not a ring |
| 2026-11-29 | Mac app (debug) | Reduce Transparency, Increase Contrast, other wallpapers (184, 186, 190) | Not run: each changes the owner's own system settings; asked first |
| 2026-11-29 | Chromium (built-in browser), 1280 × 800 | `?task=` and history (59, 310) | PASS: opening a task writes `#/today?task=…`; refresh reopens the inspector on it; Back closes it and drops `?task=`; Forward reopens it |
| 2026-11-29 | Chromium, 375 × 812 (touch) | Mobile web (276) | PASS: the web's own bar and + Add; the bar steps aside while typing; a click on the dimmed day behind Create task opens nothing. Screen-reader exclusion not checkable here (Flutter builds its web semantics only when a reader asks) |
| 2026-11-29 | Chromium, 800 × 600 | Onboarding | FAIL: the routines step's main button is cut in half by the card's bottom edge (as on the Android tablet) |
| 2026-11-29 | Safari; touch-first wide web (63) | — | Not run this round |
| 2026-11-29 | Fix round 2 (ED-505), iPhone 17 Pro iOS 26.5 | Return in the title (1) | PASS after fix: the keyboard's return creates the task (iOS sends a line break the multi-line title kept; now it submits). Also iPad and Android |
| 2026-11-29 | Fix round 2, iPhone 17 Pro iOS 26.5 | Day menu order (3) | PASS after fix: Time · Plan · Day from the top when it opens upward |
| 2026-11-29 | Fix round 2, iPhone 17 Pro iOS 26.5 | Notes above the keyboard (6) | PASS after fix: a focused note scrolls clear of the keyboard in Create task; the edit sheet has the same |
| 2026-11-29 | Fix round 2, iPhone 17 Pro iOS 26.5 | Status bar after Create task (8) | PASS after fix: dark text on the cream ground once the sheet closes |
| 2026-11-29 | Fix round 2, iPad iOS 26.5 | Modal backdrop (9) | PASS after fix: behind onboarding and the floating task panel the tabs take no tap and the + fades. The toast shown before the panel opened still draws over it (open) |
| 2026-11-29 | Fix round 2, iPad iOS 26.5 | Toolbar beside the docked editor (10) | PASS after fix: one line as E-R2-4 frame 3 draws it (Plan panel, Today, date, view) |
| 2026-11-29 | Fix round 2, iPad iOS 26.5 | Panel header after a turn (11) | PASS after fix: ⋯ and Done stay above the scroll |
| 2026-11-29 | Fix round 2, iPad and web | Onboarding button (17) | PASS after fix: the step's main button pinned at the card's foot; no empty strip above Back |
| 2026-11-29 | Fix round 2, Android phone API 37 | High contrast (12), keyboard (14), segment (13) | PASS after fix: solid bar and + with high-contrast text, back to frosted live; bar hidden with the keyboard; "Brain dump" on one line |
| 2026-11-29 | Fix round 2, Android tablet API 37 | Status bar (15) | PASS after fix: the toolbar starts below the status bar |
| 2026-11-29 | Fix round 2, Mac app | Sidebar secondary text (16) | PASS after fix: #4C4655 on #D4D2CE, 5.89:1 (was 3.86) |
| 2026-11-29 | Fix round 2, goldens | Week strip at 200 % (5), Inbox chips (18) | PASS after fix: dates whole in growing circles (new `_t2`/`_rtl` week strip goldens; the picker's week golden had baked in an overflow bar); the chips fade under Sort |
| 2026-11-29 | Fix round 2 | iOS 26 Full capsule (7) and cards over Day ▾ (2) | Owner (ED-505): the capsule stays at iOS's own width (B); the cards at Today's foot end 16 above Day ▾ (A), built and tested (later_cards_test) |
| 2026-11-29 | Mac app (debug) | Right-click menus (60) | PASS: a real secondary click on an Inbox row opens Schedule · Select · Move to Trash ⌘⌫. FAIL: Control-click (the Mac's other right-click) opens the editor instead |
| 2026-11-29 | Mac app (debug), Less, 1000 wide | Short window (298) | PASS: the Now dot from about 242 px at 800 tall to 174 px at 640 (72 %), the pane unchanged otherwise |
| 2026-11-29 | Safari (macOS), 1280 × 860 | `?task=` and history (59, 310) | PASS on the current build: opening writes `?task=`, refresh reopens the inspector, ⌘[ and Safari's Back close it and drop `?task=`, ⌘] reopens. FAIL before the fix: ⌘[ also stepped the Workspace a day back (the `[` single key acted with ⌘ held); fixed in `SingleKeys` |
| 2026-11-29 | Safari | Onboarding on the web | PASS: the step's button pinned. FAIL: "Two more, if you like" shows one switch where Wake Up can't ring (the web) |
| 2026-11-29 | Safari | Second tab | Note: "Use it here" can't take over from a background tab Safari has paused ("The other tab didn't answer", the designed fallback); closing that tab, it works |
| 2026-11-29 | iPhone 16e simulator, iOS 18.6 | Other iPhone size (150) | PASS: + 63 pt, 21 / 21; capsule 21 to 300 pt; 6 pt gap |
| 2026-11-29 | Touch-first wide web (63) | — | Not run: a coarse primary pointer at a wide width can't be emulated here; `touch_content_test` covers the rule |
| 2026-11-29 | Fix round 3 (ED-506) | Safari ⌘[ (19), onboarding count (20), Mac Control-click (21) | 19 PASS in Safari after the fix; 20 and 21 covered by widget tests (nudge_step_test, control_click_test); not seen live (browser permission; synthetic Control) |
| 2026-11-29 | M21.2 sweep: iPhone 16 Pro, Android phone, iPad; 200 % text + Reduce Motion, light and dark | Main screens and Settings pages by link | BLOCKER: month cuts two-digit days (iPhone, iPad); Android bar labels cut at 2.0. FIX: Today header fixed at 200 %; reality hint cut to "so far"; page titles break mid-word; Create task header wraps and cuts; Android "Everythin-g", theme names, "Earlie-r"; Now's Day ▾ over "Add to the day". Page: https://claude.ai/artifact/MgFV4X32keCtNXSi7o2kev |
| 2026-11-29 | M21.2 coverage audit | Goldens vs E_SCREEN_INVENTORY (79 rows) | 9 rows fully covered, 57 partly (38 without 200 %), 13 without any golden (mostly native surfaces) |
| 2026-11-29 | M21.2 fix round (ED-509): iPhone 16 Pro and iPad at AX2, Android phone at 2.0, Reduce Motion | B1, B2, F1–F6 | PASS: month dates whole (iPhone, iPad, Android); Android bar names the current place only, icons elsewhere; Today header slides away and back; learning note whole on open; "Reminders", "Notification health" whole; Create task one line, tabs whole; Everything · Less stacked; "Earlier" over its row; Appearance preview dates whole; theme names were never cut (scroll edge) |
| 2026-11-29 | M21.3: iOS 16 and 17 runtimes (160, ED-131) | Xcode 27.2 downloads | Not run: Apple offers no iOS 16.x or 17.x simulator runtime for this Xcode ("not available for download" for 16.4, 17.0, 17.4, 17.5). Needs a device on iOS 16 or 17 |
| 2026-11-29 | M21.3: iPad simulator, iOS 26.5, windowed apps (Stage Manager) | Window resizing (Stage Manager rule, E_DESIGN_DECISIONS l. 4473) | Partly: under 600 the phone layout and bar, from 600 the iPad top tabs (PASS). FIX: the window buttons sit over the date's start ("Sun"); FIX: the narrow window's bar has Settings as a fifth tab (the rule is the iPhone's four), and at some widths the + covers it |
| 2026-11-29 | M21.3: owner's iPhone 17 Pro | Install (profile build) | Installed; launch refused until the phone trusts the developer profile (owner) |
| 2026-11-29 | M21.3 fixes (ED-510): iPad simulator, iOS 26.5, narrow window | Window buttons, fifth tab | PASS: the date starts below the window buttons; Today · Inbox · Calendar · Search with the + beside them; medium unchanged (sidebar keeps Settings, `native_bar_test`) |
| 2026-11-30 | M21.3: owner's iPhone 17 Pro, iOS 26 (over the cable) | Wake Up alarm (`wake_up_alarmkit`) | PASS: AlarmKit arms, rings at its time, Snooze counts down and rings again, Stop on a mission morning opens the mission and re-arms it |
| 2026-11-30 | M21.3: owner's iPhone 17 Pro | Live Activity, notification exactness | PASS: Live Activity; 20 scheduled, 20 fired, 0 duplicates |
| 2026-11-30 | M21.3: owner's iPhone 17 Pro | Landscape (H1, new `landscape_test`) | PASS: sideways Today keeps the phone layout (short window), inline tabs, header ⋯; back to portrait as before |
| 2026-11-30 | M21.3: owner's iPhone 17 Pro | Launch, deep links | Launch: cold start PASS (the test's demo-day step needs an empty day; the phone has the owner's). Deep links: not run (the debugger did not attach twice); PASS on the simulators |
| 2026-11-30 | M21.3: owner's iPhone 17 Pro, dark mode | Today | FIX: the first-Today tip hung under the tab bar and Day ▾ (fixed, ED-511). DECISION: the owner's dark custom App colour stays as picked in dark mode, so the selected day, the "S", the date's chevron, "Show me" and text buttons are near-invisible on the dark ground |
| 2026-11-30 | ED-513 glass sheets: iPhone 16 Pro simulator (iOS 27.2) | Edit palette, Appearance | PASS: the sheet floats 8 in with 36 corners on iOS's own glass view; tests 5,330 + 3,681 goldens pass (5 Supabase need Docker). LIMIT: the simulator's glass cannot see Flutter's content (the native tab bar shows the same there; on the owner's iPhone it does, p1_bottom), so the see-through look waits for the owner's iPhone: `integration_test/sheet_glass_test.dart` could not be signed (Xcode has no account signed in). |
| 2026-11-30 | ED-513 glass sheets: owner's iPhone 17 Pro (iOS 27.2.1), dark, profile | Edit palette, task sheet | PASS: iOS's glass under the sheets, colour behind shows through faintly. FIX: "Colour" label broke (Colou / r); the header overflowed at 200 % (both fixed, new 200 % test). NOTE: my first Wi-Fi debug run with a new Xcode sign-in removed the app from the phone; its data was restored from the 2026-11-29 22:07 copy (later changes on the phone lost). |
| 2026-12-01 | ED-514 thread rings: iPhone 17 Pro simulator (iOS 26.5), demo day at 9:43 | Today | PASS: done, the now ring filling with time, solid past thread, now bead, overlap knot and dotted thread ahead all shown; ahead rings 4, the running ring 5.5 (test images); 9,012 tests pass (5 Supabase need Docker) |
| 2026-12-01 | ED-515 phone drag: widget tests at phone width | Today thread | PASS: a long task held low keeps its dot within a dot of the finger and lands where the dot is; main's `today_drag_test` passes unchanged; 9,013 tests pass (5 Supabase need Docker). Owner's finger check on the iPhone pending |
| 2026-12-01 | ED-516 / ED-517 tab bar: iPhone 17 Pro simulator (iOS 26.5), amber, light and dark | Today, Settings | PASS: selected tab, badge and + in the App colour; Settings tab opens Settings; the bar and + centred (97 / 98 of 920). 9,013 tests pass (5 Supabase need Docker). Not run: iPad |
| 2026-12-01 | ED-518 iOS tab bar: iPhone 17 Pro simulator (iOS 26.5), amber, light and dark | Today, Settings, Search, Add | PASS: Today · Inbox · Calendar · Settings spread across iOS's bar, the filled + on its round tab opens Create task, Search opens from the top row, Day ▾ 16 above the bar. 9,013 tests pass (5 Supabase need Docker). Not run: iPad, iOS 16–25 |
| 2026-12-01 | ED-519 Inbox top row: iPhone 17 Pro simulator (iOS 26.5), dark | Inbox | PASS: Search, Sync and profile at the end of the title row, level with Today's. 9,013 tests pass (5 Supabase need Docker). Android and web by tests only |
| 2026-12-01 | ED-520 empty day: web at 390, dark; Android emulator and web (ED-516 to ED-519) | Today, Inbox, Search, Settings | PASS: Day ▾ clear of the empty day's buttons; Android and the web show Today · Inbox · Calendar · Settings and Search, Sync and profile on Today and the Inbox |
| 2026-12-01 | ED-521 Settings under the bar: iPhone 17 Pro simulator (iOS 26.5), dark | Settings, Appearance | PASS: the page shows through the tab bar's glass, as on Today. 9,016 tests pass (5 Supabase need Docker) |
| 2026-12-01 | ED-522 tab bar quirks: iPhone 17 Pro simulator (iOS 26.5), dark | Settings, Search | PASS: Settings as a tab has no ←; Search keeps its tab lit (owner chose A). 9,016 tests pass (5 Supabase need Docker) |
| 2026-12-01 | ED-523 / ED-524 keyboard and sheets: iPhone 17 Pro simulator (iOS 26.5), dark | Inbox, Create task (title, notes) | PASS: one tap outside closes the keyboard, text kept; the tab bar fades under Create task and returns. 9,022 tests pass (5 Supabase need Docker). Not run: Android emulator, a real phone |
| 2026-12-01 | ED-525: iPad Air 11-inch (iPadOS 26.5), light | Onboarding, Today, sidebar, Settings, Create task | PASS: top tabs and sidebar, + in the accent, no top-row Search, Settings with no ←, keyboard closes on a tap outside |
| 2026-12-01 | ED-525: iPhone 16 Pro (iOS 18.6), dark | Today | PASS: four tabs and the round + in the accent, Search in the top row. FIX: Day ▾ over the empty day's in-thread buttons; fixed and checked |
| 2026-12-01 | ED-523 / ED-525: Android phone emulator (API 37), light | Inbox, Create task (title, notes), Today, Wednesday | PASS: one tap outside closes the keyboard (Inbox field, notes after two lines), text kept; scrolling the sheet closes it; Create task opens with no bar over it; the empty day's buttons start right of Day ▾ |
| 2026-12-01 | iOS 16/17 fallbacks (ED-131): not runnable here | — | NOT RUN, owner accepted: Xcode 27.2 cannot install iOS 16 simulators (Apple caps them at Xcode 26) and refused to download iOS 17.5. iOS 18.6 is the oldest iOS checked (ED-525, M21.3). The app's minimum stays iOS 16; a real iOS 16/17 device would close this |
| 2026-12-01 | ED-523 keyboard: owner's iPhone 17 Pro (iOS 27.2.1), dark, profile, read-only (`integration_test/keyboard_device_test.dart`) | Inbox, Search, Create task notes | PASS: iOS's own keyboard (view inset) up on focus and gone after a tap outside (Inbox, notes) and a drag (Search); nothing typed or saved; the normal build reinstalled after, data intact |
| 2026-12-03 | M21.3 foldable hinge | — | CLOSED, not available: the owner has no foldable device (as iOS 16/17, 2026-12-01). |
| 2026-12-03 | M21.3 owner's hands, owner's iPhone 17 Pro (iOS 27.2.1) | Silent switch with a task alarm and Wake Up's test; the alarm sound looping until stopped; VoiceOver on Today (Day ▾, tabs, +, each task's time and title) and the Alerts sheet's Notification / Alarm choice | PASS (owner: "the iphone test also passed with the alarm and everything") |
| 2026-12-01 | M21.3 owner's hands: Silent switch, the alarm sound looping, VoiceOver | — | NOT RUN: need the phone's switch, the owner's ears and VoiceOver turned on by hand |
| 2026-12-01 | ED-528 task alarms part 2: iPhone 17 Pro simulator (iOS 26.5), light | Gym › Alerts, explainer, task sheet | PASS: Notification / Alarm native menu with a tick; the explainer on first use; Make it an alarm fills the pill and shows the ring line; the task sheet reads "at start (alarm)" after Done. The ring line's iOS 16–25 wording is checked by test, not on a device. 9,035 tests pass (5 Supabase need Docker) |
| 2026-12-01 | ED-529 task alarms part 3: owner's iPhone 17 Pro (iOS 27.2.1), profile build | A task's at-start alert set to Alarm, alarms allowed, phone locked | PASS (owner, "It works"): it rang as an alarm; Stop opened Dottoday on the card (Start now, Snooze 5 min, Not today). 9,080 tests pass (5 Supabase need Docker) |
| 2026-12-02 | ED-530 Task alarms page (part 3b): tests and goldens | Page, row count, sound / vary / snooze picks, test alarm through the gateway, iOS 16–25 explainer; goldens on three widths, both themes, large text, RTL | PASS: 9,149 tests pass, 31 skipped; Supabase 11 + pgTAP 251 on the local test stack. Installed on the owner's iPhone 17 Pro (iOS 27.2.1), profile build: PASS (owner, "It works") |
| 2026-12-02 | ED-531 task alarms on Android (part 4): phone and tablet emulators (API 37) | Rings at its time full screen over the lock screen; Snooze re-arms and a resync keeps it; Not today and Start now leave their choice for the app; test alarm leaves nothing; armed, emulator restarted, rang after boot as the alarm-app type; Wake Up alarm and background tests with the new type; phone, Minimal and tablet landscape screenshots | PASS: device tests task_alarm, wake_up_alarm, wake_up_background; 9,157 tests pass, 31 skipped; Supabase 11 + pgTAP 251 on the local test stack |
| 2026-12-02 | ED-532 task alarms part 5: review fixes | Snoozed alarm ends when its task is gone; two same-minute alarms ring in turn (Android emulator, API 37); live tasks, task zone, series count by unit test; iOS sync lock compiled for the simulator | PASS: device test task_alarm (6 cases); 9,160 tests pass, 31 skipped; the 5 Supabase files pass on the local test stack (11 client tests, pgTAP 251). Not run: the iOS lock on an iPhone; Android with notifications off (code only) |
| 2026-12-02 | ED-533 explainer fixes: tests and goldens | Per-device sheet (Continue, Not now, asked before), each blocker line, reread with Done, page card with Allow; goldens blocked page and device sheet | PASS: 9,177 tests pass, 31 skipped. Not run on a device: iOS's own question after Continue, Allow opening Settings |
| 2026-12-02 | ED-534 notifications Allow asks first | Reminders card, Notification health, Alerts sheet notice; all platforms reviewed | PASS: widget tests; 9,178 tests pass, 31 skipped; the 5 Supabase files not rerun (no sync or schema change). Installed on the owner's iPhone 17 Pro: PASS (owner, "It works") |
| 2026-12-02 | ED-535 follow-ups: notification status from the OS; devices.alarms_allowed | Unit and data tests; migration 24 → 25; pgTAP 0018 on the local test stack | PASS: 9,185 tests pass, 31 skipped; Supabase 11 + pgTAP 257 (0018 included). Installed on the owner's iPhone 17 Pro: PASS (owner, "It works"). Not run: a Mac reading a real phone's report (needs 0018 on the hosted project, M22.1) |
| 2026-12-03 | Android tablet, real device: owner's Galaxy Tab S8+ (SM-X800, Android 16) | Task alarm device test (6 cases); the ringing screen over the lock screen; a profile build installed | PASS: task_alarm passed twice unlocked; locked, the full-screen ringing screen showed at its time as on the board (`galaxy_2.png`). One locked run timed out after Snooze: the test's waits need the app to draw, which it can't behind the lock screen (harness, not the app). tool/device_tests.sh now takes a USB serial. |
| 2026-11-30 | M21.3: not runnable by the agent | Silent switch with the app closed, whether AlarmKit loops the bundled sound, VoiceOver | Need the owner's hands |
| 2026-11-29 | Test audit (267, 268, 270, 286, 287, 310, 320, 62) | Tests named in the boxes | Partly covered. Missing: Earlier fold widget tests and reopen announcement (267, 268); reduced-motion test and reopened / none / 200 % goldens (270); the real task editor across 1160 (286); goldens at 599/600, 839, 960, 1099, 1159/1160 (287); browser Forward and refresh (310); 18 screens with one theme only (320); no label test for step checkboxes and switches (62) |

## Every box

| Line | Box | Group | Evidence / run |
|---|---|---|---|
| 58 | Native icons (CR-014): use the SF Symbols listed in ED-260 in the native UIKit/AppKit chrome only. Export t… | built; run here (simulator, Mac, browser) |  |
| 59 | `?task=` on web (CR-068): set `GoRouter.optionURLReflectsImperativeAPIs = true` (or open tasks with `go`) w… | built; run here (simulator, Mac, browser) |  |
| 60 | Mac right-click menus (CR-098): a method channel that pops an NSMenu at the click point and returns the com… | built; run here (simulator, Mac, browser) |  |
| 61 | Mac Now mini window (CR-042, CR-097): a native floating NSPanel (non-activating) built from the day snapsho… | built; run here (simulator, Mac, browser) |  |
| 62 | Labels (CR-104): the 79 controls named only by adjacent text (step checkboxes, settings and alarm switches,… | built; run here (simulator, Mac, browser) |  |
| 63 | Touch-first web (CR-102, ED-261): under `(pointer: coarse)` (primary pointer only), the web build switches… | built; run here (simulator, Mac, browser) |  |
| 64 | Glass contrast (CR-106, ED-262): the native tab bar accent must be a trait-resolving colour (light `#11615C… | needs owner hardware or OS versions |  |
| 133 | ED-124 geometry; + aligned to the measured glass capsule, re-aligned on every layout change. | built; run here (simulator, Mac, browser) |  |
| 134 | Full tabs Today · Inbox · Calendar · Search; Minimal Now · Today · Inbox; Search a regular tab. | proven by a test | test/shared/navigation/native_bar_test.dart; test/minimal_mode/minimal_places_test.dart |
| 135 | + tap opens Add on Task with the title focused; hold gives Brain dump, Routine, Paste a list (G2-8), also a… | owner decision (ED-504) | owner keeps the iPhone + as built (no hold menu): struck |
| 136 | Day ▾ native UIMenu with every G2-9 command, group, label and availability rule, in fixed order; no entry p… | built; run here (simulator, Mac, browser) |  |
| 137 | Inbox badge, selected tab, routes and deep links stay in sync between UIKit and go_router; selected tab res… | owner decision (ED-504) | badge and tab sync tested (native_bar_test); tab restore after relaunch struck: owner keeps "opens on Today" |
| 138 | Safe-area insets passed to Flutter; row behaviour with the keyboard open. | built; run here (simulator, Mac, browser) |  |
| 139 | Calendar tab without a Day control. | built; run here (simulator, Mac, browser) |  |
| 140 | Inactive tab labels and icons `#6E6E73` (ED-154), selected teal unchanged, set through the native UITabBar… | fix round 2026-11-28 (ED-504) | built; iOS 18.6 simulator measured #6E6E73 on inactive icons and labels |
| 141 | PENDING (device): iOS 18 and iOS 26 both show `#6E6E73` for unselected items; record whether Liquid Glass a… | needs owner hardware or OS versions |  |
| 142 | PENDING (device): contrast of inactive labels over the real content scrolling beneath the glass (light and… | needs owner hardware or OS versions |  |
| 143 | PENDING: Increase Contrast, Bold Text, Reduce Transparency and Dynamic Type with the custom colour. Dark-mo… | built; run here (simulator, Mac, browser) |  |
| 146 | Fixed element order on the Day ▾ and + menus. | built; run here (simulator, Mac, browser) |  |
| 147 | Disabled "Need more time" item (not a submenu) on days other than today. | built; run here (simulator, Mac, browser) |  |
| 148 | F2 solid bar and Day ▾ when Reduce Transparency is on. | built; run here (simulator, Mac, browser) |  |
| 149 | N3 Minimal (ED-132): + 21 / 21; native three-tab capsule at Apple's width, 6 pt from the +, centres level;… | built; run here (simulator, Mac, browser) |  |
| 150 | Same relation verified on other iPhone sizes, rotation, larger text and accessibility settings. | built; run here (simulator, Mac, browser) |  |
| 152 | Retest on iOS 26.5: other-day Day menu after the fix; + menu fixed order. | built; run here (simulator, Mac, browser) |  |
| 153 | VoiceOver order and announcements on both versions, on a device; resolve the duplicate native tab elements… | needs owner hardware or OS versions |  |
| 154 | Reduce Transparency and Increase Contrast on a physical device. | needs owner hardware or OS versions |  |
| 155 | Full Keyboard Access; Large Content Viewer. | built; run here (simulator, Mac, browser) |  |
| 156 | Deep links and selected-tab restoration. | owner decision (ED-504) | deep links: test/core/router/native_deep_links_test.dart; restoration struck (as 137) |
| 157 | N3 taps on +, Day ▾ and tabs, including while scrolling; hold actions; badge; deep links; safe areas; rotat… | built; run here (simulator, Mac, browser) |  |
| 158 | VoiceOver order (Day ▾, tabs, +), Full Keyboard Access, largest text and Large Content Viewer, Bold Text, R… | needs owner hardware or OS versions | VoiceOver order (Day ▾, tabs, +) PASS 2026-12-03 on the owner's iPhone 17 Pro; the rest of the box (Full Keyboard Access, Large Content Viewer, Bold Text) not part of that run. |
| 159 | Quick tap opens the Day menu (only press was shown in the simulator, ED-129). | built; run here (simulator, Mac, browser) |  |
| 160 | F2 on iOS 16 and 17 — PENDING (iOS 18.6 Simulator PASS, ED-131); no runtime downloads without the owner's a… | needs owner hardware or OS versions |  |
| 161 | Instruments trace of iOS glass compositing. | needs owner hardware or OS versions |  |
| 165 | - Tests still outstanding: [ ] Reduce Transparency solid fallbacks; [ ] contrast on glass. | built; run here (simulator, Mac, browser) |  |
| 172 | Frosted on Android 12+; solid tonal on 11 and older; solid when high-contrast text is on. | built; run here (simulator, Mac, browser) |  |
| 173 | Insets: 24 dp above the edge with gesture navigation, 16 dp above the system bar with 3-button navigation;… | fix round 2026-11-28 (ED-504) | built; API 37 emulator measured 24 dp from the edge (gesture) and 16 dp above the system bar (3-button). Keyboard hiding not re-checked |
| 174 | + opens the M3 FAB menu (Task, Brain dump, Routine); one + label per platform (CR-117). | owner decision (ED-504) | owner keeps Android's + as built (no FAB menu): struck |
| 175 | Selected destination: one rounded highlight behind icon and label (ED-160), not the icon-only M3 indicator. | built; run here (simulator, Mac, browser) |  |
| 176 | - Tests still outstanding: [ ] blur performance on a low-end Android 12+ phone; [ ] TalkBack (navigation ro… | needs owner hardware or OS versions |  |
| 183 | Appearance as close to capture 2 on `E-G3-6-Remaining` as native rendering allows. | built; run here (simulator, Mac, browser) |  |
| 184 | Reduce Transparency: solid fallback (proposed solid `#EFE7DB`, contrast re-measured). | built; run here (simulator, Mac, browser) | PASS 2026-12-03, Mac (profile build, macOS, owner switched the setting): the sidebar turns solid #F2F2F4 (with the wallpaper showing through it was #D5D5D6); text unchanged and readable. |
| 186 | Increase Contrast. | built; run here (simulator, Mac, browser) | PASS 2026-12-03 after the fix (ED-536), Mac: with Increase Contrast on, secondary text #4D4656 (design #4E4757; off: #656568), outlined buttons #89898D (off: #D6D6D5), the window solid. First run the same day found the roles not switching on. |
| 187 | VoiceOver (rows announced with selected state). | built; run here (simulator, Mac, browser) |  |
| 188 | Keyboard navigation (Tab traversal, focus ring). | built; run here (simulator, Mac, browser) |  |
| 189 | Dark mode treatment designed and measured in G4-6 (not the light tint reused). | proven by a test | test/shared/navigation/sidebar_material_test.dart; ED-376 Mac measurement |
| 190 | Other wallpapers and windows behind; full screen and resizing with the tint. | built; run here (simulator, Mac, browser) | PASS 2026-12-03, Mac: over a dark photo wallpaper the sidebar stays readable; a narrow window (760 pt) folds the view switcher into a menu and search to an icon, nothing clipped; full screen and back. |
| 191 | Sidebar secondary text `#6A6273` stays ≥ 4.5:1 over vibrancy with other wallpapers (4.55:1 on the measured… | built; run here (simulator, Mac, browser) |  |
| 194 | iPad and Android tablet/foldable navigation reviewed in Prompt D Round 2 (G4-4); the phone rows are not ass… | proven by a test | test/shared/navigation/dot_shell_test.dart (iPad, foldable, hinge) |
| 201 | Return key neutral (not blue) on iOS 16, 17, 18 and 26, on a device. | needs owner hardware or OS versions |  |
| 202 | Return creates the task and closes Create task on success; on failure nothing is cleared or closed; pasted… | built; run here (simulator, Mac, browser) |  |
| 203 | VoiceOver announces the return key and the Add button; hardware keyboard Return adds on iPad. | needs owner hardware or OS versions |  |
| 204 | The system keyboard of each iOS version is used as is (16–18 and 26 look different); no custom keyboard. | needs owner hardware or OS versions |  |
| 205 | Dismissal (ED-136): swipe down / drag content hides the keyboard first and keeps the sheet and draft; tap o… | built; run here (simulator, Mac, browser) |  |
| 206 | Steps: Return on a step with text adds and focuses the next step; Return on an empty new step drops it and… | built; run here (simulator, Mac, browser) |  |
| 207 | Active field stays above the keyboard on every iPhone size, with larger text, on iOS 16–18 and 26 (device). | needs owner hardware or OS versions |  |
| 210 | Existing steps and notes render in the full editor below Repeat/Energy, in Full and Minimal (ED-145). | proven by a test | test/features/timeline/task_d/task_d_test.dart; task_d goldens |
| 211 | Focusing or typing in a step or note scrolls that line above the keyboard (Flutter: `Scrollable.ensureVisib… | built; run here (simulator, Mac, browser) |  |
| 212 | Verified on device: small iPhones, larger text, iOS 16–18 and 26, Android (PENDING). | needs owner hardware or OS versions |  |
| 219 | Create task action exists only while the Task tab is selected (iPhone header button, Android top-bar Create… | proven by a test | create_task_test "Create shows on Task only" |
| 220 | Brain dump shows Plan it; Plan it builds a proposal and writes nothing; tasks are written only on Accept (A… | proven by a test | brain_dump_test, app_plan_panel_test (nothing before Accept) |
| 221 | Routine shows its own controls (Drop on, routines, preview, Edit routines…); nothing written before its con… | proven by a test | create_task_test "Routine: its routines; a tap proposes, writes nothing" |
| 222 | Switching tabs never writes, accepts or discards; each tab keeps its draft; unsaved-change safeguard on close. | fix round 2026-11-28 (ED-504) | built: Add asks "Discard this task?" (Cancel, close, Back, Esc, tap outside); a drag keeps the text for the next Add. iPhone 18.6 simulator and Android emulator runs; create_task_test, add_popover_test, minimal_add_test |
| 223 | No "Add another" control anywhere in Create task. | built; run here (simulator, Mac, browser) |  |
| 224 | iPhone Brain dump / Routine header: Cancel only, no title (ED-153); Android keeps New task / Brain dump / R… | built; run here (simulator, Mac, browser) |  |
| 226 | + to typing in ≤ 2 taps on iPhone and Android (R-06); natural-language time fills the time row. | proven by a test | create_task_test "≤ 2 taps + typing" |
| 227 | Paste a list still goes to the proposal (R-07). | superseded | superseded by ED-394: a pasted list asks "Add 3 tasks?" in place; Less still plans it |
| 228 | Tablets: Create task presentation decided in Round 2 (CR-127); not the phone screen by default. | proven by a test | test/features/task_editor/add_tablet_test.dart (ED-396) |
| 232 | `DotTheme` exposes `taskFill(colour)` and `taskRing(colour)` (and `onTaskFill(colour)` = ink for amber, whi… | proven by a test | built as DotTheme.tasks[c] .color/.ring/.check; no_raw_style_values_test |
| 233 | Golden: ahead rings ≥ 3:1 against `#FFFDF9` and `#FBF7F1`; amber done dot shows an ink check. | fix round 2026-11-28 (ED-504) | test/core/theme/task_ring_contrast_test.dart |
| 234 | State not by colour alone: hollow ring (ahead), filled + check (done), progress ring + "Now" (current) kept… | proven by a test | task_dot_test, task_dot_golden_test |
| 235 | PENDING: dark-mode `fill` / `ring` values (G4-6); user-selectable colour list (any new colour needs its own… | proven by a test | concept_e_board_values_test (dark fill and ring, all 12 keys) |
| 236 | Owner decision pending on CR-133 contexts (faded preview, scrim, selected-swatch halo). | superseded | superseded: ED-165 settled CR-133 context by context |
| 237 | ED-157: the in-progress arc and its icon use `taskRing(colour)`, not `taskFill`. | built; run here (simulator, Mac, browser) |  |
| 242 | `TaskPalette` with 12 colours + custom; `taskRing` / `onTaskFill` derived for custom colours; saved values… | proven by a test | task_color_custom_test, task_palette_test (ED-401) |
| 243 | All colours half sheet at the medium detent (iPhone `UISheetPresentationController` medium, Android partial… | built; run here (simulator, Mac, browser) |  |
| 244 | App colour: derived button/link shade ≥ 4.5:1; existing tasks unaffected. | proven by a test | appearance_test "a custom App colour themes the app" |
| 245 | Appearance: preview pinned; Layout switch animates Everything ↔ Less (reduced motion: instant); tab bar hid… | built; run here (simulator, Mac, browser) |  |
| 246 | Mac: Custom colour… popover; eyedropper via the native colour sampler; "Show Colours…" opens NSColorPanel.… | built; run here (simulator, Mac, browser) |  |
| 247 | PENDING: VoiceOver / TalkBack names for every swatch and custom colour ("Custom colour, peach"), contrast o… | needs owner hardware or OS versions |  |
| 253 | String audit: no "Running late", "Reviews", "Gentle Day", "Low-energy day" in any locale's visible strings… | superseded | superseded: owner kept "Running late" (ED-348); the other three terms are absent from app_en.arb |
| 254 | Mac menu titles use Title Case; phones and web use sentence case. | built; run here (simulator, Mac, browser) |  |
| 258 | Widget test per platform shell: three choices present, each with semantics label "Extend task by N minutes". | built; run here (simulator, Mac, browser) |  |
| 259 | Test the chosen amount is applied exactly once (double tap does not extend twice) and keeps the task's date. | built; run here (simulator, Mac, browser) |  |
| 260 | Phone chips ≥ 44 pt; golden at 200 % text shows the chips wrapping, not clipped. | built; run here (simulator, Mac, browser) |  |
| 261 | ⌘K: one "+15 min" quick command; the others via Need More Time…. | fix round 2026-11-28 (ED-504) | built; Mac app run: "time" finds +15 min and Need More Time…, which lists its items; search_or_run_test |
| 262 | Tablets: covered by Prompt D Round 2. | built; run here (simulator, Mac, browser) |  |
| 267 | Widget tests: open past tasks never fold; no Earlier row when nothing is done before now; reopening moves t… | built; run here (simulator, Mac, browser) |  |
| 268 | Semantics tests: "Earlier, done tasks" + expanded/collapsed; no number in the label; reopen announcement. | built; run here (simulator, Mac, browser) |  |
| 269 | Keyboard (Mac, web): Tab reaches it, Space/Return toggle, Mac → / ←; focus ring. | built; run here (simulator, Mac, browser) |  |
| 270 | Reduced motion: rows appear without sliding. Goldens: collapsed, expanded, reopened, none, at 200 % text. | built; run here (simulator, Mac, browser) |  |
| 271 | Policy: the `FeatureId`/doc 14 §3 row for Today is unchanged (still Shown/Simplified); add the fold to the… | proven by a test | minimal_today_test, layout_policy_test |
| 272 | Tablets: Prompt D Round 2. | built; run here (simulator, Mac, browser) |  |
| 275 | Minimal accessible names: no done or ahead counts, totals or percentages (horizon, now-dot, headers); a sem… | built; run here (simulator, Mac, browser) |  |
| 276 | Every sheet drawn over a dimmed backdrop is modal: the background is excluded from touch and from screen re… | built; run here (simulator, Mac, browser) |  |
| 277 | A selected colour swatch shows a check glyph at 3:1 or better (white or ink per ED-161), as well as the hal… | built; run here (simulator, Mac, browser) |  |
| 278 | Hit areas 44 pt / 48 dp for tip dismiss, the Android Day button and date chips, with drawn sizes unchanged;… | needs owner hardware or OS versions |  |
| 279 | Colour data: no change authorised; see `E_COLOUR_DATA_REVIEW.md` before any palette or key work. | superseded | superseded: ED-401 built the approved colour changes; hosted push is M22.1 |
| 286 | Widget tests: resizing across 1160 (both directions) keeps the same editor state (text, fields, steps, note… | built; run here (simulator, Mac, browser) |  |
| 287 | Goldens at 599/600, 839/840, 960, 1099/1100, 1159/1160 and 1280, plus 200 % text. | built; run here (simulator, Mac, browser) |  |
| 288 | H1 (ED-168): a layout decision from usable height (after safe areas, ignoring the keyboard's `viewInsets`)… | built; run here (simulator, Mac, browser) |  |
| 289 | M (ED-168): docking predicate = width ≥ 1160 AND width − sidebar − dividers − gutters − editor ≥ Today mini… | fix round 2026-11-28 (ED-504) | test/core/layout/app_layout_test.dart at 100 / 130 / 200 %, both sides |
| 290 | Mode safety: class or presentation changes never switch Full/Minimal. | built; run here (simulator, Mac, browser) |  |
| 291 | Tablets: G4-4 / Round 2. | built; run here (simulator, Mac, browser) |  |
| 295 | At 840–1159 the editor and inspector float; check the week grid keeps Today in view. | built; run here (simulator, Mac, browser) |  |
| 296 | Minimal Day-column fold (ED-170): compute the fold point from the measured Now minimum + Day column 290 + s… | built; run here (simulator, Mac, browser) |  |
| 297 | Narrow toolbar: hide the status text below ≈ 1000; the "Search or run" icon keeps ⌘K and its accessible nam… | built; run here (simulator, Mac, browser) |  |
| 298 | Short window: under 720 tall, the now-dot at ≈ 72 %; above 130 % text keep full size, no numeral growth, th… | built; run here (simulator, Mac, browser) |  |
| 299 | C1 (a): `WorkspaceInspector` (248) and `TaskEditorPanel` (420) are separate widgets with separate docking p… | proven by a test | inspector_test "docks at 1280, floats over a narrower window" |
| 300 | Resizing with unsaved edits: no save, no loss, no mode change. VoiceOver order and Tab order at 840 and 1042. | built; run here (simulator, Mac, browser) |  |
| 304 | Not buildable until Round 2 draws the tablet screens and they are approved. | built; run here (simulator, Mac, browser) |  |
| 310 | Tests (web): Back/Forward/refresh restore view, date and task; closing a task removes `?task=` (Back step o… | built; run here (simulator, Mac, browser) |  |
| 311 | The bottom bar hides when the keyboard is open (`visualViewport`); fields, Add and actions never covered; s… | fix round 2026-11-28 (ED-504) | keyboard part built and tested (web_bar_test); not run in a phone browser (Chrome first-run terms not accepted). Landmarks, safe areas and single keys not re-checked |
| 312 | No custom edge-swipe; the browser's Back gesture works. | built; run here (simulator, Mac, browser) |  |
| 320 | Golden pairs light/dark for every screen, using the `-Dark` boards as references. | built; run here (simulator, Mac, browser) |  |
| 321 | Theme switching (Light · Dark · Auto) keeps editor state, proposals, task, date, navigation and mode; widge… | fix round 2026-11-28 (ED-504) | create_task_test "switching theme with Create task open keeps it…" |
| 322 | Device: glass dark, Reduce Transparency, Increase Contrast, VoiceOver and TalkBack. Web: `color-scheme` and… | fix round 2026-11-28 (ED-504) | web first paint built and measured in Chromium (#171416 for system dark and for Dark picked in the app); web_first_paint_test. Device glass and screen readers still pending |
| 323 | ED-186 / rules §12.4 (pending visual approval): one state kit; sync status from `SyncStatus` (state, pendin… | built; run here (simulator, Mac, browser) |  |
| 324 | ED-184 / rules §9.16: Plan panel as a collapsible split pane (Mac NSSplitViewItem-style behaviour in Flutte… | built; run here (simulator, Mac, browser) |  |
| 325 | ED-183 / rules §12.3: controls never wrap or clip (single-line labels, controls size to them); toolbars col… | built; run here (simulator, Mac, browser) |  |
| 327 | ED-181: blurred shadows stay dark (no light glow); scrims black; custom colours get a derived dark shade at… | built; run here (simulator, Mac, browser) |  |
| 328 | ED-179: the dotted ahead thread picks #6B6369 on the ground and #7B7279 on lighter surfaces (surface, raise… | fix round 2026-11-28 (ED-504) | built; Mac app measured #7B7279 on the Day canvas; thread_surface_test. Hex "#" prefix not checked |
