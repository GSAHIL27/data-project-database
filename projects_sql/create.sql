sahil@sahil-laptop:~$ sudo -u postgres psql
psql (16.10 (Ubuntu 16.10-0ubuntu0.24.04.1))
Type "help" for help.

postgres=# CREATE DATABASE ipl_db OWNER sahilgosain;
ERROR:  database "ipl_db" already exists
postgres=# sudo -u postgres psql
postgres-# \du sahilgosain
                  List of roles
  Role name  |            Attributes             
-------------+-----------------------------------
 sahilgosain | Superuser, Create role, Create DB


 ipl_db=# CREATE TABLE matches (
    id INTEGER PRIMARY KEY,
    season INTEGER,
    city VARCHAR(100),
    date DATE,
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(10),
    result VARCHAR(20),
    dl_applied INTEGER,
    winner VARCHAR(100),
    win_by_runs INTEGER,
    win_by_wickets INTEGER,
    player_of_match VARCHAR(100),
    venue VARCHAR(200),
    umpire1 VARCHAR(100),
    umpire2 VARCHAR(100),
    umpire3 VARCHAR(100)
);
CREATE TABLE
ipl_db=# CREATE TABLE deliveries (
    match_id INTEGER,
    inning INTEGER,
    batting_team VARCHAR(100),
    bowling_team VARCHAR(100),
    over INTEGER,
    ball INTEGER,
    batsman VARCHAR(100),
    non_striker VARCHAR(100),
    bowler VARCHAR(100),
    is_super_over INTEGER,
    wide_runs INTEGER,
    bye_runs INTEGER,
    legbye_runs INTEGER,
    noball_runs INTEGER,
    penalty_runs INTEGER,
    batsman_runs INTEGER,
    extra_runs INTEGER,
    total_runs INTEGER,
    player_dismissed VARCHAR(100),
    dismissal_kind VARCHAR(50),
    fielder VARCHAR(100),
    FOREIGN KEY (match_id) REFERENCES matches(id)
);
CREATE TABLE

