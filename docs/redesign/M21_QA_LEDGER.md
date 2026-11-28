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
| 158 | VoiceOver order (Day ▾, tabs, +), Full Keyboard Access, largest text and Large Content Viewer, Bold Text, R… | needs owner hardware or OS versions |  |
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
| 184 | Reduce Transparency: solid fallback (proposed solid `#EFE7DB`, contrast re-measured). | built; run here (simulator, Mac, browser) |  |
| 186 | Increase Contrast. | built; run here (simulator, Mac, browser) |  |
| 187 | VoiceOver (rows announced with selected state). | built; run here (simulator, Mac, browser) |  |
| 188 | Keyboard navigation (Tab traversal, focus ring). | built; run here (simulator, Mac, browser) |  |
| 189 | Dark mode treatment designed and measured in G4-6 (not the light tint reused). | proven by a test | test/shared/navigation/sidebar_material_test.dart; ED-376 Mac measurement |
| 190 | Other wallpapers and windows behind; full screen and resizing with the tint. | built; run here (simulator, Mac, browser) |  |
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
