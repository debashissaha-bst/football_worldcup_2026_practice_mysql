-- ====================================================
-- Football World Cup SQL Practice Database
-- Database: MySQL

-- =====================================================
-- SECTION 1: CREATE DATABASE
-- =====================================================

DROP DATABASE IF EXISTS worldcup_db;

CREATE DATABASE worldcup_db;

USE worldcup_db;


-- ====================================================
-- SECTION 2: CREATE TABLES
-- ====================================================

-- Teams table
CREATE TABLE teams (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(10) NOT NULL,
    group_name VARCHAR(10) NOT NULL
);


-- Players table
CREATE TABLE players (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100) NOT NULL,
    team_id INT NOT NULL,
    position_name VARCHAR(50) NOT NULL,
    jersey_no INT NOT NULL,

    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);


-- Matches table
CREATE TABLE matches (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    match_date DATE NOT NULL,
    home_team_id INT NOT NULL,
    away_team_id INT NOT NULL,
    home_score INT DEFAULT 0,
    away_score INT DEFAULT 0,
    stage VARCHAR(50) NOT NULL,
    venue VARCHAR(100) NOT NULL,

    FOREIGN KEY (home_team_id) REFERENCES teams(team_id),
    FOREIGN KEY (away_team_id) REFERENCES teams(team_id)
);


-- Goals table
CREATE TABLE goals (
    goal_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    goal_minute INT NOT NULL,
    goal_type VARCHAR(50) DEFAULT 'Normal',

    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);


-- Cards table
CREATE TABLE cards (
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    card_minute INT NOT NULL,
    card_type VARCHAR(20) NOT NULL,

    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);


-- ===================================================
-- SECTION 3: INSERT SAMPLE DATA
-- =========================================================

-- Insert teams
INSERT INTO teams (team_name, country_code, group_name)
VALUES
('Argentina', 'ARG', 'A'),
('Brazil', 'BRA', 'A'),
('France', 'FRA', 'B'),
('Germany', 'GER', 'B'),
('England', 'ENG', 'C'),
('Spain', 'ESP', 'C'),
('Portugal', 'POR', 'D'),
('Netherlands', 'NED', 'D');


-- Insert players
INSERT INTO players (player_name, team_id, position_name, jersey_no)
VALUES
('Lionel Messi', 1, 'Forward', 10),
('Julian Alvarez', 1, 'Forward', 9),
('Emiliano Martinez', 1, 'Goalkeeper', 23),

('Neymar Jr', 2, 'Forward', 10),
('Vinicius Jr', 2, 'Forward', 7),
('Alisson Becker', 2, 'Goalkeeper', 1),

('Kylian Mbappe', 3, 'Forward', 10),
('Antoine Griezmann', 3, 'Midfielder', 7),
('Mike Maignan', 3, 'Goalkeeper', 16),

('Jamal Musiala', 4, 'Midfielder', 10),
('Kai Havertz', 4, 'Forward', 7),
('Manuel Neuer', 4, 'Goalkeeper', 1),

('Harry Kane', 5, 'Forward', 9),
('Jude Bellingham', 5, 'Midfielder', 10),
('Jordan Pickford', 5, 'Goalkeeper', 1),

('Alvaro Morata', 6, 'Forward', 7),
('Pedri', 6, 'Midfielder', 8),
('Unai Simon', 6, 'Goalkeeper', 23),

('Cristiano Ronaldo', 7, 'Forward', 7),
('Bruno Fernandes', 7, 'Midfielder', 8),
('Diogo Costa', 7, 'Goalkeeper', 22),

('Memphis Depay', 8, 'Forward', 10),
('Virgil van Dijk', 8, 'Defender', 4),
('Bart Verbruggen', 8, 'Goalkeeper', 1);


