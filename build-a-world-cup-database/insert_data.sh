#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE TABLE games, teams;")

declare -A TEAM_IDS

get_or_insert_team() {
  local team_name="$1"

  if [[ -n "${TEAM_IDS[$team_name]}" ]]; then
    echo "${TEAM_IDS[$team_name]}"
    return
  fi

  local team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$team_name';")

  if [[ -z $team_id ]]; then
    $PSQL "INSERT INTO teams(name) VALUES('$team_name');" > /dev/null
    team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$team_name';")
  fi

  TEAM_IDS["$team_name"]="$team_id"
  echo "$team_id"
}

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != "year" ]]
  then
    WINNER_ID=$(get_or_insert_team "$WINNER")
    OPPONENT_ID=$(get_or_insert_team "$OPPONENT")

    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS);" > /dev/null
  fi
done