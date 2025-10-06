SELECT id, title FROM "episodes" WHERE (id % 6) = 0 OR (id % 4) = 0;
