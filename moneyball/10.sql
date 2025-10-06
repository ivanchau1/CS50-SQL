SELECT
    p.first_name,
    p.last_name,
    s.salary,
    perform.year,
    perform.HR
FROM performances perform
JOIN salaries s, players p
ON
perform.player_id = p.id AND
perform.year = s.year AND
s.player_id = p.id
ORDER BY
    p.id ASC,
    perform.year DESC,
    perform.HR DESC,
    s.salary DESC

