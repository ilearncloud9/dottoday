-- 0018 (owner, M21.4 follow-up; ED-533, ED-535): a device reports whether
-- alarms can ring there, apart from Wake Up.
--
-- devices.alarm_on (0016) is true only with Wake Up on and allowed, so a
-- Mac or web page could tell "alarms are off on that iPhone" only while
-- Wake Up was on. Task alarms ring on the same device (ED-084, ED-526), so
-- the Alerts sheet and the Task alarms page on a Mac or the web need the
-- device's own answer.
--
-- alarms_allowed: true when nothing on that phone keeps an alarm from
-- ringing as one (an older iPhone's loud alert counts); false when
-- something does (alarms, notifications, exact alarms or full-screen
-- alarms off); null from an app that predates this column, which the
-- reader treats as unknown. A desktop never reports true.
--
-- Nothing is dropped or retyped. RLS: the column sits on devices, whose
-- "own rows" policy (0016) already covers it. Realtime already includes
-- the table.

alter table public.devices add column alarms_allowed boolean;
alter table public.devices add constraint devices_desktop_no_alarms check (
  platform in ('ios','android') or alarms_allowed is not true
);
