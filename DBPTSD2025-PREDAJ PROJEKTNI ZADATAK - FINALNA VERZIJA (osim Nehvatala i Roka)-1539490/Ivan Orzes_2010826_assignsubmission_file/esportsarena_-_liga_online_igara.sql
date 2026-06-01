

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Database: `esportsarena - liga online igara`
--


--
-- Table structure for table `achievement`
--

CREATE TABLE `achievement` (
  `achievementID` int(11) NOT NULL,
  `playerID` int(11) DEFAULT NULL,
  `achievementName` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `badge` varchar(100) DEFAULT NULL,
  `unlockedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `game`
--

CREATE TABLE `game` (
  `gameID` int(11) NOT NULL,
  `gameName` varchar(100) NOT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `publisher` varchar(100) DEFAULT NULL,
  `developer` varchar(100) DEFAULT NULL,
  `releaseDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `league`
--

CREATE TABLE `league` (
  `leagueID` int(11) NOT NULL,
  `leagueName` varchar(100) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `season` varchar(20) DEFAULT NULL,
  `startDate` date DEFAULT NULL,
  `endDate` date DEFAULT NULL,
  `maxTeams` int(11) DEFAULT NULL,
  `format` varchar(50) DEFAULT NULL,
  `rules` text DEFAULT NULL,
  `createdAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `match_participant`
--

CREATE TABLE `match_participant` (
  `participantID` int(11) NOT NULL,
  `matchID` int(11) DEFAULT NULL,
  `playerID` int(11) DEFAULT NULL,
  `teamID` int(11) DEFAULT NULL,
  `killCount` int(11) DEFAULT 0,
  `deathCount` int(11) DEFAULT 0,
  `assistCount` int(11) DEFAULT 0,
  `averageScore` double DEFAULT 0,
  `role` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `match_table`
--

CREATE TABLE `match_table` (
  `matchID` int(11) NOT NULL,
  `team1ID` int(11) DEFAULT NULL,
  `team2ID` int(11) DEFAULT NULL,
  `tournamentID` int(11) DEFAULT NULL,
  `matchDate` datetime DEFAULT NULL,
  `stage` varchar(50) DEFAULT NULL,
  `team1Score` int(11) DEFAULT 0,
  `team2Score` int(11) DEFAULT 0,
  `winnerTeamID` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `match_timeline`
--

CREATE TABLE `match_timeline` (
  `timelineID` int(11) NOT NULL,
  `matchID` int(11) DEFAULT NULL,
  `eventTime` time DEFAULT NULL,
  `eventType` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `mvpPlayerID` int(11) DEFAULT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `playerID` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `fullName` varchar(100) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `avatarURL` varchar(255) DEFAULT NULL,
  `rank_name` varchar(50) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `createdAt` datetime DEFAULT current_timestamp(),
  `lastLogin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `season_stats`
--

CREATE TABLE `season_stats` (
  `statsID` int(11) NOT NULL,
  `teamID` int(11) DEFAULT NULL,
  `season` varchar(20) DEFAULT NULL,
  `matchesPlayed` int(11) DEFAULT 0,
  `wins` int(11) DEFAULT 0,
  `losses` int(11) DEFAULT 0,
  `winRate` decimal(5,2) DEFAULT 0.00,
  `ranking` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `teamID` int(11) NOT NULL,
  `teamName` varchar(100) NOT NULL,
  `teamTag` varchar(10) NOT NULL,
  `logoURL` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `leaderID` int(11) DEFAULT NULL,
  `foundedDate` date DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `winCount` int(11) DEFAULT 0,
  `lossCount` int(11) DEFAULT 0,
  `createdAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tournament`
--

CREATE TABLE `tournament` (
  `tournamentID` int(11) NOT NULL,
  `tournamentName` varchar(100) NOT NULL,
  `gameID` int(11) DEFAULT NULL,
  `startDate` date DEFAULT NULL,
  `endDate` date DEFAULT NULL,
  `format` varchar(50) DEFAULT NULL,
  `prizePool` decimal(10,2) DEFAULT NULL,
  `rules` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `achievement`
--
ALTER TABLE `achievement`
  ADD PRIMARY KEY (`achievementID`),
  ADD KEY `playerID` (`playerID`);

--
-- Indexes for table `game`
--
ALTER TABLE `game`
  ADD PRIMARY KEY (`gameID`),
  ADD UNIQUE KEY `gameName` (`gameName`);

--
-- Indexes for table `league`
--
ALTER TABLE `league`
  ADD PRIMARY KEY (`leagueID`),
  ADD UNIQUE KEY `leagueName` (`leagueName`);

--
-- Indexes for table `match_participant`
--
ALTER TABLE `match_participant`
  ADD PRIMARY KEY (`participantID`),
  ADD KEY `matchID` (`matchID`),
  ADD KEY `playerID` (`playerID`),
  ADD KEY `teamID` (`teamID`);

--
-- Indexes for table `match_table`
--
ALTER TABLE `match_table`
  ADD PRIMARY KEY (`matchID`),
  ADD KEY `team1ID` (`team1ID`),
  ADD KEY `team2ID` (`team2ID`),
  ADD KEY `tournamentID` (`tournamentID`),
  ADD KEY `winnerTeamID` (`winnerTeamID`);

--
-- Indexes for table `match_timeline`
--
ALTER TABLE `match_timeline`
  ADD PRIMARY KEY (`timelineID`),
  ADD KEY `matchID` (`matchID`),
  ADD KEY `mvpPlayerID` (`mvpPlayerID`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`playerID`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `season_stats`
--
ALTER TABLE `season_stats`
  ADD PRIMARY KEY (`statsID`),
  ADD KEY `teamID` (`teamID`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`teamID`),
  ADD UNIQUE KEY `teamName` (`teamName`),
  ADD UNIQUE KEY `teamTag` (`teamTag`),
  ADD KEY `leaderID` (`leaderID`);

--
-- Indexes for table `tournament`
--
ALTER TABLE `tournament`
  ADD PRIMARY KEY (`tournamentID`),
  ADD UNIQUE KEY `tournamentName` (`tournamentName`),
  ADD KEY `gameID` (`gameID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `achievement`
--
ALTER TABLE `achievement`
  MODIFY `achievementID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `game`
--
ALTER TABLE `game`
  MODIFY `gameID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `league`
--
ALTER TABLE `league`
  MODIFY `leagueID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `match_participant`
--
ALTER TABLE `match_participant`
  MODIFY `participantID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `match_table`
--
ALTER TABLE `match_table`
  MODIFY `matchID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `match_timeline`
--
ALTER TABLE `match_timeline`
  MODIFY `timelineID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `playerID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `season_stats`
--
ALTER TABLE `season_stats`
  MODIFY `statsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `teamID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tournament`
--
ALTER TABLE `tournament`
  MODIFY `tournamentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `achievement`
--
ALTER TABLE `achievement`
  ADD CONSTRAINT `achievement_ibfk_1` FOREIGN KEY (`playerID`) REFERENCES `player` (`playerID`) ON DELETE CASCADE;

--
-- Constraints for table `match_participant`
--
ALTER TABLE `match_participant`
  ADD CONSTRAINT `match_participant_ibfk_1` FOREIGN KEY (`matchID`) REFERENCES `match_table` (`matchID`) ON DELETE CASCADE,
  ADD CONSTRAINT `match_participant_ibfk_2` FOREIGN KEY (`playerID`) REFERENCES `player` (`playerID`) ON DELETE CASCADE,
  ADD CONSTRAINT `match_participant_ibfk_3` FOREIGN KEY (`teamID`) REFERENCES `team` (`teamID`) ON DELETE CASCADE;

--
-- Constraints for table `match_table`
--
ALTER TABLE `match_table`
  ADD CONSTRAINT `match_table_ibfk_1` FOREIGN KEY (`team1ID`) REFERENCES `team` (`teamID`) ON DELETE SET NULL,
  ADD CONSTRAINT `match_table_ibfk_2` FOREIGN KEY (`team2ID`) REFERENCES `team` (`teamID`) ON DELETE SET NULL,
  ADD CONSTRAINT `match_table_ibfk_3` FOREIGN KEY (`tournamentID`) REFERENCES `tournament` (`tournamentID`) ON DELETE SET NULL,
  ADD CONSTRAINT `match_table_ibfk_4` FOREIGN KEY (`winnerTeamID`) REFERENCES `team` (`teamID`) ON DELETE SET NULL;

--
-- Constraints for table `match_timeline`
--
ALTER TABLE `match_timeline`
  ADD CONSTRAINT `match_timeline_ibfk_1` FOREIGN KEY (`matchID`) REFERENCES `match_table` (`matchID`) ON DELETE CASCADE,
  ADD CONSTRAINT `match_timeline_ibfk_2` FOREIGN KEY (`mvpPlayerID`) REFERENCES `player` (`playerID`) ON DELETE SET NULL;

--
-- Constraints for table `season_stats`
--
ALTER TABLE `season_stats`
  ADD CONSTRAINT `season_stats_ibfk_1` FOREIGN KEY (`teamID`) REFERENCES `team` (`teamID`) ON DELETE CASCADE;

--
-- Constraints for table `team`
--
ALTER TABLE `team`
  ADD CONSTRAINT `team_ibfk_1` FOREIGN KEY (`leaderID`) REFERENCES `player` (`playerID`) ON DELETE SET NULL;

--
-- Constraints for table `tournament`
--
ALTER TABLE `tournament`
  ADD CONSTRAINT `tournament_ibfk_1` FOREIGN KEY (`gameID`) REFERENCES `game` (`gameID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
