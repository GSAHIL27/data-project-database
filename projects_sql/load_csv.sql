ipl_db=# \copy matches(id, season, city, date, team1, team2, toss_winner, toss_decision, result, dl_applied, winner, win_by_runs, win_by_wickets, player_of_match, venue, umpire1, umpire2, umpire3) FROM '/home/sahil/Documents/matches.csv' DELIMITER ',' CSV HEADER;
COPY 636
ipl_db=# \copy deliveries(match_id, inning, batting_team, bowling_team, over, ball, batsman, non_striker, bowler, is_super_over, wide_runs, bye_runs, legbye_runs, noball_runs, penalty_runs, batsman_runs, extra_runs, total_runs, player_dismissed, dismissal_kind, fielder) FROM '/home/sahil/Documents/deliveries.csv' DELIMITER ',' CSV HEADER;
COPY 150460
