-- 6.12.2026: per-couple quotas (400 photos total, 60 photos/day, 300 new items/day)
-- photo_quota_ok() is used by the photos_insert storage policy; items_rate is a BEFORE INSERT trigger on items.
-- Applied as migration "quotas_photos_items". Tested in rolled-back transactions with fake couples.

-- 6.12.2026 (3.21): public.last_active() returns each member's latest auth session refresh; execute granted to service_role only.
-- Used by the hourly remind function at 18:00: after 3+ days away, and only if the partner really added items since, it says so.
