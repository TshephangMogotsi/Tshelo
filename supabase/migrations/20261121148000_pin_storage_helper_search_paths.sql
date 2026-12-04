-- Use the same trusted schema order as the existing fund and event predicates.
-- Keep the function bodies and the privileges used by storage policies.
ALTER FUNCTION public.has_fund_permission(uuid, text)
  SET search_path TO pg_catalog, public, pg_temp;
ALTER FUNCTION public.has_linked_event_fund_permission(uuid, text)
  SET search_path TO pg_catalog, public, pg_temp;
ALTER FUNCTION public.can_view_event_files(uuid)
  SET search_path TO pg_catalog, public, pg_temp;
ALTER FUNCTION public.can_manage_event_files(uuid)
  SET search_path TO pg_catalog, public, pg_temp;
ALTER FUNCTION public.event_file_storage_access(text, text)
  SET search_path TO pg_catalog, public, pg_temp;
