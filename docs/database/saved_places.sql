BEGIN;

-- Personal Explore and Scan bookmarks, with an ID-only marker for removals.
CREATE TABLE IF NOT EXISTS public.saved_places (
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  place_id text NOT NULL CHECK (length(place_id) BETWEEN 1 AND 512),
  place jsonb CHECK (
    place IS NULL OR (
      jsonb_typeof(place) = 'object'
      AND (place->>'id' = place_id) IS TRUE
      AND (jsonb_typeof(place->'name') = 'string') IS TRUE
      AND COALESCE(jsonb_typeof(place->'latitude'), 'null') IN ('number', 'null')
      AND COALESCE(jsonb_typeof(place->'longitude'), 'null') IN ('number', 'null')
      AND COALESCE(jsonb_typeof(place->'category'), 'null') IN ('string', 'null')
      AND COALESCE(jsonb_typeof(place->'description'), 'null') IN ('string', 'null')
      AND COALESCE(jsonb_typeof(place->'note'), 'null') IN ('string', 'null')
    )
  ),
  PRIMARY KEY (user_id, place_id)
);

ALTER TABLE public.saved_places ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.saved_places FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON public.saved_places TO authenticated;

DROP POLICY IF EXISTS saved_places_read_own ON public.saved_places;
CREATE POLICY saved_places_read_own ON public.saved_places
  FOR SELECT TO authenticated USING ((SELECT auth.uid()) = user_id);
DROP POLICY IF EXISTS saved_places_insert_own ON public.saved_places;
CREATE POLICY saved_places_insert_own ON public.saved_places
  FOR INSERT TO authenticated WITH CHECK ((SELECT auth.uid()) = user_id);
DROP POLICY IF EXISTS saved_places_update_own ON public.saved_places;
CREATE POLICY saved_places_update_own ON public.saved_places
  FOR UPDATE TO authenticated USING ((SELECT auth.uid()) = user_id)
  WITH CHECK ((SELECT auth.uid()) = user_id);

COMMIT;
