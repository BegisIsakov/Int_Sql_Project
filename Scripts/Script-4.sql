SELECT current_database(), current_schema();

SELECT table_schema, table_name
FROM information_schema.views
WHERE table_name = 'cohort_analysis';