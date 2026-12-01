import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/core/clock/minute_tick.dart';
import 'package:dottoday/core/layout/app_layout.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/layout_providers.dart';
import 'package:dottoday/data/sync/sync_providers.dart';
import 'package:dottoday/domain/layout/feature_id.dart';
import 'package:dottoday/domain/sync/sync_status.dart';
import 'package:dottoday/shared/navigation/glass_capsule.dart';
import 'package:dottoday/shared/navigation/search_button.dart';
import 'package:dottoday/shared/navigation/settings_button.dart';
import 'package:dottoday/shared/sync/sync_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The end of a phone page's top row (E-Phones, ED-034, ED-238): Search
/// on phones (ED-518), Sync and the profile; Today, the Inbox (owner,
/// ED-519), Now, the Calendar and the Week. On iPhone they share one glass capsule; Android's top app bar
/// shows them bare. [sync] is off in Minimal, which keeps the profile
/// alone until M19.6; at the medium width Settings is at the foot of the
/// rail, so Sync stands alone (ED-283).
class TodayTopActions extends ConsumerWidget {
  const TodayTopActions({required this.sync, super.key});

  final bool sync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phone = AppLayout.classOf(context) == WidthClass.compact;
    // Minimal's own top row comes with M19.6: its profile, as before.
    if (!sync) return phone ? const SettingsButton() : const SizedBox.shrink();
    final glass = DotIdiom.of(context) == DotIdiom.cupertino;
    final now =
        ref.watch(minuteTickProvider).value ??
        ref.watch(clockProvider).nowUtc();
    final children = [
      // Search's way in on phones, where Settings has its tab (ED-518);
      // not in Minimal, which has no Search on phones (docs/14).
      if (phone && watchOnScreen(ref, FeatureId.search)) const SearchButton(),
      SyncButton(
        status: ref.watch(syncStatusProvider).value ?? SyncStatus.localOnly,
        now: now,
      ),
      if (phone) const SettingsButton(avatar: DotSize.capsuleAvatar),
    ];
    final row = Row(mainAxisSize: MainAxisSize.min, children: children);
    if (!glass) return row;
    return GlassCapsule(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DotSpace.xxs),
        child: row,
      ),
    );
  }
}
