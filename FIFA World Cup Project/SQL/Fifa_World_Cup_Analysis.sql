create database FifaWorldCup;
use FifaWorldCup;
go
alter table dbo.Matches_final
add constraint fk_Matches_Tournaments
foreign key (tournament_id)
references
dbo.Tournaments_cleaned(tournament_id);
alter table dbo.Goals_Final
add constraint fk_Goals_Matches
foreign key (match_id)
references dbo.Matches_Final(match_id);
alter table dbo.Goals_Final
add constraint fk_Goals_Teams
foreign key (team_id)
references dbo.Teams_cleaned(team_id);
 alter table dbo.Goals_Final
 add constraint fk_Goals_Players
 foreign key (player_id)
 references dbo.Players_Final(player_id);

 alter table dbo.Player_Appearances_Final
 add constraint 
 fk_PlayerAppearances_Matches
 foreign key (match_id)
 references dbo.Matches_Final(match_id);

 alter table dbo.Player_Appearances_Final
 add constraint 
 fk_PlayerAppearances_Players
 foreign key (player_id)
 references dbo.Players_Final(player_id);

 alter table dbo.Player_Appearances_Final
 add constraint fk_PlayerAppearances_teams
 foreign key (team_id)
 references dbo.Teams_cleaned(team_id);

 ALTER TABLE dbo.Goals_final
