cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS  
do 
  if [[ $WINNER != winner ]]
  then 
  # get team_id
  WINNER_ID=$($PSQL "SELECT team_id from teams WHERE name='$WINNER'")

    # if team_id not found
    if [[ -z $WINNER_ID ]]
    then

    # insert team
    INSERT_WINNER_ID_RESULT=$($PSQL "INSERT INTO teams (name) VALUES ('$WINNER')")
      if [[ $INSERT_WINNER_ID_RESULT == "INSERT 0 1" ]]
      then
        echo "Inserted into teams, $WINNER"
      fi
    fi
    #get new team_id
    WINNER_ID=$($PSQL "SELECT team_id from teams WHERE name='$WINNER'")
  fi


  if [[ $OPPONENT != opponent ]]
  then 
  # get team_id
  OPPONENT_ID=$($PSQL "SELECT team_id from teams WHERE name='$OPPONENT'")

    # if team_id not found
    if [[ -z $OPPONENT_ID ]]
    then

    # insert team
    INSERT_OPPONENT_ID_RESULT=$($PSQL "INSERT INTO teams (name) VALUES ('$OPPONENT')")
      if [[ $INSERT_OPPONENT_ID_RESULT == "INSERT 0 1" ]]
      then
        echo "Inserted into teams, $OPPONENT"
      fi
    fi
    #get new team_id
    OPPONENT_ID=$($PSQL "SELECT team_id from teams WHERE name='$OPPONENT'")
  fi

  if [[ $YEAR != year ]]
  # insert YEAR ROUND WINNER_ID OPPONENT_ID WINNER_GOALS OPPONENT_GOALS
  INSERT_GAME_DATA_RESULTS=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
     then
      echo "Inserted into games, $YEAR| $ROUND| $WINNER_ID| $OPPONENT_ID| $WINNER_GOALS| $OPPONENT_GOALS"
  fi
  done
