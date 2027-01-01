-- Le cron refresh-covers-nightly échouait chaque nuit depuis sa création
-- (0 réussite sur 265 exécutions au 01/01/2027) :
--   ERROR: unrecognized configuration parameter "app.settings.supabase_url"
-- Les réglages app.settings.* n'existent pas sur ce projet. On reprend la
-- forme du cron render-monthly-wrapped, qui marche : URL en clair et clé
-- service_role lue dans Vault (secret « service_role_key »).

SELECT cron.unschedule('refresh-covers-nightly') WHERE EXISTS (
  SELECT 1 FROM cron.job WHERE jobname = 'refresh-covers-nightly'
);

SELECT cron.schedule(
  'refresh-covers-nightly',
  '0 3 * * *',
  $$
  SELECT
    net.http_post(
      url := 'https://nzbhmshkcwudzydeahrq.supabase.co/functions/v1/refresh-covers',
      headers := jsonb_build_object(
        'Content-Type', 'application/json',
        'Authorization', 'Bearer ' || (SELECT decrypted_secret FROM vault.decrypted_secrets WHERE name = 'service_role_key')
      ),
      body := '{}'::jsonb,
      timeout_milliseconds := 150000
    ) AS request_id;
  $$
);