ADD CONSTRAINT FK_Goals_PlayerTeam
FOREIGN KEY (player_team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Matches_final
ADD CONSTRAINT FK_Matches_Stadiums
FOREIGN KEY (stadium_id)
REFERENCES dbo.Stadiums_final(stadium_id);

ALTER TABLE dbo.Matches_final
ADD CONSTRAINT FK_Matches_HomeTeam
FOREIGN KEY (home_team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Matches_final
ADD CONSTRAINT FK_Matches_AwayTeam
FOREIGN KEY (away_team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Participations_cleaned
ADD CONSTRAINT FK_Participations_Tournaments
FOREIGN KEY (tournament_id)
REFERENCES dbo.Tournaments_cleaned(tournament_id);

ALTER TABLE dbo.Participations_cleaned
ADD CONSTRAINT FK_Participations_Teams
FOREIGN KEY (team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Squads_cleaned
ADD CONSTRAINT FK_Squads_Tournaments
FOREIGN KEY (tournament_id)
REFERENCES dbo.Tournaments_cleaned(tournament_id);

ALTER TABLE dbo.Squads_cleaned
ADD CONSTRAINT FK_Squads_Teams
FOREIGN KEY (team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Squads_cleaned
ADD CONSTRAINT FK_Squads_Players
FOREIGN KEY (player_id)
REFERENCES dbo.Players_final(player_id);

ALTER TABLE dbo.Team_Matches_v2
ADD CONSTRAINT FK_TeamMatches_Matches
FOREIGN KEY (match_id)
REFERENCES dbo.Matches_final(match_id);

ALTER TABLE dbo.Team_Matches_v2
ADD CONSTRAINT FK_TeamMatches_Teams
FOREIGN KEY (team_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Team_Matches_v2
ADD CONSTRAINT FK_TeamMatches_Opponent
FOREIGN KEY (opponent_id)
REFERENCES dbo.Teams_cleaned(team_id);

ALTER TABLE dbo.Squads_cleaned
ADD CONSTRAINT PK_Squads
PRIMARY KEY (tournament_id, team_id, player_id);


ALTER TABLE dbo.Team_Matches_v2
ADD CONSTRAINT PK_TeamMatches
PRIMARY KEY (match_id, team_id);

SELECT
    tournament_id,
    year,
    host_country,
    winner,
    count_teams
FROM dbo.Tournaments_cleaned
ORDER BY year;

SELECT
    host_country,
    COUNT(*) AS tournaments_hosted
FROM dbo.Tournaments_cleaned
GROUP BY host_country
ORDER BY tournaments_hosted DESC;

SELECT
    winner,
    COUNT(*) AS titles_won
FROM dbo.Tournaments_cleaned
GROUP BY winner
ORDER BY titles_won DESC;

SELECT
    dbo.Tournaments_cleaned.year,
    COUNT(dbo.Matches_final.match_id) AS number_of_matches
FROM dbo.Tournaments_cleaned
JOIN dbo.Matches_final
    ON dbo.Tournaments_cleaned.tournament_id =
       dbo.Matches_final.tournament_id
GROUP BY dbo.Tournaments_cleaned.year
ORDER BY dbo.Tournaments_cleaned.year;


SELECT
    dbo.Tournaments_cleaned.year,
    COUNT(dbo.Goals_final.goal_id) AS total_goals
FROM dbo.Tournaments_cleaned
JOIN dbo.Matches_final
    ON dbo.Tournaments_cleaned.tournament_id =
       dbo.Matches_final.tournament_id
JOIN dbo.Goals_final
    ON dbo.Matches_final.match_id =
       dbo.Goals_final.match_id
GROUP BY dbo.Tournaments_cleaned.year
ORDER BY dbo.Tournaments_cleaned.year;


SELECT TOP 10
    dbo.Players_final.player_name,
    COUNT(dbo.Goals_final.goal_id) AS total_goals
FROM dbo.Players_final
JOIN dbo.Goals_final
    ON dbo.Players_final.player_id =
       dbo.Goals_final.player_id
GROUP BY dbo.Players_final.player_name
ORDER BY total_goals DESC;


SELECT
    dbo.Tournaments_cleaned.year,
    AVG(CAST(dbo.Matches_final.attendance AS FLOAT))
        AS average_attendance
FROM dbo.Tournaments_cleaned
JOIN dbo.Matches_final
    ON dbo.Tournaments_cleaned.tournament_id =
       dbo.Matches_final.tournament_id
GROUP BY dbo.Tournaments_cleaned.year
ORDER BY dbo.Tournaments_cleaned.year;


SELECT
    dbo.Teams_cleaned.team_name,
    COUNT(*) AS total_wins
FROM dbo.Team_Matches_v2
JOIN dbo.Teams_cleaned
    ON dbo.Team_Matches_v2.team_id =
       dbo.Teams_cleaned.team_id
WHERE dbo.Team_Matches_v2.result = 'Win'
GROUP BY dbo.Teams_cleaned.team_name
ORDER BY total_wins DESC;

SELECT
    dbo.Teams_cleaned.team_name,
    SUM(dbo.Team_Matches_v2.goals_for) AS total_goals
FROM dbo.Team_Matches_v2
JOIN dbo.Teams_cleaned
    ON dbo.Team_Matches_v2.team_id =
       dbo.Teams_cleaned.team_id
GROUP BY dbo.Teams_cleaned.team_name
ORDER BY total_goals DESC;.


SELECT
    dbo.Teams_cleaned.team_name,
    SUM(dbo.Team_Matches_v2.goals_against) AS total_goals_conceded
FROM dbo.Team_Matches_v2
JOIN dbo.Teams_cleaned
    ON dbo.Team_Matches_v2.team_id =
       dbo.Teams_cleaned.team_id
GROUP BY dbo.Teams_cleaned.team_name
ORDER BY total_goals_conceded DESC;


SELECT
    dbo.Stadiums_final.stadium_name,
    COUNT(dbo.Matches_final.match_id) AS total_matches
FROM dbo.Stadiums_final
JOIN dbo.Matches_final
    ON dbo.Stadiums_final.stadium_id =
       dbo.Matches_final.stadium_id
GROUP BY dbo.Stadiums_final.stadium_name
ORDER BY total_matches DESC;


SELECT
    dbo.Tournaments_cleaned.year,
    COUNT(dbo.Participations_cleaned.team_id) AS total_teams
FROM dbo.Tournaments_cleaned
JOIN dbo.Participations_cleaned
    ON dbo.Tournaments_cleaned.tournament_id =
       dbo.Participations_cleaned.tournament_id
GROUP BY dbo.Tournaments_cleaned.year
ORDER BY dbo.Tournaments_cleaned.year;


SELECT
    dbo.Teams_cleaned.team_name,
    COUNT(dbo.Participations_cleaned.tournament_id) AS tournaments_played
FROM dbo.Participations_cleaned
JOIN dbo.Teams_cleaned
    ON dbo.Participations_cleaned.team_id =
       dbo.Teams_cleaned.team_id
GROUP BY dbo.Teams_cleaned.team_name
ORDER BY tournaments_played DESC;


SELECT
    stage_name,
    COUNT(match_id) AS total_matches
FROM dbo.Matches_final
GROUP BY stage_name
ORDER BY total_matches DESC;


SELECT
    dbo.Teams_cleaned.team_name,
    MAX(dbo.Team_Matches_v2.goals_for) AS highest_goals_in_match
FROM dbo.Team_Matches_v2
JOIN dbo.Teams_cleaned
    ON dbo.Team_Matches_v2.team_id =
       dbo.Teams_cleaned.team_id
GROUP BY dbo.Teams_cleaned.team_name
ORDER BY highest_goals_in_match DESC;

SELECT TOP 1
    match_id,
    match_date,
    attendance
FROM dbo.Matches_final
ORDER BY attendance DESC;
