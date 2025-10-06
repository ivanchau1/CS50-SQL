SELECT salary FROM salaries JOIN players, performances ON players.id = salaries.player_id AND players.id = performances.player_id WHERE salaries.year = 2001 ORDER BY HR DESC LIMIT 1;
