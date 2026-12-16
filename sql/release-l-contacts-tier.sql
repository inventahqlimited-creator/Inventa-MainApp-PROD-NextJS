-- release-l: contacts.tier now holds the chosen price level's name (e.g. "AUD Price"),
-- so the old Retail/Wholesale/VIP check blocked saving any contact with a custom price level.
-- Applied to PROD and staging on 17 Dec 2026.
alter table public.contacts drop constraint if exists contacts_tier_check;
