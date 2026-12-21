-- Dans: skill ranks that mania players earn by passing a course, a beatmap made to
-- test one level. Every ladder is a series of courses by one author: 4K Reform by
-- DDMythical, 7K Regular and 7K LN by Jinjin, and 4K LN by _underjoy. LN courses
-- are about long notes.
--
-- A dan is earned with a clear, or granted by staff to a player who proved it
-- elsewhere. A player can have both for the same dan.

CREATE TABLE dans (
  id smallint unsigned NOT NULL,
  ladder enum('4k', '4k_ln', '7k', '7k_ln') NOT NULL,
  level tinyint unsigned NOT NULL COMMENT 'Position in the ladder, from the easiest',
  name varchar(32) NOT NULL,
  symbol varchar(8) NULL COMMENT 'What a dan beyond the numbered ones is known by, such as a Greek letter',
  beatmap_md5 char(32) CHARACTER SET ascii NOT NULL COMMENT 'The course',
  min_accuracy tinyint unsigned NULL COMMENT 'Percent a clear needs. NULL: only staff can give this dan',
  PRIMARY KEY (id),
  UNIQUE KEY dans_ladder_level (ladder, level),
  UNIQUE KEY dans_beatmap_md5 (beatmap_md5)
) DEFAULT CHARSET = utf8mb4;

-- A clear counts for as long as its score exists, so readers join it with scores:
-- wiping a player's scores takes their clears with them.
CREATE TABLE dan_clears (
  user_id int NOT NULL,
  dan_id smallint unsigned NOT NULL,
  score_id int NOT NULL COMMENT 'The pass in scores that earned it',
  created_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, dan_id),
  CONSTRAINT dan_clears_dan FOREIGN KEY (dan_id) REFERENCES dans (id)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE dan_grants (
  user_id int NOT NULL,
  dan_id smallint unsigned NOT NULL,
  granted_by int NOT NULL COMMENT 'The staff member',
  reason varchar(255) NOT NULL,
  proof_url varchar(512) NOT NULL,
  created_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, dan_id),
  CONSTRAINT dan_grants_dan FOREIGN KEY (dan_id) REFERENCES dans (id)
) DEFAULT CHARSET = utf8mb4;

