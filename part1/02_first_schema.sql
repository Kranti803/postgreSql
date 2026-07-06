--db->schema->table-> rows

CREATE SCHEMA IF NOT EXISTS first_schema;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

--query

SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name;





