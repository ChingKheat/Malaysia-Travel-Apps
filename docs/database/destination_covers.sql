-- Shared library objects are published by the backend. Mobile clients only read.
CREATE TABLE IF NOT EXISTS public.destination_covers (
  destination_id text PRIMARY KEY CHECK (destination_id ~ '^[a-z0-9_]+$'),
  name text NOT NULL,
  storage_path text NOT NULL UNIQUE CHECK (storage_path ~ '^malaysia/[a-z0-9_-]+[.]webp$'),
  sha256 text NOT NULL CHECK (sha256 ~ '^[0-9a-f]{64}$'),
  source_url text NOT NULL,
  photographer text NOT NULL,
  license text NOT NULL,
  license_url text NOT NULL,
  attribution text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
ALTER TABLE public.destination_covers ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.destination_covers FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.destination_covers TO anon, authenticated;
GRANT ALL ON public.destination_covers TO service_role;
DROP POLICY IF EXISTS destination_covers_read ON public.destination_covers;
CREATE POLICY destination_covers_read ON public.destination_covers FOR SELECT TO anon, authenticated USING (true);
CREATE OR REPLACE FUNCTION public.touch_destination_cover() RETURNS trigger
LANGUAGE plpgsql SET search_path = '' AS $$
BEGIN NEW.updated_at = now(); RETURN NEW; END; $$;
DROP TRIGGER IF EXISTS destination_cover_updated ON public.destination_covers;
CREATE TRIGGER destination_cover_updated BEFORE UPDATE ON public.destination_covers
FOR EACH ROW EXECUTE FUNCTION public.touch_destination_cover();

INSERT INTO storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
VALUES ('destination-covers','destination-covers',true,2097152,ARRAY['image/webp']),
       ('trip-covers','trip-covers',false,2097152,ARRAY['image/jpeg','image/png','image/webp'])
ON CONFLICT(id) DO UPDATE SET public=excluded.public,file_size_limit=excluded.file_size_limit,allowed_mime_types=excluded.allowed_mime_types;
DROP POLICY IF EXISTS destination_covers_objects_read ON storage.objects;
CREATE POLICY destination_covers_objects_read ON storage.objects FOR SELECT TO anon, authenticated
USING (bucket_id='destination-covers');
DROP POLICY IF EXISTS trip_covers_read ON storage.objects;
CREATE POLICY trip_covers_read ON storage.objects FOR SELECT TO authenticated
USING (bucket_id='trip-covers' AND (storage.foldername(name))[1]=(select auth.uid())::text);
DROP POLICY IF EXISTS trip_covers_insert ON storage.objects;
CREATE POLICY trip_covers_insert ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id='trip-covers' AND name ~ ('^'||(select auth.uid())::text||'/[0-9a-f]{64}[.](jpg|png|webp)$'));
DROP POLICY IF EXISTS trip_covers_delete ON storage.objects;
CREATE POLICY trip_covers_delete ON storage.objects FOR DELETE TO authenticated
USING (bucket_id='trip-covers' AND (storage.foldername(name))[1]=(select auth.uid())::text);