-- Insert matches
INSERT INTO matches 
(match_date, home_team_id, away_team_id, home_score, away_score, stage, venue)
VALUES
('2026-07-01', 1, 2, 2, 1, 'Group Stage', 'New York Stadium'),
('2026-07-02', 3, 4, 3, 0, 'Group Stage', 'Dallas Stadium'),
('2026-07-03', 5, 6, 1, 1, 'Group Stage', 'Miami Stadium'),
('2026-07-04', 7, 8, 2, 2, 'Group Stage', 'Los Angeles Stadium'),
('2026-07-05', 1, 3, 2, 2, 'Round of 16', 'Atlanta Stadium'),
('2026-07-06', 2, 5, 1, 3, 'Round of 16', 'Chicago Stadium'),
('2026-07-07', 6, 7, 0, 2, 'Quarter Final', 'Houston Stadium'),
('2026-07-08', 4, 8, 1, 2, 'Quarter Final', 'Seattle Stadium');


-- Insert goals
INSERT INTO goals (match_id, player_id, goal_minute, goal_type)
VALUES
(1, 1, 23, 'Normal'),
(1, 2, 67, 'Normal'),
(1, 4, 75, 'Penalty'),

(2, 7, 12, 'Normal'),
(2, 7, 55, 'Normal'),
(2, 8, 80, 'Normal'),

(3, 13, 40, 'Penalty'),
(3, 16, 70, 'Normal'),

(4, 19, 20, 'Normal'),
(4, 20, 60, 'Normal'),
(4, 22, 72, 'Normal'),
(4, 23, 88, 'Header'),

(5, 1, 18, 'Free Kick'),
(5, 7, 61, 'Normal'),
(5, 2, 88, 'Normal'),
(5, 7, 90, 'Penalty'),

(6, 5, 30, 'Normal'),
(6, 13, 44, 'Penalty'),
(6, 14, 69, 'Normal'),
(6, 13, 85, 'Normal'),

(7, 19, 35, 'Normal'),
(7, 20, 76, 'Normal'),

(8, 10, 22, 'Normal'),
(8, 22, 51, 'Normal'),
(8, 23, 79, 'Header');


-- Insert cards
INSERT INTO cards (match_id, player_id, card_minute, card_type)
VALUES
(1, 5, 35, 'Yellow'),
(1, 2, 81, 'Yellow'),
(2, 10, 45, 'Yellow'),
(3, 14, 60, 'Yellow'),
(4, 23, 70, 'Yellow'),
(5, 8, 77, 'Yellow'),
(6, 4, 50, 'Yellow'),
(6, 6, 89, 'Red'),
(7, 17, 66, 'Yellow'),
(8, 11, 74, 'Yellow');


-- =================================================
-- SECTION 4: BASIC SELECT QUERIES
-- ==================================================

-- 1. Show all teams
SELECT *
FROM teams;


-- 2. Show all players
SELECT *
FROM players;


-- 3. Show all matches
SELECT *
FROM matches;


-- 4. Show only team names and country codes
SELECT team_name, country_code
FROM teams;


-- 5. Show players who are forwards
SELECT player_name, position_name
FROM players
WHERE position_name = 'Forward';


-- 6. Show teams from Group A
SELECT *
FROM teams
WHERE group_name = 'A';


-- 7. Show matches from Group Stage
SELECT *
FROM matches
WHERE stage = 'Group Stage';


-- 8. Show matches ordered by date
SELECT *
FROM matches
ORDER BY match_date ASC;


-- =================================================
-- SECTION 5: FILTERING PRACTICE
-- =================================================

-- 9. Find players with jersey number 10
SELECT player_name, jersey_no
FROM players
WHERE jersey_no = 10;


-- 10. Find matches where home team scored more than 1 goal
SELECT *
FROM matches
WHERE home_score > 1;


-- 11. Find matches with total goals more than 3
SELECT 
    match_id,
    home_score,
    away_score,
    (home_score + away_score) AS total_goals
FROM matches
WHERE (home_score + away_score) > 3;


