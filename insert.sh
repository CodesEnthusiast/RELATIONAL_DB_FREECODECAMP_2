#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

#!/bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# Clear old data
$($PSQL "TRUNCATE TABLE teams, games" > /dev/null)

# Read CSV, skip header
tail -n +2 games.csv | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
  # Insert winner team if not exists
  winner_id=$($PSQL "SELECT team_id FROM teams WHERE name='$winner'")
  if [[ -z $winner_id ]]; then
    $($PSQL "INSERT INTO teams(name) VALUES('$winner')" > /dev/null)
    winner_id=$($PSQL "SELECT team_id FROM teams WHERE name='$winner'")
  fi

  # Insert opponent team if not exists
  opponent_id=$($PSQL "SELECT team_id FROM teams WHERE name='$opponent'")
  if [[ -z $opponent_id ]]; then
    $($PSQL "INSERT INTO teams(name) VALUES('$opponent')" > /dev/null)
    opponent_id=$($PSQL "SELECT team_id FROM teams WHERE name='$opponent'")
  fi

  # Insert game
  $($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($year, '$round', $winner_id, $opponent_id, $winner_goals, $opponent_goals)" > /dev/null)
done