INSERT INTO public.destination_covers (destination_id, name, storage_path, source_url, photographer, license, license_url, attribution, sha256) VALUES
('kuala_lumpur', 'Kuala Lumpur', 'malaysia/kuala_lumpur.webp', 'https://commons.wikimedia.org/wiki/File:Pasar_Seni_(Central_Market)_exterior,_Kuala_Lumpur_20231114_102911.jpg', 'Wiki Farazi', 'CC0', 'http://creativecommons.org/publicdomain/zero/1.0/deed.en', 'Pasar Seni (Central Market) exterior, Kuala Lumpur 20231114 102911.jpg — Wiki Farazi · CC0 (resized, WebP)', 'e8943e991828ee9aee73a2411366dbb98eb86dfc328746b802c17d22210a97c3'),
('johor_bahru', 'Johor Bahru', 'malaysia/johor_bahru.webp', 'https://commons.wikimedia.org/wiki/File:Masjid_Sultan_Abu_Bakar,_JB_(2025)_-_img_02.jpg', 'Chainwit.', 'CC BY 4.0', 'https://creativecommons.org/licenses/by/4.0', 'Masjid Sultan Abu Bakar, JB (2025) - img 02.jpg — Chainwit. · CC BY 4.0 (resized, WebP)', 'd7dd72b693ed28aac86ea64ae2b9ab2090531ae0ec53a68ee1c6ce4bf5a86897'),
('cameron_highlands', 'Cameron Highlands', 'malaysia/cameron_highlands.webp', 'https://commons.wikimedia.org/wiki/File:BOH_tea_estate,_Cameron_Highlands,_Malaysia.jpg', '© Vyacheslav Argenberg', 'CC BY 4.0', 'https://creativecommons.org/licenses/by/4.0', 'BOH tea estate, Cameron Highlands, Malaysia.jpg — © Vyacheslav Argenberg · CC BY 4.0 (resized, WebP)', '585a46d24c5cbb7872486efccf5a9f8a5e2bbe12154beb294fd87eb5c26239c7'),
('penang', 'Penang', 'malaysia/penang.webp', 'https://commons.wikimedia.org/wiki/File:Beach_Street,_George_Town_01.jpg', 'C.W. Tan (alias PenangLion/gavreauri)', 'CC0', 'http://creativecommons.org/publicdomain/zero/1.0/deed.en', 'Beach Street, George Town 01.jpg — C.W. Tan (alias PenangLion/gavreauri) · CC0 (resized, WebP)', '845f4e68414174c4f5e2759688d32740882b81b8d0e4ff3d0cc82dd12c11acbc'),
('melaka', 'Melaka', 'malaysia/melaka.webp', 'https://commons.wikimedia.org/wiki/File:Christ_Church_Melaka_1753.jpg', 'Quahla', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', 'Christ Church Melaka 1753.jpg — Quahla · CC BY-SA 4.0 (resized, WebP)', '4cd470c7c7386f5dfeda5822bc958c35d0b95195350e0ad67f747a7bf5032933'),
('langkawi', 'Langkawi', 'malaysia/langkawi.webp', 'https://commons.wikimedia.org/wiki/File:Langkawi_Malaysia_Langkawi-Sky-Bridge-01.jpg', 'CEphoto, Uwe Aranas', 'CC BY-SA 3.0', 'https://creativecommons.org/licenses/by-sa/3.0', 'Langkawi Malaysia Langkawi-Sky-Bridge-01.jpg — Photo by CEphoto, Uwe Aranas · CC BY-SA 3.0 (resized, WebP)', '93b02880e1b7b41ef6432345834f710d2621c0dc06ee7e04693d4e560a5d9c8f'),
('genting_highlands', 'Genting Highlands', 'malaysia/genting_highlands.webp', 'https://commons.wikimedia.org/wiki/File:Chin_Swee_Caves_Temple,_Malaysia.jpg', 'Mistervip.wa', 'CC0', 'http://creativecommons.org/publicdomain/zero/1.0/deed.en', 'Chin Swee Caves Temple, Malaysia.jpg — Mistervip.wa · CC0 (resized, WebP)', 'd5d87633491b986c6e099fc47cb9a534f89ac8c6758a54dbb10d4494cb66c94f'),
('ipoh', 'Ipoh', 'malaysia/ipoh.webp', 'https://commons.wikimedia.org/wiki/File:Ipoh_railway_station_2024,_Perak_Malaysia_07.jpg', 'FBilula', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', 'Ipoh railway station 2024, Perak Malaysia 07.jpg — FBilula · CC BY-SA 4.0 (resized, WebP)', 'f50462cbc49f9757044e8b99ecc05d7a2444e4d5616629880a641517f267c8bd'),
('putrajaya', 'Putrajaya', 'malaysia/putrajaya.webp', 'https://commons.wikimedia.org/wiki/File:Putrajaya_Malaysia_Putra-Mosque-09.jpg', 'CEphoto, Uwe Aranas', 'CC BY-SA 3.0', 'https://creativecommons.org/licenses/by-sa/3.0', 'Putrajaya Malaysia Putra-Mosque-09.jpg — Photo by CEphoto, Uwe Aranas · CC BY-SA 3.0 (resized, WebP)', 'e0de86a03cc83aef721f59b56f3d0dc600163e3e8b6fdab5a1b197d519936319'),
('port_dickson', 'Port Dickson', 'malaysia/port_dickson.webp', 'https://commons.wikimedia.org/wiki/File:Saujana_Beach,_Port_Dickson_(3).jpg', 'AyyanD', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', 'Saujana Beach, Port Dickson (3).jpg — AyyanD · CC BY-SA 4.0 (resized, WebP)', '427ee1692701be780afda9d85dab2874e53fbfed3a39357f5b56de70cff37d31'),
('kota_kinabalu', 'Kota Kinabalu', 'malaysia/kota_kinabalu.webp', 'https://commons.wikimedia.org/wiki/File:Kota_Kinabalu_waterfront,_2024_(04).jpg', 'Bahnfrend', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', 'Kota Kinabalu waterfront, 2024 (04).jpg — Bahnfrend · CC BY-SA 4.0 (resized, WebP)', 'aefb83d4cf81f9581355410033d72f2c78c77c4ee72fcfa44734ecf0ae642fbc'),
('kuching', 'Kuching', 'malaysia/kuching.webp', 'https://commons.wikimedia.org/wiki/File:Kuching,_Sarawak_at_dawn.jpg', 'sunriseOdyssey', 'CC BY-SA 2.0', 'https://creativecommons.org/licenses/by-sa/2.0', 'Kuching, Sarawak at dawn.jpg — sunriseOdyssey · CC BY-SA 2.0 (resized, WebP)', '50d086f87fecd7d673c4733224bd2bfa791c25e3b0d76657acffe06a2886ddba'),
('redang_island', 'Redang Island', 'malaysia/redang_island.webp', 'https://commons.wikimedia.org/wiki/File:Pulau_Redang_-_White_sandy_beach.jpg', 'Azreey', 'CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0', 'Pulau Redang - White sandy beach.jpg — Azreey · CC BY-SA 4.0 (resized, WebP)', 'bf3f7a2ba2d694b484bfc4626a692ad5adbff16c50f913382a3f4433648a0c32'),
('tioman_island', 'Tioman Island', 'malaysia/tioman_island.webp', 'https://commons.wikimedia.org/wiki/File:Beach_of_Pulau_Tioman.JPG', 'Singaporean', 'Copyrighted free use', 'https://commons.wikimedia.org/wiki/File:Beach_of_Pulau_Tioman.JPG#Licensing', 'Beach of Pulau Tioman.JPG — Singaporean · Copyrighted free use (resized, WebP)', '0d6b8fbfc1dbd2acf9d56164e132fdf66f9db43a40eb246864378e88878899dd'),
('perhentian_islands', 'Perhentian Islands', 'malaysia/perhentian_islands.webp', 'https://commons.wikimedia.org/wiki/File:Perhentian_Islands,_Malaysia,_Beach.jpg', '© Vyacheslav Argenberg', 'CC BY 4.0', 'https://creativecommons.org/licenses/by/4.0', 'Perhentian Islands, Malaysia, Beach.jpg — © Vyacheslav Argenberg · CC BY 4.0 (resized, WebP)', 'd3eedc553c9fc35bae2090ac57ebf80df5cafbb1200268700084018390dcaa1b')
ON CONFLICT (destination_id) DO NOTHING;
