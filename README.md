# IPL Data Analysis Project

This project analyzes Indian Premier League (IPL) cricket data (2008–2017) using PostgreSQL. It processes three datasets (`matches.csv`, `deliveries.csv`, `umpire_countries.csv`) to create tables (`matches`, `deliveries`, `umpires`) and runs 21 analytical queries to derive insights like team performance, player stats, and umpire involvement.

## Project Overview

- **Database**: `ipl_db`
- **Tables**:
  - `matches`: Match-level data (636 rows).
  - `deliveries`: Ball-by-ball data (150,460 rows).
  - `umpires`: Umpire nationality data (loaded from `umpire_countries.csv`).
- **Script**: `ipl_analysis.sql` creates tables, loads data, and runs 21 queries.
- **Data Files**: `matches.csv`, `deliveries.csv`, `umpire_countries.csv` (excluded from repository via `.gitignore`).
- **Environment**: Tested on PostgreSQL 16.10, Ubuntu 24.04.

## Prerequisites

- **PostgreSQL**: Version 16.x or compatible.
- **psql**: Command-line tool for PostgreSQL.
- **Git**: For cloning the repository.
- **CSV Files**:
  - `matches.csv`: Match details (e.g., season, teams, winner).
  - `deliveries.csv`: Ball-by-ball records (e.g., batsman, bowler, runs).
  - `umpire_countries.csv`: Umpire names and countries.
- **System**: Linux (e.g., Ubuntu 24.04) with sufficient permissions.
- **Hardware**: 4GB+ RAM recommended for processing `deliveries` (150,460 rows).




## Verify PostgreSQL Installation

psql --version
sudo systemctl status postgresql

## Create Database and User

sudo -u postgres psql -c "CREATE DATABASE ipl_db;"
sudo -u postgres psql -c "CREATE USER sahilgosain WITH PASSWORD 'your_password';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE ipl_db TO sahilgosain;"