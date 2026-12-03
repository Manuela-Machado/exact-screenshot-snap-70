DROP POLICY IF EXISTS "Public can read app settings" ON public.app_settings;
CREATE POLICY "Public can read public app settings" ON public.app_settings FOR SELECT TO anon, authenticated USING (chave = 'tarifa_municipal');

DROP POLICY IF EXISTS "Public can read feedback messages" ON public.feedback_messages;
CREATE POLICY "Public can read feedback messages of existing categories" ON public.feedback_messages FOR SELECT TO anon, authenticated USING (EXISTS (SELECT 1 FROM public.feedback_categories c WHERE c.id = feedback_messages.category_id));

DROP POLICY IF EXISTS "Public can read geocode cache" ON public.geocode_cache;
CREATE POLICY "Public can read valid geocode cache" ON public.geocode_cache FOR SELECT TO anon, authenticated USING (char_length(query) BETWEEN 1 AND 240 AND lat BETWEEN -90 AND 90 AND lng BETWEEN -180 AND 180);

DROP POLICY IF EXISTS "Public can read route cache" ON public.route_cache;
CREATE POLICY "Public can read valid route cache" ON public.route_cache FOR SELECT TO anon, authenticated USING (char_length(cache_key) BETWEEN 1 AND 160 AND (geometry ->> 'type') = 'LineString');