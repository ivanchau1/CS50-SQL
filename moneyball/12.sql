SELECT first_name, last_name FROM (
    SELECT first_name, last_name, id FROM (
        SELECT players.first_name, players.last_name, players.id AS "id", (salaries.salary/performances.H) AS "Dollars per hit" FROM performances
JOIN salaries, players ON salaries.year = performances.year AND players.id = salaries.player_id AND performances.player_id = players.id
WHERE performances.H > 0 AND performances.year = 2001
ORDER BY "Dollars per hit"
LIMIT 10)

INTERSECT

SELECT first_name, last_name, id FROM (
    SELECT players.first_name, players.last_name, players.id AS "id", (salaries.salary/performances.RBI) AS "Dollars per RBI" FROM performances
JOIN salaries, players ON salaries.year = performances.year AND players.id = salaries.player_id AND performances.player_id = players.id
WHERE performances.RBI > 0 AND performances.year = 2001
ORDER BY "Dollars per RBI"
LIMIT 10))
ORDER BY id ASC