-- 12. Find goals scored after 70 minutes
SELECT *
FROM goals
WHERE goal_minute > 70;


-- 13. Find yellow cards only
SELECT *
FROM cards
WHERE card_type = 'Yellow';


-- 14. Find red cards only
SELECT *
FROM cards
WHERE card_type = 'Red';


-- ================================================
-- SECTION 6: JOIN QUERIES
-- =================================================

-- 15. Show players with team names
SELECT 
    p.player_name,
    t.team_name,
    p.position_name,
    p.jersey_no
FROM players p
JOIN teams t
ON p.team_id = t.team_id;


-- 16. Show matches with home and away team names
SELECT 
    m.match_id,
    m.match_date,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score,
    m.stage,
    m.venue
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id;


-- 17. Show all goals with player and team names
SELECT 
    g.goal_id,
    p.player_name,
    t.team_name,
    g.goal_minute,
    g.goal_type
FROM goals g
JOIN players p
ON g.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
ORDER BY g.goal_minute;


-- 18. Show goals with match details
SELECT 
    p.player_name,
    t.team_name,
    g.goal_minute,
    g.goal_type,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score
FROM goals g
JOIN players p
ON g.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
JOIN matches m
ON g.match_id = m.match_id
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id
ORDER BY g.match_id, g.goal_minute;


-- 19. Show cards with player and team names
SELECT 
    c.card_id,
    p.player_name,
    t.team_name,
    c.card_minute,
    c.card_type
FROM cards c
JOIN players p
ON c.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
ORDER BY c.card_minute;


-- ===================================================
-- SECTION 7: AGGREGATE FUNCTIONS
-- ===================================================

-- 20. Count total teams
SELECT COUNT(*) AS total_teams
FROM teams;


-- 21. Count total players
SELECT COUNT(*) AS total_players
FROM players;


-- 22. Count total matches
SELECT COUNT(*) AS total_matches
FROM matches;


-- 23. Count total goals
SELECT COUNT(*) AS total_goals
FROM goals;


-- 24. Find earliest match date
SELECT MIN(match_date) AS first_match_date
FROM matches;


-- 25. Find latest match date
SELECT MAX(match_date) AS last_match_date
FROM matches;


-- 26. Average goals per match
SELECT 
    AVG(home_score + away_score) AS average_goals_per_match
FROM matches;


-- ===============================================
-- SECTION 8: GROUP BY QUERIES
-- ===============================================

-- 27. Count players by team
SELECT 
    t.team_name,
    COUNT(p.player_id) AS total_players
FROM teams t
LEFT JOIN players p
ON t.team_id = p.team_id
GROUP BY t.team_name
ORDER BY total_players DESC;


-- 28. Count goals by player
SELECT 
    p.player_name,
    t.team_name,
    COUNT(g.goal_id) AS total_goals
FROM goals g
JOIN players p
ON g.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
GROUP BY p.player_name, t.team_name
ORDER BY total_goals DESC;


-- 29. Count goals by team
SELECT 
    t.team_name,
    COUNT(g.goal_id) AS total_goals
FROM goals g
JOIN players p
ON g.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_goals DESC;


-- 30. Count cards by team
SELECT 
    t.team_name,
    COUNT(c.card_id) AS total_cards
FROM cards c
JOIN players p
ON c.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_cards DESC;


-- 31. Count goals by goal type
SELECT 
    goal_type,
    COUNT(*) AS total_goals
FROM goals
GROUP BY goal_type
ORDER BY total_goals DESC;


-- =================================================
-- SECTION 9: HAVING QUERIES
-- =================================================

-- 32. Show players who scored more than 1 goal
SELECT 
    p.player_name,
    COUNT(g.goal_id) AS total_goals
FROM goals g
JOIN players p
ON g.player_id = p.player_id
GROUP BY p.player_name
HAVING COUNT(g.goal_id) > 1
ORDER BY total_goals DESC;


