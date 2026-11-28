// Paints the page in the theme picked in Settings › Appearance before
// Flutter starts, so a dark choice never flashes white (handoff § G4-6).
// The app keeps the choice in this browser (first_paint_theme_web.dart);
// with none, the page follows the system through index.html's styles.
(function () {
  try {
    var theme = localStorage.getItem('dottoday.theme');
    if (theme === 'light' || theme === 'dark') {
      document.documentElement.setAttribute('data-theme', theme);
    }
  } catch (e) {
    // Blocked storage: follow the system.
  }
})();
