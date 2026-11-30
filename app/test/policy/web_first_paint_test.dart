import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The web page before Flutter starts (handoff § G4-6, ED-173): the
/// system's light or dark ground with color-scheme, or the theme picked in
/// the app, read by theme_boot.js. The CSP (tool/web_csp.sh) allows no
/// inline script, so the choice is read from a same-origin file.
void main() {
  final html = File('web/index.html').readAsStringSync();
  final boot = File('web/theme_boot.js').readAsStringSync();

  test('index.html declares both schemes and both grounds', () {
    expect(html, contains('<meta name="color-scheme" content="light dark">'));
    expect(html, contains('background: #F2F2F5'));
    expect(html, contains('background: #000000'));
    expect(html, contains('html[data-theme="dark"]'));
    expect(html, contains('html[data-theme="light"]'));
  });

  test('theme_boot.js runs before Flutter, and no script is inline', () {
    final bootAt = html.indexOf('<script src="theme_boot.js"></script>');
    expect(bootAt, isNonNegative);
    expect(bootAt, lessThan(html.indexOf('flutter_bootstrap.js')));
    expect(
      RegExp(r'<script(?![^>]*\bsrc=)[^>]*>').hasMatch(html),
      isFalse,
      reason: 'the CSP has no unsafe-inline for scripts',
    );
  });

  test('theme_boot.js reads the key the app writes, light or dark only', () {
    final web = File(
      'lib/data/pwa/first_paint_theme_web.dart',
    ).readAsStringSync();
    expect(web, contains("_key = 'dottoday.theme'"));
    expect(boot, contains("localStorage.getItem('dottoday.theme')"));
    expect(boot, contains("theme === 'light' || theme === 'dark'"));
  });
}
