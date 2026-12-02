-- pgTAP: devices.alarms_allowed (0018, ED-535). Run with: supabase test db
begin;
select plan(6);

select has_column('public', 'devices', 'alarms_allowed', 'devices.alarms_allowed exists');

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000018a0', 'a18@example.com'),
  ('00000000-0000-0000-0000-0000000018b0', 'b18@example.com');

set local role authenticated;
set local request.jwt.claims = '{"sub":"00000000-0000-0000-0000-0000000018a0","role":"authenticated"}';

select lives_ok(
  $$insert into public.devices (id, platform, form, can_ring, alarm_on, alarms_allowed) values
    ('60000000-0000-0000-0000-0000000018a1', 'ios', 'phone', true, false, false),
    ('60000000-0000-0000-0000-0000000018a2', 'macos', 'desktop', false, false, null)$$,
  'A reports a phone whose alarms are off, and a Mac');
select is((select alarms_allowed from public.devices where id = '60000000-0000-0000-0000-0000000018a1'),
  false, 'alarms off is stored apart from Wake Up');
select is((select alarms_allowed from public.devices where id = '60000000-0000-0000-0000-0000000018a2'),
  null, 'unknown stays null');
select throws_ok(
  $$update public.devices set alarms_allowed = true where id = '60000000-0000-0000-0000-0000000018a2'$$,
  '23514', null, 'a Mac never reports alarms allowed');

set local request.jwt.claims = '{"sub":"00000000-0000-0000-0000-0000000018b0","role":"authenticated"}';
select is((select count(*) from public.devices where id = '60000000-0000-0000-0000-0000000018a1'),
  0::bigint, 'B cannot read A''s devices');

select * from finish();
rollback;
