-- Idempotente. Pone cada secuencia de id en el siguiente valor libre (MAX(id) + 1).
-- Hace falta cuando se cargan filas con id explícito (copias, restauraciones, scripts):
-- la secuencia se queda atrás y el siguiente INSERT falla con "llave duplicada".
DO $$
DECLARE r record;
BEGIN
  FOR r IN
    SELECT c.table_name, c.column_name
    FROM information_schema.columns c
    WHERE c.table_schema = 'public' AND c.column_default LIKE 'nextval(%'
  LOOP
    EXECUTE format(
      'SELECT setval(pg_get_serial_sequence(%L, %L), COALESCE((SELECT MAX(%I) FROM public.%I), 0) + 1, false)',
      r.table_name, r.column_name, r.column_name, r.table_name);
  END LOOP;
END $$;