-- 33. Show teams with more than 3 goals
SELECT 
    t.team_name,
    COUNT(g.goal_id) AS total_goals
FROM goals g
JOIN players p
ON g.player_id = p.player_id
JOIN teams t
ON p.team_id = t.team_id
GROUP BY t.team_name
HAVING COUNT(g.goal_id) > 3
ORDER BY total_goals DESC;


-- ==================================================
-- SECTION 10: CASE STATEMENT
-- ==================================================

-- 34. Show match result: Home Win, Away Win, or Draw
SELECT 
    m.match_id,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score,
    CASE
        WHEN m.home_score > m.away_score THEN 'Home Win'
        WHEN m.away_score > m.home_score THEN 'Away Win'
        ELSE 'Draw'
    END AS match_result
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id;


-- 35. Show winning team name
SELECT 
    m.match_id,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score,
    CASE
        WHEN m.home_score > m.away_score THEN home.team_name
        WHEN m.away_score > m.home_score THEN away.team_name
        ELSE 'Draw'
    END AS winner
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id;


-- ==================================================
-- SECTION 11: SUBQUERY PRACTICE
-- ==================================================

-- 36. Find players who scored at least one goal
SELECT player_name
FROM players
WHERE player_id IN (
    SELECT player_id
    FROM goals
);


-- 37. Find players who did not score any goal
SELECT player_name
FROM players
WHERE player_id NOT IN (
    SELECT player_id
    FROM goals
);


-- 38. Find matches with above-average total goals
SELECT 
    match_id,
    home_score,
    away_score,
    (home_score + away_score) AS total_goals
FROM matches
WHERE (home_score + away_score) > (
    SELECT AVG(home_score + away_score)
    FROM matches
);


-- ================================================
-- SECTION 12: POINTS TABLE / STANDINGS
-- ================================================

-- 39. Simple points table
-- Win = 3 points, Draw = 1 point, Loss = 0 point

SELECT 
    team_name,
    SUM(matches_played) AS matches_played,
    SUM(wins) AS wins,
    SUM(draws) AS draws,
    SUM(losses) AS losses,
    SUM(goals_for) AS goals_for,
    SUM(goals_against) AS goals_against,
    SUM(goals_for - goals_against) AS goal_difference,
    SUM(points) AS total_points
FROM (
    SELECT 
        home.team_name,
        1 AS matches_played,
        CASE WHEN m.home_score > m.away_score THEN 1 ELSE 0 END AS wins,
        CASE WHEN m.home_score = m.away_score THEN 1 ELSE 0 END AS draws,
        CASE WHEN m.home_score < m.away_score THEN 1 ELSE 0 END AS losses,
        m.home_score AS goals_for,
        m.away_score AS goals_against,
        CASE
            WHEN m.home_score > m.away_score THEN 3
            WHEN m.home_score = m.away_score THEN 1
            ELSE 0
        END AS points
    FROM matches m
    JOIN teams home
    ON m.home_team_id = home.team_id

    UNION ALL

    SELECT 
        away.team_name,
        1 AS matches_played,
        CASE WHEN m.away_score > m.home_score THEN 1 ELSE 0 END AS wins,
        CASE WHEN m.away_score = m.home_score THEN 1 ELSE 0 END AS draws,
        CASE WHEN m.away_score < m.home_score THEN 1 ELSE 0 END AS losses,
        m.away_score AS goals_for,
        m.home_score AS goals_against,
        CASE
            WHEN m.away_score > m.home_score THEN 3
            WHEN m.away_score = m.home_score THEN 1
            ELSE 0
        END AS points
    FROM matches m
    JOIN teams away
    ON m.away_team_id = away.team_id
) AS standings
GROUP BY team_name
ORDER BY total_points DESC, goal_difference DESC, goals_for DESC;


-- ================================================
-- SECTION 13: COMMON TABLE EXPRESSION 
-- =================================================

