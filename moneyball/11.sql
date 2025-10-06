SELECT players.first_name, players.last_name, (salaries.salary/performances.H) AS "Dollars per hit" FROM performances
JOIN salaries, players ON salaries.year = performances.year AND players.id = salaries.player_id AND performances.player_id = players.id
WHERE performances.H > 0 AND performances.year = 2001
ORDER BY "Dollars per hit" ASC, players.first_name, players.last_name
LIMIT 10