INSERT INTO dans (id, ladder, level, name, symbol, beatmap_md5, min_accuracy) VALUES
(1, '4k', 1, 'Intro 1', NULL, '42549601029cfa933678d2f3e99eb772', 95),
(2, '4k', 2, 'Intro 2', NULL, '574c25b8ce4cace4eb18f0003d4f8466', 95),
(3, '4k', 3, 'Intro 3', NULL, 'ad443dee0e185b1d473dedb546d37ebe', 95),
(4, '4k', 4, '1st Dan', NULL, '9194fda7f829217a9943a5bdf3bf9c59', 96),
(5, '4k', 5, '2nd Dan', NULL, '2545454cbe710b2f0376386530573b92', 96),
(6, '4k', 6, '3rd Dan', NULL, 'd18f4d63015d02cbd8b8ce2a8b2d7c3a', 96),
(7, '4k', 7, '4th Dan', NULL, '4c235fb139b710db72d76d5b56f22151', 96),
(8, '4k', 8, '5th Dan', NULL, 'ca0a79ec526a2e03bb9672908926b016', 96),
(9, '4k', 9, '6th Dan', NULL, '5abd6c7be9962a069aa3c1dda89ff51d', 96),
(10, '4k', 10, '7th Dan', NULL, 'e014c17a84c21a99ae26fb1e84ead80d', 96),
(11, '4k', 11, '8th Dan', NULL, '5a8855fc34b88823e10f5ad53ad0764d', 96),
(12, '4k', 12, '9th Dan', NULL, 'cde04f4ad5c1865491abb41688279560', 96),
(13, '4k', 13, '10th Dan', NULL, 'c5ac8412059f39d631bbcbbe313fa313', 96),
(14, '4k', 14, 'Alpha', 'α', '29159565e4374734b5f699fff962465a', 96),
(15, '4k', 15, 'Beta', 'β', '6027d0fa7e1d963ea2ee0b8bea6641bc', 96),
(16, '4k', 16, 'Gamma', 'γ', '4dfd75fbe7f77e2aa1bcd0cc9afa3c1c', 96),
(17, '4k', 17, 'Delta', 'δ', '3a7dbc4ec6114f29535bbe7385196c8e', 96),
(18, '4k', 18, 'Epsilon', 'ε', '105464a91e052a3fdb038a4743de161f', 96),
(19, '4k', 19, 'Zeta', 'ζ', '6874be90ddd6e242e810f66d0025b3f7', 96),
(20, '4k', 20, 'Eta', 'η', '8f175c7b6f529a877871eb2044ce516b', 96),
(21, '4k_ln', 1, '1st Dan', NULL, '9d85e749d23867de0de4c386f1bcd9c4', NULL),
(22, '4k_ln', 2, '2nd Dan', NULL, '6225fbaff7826864d3d0dcb969748ba2', NULL),
(23, '4k_ln', 3, '3rd Dan', NULL, 'a10badbb0221cd980074af52985394f2', NULL),
(24, '4k_ln', 4, '4th Dan', NULL, 'c3004678a64284311c4b8122b9c24c95', NULL),
(25, '4k_ln', 5, '5th Dan', NULL, '5d0bb157a5a15366e5b3f618c46a4dbc', NULL),
(26, '4k_ln', 6, '6th Dan', NULL, '3e48a802afa52dd968af5e873db2d11f', NULL),
(27, '4k_ln', 7, '7th Dan', NULL, '805603dbe1ffa54cc3e1de40a46db30f', NULL),
(28, '4k_ln', 8, '8th Dan', NULL, 'c5de0708efdb56b4081e6f922e82ca1f', NULL),
(29, '4k_ln', 9, '9th Dan', NULL, '72424bc96cdcfc9093d8c131ac049cca', NULL),
(30, '4k_ln', 10, '10th Dan', NULL, '90bba68a15429f745702dbf1d17664c2', NULL),
(31, '4k_ln', 11, '11th Dan', NULL, 'c81ab2651fb6746d6af37f53e8830105', NULL),
(32, '4k_ln', 12, '12th Dan', NULL, 'ec14ce28a853cf7ac1e74adbed61a820', NULL),
(33, '4k_ln', 13, '13th Dan', NULL, '9068585a3e2874492da1f9a1e080d86b', NULL),
(34, '4k_ln', 14, '14th Dan', NULL, '6bd4f93291d68ec74c009a7ff94c1d40', NULL),
(35, '4k_ln', 15, '15th Dan', NULL, 'bb1590cce46fd65a548541fe8c38a317', NULL),
(36, '7k', 1, '0th Dan', NULL, '403ddeb24d4deeecc75a09942640401e', 96),
(37, '7k', 2, '1st Dan', NULL, 'd2dde2e1cdfb0fdeaa975aea4ae33e42', 96),
(38, '7k', 3, '2nd Dan', NULL, 'f33d7c8df46e579996951e63746c3217', 96),
(39, '7k', 4, '3rd Dan', NULL, 'b2deac5abe831acc34b4cb053f1949a1', 96),
(40, '7k', 5, '4th Dan', NULL, '6ef18aaf72c4f71756b0da87f7a289bc', 96),
(41, '7k', 6, '5th Dan', NULL, 'f198256f6da1b0a95f8e267196333045', 96),
(42, '7k', 7, '6th Dan', NULL, 'e0f009741295dc2912d6991f15e3fa43', 96),
(43, '7k', 8, '7th Dan', NULL, 'a0c3d30d75911706ef371d5bec636de3', 96),
(44, '7k', 9, '8th Dan', NULL, 'c7040fa644b4649be60f1586e37fe1fa', 96),
(45, '7k', 10, '9th Dan', NULL, '4bddef566f968374652f4ec365179435', 96),
(46, '7k', 11, '10th Dan', NULL, '71bb06db9d7acb6381aee08cb32d6d74', 96),
(47, '7k', 12, 'Gamma', 'γ', '22c436600e746a04e7ede85765f382c8', 96),
(48, '7k', 13, 'Azimuth', 'Ψ', 'c9927b9b467c5958994ad215abb60609', 96),
(49, '7k', 14, 'Zenith', 'Ω', '90492cfc1244bb1db82bba87eafe9cda', 96),
(50, '7k', 15, 'Stellium', '★', '1d04cb7d4aa644cbf89be37a8bc02b18', 96),
(51, '7k_ln', 1, '0th Dan', NULL, '04f95ed271f790090e53dbe7eff50dbd', 95),
(52, '7k_ln', 2, '1st Dan', NULL, 'd362b5025667785becb1dbd18e55a963', 95),
(53, '7k_ln', 3, '2nd Dan', NULL, 'f80fc0aa5c1ea84faf8919874f37be86', 95),
(54, '7k_ln', 4, '3rd Dan', NULL, '1052047a32fa9cc8d4105723e330ada0', 95),
(55, '7k_ln', 5, '4th Dan', NULL, '173928678c78d1fa6cff5d8ca2c07169', 95),
(56, '7k_ln', 6, '5th Dan', NULL, 'c84c3b7ace5d36c587c269aab33a0c1c', 95),
(57, '7k_ln', 7, '6th Dan', NULL, '8aea034ea3f511394c36dcb7adb5ea9c', 95),
(58, '7k_ln', 8, '7th Dan', NULL, 'a90a6084127cb966436c1a78e5a5bc7f', 95),
(59, '7k_ln', 9, '8th Dan', NULL, '58d31463a6ff83551d7571b1e63acba6', 95),
(60, '7k_ln', 10, '9th Dan', NULL, '09546ec514f9fa60549a4e08478582a6', 95),
(61, '7k_ln', 11, '10th Dan', NULL, '95862ed585b86ccf0a2dd2b0298f19aa', 95),
(62, '7k_ln', 12, 'Gamma', 'γ', '7bf64c587c2966db05e4bf44e8c78d72', 95),
(63, '7k_ln', 13, 'Azimuth', 'Ψ', '21a9c6b63a722f5903375497306c1c6f', 95),
(64, '7k_ln', 14, 'Zenith', 'Ω', '4ad36f558655a1f17781038517455215', 95),
(65, '7k_ln', 15, 'Stellium', '★', '5c5221176acd6b87980d80444da65dc3', 95);