-- 40. Top goal scorers using CTE
WITH goal_count AS (
    SELECT 
        p.player_name,
        t.team_name,
        COUNT(g.goal_id) AS total_goals
    FROM goals g
    JOIN players p
    ON g.player_id = p.player_id
    JOIN teams t
    ON p.team_id = t.team_id
    GROUP BY p.player_name, t.team_name
)
SELECT *
FROM goal_count
ORDER BY total_goals DESC;


-- ==============================================
-- SECTION 14: WINDOW FUNCTIONS
-- ==============================================

-- 41. Rank players by total goals
WITH player_goals AS (
    SELECT 
        p.player_name,
        t.team_name,
        COUNT(g.goal_id) AS total_goals
    FROM goals g
    JOIN players p
    ON g.player_id = p.player_id
    JOIN teams t
    ON p.team_id = t.team_id
    GROUP BY p.player_name, t.team_name
)
SELECT 
    player_name,
    team_name,
    total_goals,
    RANK() OVER (ORDER BY total_goals DESC) AS goal_rank
FROM player_goals;


-- 42. Rank players inside each team by goals
WITH player_goals AS (
    SELECT 
        p.player_name,
        t.team_name,
        COUNT(g.goal_id) AS total_goals
    FROM players p
    JOIN teams t
    ON p.team_id = t.team_id
    LEFT JOIN goals g
    ON p.player_id = g.player_id
    GROUP BY p.player_name, t.team_name
)
SELECT 
    player_name,
    team_name,
    total_goals,
    RANK() OVER (
        PARTITION BY team_name
        ORDER BY total_goals DESC
    ) AS team_goal_rank
FROM player_goals;


-- ================================================
-- SECTION 15: VIEW
-- ================================================

-- 43. Create a view for match details
CREATE VIEW match_details AS
SELECT 
    m.match_id,
    m.match_date,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score,
    m.stage,
    m.venue
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id;


-- 44. Use the view
SELECT *
FROM match_details;


-- ============================================
-- SECTION 16: INDEX
-- ============================================

-- 45. Create indexes for faster searching
CREATE INDEX idx_player_name
ON players(player_name);

CREATE INDEX idx_team_name
ON teams(team_name);

CREATE INDEX idx_match_date
ON matches(match_date);


-- ================================================
-- SECTION 17: UPDATE AND DELETE PRACTICE
-- ================================================

-- 46. Update a player's position
UPDATE players
SET position_name = 'Attacking Midfielder'
WHERE player_name = 'Antoine Griezmann';


-- 47. Check updated player
SELECT *
FROM players
WHERE player_name = 'Antoine Griezmann';


-- ========================================
-- SECTION 18: PRACTICE
-- ========================================

-- Q1. Show all goalkeepers
SELECT player_name, team_id, position_name
FROM players
WHERE position_name = 'Goalkeeper';


-- Q2. Show all matches played in Los Angeles Stadium
SELECT *
FROM matches
WHERE venue = 'Los Angeles Stadium';


-- Q3. Show all goals scored by Lionel Messi
SELECT 
    p.player_name,
    g.goal_minute,
    g.goal_type
FROM goals g
JOIN players p
ON g.player_id = p.player_id
WHERE p.player_name = 'Lionel Messi';


-- Q4. Show all matches where Brazil played
SELECT 
    m.match_date,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id
WHERE home.team_name = 'Brazil'
   OR away.team_name = 'Brazil';


-- Q5. Show total goals in each match
SELECT 
    m.match_id,
    home.team_name AS home_team,
    away.team_name AS away_team,
    m.home_score,
    m.away_score,
    (m.home_score + m.away_score) AS total_goals
FROM matches m
JOIN teams home
ON m.home_team_id = home.team_id
JOIN teams away
ON m.away_team_id = away.team_id
ORDER BY total_goals DESC;


-- ============================================
-- END
-- ============================================