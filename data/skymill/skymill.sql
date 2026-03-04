-- =========== skymill.cities (generic) ==========

DROP TABLE IF EXISTS cities;

CREATE TABLE cities (
  id INT NOT NULL,
  state VARCHAR(255) NOT NULL,
  city VARCHAR(255) NOT NULL,
  population INT NOT NULL,
  airport VARCHAR(255) NOT NULL,
  airport_iata VARCHAR(255) NOT NULL
);

INSERT INTO cities VALUES (492841, 'Alaska', 'Kristinshire', 3951539, 'Manchester International airport', 'DFW');
INSERT INTO cities VALUES (228897, 'Maine', 'South Amy', 2249027, 'Marechal Cunha Machado International airport', 'OGG');
INSERT INTO cities VALUES (484329, 'New York', 'Lake Alexander', 435051, 'Senador Nilo Coelho airport', 'MDZ');
INSERT INTO cities VALUES (391498, 'North Dakota', 'Lake Taylor', 55196, 'Jorge Henrich Arauz airport', 'HAM');
INSERT INTO cities VALUES (455975, 'Minnesota', 'West Tarahaven', 4822858, 'Nice-Cote d''Azur airport', 'HOU');
INSERT INTO cities VALUES (253248, 'Washington', 'Jamiechester', 4544276, 'Jose Maria Cordova airport', 'USH');
INSERT INTO cities VALUES (343515, 'Nevada', 'Schroederbury', 3614038, 'Sheremtyevo airport', 'GVA');
INSERT INTO cities VALUES (125138, 'Alabama', 'New Jenniferborough', 607472, 'Miami International airport', 'JED');
INSERT INTO cities VALUES (356004, 'Oregon', 'Port Ashleytown', 2320179, 'Chennai International airport', 'VCE');
INSERT INTO cities VALUES (214605, 'Kansas', 'Port Tarabury', 2206235, 'Chiang Mai International airport', 'SZB');
INSERT INTO cities VALUES (463958, 'Kentucky', 'Swansonland', 3416946, 'London Gatwick airport', 'SLC');
INSERT INTO cities VALUES (428816, 'North Carolina', 'Hartfort', 4083090, 'Malaga airport', 'SIN');
INSERT INTO cities VALUES (158716, 'South Carolina', 'Loveshire', 923187, 'Koltsovo airport', 'CCP');
INSERT INTO cities VALUES (497547, 'New Hampshire', 'Sharonborough', 3384621, 'Jakarta International airport', 'DAL');

-- =========== skymill.segments (generic) ==========

DROP TABLE IF EXISTS segments;

CREATE TABLE segments (
  id INT NOT NULL,
  origin INT NOT NULL,
  destination INT NOT NULL,
  distance INT NOT NULL
);

INSERT INTO segments VALUES (172593, 497547, 455975, 1246);
INSERT INTO segments VALUES (299049, 455975, 497547, 484);
INSERT INTO segments VALUES (205114, 428816, 343515, 1560);
INSERT INTO segments VALUES (231824, 125138, 484329, 767);
INSERT INTO segments VALUES (203046, 428816, 253248, 419);
INSERT INTO segments VALUES (213701, 158716, 253248, 1829);
INSERT INTO segments VALUES (224948, 492841, 158716, 1774);
INSERT INTO segments VALUES (349072, 356004, 214605, 2035);
INSERT INTO segments VALUES (253016, 343515, 125138, 1028);
INSERT INTO segments VALUES (487571, 391498, 228897, 1953);
INSERT INTO segments VALUES (402036, 484329, 228897, 1754);
INSERT INTO segments VALUES (258570, 125138, 158716, 2013);
INSERT INTO segments VALUES (407840, 463958, 484329, 1298);
INSERT INTO segments VALUES (435244, 356004, 391498, 347);
INSERT INTO segments VALUES (300353, 356004, 484329, 924);
INSERT INTO segments VALUES (208632, 391498, 463958, 2385);
INSERT INTO segments VALUES (349910, 497547, 455975, 251);
INSERT INTO segments VALUES (324988, 214605, 463958, 610);
INSERT INTO segments VALUES (495642, 158716, 253248, 1023);
INSERT INTO segments VALUES (239256, 158716, 343515, 1473);
INSERT INTO segments VALUES (346288, 253248, 492841, 2348);
INSERT INTO segments VALUES (253598, 455975, 391498, 2438);
INSERT INTO segments VALUES (203970, 356004, 391498, 939);
INSERT INTO segments VALUES (268257, 214605, 343515, 1951);
INSERT INTO segments VALUES (262209, 253248, 228897, 2174);
INSERT INTO segments VALUES (274807, 125138, 125138, 1324);
INSERT INTO segments VALUES (215664, 158716, 463958, 448);
INSERT INTO segments VALUES (498354, 391498, 492841, 1211);
INSERT INTO segments VALUES (332816, 428816, 253248, 2436);
INSERT INTO segments VALUES (286902, 497547, 492841, 1325);
INSERT INTO segments VALUES (243108, 356004, 463958, 670);
INSERT INTO segments VALUES (411944, 125138, 492841, 1897);
INSERT INTO segments VALUES (102852, 125138, 391498, 2497);
INSERT INTO segments VALUES (199857, 356004, 343515, 612);
INSERT INTO segments VALUES (118597, 356004, 214605, 1821);
INSERT INTO segments VALUES (495397, 484329, 125138, 2468);
INSERT INTO segments VALUES (476120, 428816, 497547, 1164);
INSERT INTO segments VALUES (391437, 356004, 463958, 2126);
INSERT INTO segments VALUES (241883, 391498, 214605, 1431);
INSERT INTO segments VALUES (161123, 463958, 356004, 586);
INSERT INTO segments VALUES (119281, 492841, 214605, 1916);
INSERT INTO segments VALUES (220321, 463958, 356004, 1852);
INSERT INTO segments VALUES (351580, 391498, 253248, 910);
INSERT INTO segments VALUES (476262, 497547, 214605, 205);
INSERT INTO segments VALUES (210109, 492841, 391498, 1951);
INSERT INTO segments VALUES (335790, 158716, 484329, 1222);
INSERT INTO segments VALUES (385422, 343515, 343515, 2423);
INSERT INTO segments VALUES (469947, 253248, 214605, 1149);
INSERT INTO segments VALUES (488951, 455975, 497547, 1515);
INSERT INTO segments VALUES (431798, 463958, 343515, 1771);
INSERT INTO segments VALUES (409047, 492841, 492841, 847);
INSERT INTO segments VALUES (237204, 125138, 214605, 2173);
INSERT INTO segments VALUES (416626, 356004, 391498, 1774);
INSERT INTO segments VALUES (184328, 484329, 428816, 620);
INSERT INTO segments VALUES (146246, 228897, 228897, 1415);
INSERT INTO segments VALUES (467154, 455975, 455975, 673);

-- =========== skymill.aircraft_types (generic) ==========

DROP TABLE IF EXISTS aircraft_types;

CREATE TABLE aircraft_types (
  id INT NOT NULL,
  name VARCHAR(255) NOT NULL,
  description VARCHAR(255) NOT NULL
);

INSERT INTO aircraft_types VALUES (1, 'narrow', 'Narrow-body (small) aircraft');
INSERT INTO aircraft_types VALUES (2, 'wide', 'Wide-body (large) aircraft');
INSERT INTO aircraft_types VALUES (3, 'regional', 'Regional (short-haul) aircraft');

-- =========== skymill.aircraft (generic) ==========

DROP TABLE IF EXISTS aircraft;

CREATE TABLE aircraft (
  id INT NOT NULL,
  aircraft_code VARCHAR(255) NOT NULL,
  aircraft_type_id INT NOT NULL,
  capacity INT NOT NULL
);

INSERT INTO aircraft VALUES (18458, 'SKY887', 2, 255);
INSERT INTO aircraft VALUES (63706, 'SKY506', 2, 352);
INSERT INTO aircraft VALUES (28969, 'SKY792', 1, 102);
INSERT INTO aircraft VALUES (89419, 'SKY157', 1, 265);
INSERT INTO aircraft VALUES (64193, 'SKY807', 1, 386);
INSERT INTO aircraft VALUES (15422, 'SKY919', 1, 242);
INSERT INTO aircraft VALUES (31643, 'SKY822', 1, 218);
INSERT INTO aircraft VALUES (98299, 'SKY051', 2, 189);
INSERT INTO aircraft VALUES (22557, 'SKY087', 2, 223);
INSERT INTO aircraft VALUES (55587, 'SKY684', 2, 353);
INSERT INTO aircraft VALUES (25309, 'SKY781', 2, 238);
INSERT INTO aircraft VALUES (51615, 'SKY528', 2, 251);
INSERT INTO aircraft VALUES (76789, 'SKY142', 3, 367);
INSERT INTO aircraft VALUES (93959, 'SKY507', 2, 263);
INSERT INTO aircraft VALUES (68200, 'SKY579', 3, 358);
INSERT INTO aircraft VALUES (64143, 'SKY272', 3, 232);
INSERT INTO aircraft VALUES (43706, 'SKY380', 3, 159);
INSERT INTO aircraft VALUES (71423, 'SKY896', 1, 282);
INSERT INTO aircraft VALUES (60190, 'SKY782', 3, 173);
INSERT INTO aircraft VALUES (18290, 'SKY023', 2, 192);
INSERT INTO aircraft VALUES (57909, 'SKY686', 3, 340);
INSERT INTO aircraft VALUES (44245, 'SKY874', 1, 206);
INSERT INTO aircraft VALUES (48474, 'SKY881', 2, 174);
INSERT INTO aircraft VALUES (36578, 'SKY068', 1, 212);
INSERT INTO aircraft VALUES (27984, 'SKY975', 3, 159);
INSERT INTO aircraft VALUES (59622, 'SKY313', 3, 392);
INSERT INTO aircraft VALUES (57784, 'SKY223', 2, 147);
INSERT INTO aircraft VALUES (22052, 'SKY353', 3, 258);

-- =========== skymill.passenger (generic) ==========

DROP TABLE IF EXISTS passenger;

CREATE TABLE passenger (
  id INT NOT NULL,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  domicile_address VARCHAR(255) NOT NULL,
  domicile_city_id INT NOT NULL,
  age INT NOT NULL,
  loyalty_program_member BOOLEAN NOT NULL,
  loyalty_tier VARCHAR(255) NOT NULL
);

INSERT INTO passenger VALUES (6177712, 'Melanie', 'Ramirez', 'PSC 6378, Box 6558
APO AA 32619', 391498, 54, FALSE, 'platinum');
INSERT INTO passenger VALUES (8480279, 'Daniel', 'Fowler', '766 Dana Falls Apt. 067
New Beverlyview, GU 62798', 158716, 19, FALSE, 'silver');
INSERT INTO passenger VALUES (7947565, 'Jeffrey', 'Rice', '49175 Dean Bypass
Karenville, UT 09598', 492841, 61, FALSE, 'platinum');
INSERT INTO passenger VALUES (7087924, 'Daniel', 'Foley', '0619 Lori Island
New Jeremy, VI 40004', 343515, 60, FALSE, 'silver');
INSERT INTO passenger VALUES (1636873, 'Maria', 'Martinez', '2396 William Neck
Jamesville, ND 65412', 428816, 64, TRUE, 'silver');
INSERT INTO passenger VALUES (5292811, 'Robin', 'Sanders', '5313 Denise Lodge Apt. 013
Elijahfort, MS 74964', 492841, 34, TRUE, 'basic');
INSERT INTO passenger VALUES (5115110, 'Maria', 'Rice', '61228 Ford Forges
Romeroland, OR 62682', 228897, 65, TRUE, 'silver');
INSERT INTO passenger VALUES (8145894, 'Timothy', 'Chang', '1419 Donna Mission
Loganland, ME 71921', 428816, 65, FALSE, 'platinum');
INSERT INTO passenger VALUES (6925126, 'Brooke', 'Bishop', '94577 Goodman Islands
North Lisafort, VA 12540', 484329, 67, FALSE, 'platinum');
INSERT INTO passenger VALUES (8712493, 'Adriana', 'Norris', '121 Martin Knolls Apt. 012
East Wyatt, MI 08544', 125138, 26, TRUE, 'basic');
INSERT INTO passenger VALUES (4262661, 'Joseph', 'Smith', '44144 Elizabeth Fort Apt. 442
Mackberg, VT 30114', 484329, 70, TRUE, 'gold');
INSERT INTO passenger VALUES (3604776, 'William', 'Scott', 'PSC 0518, Box 0550
APO AP 97567', 228897, 38, FALSE, 'silver');
INSERT INTO passenger VALUES (1492497, 'Dennis', 'Fowler', '91172 Patterson Manors Apt. 140
Rojasfurt, DE 27300', 492841, 32, FALSE, 'platinum');
INSERT INTO passenger VALUES (3518525, 'Michael', 'Santos', '2128 Andrews Passage
Gonzalezburgh, WI 55711', 228897, 22, TRUE, 'gold');
INSERT INTO passenger VALUES (8509999, 'Emily', 'Perez', '5569 Mendoza Square Apt. 572
New Andrew, MD 39073', 497547, 84, FALSE, 'basic');
INSERT INTO passenger VALUES (7263437, 'Amber', 'Crosby', '60776 Bond Lodge Suite 681
South Wayne, VA 89490', 253248, 90, TRUE, 'silver');
INSERT INTO passenger VALUES (6167864, 'Katherine', 'Khan', '3528 Patty Squares
Port Joseside, WI 00615', 356004, 36, TRUE, 'basic');
INSERT INTO passenger VALUES (1951292, 'Ashley', 'Griffin', '461 Eric Forest Suite 732
Garciaside, MN 56100', 158716, 24, FALSE, 'gold');
INSERT INTO passenger VALUES (3529494, 'Melissa', 'Flores', 'PSC 5576, Box 2381
APO AP 35299', 214605, 90, TRUE, 'basic');
INSERT INTO passenger VALUES (5863684, 'Margaret', 'Edwards', 'PSC 8728, Box 9525
APO AA 58499', 158716, 81, FALSE, 'silver');
INSERT INTO passenger VALUES (9953746, 'Alyssa', 'Alvarez', '52185 Merritt Stravenue
Jacobside, RI 69651', 492841, 55, FALSE, 'basic');
INSERT INTO passenger VALUES (6256850, 'Joseph', 'Sloan', '71732 Roy Vista
North Daniel, WY 33368', 492841, 59, TRUE, 'basic');
INSERT INTO passenger VALUES (7582597, 'Dawn', 'Martinez', '28392 Newton Neck Apt. 903
Justinville, ID 42486', 428816, 90, FALSE, 'platinum');
INSERT INTO passenger VALUES (1264965, 'James', 'Clark', '6241 Wilson Rue
West Daniel, SC 10911', 253248, 15, TRUE, 'gold');
INSERT INTO passenger VALUES (2568257, 'Michael', 'Bailey', '527 Samantha Landing Apt. 676
East Christopher, OK 08303', 214605, 55, FALSE, 'basic');
INSERT INTO passenger VALUES (8905662, 'Donna', 'Vargas', '0493 Guerrero Flat Apt. 531
Martinezmouth, FL 01739', 391498, 39, FALSE, 'platinum');
INSERT INTO passenger VALUES (4109157, 'Justin', 'Spears', '05401 Wise Valley Apt. 232
Leonardfurt, NV 20824', 356004, 70, FALSE, 'silver');
INSERT INTO passenger VALUES (3037675, 'Elizabeth', 'Pugh', '119 Timothy Village
East Alexistown, NM 25732', 158716, 16, FALSE, 'platinum');
INSERT INTO passenger VALUES (9492962, 'Paul', 'Rice', '2115 Jennifer Station Suite 179
Mannchester, WA 51023', 492841, 60, TRUE, 'basic');
INSERT INTO passenger VALUES (7974659, 'Jillian', 'Wall', '440 Young Summit
New Royton, TX 40007', 497547, 63, TRUE, 'silver');
INSERT INTO passenger VALUES (3543428, 'Regina', 'Luna', '72412 Kline Pass Suite 932
Matthewbury, CA 48769', 214605, 65, FALSE, 'platinum');
INSERT INTO passenger VALUES (1933922, 'Brett', 'Hodge', '276 Aaron Lane
Gabrieltown, RI 41117', 391498, 50, FALSE, 'silver');
INSERT INTO passenger VALUES (8027289, 'Elizabeth', 'Smith', 'PSC 9848, Box 4165
APO AA 11342', 343515, 31, TRUE, 'silver');
INSERT INTO passenger VALUES (8734584, 'Tracey', 'English', 'Unit 7856 Box 5470
DPO AA 38728', 497547, 65, FALSE, 'gold');
INSERT INTO passenger VALUES (7030258, 'Maria', 'Moore', 'Unit 6300 Box 0633
DPO AE 36421', 492841, 52, TRUE, 'gold');
INSERT INTO passenger VALUES (6900430, 'Brandon', 'Jackson', '0625 Tonya Courts Suite 119
East Peter, VA 64277', 253248, 75, TRUE, 'silver');
INSERT INTO passenger VALUES (4300719, 'Anthony', 'Bishop', '573 Ortiz Ferry Apt. 367
New Katherine, NH 05853', 497547, 86, FALSE, 'basic');
INSERT INTO passenger VALUES (4602313, 'Andrea', 'Allen', 'Unit 1112 Box 7584
DPO AP 98589', 463958, 21, TRUE, 'gold');
INSERT INTO passenger VALUES (1622073, 'Olivia', 'Marsh', '3595 Briggs Route
Maddoxstad, RI 53893', 428816, 27, FALSE, 'platinum');
INSERT INTO passenger VALUES (2507084, 'Steven', 'Thompson', '10881 Douglas Greens
Emilyborough, PW 16765', 463958, 67, FALSE, 'silver');
INSERT INTO passenger VALUES (7442851, 'Ashley', 'Miller', '004 Stephanie Pike Apt. 671
Lake Brian, OH 61241', 228897, 58, TRUE, 'silver');
INSERT INTO passenger VALUES (8028597, 'Rodney', 'Thomas', '1109 Rachel Run Suite 827
Meghanview, LA 13545', 492841, 45, TRUE, 'gold');
INSERT INTO passenger VALUES (5951522, 'Devin', 'Boyd', '669 Joshua Manors Suite 933
Robertfurt, MN 62892', 391498, 54, TRUE, 'gold');
INSERT INTO passenger VALUES (2961662, 'Robert', 'Perry', '72405 Michelle Passage
Christinestad, GA 01640', 356004, 43, TRUE, 'basic');
INSERT INTO passenger VALUES (4558289, 'John', 'Anderson', '91582 Murphy Isle
New Richard, LA 54374', 497547, 15, TRUE, 'platinum');
INSERT INTO passenger VALUES (8086218, 'Kenneth', 'Black', 'Unit 3624 Box 8111
DPO AP 42784', 492841, 27, FALSE, 'basic');
INSERT INTO passenger VALUES (1764394, 'Brandi', 'Mora', '0965 Ronald Manors
Jonesburgh, NY 76445', 356004, 44, FALSE, 'basic');
INSERT INTO passenger VALUES (4485782, 'Christine', 'Rhodes', '26413 Huffman Extensions
Morgantown, OK 50333', 253248, 43, FALSE, 'silver');
INSERT INTO passenger VALUES (4493776, 'Heather', 'Taylor', '6303 William Summit
Lake Michele, MN 29459', 158716, 88, TRUE, 'gold');
INSERT INTO passenger VALUES (5177684, 'Ana', 'Paul', '3203 Alicia Valleys Suite 990
Burnettchester, RI 87247', 125138, 47, FALSE, 'platinum');
INSERT INTO passenger VALUES (1302610, 'Ashley', 'Nicholson', '401 Cook Walks
Castilloshire, MS 77552', 484329, 60, TRUE, 'platinum');
INSERT INTO passenger VALUES (3624273, 'Kelly', 'Tanner', 'USNV Brown
FPO AE 25282', 343515, 84, TRUE, 'platinum');
INSERT INTO passenger VALUES (8181311, 'Kathryn', 'Kim', '983 Williamson Rapids
Kaylaland, MH 10356', 125138, 73, TRUE, 'platinum');
INSERT INTO passenger VALUES (6184748, 'Cassandra', 'Camacho', '15583 Johnson Villages
East Shannonside, WY 52770', 228897, 39, TRUE, 'silver');
INSERT INTO passenger VALUES (7842775, 'Catherine', 'Lloyd', '5484 Micheal Forges
Rachelstad, LA 37015', 484329, 64, TRUE, 'silver');
INSERT INTO passenger VALUES (1032493, 'William', 'Reed', '94833 Patrick Creek
New Reginaville, IA 50095', 428816, 64, FALSE, 'platinum');
INSERT INTO passenger VALUES (9771245, 'Debbie', 'Snyder', '22792 Beltran Island
Scotttown, KS 70784', 158716, 17, TRUE, 'platinum');
INSERT INTO passenger VALUES (7469988, 'Travis', 'Gray', '081 Navarro Flat Suite 754
Philipland, FM 27274', 455975, 30, FALSE, 'gold');
INSERT INTO passenger VALUES (8908957, 'Sarah', 'Price', '845 Susan Circle
New Victoriamouth, WI 46946', 428816, 50, TRUE, 'basic');
INSERT INTO passenger VALUES (8279641, 'Lawrence', 'Smith', '481 Lisa Lodge Suite 244
Lake Stacy, NC 00634', 356004, 26, TRUE, 'silver');
INSERT INTO passenger VALUES (7794549, 'Susan', 'Nelson', '36427 Aaron Groves Apt. 757
West Christopher, VT 30387', 158716, 78, FALSE, 'platinum');
INSERT INTO passenger VALUES (3748217, 'Ryan', 'Watkins', '3943 Elizabeth Corners Apt. 060
Baileyland, NV 56403', 343515, 41, FALSE, 'silver');
INSERT INTO passenger VALUES (8903459, 'James', 'Rivera', '9471 Luke Mountains
Joshuaburgh, KY 58051', 253248, 65, FALSE, 'gold');
INSERT INTO passenger VALUES (5328372, 'Melissa', 'Brown', '97627 Joanna Points Suite 542
Guzmanstad, MS 17843', 343515, 80, FALSE, 'gold');
INSERT INTO passenger VALUES (1336787, 'Joshua', 'English', '47635 Erin Lodge
Martintown, LA 50743', 463958, 74, TRUE, 'basic');
INSERT INTO passenger VALUES (8339357, 'Elizabeth', 'Scott', '07928 Blankenship Mill
Crawfordburgh, MT 07922', 158716, 59, TRUE, 'gold');
INSERT INTO passenger VALUES (2346631, 'Marcus', 'Black', '57225 Alyssa Groves
Port Corey, PA 96589', 356004, 82, TRUE, 'gold');
INSERT INTO passenger VALUES (5006699, 'Hayden', 'Lowe', 'USNV Hull
FPO AA 27972', 455975, 85, TRUE, 'gold');
INSERT INTO passenger VALUES (8122979, 'Lisa', 'Hicks', 'USNS Lee
FPO AP 27514', 214605, 65, TRUE, 'silver');
INSERT INTO passenger VALUES (6663625, 'Michael', 'Blackwell', '01228 Jennifer Rue Apt. 026
Port Antoniostad, ME 22519', 497547, 77, FALSE, 'basic');
INSERT INTO passenger VALUES (4413314, 'Whitney', 'Taylor', '01564 Robinson Brook Apt. 757
Martinport, HI 50380', 158716, 46, TRUE, 'silver');
INSERT INTO passenger VALUES (2418679, 'Melinda', 'Rivera', '870 Sanders Ramp Suite 923
North Loriberg, MH 16658', 356004, 14, TRUE, 'silver');
INSERT INTO passenger VALUES (9139811, 'Amanda', 'Freeman', '5741 Samuel Corner
Johnsonfort, HI 63702', 455975, 29, FALSE, 'gold');
INSERT INTO passenger VALUES (9412013, 'Trevor', 'Jones', '638 Michael Road
South Elizabeth, NC 06903', 484329, 67, TRUE, 'basic');
INSERT INTO passenger VALUES (7323966, 'Samantha', 'Bolton', '33721 Rice Common
Romerostad, RI 04644', 356004, 33, TRUE, 'platinum');
INSERT INTO passenger VALUES (8612136, 'April', 'English', '3834 Davis Alley
North Danaberg, MI 65546', 253248, 83, TRUE, 'gold');
INSERT INTO passenger VALUES (4211943, 'Carrie', 'Nelson', '71342 Roberts Trace
Lake Jasminebury, NH 99785', 253248, 14, FALSE, 'silver');
INSERT INTO passenger VALUES (9589690, 'William', 'Jones', '8085 Davidson Flats
Jenniferborough, TX 60446', 228897, 61, TRUE, 'gold');
INSERT INTO passenger VALUES (4510926, 'Connie', 'Murray', '39425 Michael Mountains Apt. 382
Port Nicholas, MD 68301', 125138, 25, FALSE, 'basic');
INSERT INTO passenger VALUES (9798629, 'Cameron', 'Lewis', '1604 Mendoza Lake
Woodburgh, LA 94098', 214605, 15, FALSE, 'basic');
INSERT INTO passenger VALUES (4581167, 'Brenda', 'Ewing', '722 Estrada Rapids
South Scott, MI 27469', 125138, 50, TRUE, 'silver');
INSERT INTO passenger VALUES (2618920, 'John', 'Bowen', '7871 Allison Common Suite 451
Wardfurt, IA 15941', 463958, 38, TRUE, 'silver');
INSERT INTO passenger VALUES (6211944, 'Daniel', 'Norris', '930 Rebecca View
Port Kenneth, NM 86551', 253248, 51, FALSE, 'basic');
INSERT INTO passenger VALUES (7390460, 'Danielle', 'Ali', '73181 Michael Plaza
West Ronaldbury, WV 04080', 492841, 86, FALSE, 'gold');
INSERT INTO passenger VALUES (5831482, 'Tom', 'Flowers', '22533 Tyler Ridge
Davidburgh, PW 71321', 484329, 70, FALSE, 'platinum');
INSERT INTO passenger VALUES (2625479, 'Jenna', 'Harris', '4341 Matthews Parkways Suite 224
North Martinmouth, AR 44951', 428816, 55, TRUE, 'basic');
INSERT INTO passenger VALUES (7557182, 'Andre', 'Morgan', '80825 Kelli Estates
West Margaretshire, MP 11410', 492841, 43, TRUE, 'silver');
INSERT INTO passenger VALUES (3236972, 'Michael', 'Arnold', '15934 Jeffrey Highway Apt. 031
Bensonmouth, FL 69720', 356004, 38, FALSE, 'gold');
INSERT INTO passenger VALUES (2394823, 'Timothy', 'Cole', '1985 Solis Ports Apt. 245
Phammouth, MH 09386', 497547, 80, TRUE, 'silver');
INSERT INTO passenger VALUES (4034754, 'Ronnie', 'Lara', '8363 Stacie Mews
East Todd, NE 68114', 492841, 23, TRUE, 'platinum');
INSERT INTO passenger VALUES (8697006, 'Cindy', 'Castro', 'USS Dunlap
FPO AA 00665', 253248, 78, FALSE, 'basic');
INSERT INTO passenger VALUES (3332910, 'Ronald', 'Ashley', '64813 Khan Pine Apt. 612
Hallfurt, NC 09042', 497547, 35, TRUE, 'gold');
INSERT INTO passenger VALUES (3294119, 'Scott', 'Turner', '6047 Garcia Union
Pittmanview, MA 25652', 343515, 59, FALSE, 'silver');
INSERT INTO passenger VALUES (4639393, 'Zachary', 'Peterson', '63614 Diaz Vista Suite 149
Andrewchester, AL 32938', 356004, 17, TRUE, 'silver');
INSERT INTO passenger VALUES (7347959, 'Gregory', 'Obrien', '034 Morrison Throughway
Port Michael, KS 17706', 214605, 82, TRUE, 'platinum');
INSERT INTO passenger VALUES (4289344, 'Amy', 'Compton', '2096 Jeanne Stravenue Suite 097
Garnerstad, VI 29992', 497547, 60, TRUE, 'basic');
INSERT INTO passenger VALUES (2604562, 'Samuel', 'Brooks', '7383 Garcia Station Apt. 488
Port Michael, OH 46763', 484329, 60, FALSE, 'platinum');
INSERT INTO passenger VALUES (9501550, 'Michael', 'Collier', '076 Hart Way
Lake Matthewtown, CO 36229', 391498, 41, TRUE, 'platinum');
INSERT INTO passenger VALUES (2732456, 'Jacob', 'Beard', '60178 Kathleen Grove
Wilsonview, ME 86722', 214605, 88, TRUE, 'gold');
INSERT INTO passenger VALUES (7909364, 'Alexandria', 'Swanson', '98420 Holmes Walk
North Caitlyn, MH 47700', 214605, 59, TRUE, 'platinum');
INSERT INTO passenger VALUES (7626427, 'Lisa', 'Lee', '839 Jorge Oval Apt. 227
Nelsonmouth, ME 45885', 214605, 46, TRUE, 'gold');
INSERT INTO passenger VALUES (3062637, 'Christopher', 'Anderson', '084 Jeremy Valleys Apt. 462
Williamville, AZ 91472', 455975, 69, TRUE, 'platinum');
INSERT INTO passenger VALUES (9902535, 'Emma', 'Harper', 'Unit 4128 Box 1328
DPO AE 23368', 356004, 26, FALSE, 'basic');
INSERT INTO passenger VALUES (6994826, 'Misty', 'Bender', '12652 Webb Road Apt. 826
West Jennifer, AZ 50734', 125138, 26, FALSE, 'gold');
INSERT INTO passenger VALUES (6328162, 'Tina', 'Miles', '8620 Destiny Hills Apt. 199
South Wesley, FM 99664', 492841, 35, TRUE, 'platinum');
INSERT INTO passenger VALUES (8747268, 'Joseph', 'Griffin', '95790 Young Gardens Suite 397
West Edwin, NJ 77484', 428816, 90, TRUE, 'platinum');
INSERT INTO passenger VALUES (6856666, 'Reginald', 'Adams', '3528 Lopez Motorway
New Danielle, ID 59422', 228897, 78, TRUE, 'platinum');
INSERT INTO passenger VALUES (7636622, 'Allen', 'Patrick', '78186 Erickson Point
Lake Brandyburgh, HI 17400', 125138, 47, FALSE, 'gold');
INSERT INTO passenger VALUES (3011544, 'Christopher', 'Ballard', '20292 Hall Land
Johnsonville, LA 99375', 343515, 36, TRUE, 'gold');
INSERT INTO passenger VALUES (5517978, 'Sara', 'Rodriguez', '22192 Kelly Wall Suite 005
East Darryl, WA 71842', 228897, 90, TRUE, 'platinum');
INSERT INTO passenger VALUES (6811911, 'Steve', 'Koch', '821 John Plaza Apt. 454
Lake Marcus, FM 02430', 253248, 28, FALSE, 'gold');
INSERT INTO passenger VALUES (5565355, 'Megan', 'Rodriguez', '96360 Stone Shoal
Meganport, ID 99053', 125138, 63, FALSE, 'gold');
INSERT INTO passenger VALUES (3087198, 'Anthony', 'Nunez', '385 Ashley Walks
Port Norma, MI 89430', 428816, 68, TRUE, 'platinum');
INSERT INTO passenger VALUES (7107903, 'Patrick', 'Clark', '6723 Nicholas Brooks
Marcushaven, IN 23464', 356004, 45, TRUE, 'gold');
INSERT INTO passenger VALUES (2528193, 'Kevin', 'Nixon', '55786 Alicia Ramp
Carmenbury, RI 97637', 343515, 86, TRUE, 'silver');
INSERT INTO passenger VALUES (2929411, 'Kenneth', 'Green', 'Unit 7395 Box 8733
DPO AE 10716', 484329, 14, FALSE, 'basic');
INSERT INTO passenger VALUES (6463141, 'William', 'West', '43872 Foster Crossing
New Nicholas, NH 28078', 497547, 28, FALSE, 'basic');
INSERT INTO passenger VALUES (8316495, 'Erin', 'Green', '213 Joseph Crossroad
Bryanbury, OH 46905', 228897, 57, TRUE, 'silver');
INSERT INTO passenger VALUES (8191033, 'Tanya', 'Sutton', '5421 Laura Rapids
New Stephenhaven, MO 07941', 484329, 75, FALSE, 'gold');
INSERT INTO passenger VALUES (3699409, 'Tammy', 'Garner', '452 Davis Mountain
Henryville, ND 40491', 463958, 90, FALSE, 'basic');
INSERT INTO passenger VALUES (2688188, 'Jennifer', 'Gonzalez', '72399 Brandon Motorway
South Kristin, NE 56545', 214605, 33, FALSE, 'gold');
INSERT INTO passenger VALUES (5700237, 'Cheryl', 'Stout', '09379 Sanders Ridge
Angelfurt, GU 43121', 125138, 23, FALSE, 'silver');
INSERT INTO passenger VALUES (8148697, 'Joy', 'Gray', '183 Christopher Port Suite 171
Port Randy, VI 38208', 492841, 80, TRUE, 'basic');
INSERT INTO passenger VALUES (1247176, 'Jennifer', 'Huber', '324 Reynolds Trace Suite 825
New Jenniferfort, ND 87208', 228897, 86, TRUE, 'platinum');
INSERT INTO passenger VALUES (8448221, 'Lawrence', 'Saunders', '7484 Schmidt Springs
Petersonborough, HI 83784', 343515, 18, FALSE, 'gold');
INSERT INTO passenger VALUES (6368825, 'Zachary', 'Taylor', '5273 Jeffrey Islands
Michaelville, IN 42571', 228897, 68, TRUE, 'gold');
INSERT INTO passenger VALUES (4930436, 'Rodney', 'Carroll', '006 Barr Villages Apt. 038
Martinezbury, NY 76927', 484329, 16, TRUE, 'gold');
INSERT INTO passenger VALUES (2358392, 'Joshua', 'Hayes', 'PSC 3841, Box 0191
APO AA 68319', 356004, 66, FALSE, 'silver');
INSERT INTO passenger VALUES (6293917, 'Natasha', 'Gonzalez', '88096 Singh Turnpike
North Zachary, ID 71523', 356004, 15, TRUE, 'silver');
INSERT INTO passenger VALUES (8675510, 'Michael', 'Wolfe', '750 Heather River Apt. 117
Jonesburgh, MT 46718', 428816, 76, TRUE, 'platinum');
INSERT INTO passenger VALUES (6664939, 'Michael', 'Simon', '4199 James Bridge
New Ashleyside, GU 78173', 125138, 27, FALSE, 'basic');
INSERT INTO passenger VALUES (1012238, 'Cassandra', 'Smith', '564 Jensen Drive Apt. 680
Matthewbury, KY 03460', 214605, 22, FALSE, 'platinum');
INSERT INTO passenger VALUES (5957688, 'Samantha', 'Banks', '422 Curtis Burg Apt. 194
Jessicafurt, AS 98860', 391498, 51, FALSE, 'silver');
INSERT INTO passenger VALUES (7274213, 'Harold', 'Thompson', '12520 Tracy View Suite 991
Josephland, NJ 52798', 463958, 70, TRUE, 'gold');
INSERT INTO passenger VALUES (5956980, 'April', 'Payne', '56568 Brett Ridge
Carrshire, AS 46920', 253248, 60, FALSE, 'silver');
INSERT INTO passenger VALUES (2984165, 'Sandra', 'Coleman', '0655 Lopez Streets Suite 680
Ramirezstad, WI 10604', 455975, 20, FALSE, 'silver');
INSERT INTO passenger VALUES (4065269, 'Sara', 'Hart', '217 Curtis Rest Apt. 743
Angelashire, FL 35457', 492841, 74, TRUE, 'silver');
INSERT INTO passenger VALUES (6161044, 'Megan', 'Matthews', '41812 Brianna Lock Apt. 541
Robinsonchester, RI 35076', 356004, 42, TRUE, 'gold');
INSERT INTO passenger VALUES (7110668, 'John', 'Soto', '19702 David Station Apt. 109
Amberburgh, NJ 93052', 356004, 13, FALSE, 'platinum');
INSERT INTO passenger VALUES (8254108, 'Alexis', 'Waller', '6144 Roth Heights
Sandershaven, RI 10575', 463958, 39, FALSE, 'silver');
INSERT INTO passenger VALUES (6967515, 'Ashley', 'Howard', '7721 Brian Lakes Apt. 931
New Kathleenbury, VA 29656', 214605, 34, FALSE, 'platinum');
INSERT INTO passenger VALUES (3650170, 'Raymond', 'Kaufman', '0901 Ross Pines Suite 196
South Amber, FM 31177', 463958, 27, FALSE, 'platinum');
INSERT INTO passenger VALUES (9771749, 'Jennifer', 'Thomas', 'Unit 9507 Box 6416
DPO AA 06151', 158716, 59, TRUE, 'basic');
INSERT INTO passenger VALUES (7420277, 'Marie', 'Kennedy', 'USNV Owens
FPO AA 83843', 253248, 53, TRUE, 'gold');
INSERT INTO passenger VALUES (5713717, 'Robert', 'Trujillo', '47132 Thomas Roads Suite 874
Hernandezland, VA 57847', 356004, 23, FALSE, 'basic');
INSERT INTO passenger VALUES (9255970, 'James', 'Miller', '9104 Elizabeth Burg Apt. 786
South Johnchester, NJ 79142', 253248, 45, TRUE, 'silver');
INSERT INTO passenger VALUES (1420532, 'Lindsay', 'Morrison', '3468 Santana Canyon Apt. 369
Port Mallory, NY 11603', 492841, 35, TRUE, 'gold');
INSERT INTO passenger VALUES (4900589, 'Megan', 'Small', '43813 Hammond Village
West Heathermouth, NJ 75343', 214605, 50, FALSE, 'silver');
INSERT INTO passenger VALUES (5006308, 'Christine', 'Cherry', '588 Gabriel Fork Apt. 271
Meghanmouth, LA 09898', 228897, 29, TRUE, 'platinum');
INSERT INTO passenger VALUES (2955531, 'Matthew', 'Ruiz', '224 Nicholas Plaza Suite 254
North Calvin, NH 64903', 158716, 69, FALSE, 'gold');
INSERT INTO passenger VALUES (4666153, 'Jeremy', 'Weber', '597 Anderson Course Suite 408
West Elizabeth, KS 72262', 455975, 76, FALSE, 'silver');
INSERT INTO passenger VALUES (4074619, 'Karen', 'Krause', '4270 Taylor Neck Apt. 318
Port Joshua, FM 44982', 343515, 27, TRUE, 'gold');
INSERT INTO passenger VALUES (6062409, 'Ian', 'Curtis', '09385 Williams Mountains Suite 998
Lynnshire, WA 23653', 253248, 58, TRUE, 'platinum');
INSERT INTO passenger VALUES (9009552, 'Ashley', 'Carter', '5204 Jones Club Suite 565
North Davidborough, CT 48316', 125138, 73, FALSE, 'gold');
INSERT INTO passenger VALUES (4189840, 'Don', 'Hart', 'Unit 2344 Box 7926
DPO AP 74432', 391498, 64, TRUE, 'platinum');
INSERT INTO passenger VALUES (8177110, 'Michael', 'Glass', '3502 Jason Points
Williamville, GA 16109', 455975, 22, TRUE, 'gold');
INSERT INTO passenger VALUES (5754848, 'James', 'Tucker', '07755 Berger Plain
Hillborough, MH 80446', 125138, 39, FALSE, 'basic');
INSERT INTO passenger VALUES (7055978, 'Walter', 'Schultz', '969 Hernandez Circles Apt. 944
South Patricia, PR 05033', 214605, 51, TRUE, 'basic');
INSERT INTO passenger VALUES (3613031, 'Jessica', 'Mathis', '39301 Robbins Vista
Kellymouth, NJ 03137', 484329, 17, FALSE, 'basic');
INSERT INTO passenger VALUES (3999511, 'James', 'Brewer', '1799 Sullivan Trail Suite 778
West Heatherport, IL 12363', 158716, 80, FALSE, 'platinum');
INSERT INTO passenger VALUES (1105685, 'Jordan', 'Taylor', '2296 Christopher Haven Apt. 703
Brookston, MO 77407', 158716, 14, FALSE, 'platinum');
INSERT INTO passenger VALUES (5452791, 'Jessica', 'Fuentes', '80185 Daniel Prairie Suite 902
New Michael, OR 99069', 463958, 48, FALSE, 'basic');
INSERT INTO passenger VALUES (8961241, 'Andrew', 'Graham', '7724 Mendoza Lodge
Port Megan, OH 15387', 228897, 12, FALSE, 'gold');
INSERT INTO passenger VALUES (4121276, 'Rebecca', 'Johnson', '39144 Chandler Crest
Burkeside, RI 65423', 343515, 44, TRUE, 'silver');
INSERT INTO passenger VALUES (8652050, 'Melinda', 'Rodriguez', '4448 Ian Plains
North Taylor, MI 64486', 428816, 49, FALSE, 'gold');
INSERT INTO passenger VALUES (3588233, 'Brittney', 'Cummings', '718 Michael River Apt. 802
Mahoneyville, IA 97239', 428816, 75, TRUE, 'gold');
INSERT INTO passenger VALUES (2742177, 'Samantha', 'Tucker', '803 Jackson Prairie
Ericksonbury, VI 41730', 214605, 58, FALSE, 'basic');
INSERT INTO passenger VALUES (6437665, 'Anita', 'Rose', '99692 Copeland Crossroad
East Joanna, NY 64390', 343515, 74, FALSE, 'platinum');
INSERT INTO passenger VALUES (9350391, 'Phillip', 'Sutton', '03584 Kayla Spurs
Lake Brian, IA 84506', 497547, 78, TRUE, 'platinum');
INSERT INTO passenger VALUES (8007092, 'Danielle', 'Sanchez', '134 Torres Green Suite 326
Wrightport, CO 73332', 158716, 85, TRUE, 'platinum');
INSERT INTO passenger VALUES (4808730, 'Shannon', 'Reynolds', '8730 Joseph Station
North Nicole, DC 37869', 484329, 39, FALSE, 'gold');
INSERT INTO passenger VALUES (6102424, 'Paige', 'Perry', '605 Torres Trace Apt. 972
Port Annton, WA 50261', 228897, 16, TRUE, 'basic');
INSERT INTO passenger VALUES (6107751, 'Edgar', 'Lewis', '85143 Amy Expressway Suite 788
North Michaelshire, FL 72100', 253248, 14, FALSE, 'silver');
INSERT INTO passenger VALUES (1737712, 'Pamela', 'Rodriguez', '739 Hayes Spring Suite 586
Mitchellfort, MP 61023', 356004, 57, TRUE, 'basic');
INSERT INTO passenger VALUES (7568025, 'Jeffrey', 'Garcia', '052 David Falls Suite 276
North Chad, WA 87708', 497547, 80, FALSE, 'silver');
INSERT INTO passenger VALUES (2775436, 'Jeremy', 'Baldwin', 'Unit 8533 Box 7392
DPO AA 80504', 497547, 19, TRUE, 'gold');
INSERT INTO passenger VALUES (4527000, 'Bernard', 'Perez', '379 Olsen Drive
Woodwardport, ID 09233', 253248, 62, FALSE, 'silver');
INSERT INTO passenger VALUES (6057508, 'George', 'Webb', '340 David Mall
South Brittany, VA 59246', 253248, 37, FALSE, 'platinum');
INSERT INTO passenger VALUES (9410367, 'Michael', 'Ramirez', '526 Kimberly Forge
South Haleymouth, ME 93472', 484329, 37, TRUE, 'platinum');
INSERT INTO passenger VALUES (9878386, 'Frank', 'Jackson', '52540 Peggy Bypass
Allenburgh, MO 85208', 158716, 56, FALSE, 'basic');
INSERT INTO passenger VALUES (2413032, 'Amanda', 'Lee', '6231 Garner Junction
West Stacyton, SD 93168', 497547, 47, TRUE, 'silver');
INSERT INTO passenger VALUES (6311124, 'Kathryn', 'Estes', '6957 Natalie Fork Apt. 398
Rebekahfurt, NJ 90445', 497547, 43, TRUE, 'basic');
INSERT INTO passenger VALUES (8217052, 'Mitchell', 'Sanchez', '4382 Howard Union Apt. 380
Stephaniestad, PW 41889', 428816, 87, TRUE, 'basic');
INSERT INTO passenger VALUES (9200082, 'Christopher', 'Murray', '27622 Michael Springs
Lake Cindy, NY 17750', 356004, 32, FALSE, 'basic');
INSERT INTO passenger VALUES (4214835, 'Juan', 'Carroll', '2696 Angela Manors Suite 205
Allisonville, IA 66302', 158716, 69, TRUE, 'silver');
INSERT INTO passenger VALUES (4449992, 'Jonathan', 'Rhodes', '35523 Petty Junctions
Port Andrewview, DE 10635', 228897, 65, TRUE, 'gold');
INSERT INTO passenger VALUES (2731225, 'Tammy', 'Castaneda', '09982 Cabrera Port Suite 498
Coxstad, KY 37664', 228897, 46, FALSE, 'silver');
INSERT INTO passenger VALUES (2384314, 'Robert', 'Rowe', '1635 Webb Prairie Suite 538
West Theodorestad, DC 66276', 228897, 89, TRUE, 'silver');
INSERT INTO passenger VALUES (2594148, 'Lisa', 'Brooks', '1535 Marvin Village Suite 475
Port Jeremyport, MI 97729', 343515, 43, FALSE, 'gold');
INSERT INTO passenger VALUES (4704172, 'Kristin', 'Clark', '03653 Kristina Lodge Apt. 389
Pattyborough, AL 76817', 125138, 70, FALSE, 'platinum');
INSERT INTO passenger VALUES (9605096, 'Andre', 'Guerrero', '542 Garcia Light
Jamestown, IL 11348', 125138, 81, TRUE, 'gold');
INSERT INTO passenger VALUES (8521215, 'Brian', 'Landry', '4282 Stewart Meadow Suite 584
West Kevin, LA 24523', 356004, 53, FALSE, 'gold');
INSERT INTO passenger VALUES (8425072, 'Wanda', 'Mejia', '8462 Holly Courts Suite 668
Lisaborough, PW 64213', 497547, 54, TRUE, 'silver');
INSERT INTO passenger VALUES (8310579, 'Natalie', 'Weeks', '34182 Samuel Terrace
North Katelyn, MD 75229', 463958, 64, FALSE, 'gold');
INSERT INTO passenger VALUES (5187730, 'Jennifer', 'Aguilar', '122 Amber Row
Cynthiastad, NH 52020', 428816, 26, TRUE, 'platinum');
INSERT INTO passenger VALUES (7943958, 'Kelly', 'Pierce', '051 Bond Plain
South Melanie, MP 58018', 343515, 39, FALSE, 'gold');
INSERT INTO passenger VALUES (5199248, 'Monica', 'Peters', '713 Amanda Burg Suite 060
South Franklinshire, AL 46024', 484329, 65, TRUE, 'gold');
INSERT INTO passenger VALUES (2986773, 'Heidi', 'Hodge', '2716 Lopez Brook Apt. 029
Matthewfort, CT 98077', 214605, 34, FALSE, 'basic');
INSERT INTO passenger VALUES (5413798, 'Anne', 'Jordan', '771 Sims Terrace Suite 681
South Elizabeth, AR 56892', 428816, 75, FALSE, 'gold');
INSERT INTO passenger VALUES (9518650, 'Nicole', 'Rodriguez', '03843 Myers Mountain Suite 418
New Robertton, OK 59665', 158716, 16, TRUE, 'silver');
INSERT INTO passenger VALUES (8168654, 'Cory', 'Williamson', '3008 Brian Dale
Meganport, VT 26263', 253248, 77, TRUE, 'silver');
INSERT INTO passenger VALUES (7013607, 'Tiffany', 'Lawrence', '2695 Jessica Cove
Lake Tina, GU 19016', 484329, 56, FALSE, 'basic');
INSERT INTO passenger VALUES (4310922, 'Matthew', 'Lawson', '621 Murphy Fort Apt. 017
West Roberthaven, LA 79418', 125138, 46, FALSE, 'basic');
INSERT INTO passenger VALUES (9820753, 'Jennifer', 'Espinoza', '7241 Thomas Falls Suite 266
Mitchellport, OH 66768', 253248, 30, TRUE, 'gold');
INSERT INTO passenger VALUES (8705490, 'Wendy', 'King', '2084 Harrison Rapid Apt. 964
Port Heather, HI 92915', 463958, 28, TRUE, 'platinum');
INSERT INTO passenger VALUES (1301864, 'Christina', 'Mejia', '72251 Mark Keys
Brendabury, IL 24738', 228897, 80, TRUE, 'basic');
INSERT INTO passenger VALUES (7783599, 'Chelsea', 'Sanford', '95886 Reed Forks
Port David, MN 32038', 125138, 51, TRUE, 'gold');
INSERT INTO passenger VALUES (5040077, 'Walter', 'Byrd', '91810 Cesar Spring Apt. 272
Lake Jessicafort, OR 94347', 484329, 76, FALSE, 'platinum');
INSERT INTO passenger VALUES (4815595, 'Melinda', 'Kerr', '584 Melissa Hills Suite 262
Lake Sandra, MI 70771', 492841, 48, FALSE, 'silver');
INSERT INTO passenger VALUES (1103053, 'Kelli', 'Paul', '17616 Myers Field Apt. 617
East Kim, GA 94024', 428816, 22, TRUE, 'basic');

-- =========== skymill.flight_instances (generic) ==========

DROP TABLE IF EXISTS flight_instances;

CREATE TABLE flight_instances (
  id INT NOT NULL,
  aircraft_id INT NOT NULL,
  segment_id INT NOT NULL,
  departure_date DATE NOT NULL,
  arrival_date DATE NOT NULL
);

INSERT INTO flight_instances VALUES (1329404, 55587, 435244, '2026-01-10', '2026-01-14');
INSERT INTO flight_instances VALUES (2575720, 71423, 258570, '2026-02-17', '2026-01-21');
INSERT INTO flight_instances VALUES (7051424, 31643, 241883, '2026-01-10', '2026-02-12');
INSERT INTO flight_instances VALUES (4284977, 93959, 268257, '2026-01-27', '2026-02-04');
INSERT INTO flight_instances VALUES (1338755, 44245, 495397, '2026-02-24', '2026-01-01');
INSERT INTO flight_instances VALUES (7847488, 28969, 300353, '2026-01-03', '2026-01-31');
INSERT INTO flight_instances VALUES (4387798, 98299, 243108, '2026-01-24', '2026-01-23');
INSERT INTO flight_instances VALUES (4209801, 25309, 286902, '2026-02-10', '2026-01-05');
INSERT INTO flight_instances VALUES (9112577, 51615, 349910, '2026-02-10', '2026-01-14');
INSERT INTO flight_instances VALUES (5684982, 18458, 351580, '2026-02-04', '2026-02-20');
INSERT INTO flight_instances VALUES (7899696, 89419, 402036, '2026-02-13', '2026-01-26');
INSERT INTO flight_instances VALUES (6174941, 76789, 215664, '2026-01-16', '2026-02-25');
INSERT INTO flight_instances VALUES (6181240, 31643, 231824, '2026-01-19', '2026-02-23');
INSERT INTO flight_instances VALUES (3726433, 44245, 488951, '2026-01-23', '2026-02-28');
INSERT INTO flight_instances VALUES (2483940, 93959, 118597, '2026-01-29', '2026-02-03');
INSERT INTO flight_instances VALUES (8058119, 63706, 469947, '2026-01-31', '2026-01-11');
INSERT INTO flight_instances VALUES (3349154, 98299, 476120, '2026-02-10', '2026-01-09');
INSERT INTO flight_instances VALUES (6845374, 64193, 487571, '2026-02-15', '2026-01-15');
INSERT INTO flight_instances VALUES (7424866, 31643, 213701, '2026-01-18', '2026-01-07');
INSERT INTO flight_instances VALUES (4254208, 55587, 416626, '2026-01-25', '2026-02-17');
INSERT INTO flight_instances VALUES (8534901, 22557, 351580, '2026-02-13', '2026-02-13');
INSERT INTO flight_instances VALUES (9800787, 59622, 243108, '2026-01-04', '2026-01-05');
INSERT INTO flight_instances VALUES (9737740, 55587, 241883, '2026-02-23', '2026-01-17');
INSERT INTO flight_instances VALUES (8150490, 76789, 495642, '2026-01-27', '2026-01-09');
INSERT INTO flight_instances VALUES (4802387, 71423, 203046, '2026-01-29', '2026-02-19');
INSERT INTO flight_instances VALUES (4033299, 28969, 213701, '2026-01-08', '2026-01-04');
INSERT INTO flight_instances VALUES (8112176, 51615, 102852, '2026-02-02', '2026-02-17');
INSERT INTO flight_instances VALUES (2847321, 55587, 286902, '2026-02-22', '2026-01-20');
INSERT INTO flight_instances VALUES (3767452, 98299, 300353, '2026-01-14', '2026-01-22');
INSERT INTO flight_instances VALUES (6630834, 22557, 385422, '2026-02-15', '2026-02-02');
INSERT INTO flight_instances VALUES (1799912, 71423, 346288, '2026-02-15', '2026-02-15');
INSERT INTO flight_instances VALUES (7530808, 44245, 286902, '2026-01-17', '2026-02-14');
INSERT INTO flight_instances VALUES (5263438, 71423, 239256, '2026-01-09', '2026-02-15');
INSERT INTO flight_instances VALUES (6640939, 18458, 476120, '2026-01-31', '2026-02-24');
INSERT INTO flight_instances VALUES (6283224, 43706, 467154, '2026-02-28', '2026-01-25');
INSERT INTO flight_instances VALUES (8141170, 60190, 203046, '2026-01-22', '2026-02-25');
INSERT INTO flight_instances VALUES (9189423, 28969, 411944, '2026-02-22', '2026-01-05');
INSERT INTO flight_instances VALUES (3082367, 36578, 495397, '2026-01-28', '2026-02-03');
INSERT INTO flight_instances VALUES (7601154, 22557, 258570, '2026-02-06', '2026-01-10');
INSERT INTO flight_instances VALUES (3869075, 18290, 262209, '2026-01-06', '2026-01-07');
INSERT INTO flight_instances VALUES (8787157, 93959, 231824, '2026-02-05', '2026-01-29');
INSERT INTO flight_instances VALUES (4046214, 89419, 253598, '2026-01-10', '2026-02-03');
INSERT INTO flight_instances VALUES (6503444, 89419, 268257, '2026-01-02', '2026-02-18');
INSERT INTO flight_instances VALUES (9326117, 57784, 351580, '2026-02-24', '2026-01-08');
INSERT INTO flight_instances VALUES (8180821, 15422, 220321, '2026-01-27', '2026-02-10');
INSERT INTO flight_instances VALUES (8614711, 71423, 407840, '2026-01-02', '2026-01-19');
INSERT INTO flight_instances VALUES (4016723, 44245, 220321, '2026-02-15', '2026-01-14');
INSERT INTO flight_instances VALUES (2943936, 68200, 476120, '2026-02-17', '2026-02-15');
INSERT INTO flight_instances VALUES (9815675, 25309, 208632, '2026-02-25', '2026-01-01');
INSERT INTO flight_instances VALUES (5324206, 27984, 487571, '2026-02-26', '2026-02-06');
INSERT INTO flight_instances VALUES (3305070, 18458, 274807, '2026-01-11', '2026-01-22');
INSERT INTO flight_instances VALUES (6986445, 71423, 213701, '2026-02-26', '2026-01-13');
INSERT INTO flight_instances VALUES (5147761, 63706, 324988, '2026-01-08', '2026-01-27');
INSERT INTO flight_instances VALUES (3286414, 18290, 488951, '2026-01-13', '2026-02-22');
INSERT INTO flight_instances VALUES (6762476, 28969, 435244, '2026-03-01', '2026-02-01');
INSERT INTO flight_instances VALUES (9578127, 44245, 224948, '2026-01-29', '2026-01-23');
INSERT INTO flight_instances VALUES (7785439, 48474, 231824, '2026-01-26', '2026-01-13');
INSERT INTO flight_instances VALUES (4117989, 31643, 184328, '2026-02-05', '2026-02-14');
INSERT INTO flight_instances VALUES (6670937, 59622, 300353, '2026-01-23', '2026-01-11');
INSERT INTO flight_instances VALUES (3444252, 18458, 498354, '2026-02-28', '2026-01-04');
INSERT INTO flight_instances VALUES (1570190, 98299, 476262, '2026-02-03', '2026-02-27');
INSERT INTO flight_instances VALUES (9310632, 27984, 332816, '2026-01-18', '2026-02-09');
INSERT INTO flight_instances VALUES (1860499, 36578, 203970, '2026-02-03', '2026-01-08');
INSERT INTO flight_instances VALUES (1908892, 27984, 351580, '2026-02-11', '2026-03-01');
INSERT INTO flight_instances VALUES (7630257, 36578, 469947, '2026-02-01', '2026-01-29');
INSERT INTO flight_instances VALUES (6494781, 36578, 391437, '2026-02-13', '2026-01-02');
INSERT INTO flight_instances VALUES (5003854, 15422, 243108, '2026-02-04', '2026-01-03');
INSERT INTO flight_instances VALUES (1249771, 55587, 299049, '2026-01-02', '2026-02-15');
INSERT INTO flight_instances VALUES (8496924, 93959, 495397, '2026-01-17', '2026-01-19');
INSERT INTO flight_instances VALUES (9042864, 68200, 199857, '2026-02-11', '2026-02-06');
INSERT INTO flight_instances VALUES (3067584, 63706, 411944, '2026-01-24', '2026-03-01');
INSERT INTO flight_instances VALUES (1188942, 59622, 243108, '2026-01-29', '2026-02-25');
INSERT INTO flight_instances VALUES (3933796, 48474, 205114, '2026-01-02', '2026-02-19');
INSERT INTO flight_instances VALUES (9794821, 44245, 324988, '2026-01-05', '2026-01-28');
INSERT INTO flight_instances VALUES (4016985, 25309, 258570, '2026-02-15', '2026-01-20');
INSERT INTO flight_instances VALUES (9334522, 68200, 385422, '2026-01-23', '2026-01-07');
INSERT INTO flight_instances VALUES (4440489, 48474, 300353, '2026-01-03', '2026-01-24');
INSERT INTO flight_instances VALUES (8083405, 98299, 391437, '2026-01-22', '2026-02-23');
INSERT INTO flight_instances VALUES (9985139, 76789, 346288, '2026-02-15', '2026-01-30');
INSERT INTO flight_instances VALUES (1120172, 98299, 205114, '2026-02-09', '2026-01-29');
INSERT INTO flight_instances VALUES (2682878, 71423, 346288, '2026-01-07', '2026-01-19');
INSERT INTO flight_instances VALUES (2420067, 51615, 495642, '2026-02-23', '2026-02-01');
INSERT INTO flight_instances VALUES (4555781, 60190, 385422, '2026-02-09', '2026-02-22');
INSERT INTO flight_instances VALUES (2342176, 22052, 385422, '2026-02-16', '2026-02-28');
INSERT INTO flight_instances VALUES (4738302, 51615, 299049, '2026-02-05', '2026-01-01');
INSERT INTO flight_instances VALUES (1130086, 63706, 435244, '2026-01-18', '2026-02-09');
INSERT INTO flight_instances VALUES (2459178, 71423, 241883, '2026-02-28', '2026-01-24');
INSERT INTO flight_instances VALUES (2219126, 36578, 239256, '2026-02-05', '2026-02-04');
INSERT INTO flight_instances VALUES (3400350, 60190, 495397, '2026-01-12', '2026-02-09');
INSERT INTO flight_instances VALUES (1403194, 57784, 203046, '2026-01-13', '2026-01-19');
INSERT INTO flight_instances VALUES (4047274, 76789, 253016, '2026-01-13', '2026-01-27');
INSERT INTO flight_instances VALUES (7467412, 51615, 416626, '2026-01-30', '2026-02-17');
INSERT INTO flight_instances VALUES (6452974, 44245, 476262, '2026-02-25', '2026-02-14');
INSERT INTO flight_instances VALUES (9815149, 48474, 488951, '2026-01-20', '2026-01-27');
INSERT INTO flight_instances VALUES (6839537, 27984, 220321, '2026-02-02', '2026-02-07');
INSERT INTO flight_instances VALUES (4493591, 57784, 332816, '2026-02-27', '2026-01-09');
INSERT INTO flight_instances VALUES (5551037, 68200, 231824, '2026-01-17', '2026-01-28');
INSERT INTO flight_instances VALUES (1899476, 27984, 253598, '2026-02-26', '2026-01-05');
INSERT INTO flight_instances VALUES (5497117, 15422, 409047, '2026-01-18', '2026-01-27');
INSERT INTO flight_instances VALUES (7661844, 59622, 435244, '2026-01-30', '2026-02-20');
INSERT INTO flight_instances VALUES (9874887, 27984, 215664, '2026-01-09', '2026-02-03');
INSERT INTO flight_instances VALUES (4647085, 43706, 300353, '2026-01-10', '2026-01-25');
INSERT INTO flight_instances VALUES (2909501, 27984, 346288, '2026-02-03', '2026-01-20');
INSERT INTO flight_instances VALUES (8341022, 31643, 203046, '2026-02-19', '2026-02-26');
INSERT INTO flight_instances VALUES (2118677, 43706, 332816, '2026-01-13', '2026-02-20');
INSERT INTO flight_instances VALUES (3976825, 71423, 402036, '2026-01-22', '2026-01-23');
INSERT INTO flight_instances VALUES (5054922, 31643, 469947, '2026-02-26', '2026-01-15');
INSERT INTO flight_instances VALUES (6049751, 63706, 274807, '2026-01-23', '2026-01-23');
INSERT INTO flight_instances VALUES (2495942, 60190, 300353, '2026-02-21', '2026-02-23');
INSERT INTO flight_instances VALUES (2523885, 22557, 224948, '2026-01-29', '2026-02-11');
INSERT INTO flight_instances VALUES (6437046, 27984, 184328, '2026-02-10', '2026-02-18');
INSERT INTO flight_instances VALUES (4880695, 22052, 431798, '2026-01-19', '2026-02-16');
INSERT INTO flight_instances VALUES (7915773, 64193, 335790, '2026-02-17', '2026-01-23');
INSERT INTO flight_instances VALUES (7144293, 15422, 224948, '2026-02-18', '2026-01-13');
INSERT INTO flight_instances VALUES (1479792, 93959, 349072, '2026-01-05', '2026-02-20');
INSERT INTO flight_instances VALUES (2615472, 36578, 199857, '2026-01-22', '2026-01-07');
INSERT INTO flight_instances VALUES (1640371, 25309, 476120, '2026-01-22', '2026-01-13');
INSERT INTO flight_instances VALUES (2215873, 15422, 476120, '2026-02-24', '2026-02-11');
INSERT INTO flight_instances VALUES (8681540, 36578, 208632, '2026-01-23', '2026-01-20');
INSERT INTO flight_instances VALUES (3813053, 98299, 324988, '2026-01-17', '2026-01-04');
INSERT INTO flight_instances VALUES (4600459, 25309, 286902, '2026-01-26', '2026-02-04');
INSERT INTO flight_instances VALUES (8688540, 15422, 286902, '2026-01-29', '2026-02-22');
INSERT INTO flight_instances VALUES (4428586, 64143, 119281, '2026-01-06', '2026-02-18');
INSERT INTO flight_instances VALUES (7652543, 57784, 262209, '2026-01-28', '2026-02-22');
INSERT INTO flight_instances VALUES (8580926, 60190, 172593, '2026-02-23', '2026-02-11');
INSERT INTO flight_instances VALUES (4524734, 31643, 102852, '2026-03-01', '2026-01-25');
INSERT INTO flight_instances VALUES (9734883, 57784, 346288, '2026-02-19', '2026-01-22');
INSERT INTO flight_instances VALUES (9140811, 22052, 215664, '2026-02-22', '2026-02-17');
INSERT INTO flight_instances VALUES (1649262, 22557, 416626, '2026-01-14', '2026-01-18');
INSERT INTO flight_instances VALUES (3578822, 48474, 146246, '2026-02-06', '2026-01-12');
INSERT INTO flight_instances VALUES (4843327, 71423, 237204, '2026-02-10', '2026-01-07');
INSERT INTO flight_instances VALUES (8277538, 48474, 324988, '2026-01-19', '2026-01-08');
INSERT INTO flight_instances VALUES (6487429, 57909, 469947, '2026-02-23', '2026-01-09');
INSERT INTO flight_instances VALUES (4904477, 44245, 215664, '2026-02-27', '2026-01-02');
INSERT INTO flight_instances VALUES (4801001, 57784, 146246, '2026-01-16', '2026-01-22');
INSERT INTO flight_instances VALUES (4156093, 28969, 385422, '2026-02-02', '2026-01-17');
INSERT INTO flight_instances VALUES (5967327, 59622, 118597, '2026-02-21', '2026-01-06');
INSERT INTO flight_instances VALUES (3434710, 18458, 220321, '2026-02-05', '2026-01-12');
INSERT INTO flight_instances VALUES (7641977, 71423, 351580, '2026-01-18', '2026-02-03');
INSERT INTO flight_instances VALUES (7046422, 25309, 409047, '2026-02-09', '2026-01-02');
INSERT INTO flight_instances VALUES (9278227, 64193, 300353, '2026-02-21', '2026-01-06');
INSERT INTO flight_instances VALUES (6441855, 89419, 215664, '2026-03-01', '2026-02-08');
INSERT INTO flight_instances VALUES (9003870, 57909, 476120, '2026-02-18', '2026-01-03');
INSERT INTO flight_instances VALUES (1091468, 63706, 268257, '2026-02-14', '2026-01-04');
INSERT INTO flight_instances VALUES (3094358, 76789, 268257, '2026-01-25', '2026-03-01');
INSERT INTO flight_instances VALUES (1823545, 76789, 199857, '2026-01-21', '2026-02-11');
INSERT INTO flight_instances VALUES (3902511, 55587, 205114, '2026-02-14', '2026-01-19');
INSERT INTO flight_instances VALUES (1583092, 64143, 208632, '2026-02-23', '2026-01-20');
INSERT INTO flight_instances VALUES (2401430, 18290, 220321, '2026-02-28', '2026-01-04');
INSERT INTO flight_instances VALUES (9117591, 25309, 495397, '2026-02-12', '2026-01-28');
INSERT INTO flight_instances VALUES (5142621, 28969, 119281, '2026-01-15', '2026-02-26');
INSERT INTO flight_instances VALUES (8718908, 59622, 487571, '2026-01-10', '2026-02-19');
INSERT INTO flight_instances VALUES (2577118, 27984, 268257, '2026-01-09', '2026-02-13');
INSERT INTO flight_instances VALUES (3779600, 28969, 258570, '2026-01-08', '2026-02-09');
INSERT INTO flight_instances VALUES (9796565, 25309, 469947, '2026-01-04', '2026-02-14');
INSERT INTO flight_instances VALUES (4320603, 22557, 161123, '2026-02-13', '2026-01-06');
INSERT INTO flight_instances VALUES (5029775, 76789, 237204, '2026-01-11', '2026-03-01');
INSERT INTO flight_instances VALUES (1002738, 25309, 409047, '2026-02-01', '2026-01-18');
INSERT INTO flight_instances VALUES (7525347, 71423, 351580, '2026-02-11', '2026-01-05');
INSERT INTO flight_instances VALUES (1362198, 55587, 416626, '2026-01-21', '2026-02-11');
INSERT INTO flight_instances VALUES (6416984, 27984, 416626, '2026-02-27', '2026-02-13');
INSERT INTO flight_instances VALUES (4503911, 31643, 351580, '2026-02-13', '2026-01-19');
INSERT INTO flight_instances VALUES (4403914, 28969, 215664, '2026-02-26', '2026-01-25');
INSERT INTO flight_instances VALUES (1363812, 59622, 239256, '2026-02-12', '2026-01-07');
INSERT INTO flight_instances VALUES (7460087, 68200, 299049, '2026-01-05', '2026-01-21');
INSERT INTO flight_instances VALUES (4207100, 60190, 476262, '2026-01-29', '2026-02-25');
INSERT INTO flight_instances VALUES (1963415, 31643, 231824, '2026-01-15', '2026-01-19');
INSERT INTO flight_instances VALUES (9322024, 57784, 435244, '2026-01-04', '2026-01-15');
INSERT INTO flight_instances VALUES (1490201, 28969, 469947, '2026-02-11', '2026-02-09');
INSERT INTO flight_instances VALUES (1360524, 22052, 253016, '2026-03-01', '2026-01-25');
INSERT INTO flight_instances VALUES (5791758, 48474, 487571, '2026-02-08', '2026-01-27');
INSERT INTO flight_instances VALUES (7865366, 89419, 495397, '2026-02-17', '2026-02-14');
INSERT INTO flight_instances VALUES (4083002, 71423, 402036, '2026-01-09', '2026-02-04');
INSERT INTO flight_instances VALUES (6584485, 55587, 268257, '2026-01-03', '2026-01-28');
INSERT INTO flight_instances VALUES (5590793, 57784, 332816, '2026-02-05', '2026-02-03');
INSERT INTO flight_instances VALUES (8257233, 57909, 324988, '2026-02-01', '2026-02-06');
INSERT INTO flight_instances VALUES (3794444, 28969, 431798, '2026-01-19', '2026-03-01');
INSERT INTO flight_instances VALUES (8586271, 43706, 203970, '2026-02-04', '2026-01-16');
INSERT INTO flight_instances VALUES (4385326, 64143, 161123, '2026-01-27', '2026-01-02');
INSERT INTO flight_instances VALUES (7837060, 71423, 299049, '2026-02-16', '2026-02-07');
INSERT INTO flight_instances VALUES (4823387, 18458, 213701, '2026-02-24', '2026-02-02');
INSERT INTO flight_instances VALUES (3828587, 64143, 205114, '2026-01-23', '2026-01-22');
INSERT INTO flight_instances VALUES (7842818, 44245, 199857, '2026-02-27', '2026-02-05');
INSERT INTO flight_instances VALUES (3886513, 68200, 205114, '2026-01-09', '2026-01-26');
INSERT INTO flight_instances VALUES (1718337, 51615, 243108, '2026-03-01', '2026-01-19');
INSERT INTO flight_instances VALUES (6263419, 18458, 409047, '2026-02-09', '2026-02-28');
INSERT INTO flight_instances VALUES (4194348, 18458, 476120, '2026-02-20', '2026-02-07');
INSERT INTO flight_instances VALUES (9069533, 48474, 349072, '2026-01-10', '2026-01-21');
INSERT INTO flight_instances VALUES (3943975, 18458, 210109, '2026-02-25', '2026-01-28');
INSERT INTO flight_instances VALUES (3573872, 68200, 391437, '2026-02-02', '2026-02-13');
INSERT INTO flight_instances VALUES (3992344, 63706, 498354, '2026-02-09', '2026-01-14');
INSERT INTO flight_instances VALUES (7212678, 64193, 469947, '2026-01-22', '2026-01-21');
INSERT INTO flight_instances VALUES (8233518, 76789, 332816, '2026-02-02', '2026-02-12');
INSERT INTO flight_instances VALUES (9871410, 22052, 416626, '2026-01-17', '2026-01-02');
INSERT INTO flight_instances VALUES (2825303, 98299, 210109, '2026-02-18', '2026-01-18');
INSERT INTO flight_instances VALUES (1396742, 15422, 241883, '2026-03-01', '2026-01-07');
INSERT INTO flight_instances VALUES (6331223, 63706, 199857, '2026-01-24', '2026-01-21');
INSERT INTO flight_instances VALUES (9893294, 28969, 161123, '2026-02-27', '2026-03-01');
INSERT INTO flight_instances VALUES (8451297, 44245, 118597, '2026-01-02', '2026-02-05');
INSERT INTO flight_instances VALUES (1937663, 98299, 118597, '2026-01-02', '2026-02-16');
INSERT INTO flight_instances VALUES (2147947, 31643, 205114, '2026-02-28', '2026-02-21');
INSERT INTO flight_instances VALUES (5412984, 48474, 161123, '2026-02-15', '2026-01-11');
INSERT INTO flight_instances VALUES (5396660, 57909, 286902, '2026-01-26', '2026-01-15');
INSERT INTO flight_instances VALUES (7270785, 48474, 402036, '2026-01-20', '2026-02-15');
INSERT INTO flight_instances VALUES (7760543, 57784, 241883, '2026-01-30', '2026-01-13');
INSERT INTO flight_instances VALUES (2301473, 57909, 299049, '2026-02-27', '2026-02-18');
INSERT INTO flight_instances VALUES (8464498, 55587, 324988, '2026-02-28', '2026-02-18');
INSERT INTO flight_instances VALUES (9588728, 25309, 253598, '2026-01-21', '2026-02-08');
INSERT INTO flight_instances VALUES (9247572, 15422, 488951, '2026-01-17', '2026-02-05');
INSERT INTO flight_instances VALUES (4457810, 76789, 241883, '2026-01-29', '2026-01-23');
INSERT INTO flight_instances VALUES (5365917, 57909, 431798, '2026-01-17', '2026-01-31');
INSERT INTO flight_instances VALUES (1937079, 89419, 431798, '2026-02-10', '2026-01-23');
INSERT INTO flight_instances VALUES (6985676, 18290, 203970, '2026-02-23', '2026-02-04');
INSERT INTO flight_instances VALUES (4210135, 28969, 213701, '2026-02-06', '2026-01-14');
INSERT INTO flight_instances VALUES (8625473, 28969, 476120, '2026-01-17', '2026-01-25');
INSERT INTO flight_instances VALUES (7723635, 18458, 241883, '2026-02-06', '2026-01-31');
INSERT INTO flight_instances VALUES (7586012, 55587, 349910, '2026-01-22', '2026-02-10');
INSERT INTO flight_instances VALUES (4558100, 89419, 495397, '2026-02-08', '2026-02-27');
INSERT INTO flight_instances VALUES (9149002, 18458, 488951, '2026-02-08', '2026-02-08');
INSERT INTO flight_instances VALUES (4606989, 51615, 349072, '2026-02-28', '2026-02-15');
INSERT INTO flight_instances VALUES (3261762, 18458, 239256, '2026-01-02', '2026-02-22');
INSERT INTO flight_instances VALUES (8116500, 71423, 488951, '2026-02-21', '2026-02-04');
INSERT INTO flight_instances VALUES (3913709, 98299, 349072, '2026-02-01', '2026-01-19');
INSERT INTO flight_instances VALUES (7187624, 15422, 476262, '2026-01-20', '2026-02-11');
INSERT INTO flight_instances VALUES (6140098, 98299, 498354, '2026-01-30', '2026-01-05');
INSERT INTO flight_instances VALUES (9217315, 93959, 349072, '2026-02-27', '2026-01-16');
INSERT INTO flight_instances VALUES (5257971, 64143, 402036, '2026-02-08', '2026-02-10');
INSERT INTO flight_instances VALUES (8799848, 51615, 335790, '2026-02-07', '2026-02-23');
INSERT INTO flight_instances VALUES (7254171, 64193, 274807, '2026-02-08', '2026-01-02');
INSERT INTO flight_instances VALUES (7361233, 93959, 300353, '2026-01-23', '2026-02-14');
INSERT INTO flight_instances VALUES (3532976, 55587, 495397, '2026-02-13', '2026-01-10');
INSERT INTO flight_instances VALUES (9731449, 64143, 332816, '2026-01-15', '2026-01-05');
INSERT INTO flight_instances VALUES (9280052, 51615, 286902, '2026-02-17', '2026-01-06');
INSERT INTO flight_instances VALUES (7621190, 64143, 203046, '2026-01-26', '2026-02-22');
INSERT INTO flight_instances VALUES (5600021, 48474, 220321, '2026-01-26', '2026-01-21');
INSERT INTO flight_instances VALUES (6497419, 27984, 476262, '2026-02-04', '2026-02-16');
INSERT INTO flight_instances VALUES (4106378, 89419, 332816, '2026-01-20', '2026-02-06');
INSERT INTO flight_instances VALUES (4918619, 48474, 488951, '2026-01-28', '2026-01-13');
INSERT INTO flight_instances VALUES (2364588, 64193, 495642, '2026-02-02', '2026-01-17');
INSERT INTO flight_instances VALUES (2435828, 60190, 203046, '2026-02-18', '2026-02-13');
INSERT INTO flight_instances VALUES (7716630, 44245, 237204, '2026-01-25', '2026-01-10');
INSERT INTO flight_instances VALUES (4840452, 36578, 391437, '2026-01-13', '2026-02-26');
INSERT INTO flight_instances VALUES (8160654, 18290, 391437, '2026-01-03', '2026-01-01');
INSERT INTO flight_instances VALUES (8549467, 43706, 215664, '2026-01-25', '2026-01-28');
INSERT INTO flight_instances VALUES (7265471, 51615, 258570, '2026-01-09', '2026-01-10');
INSERT INTO flight_instances VALUES (7738170, 18290, 469947, '2026-01-28', '2026-03-01');
INSERT INTO flight_instances VALUES (8009218, 89419, 203046, '2026-01-23', '2026-01-26');
INSERT INTO flight_instances VALUES (1852406, 25309, 349910, '2026-03-01', '2026-01-07');
INSERT INTO flight_instances VALUES (8395388, 18290, 118597, '2026-02-03', '2026-01-13');
INSERT INTO flight_instances VALUES (4002859, 51615, 220321, '2026-02-22', '2026-02-22');
INSERT INTO flight_instances VALUES (3407801, 59622, 210109, '2026-01-23', '2026-01-28');
INSERT INTO flight_instances VALUES (8350419, 18458, 495397, '2026-02-27', '2026-02-05');
INSERT INTO flight_instances VALUES (2715474, 27984, 213701, '2026-01-28', '2026-01-26');
INSERT INTO flight_instances VALUES (9996911, 22557, 300353, '2026-02-16', '2026-02-22');
INSERT INTO flight_instances VALUES (2548688, 48474, 146246, '2026-02-14', '2026-01-26');
INSERT INTO flight_instances VALUES (2049436, 93959, 205114, '2026-02-21', '2026-02-05');
INSERT INTO flight_instances VALUES (3253201, 93959, 119281, '2026-01-10', '2026-01-14');
INSERT INTO flight_instances VALUES (5031138, 98299, 146246, '2026-02-07', '2026-02-27');
INSERT INTO flight_instances VALUES (5453127, 44245, 203046, '2026-01-27', '2026-01-06');
INSERT INTO flight_instances VALUES (3217410, 64143, 469947, '2026-02-17', '2026-02-07');
INSERT INTO flight_instances VALUES (7419542, 18458, 215664, '2026-02-25', '2026-01-30');
INSERT INTO flight_instances VALUES (7192137, 25309, 243108, '2026-02-12', '2026-02-21');
INSERT INTO flight_instances VALUES (8598326, 43706, 210109, '2026-02-10', '2026-02-18');
INSERT INTO flight_instances VALUES (2939036, 44245, 488951, '2026-02-15', '2026-01-15');
INSERT INTO flight_instances VALUES (1174042, 36578, 203046, '2026-02-25', '2026-01-29');
INSERT INTO flight_instances VALUES (2584139, 68200, 476262, '2026-01-16', '2026-01-16');
INSERT INTO flight_instances VALUES (6438355, 55587, 299049, '2026-01-10', '2026-02-04');
INSERT INTO flight_instances VALUES (5324551, 18458, 488951, '2026-02-17', '2026-01-31');
INSERT INTO flight_instances VALUES (9835061, 64143, 205114, '2026-01-09', '2026-01-27');
INSERT INTO flight_instances VALUES (2161933, 59622, 172593, '2026-02-19', '2026-01-11');
INSERT INTO flight_instances VALUES (7917845, 57909, 324988, '2026-02-25', '2026-02-18');
INSERT INTO flight_instances VALUES (1011587, 22052, 184328, '2026-02-19', '2026-01-31');
INSERT INTO flight_instances VALUES (3535178, 18290, 495642, '2026-02-03', '2026-01-13');
INSERT INTO flight_instances VALUES (7158582, 15422, 241883, '2026-02-02', '2026-02-13');
INSERT INTO flight_instances VALUES (1283535, 64193, 467154, '2026-01-04', '2026-01-23');
INSERT INTO flight_instances VALUES (5752377, 27984, 332816, '2026-01-05', '2026-01-02');
INSERT INTO flight_instances VALUES (4875030, 31643, 487571, '2026-02-18', '2026-02-18');
INSERT INTO flight_instances VALUES (1810283, 64193, 262209, '2026-02-14', '2026-01-26');
INSERT INTO flight_instances VALUES (4575389, 51615, 416626, '2026-02-26', '2026-02-07');
INSERT INTO flight_instances VALUES (1276664, 71423, 286902, '2026-01-02', '2026-01-31');
INSERT INTO flight_instances VALUES (6823556, 25309, 416626, '2026-01-18', '2026-02-12');
INSERT INTO flight_instances VALUES (3439087, 18290, 346288, '2026-02-12', '2026-02-21');
INSERT INTO flight_instances VALUES (9320289, 18290, 411944, '2026-02-10', '2026-01-16');
INSERT INTO flight_instances VALUES (6951337, 59622, 476120, '2026-02-04', '2026-02-28');
INSERT INTO flight_instances VALUES (4549759, 60190, 495397, '2026-02-03', '2026-02-10');
INSERT INTO flight_instances VALUES (9125046, 18290, 253598, '2026-02-27', '2026-02-16');
INSERT INTO flight_instances VALUES (5622823, 64193, 224948, '2026-02-02', '2026-02-15');
INSERT INTO flight_instances VALUES (3274230, 18458, 324988, '2026-01-17', '2026-01-06');
INSERT INTO flight_instances VALUES (7534460, 55587, 416626, '2026-02-21', '2026-02-05');
INSERT INTO flight_instances VALUES (7900200, 55587, 391437, '2026-02-25', '2026-01-31');
INSERT INTO flight_instances VALUES (7184418, 22052, 146246, '2026-01-18', '2026-02-28');
INSERT INTO flight_instances VALUES (6251755, 18458, 274807, '2026-01-06', '2026-02-13');
INSERT INTO flight_instances VALUES (4267259, 22052, 262209, '2026-01-15', '2026-01-12');
INSERT INTO flight_instances VALUES (5789445, 63706, 349072, '2026-02-20', '2026-01-22');
INSERT INTO flight_instances VALUES (6293275, 22557, 487571, '2026-02-20', '2026-02-26');
INSERT INTO flight_instances VALUES (6352835, 48474, 495642, '2026-01-03', '2026-01-26');
INSERT INTO flight_instances VALUES (4728867, 63706, 210109, '2026-02-22', '2026-01-01');
INSERT INTO flight_instances VALUES (9856160, 15422, 239256, '2026-01-16', '2026-02-03');
INSERT INTO flight_instances VALUES (1790691, 28969, 231824, '2026-01-07', '2026-01-16');
INSERT INTO flight_instances VALUES (5695864, 60190, 241883, '2026-01-22', '2026-01-16');
INSERT INTO flight_instances VALUES (3156391, 60190, 268257, '2026-02-17', '2026-01-19');
INSERT INTO flight_instances VALUES (9446211, 15422, 146246, '2026-02-11', '2026-01-13');
INSERT INTO flight_instances VALUES (2483163, 57909, 469947, '2026-01-23', '2026-01-23');
INSERT INTO flight_instances VALUES (8264571, 63706, 199857, '2026-02-20', '2026-02-14');
INSERT INTO flight_instances VALUES (7755433, 68200, 476262, '2026-02-09', '2026-01-24');
INSERT INTO flight_instances VALUES (6474158, 36578, 416626, '2026-01-13', '2026-01-30');
INSERT INTO flight_instances VALUES (5543629, 64143, 476120, '2026-02-19', '2026-02-18');
INSERT INTO flight_instances VALUES (5905521, 98299, 253598, '2026-01-14', '2026-01-19');
INSERT INTO flight_instances VALUES (9824974, 64143, 205114, '2026-02-08', '2026-02-11');
INSERT INTO flight_instances VALUES (6973463, 57909, 349072, '2026-02-27', '2026-02-28');
INSERT INTO flight_instances VALUES (5086888, 57909, 469947, '2026-01-16', '2026-02-12');
INSERT INTO flight_instances VALUES (7523708, 28969, 184328, '2026-02-19', '2026-02-05');
INSERT INTO flight_instances VALUES (6522899, 22052, 402036, '2026-02-22', '2026-02-07');
INSERT INTO flight_instances VALUES (7347138, 43706, 407840, '2026-01-28', '2026-01-05');
INSERT INTO flight_instances VALUES (8636488, 44245, 467154, '2026-01-05', '2026-02-28');
INSERT INTO flight_instances VALUES (4621836, 89419, 495642, '2026-02-12', '2026-02-20');
INSERT INTO flight_instances VALUES (7081419, 18290, 495642, '2026-02-26', '2026-02-18');
INSERT INTO flight_instances VALUES (7128721, 93959, 102852, '2026-01-27', '2026-01-05');
INSERT INTO flight_instances VALUES (2941961, 63706, 349910, '2026-01-15', '2026-01-23');
INSERT INTO flight_instances VALUES (3367826, 60190, 243108, '2026-02-03', '2026-01-01');
INSERT INTO flight_instances VALUES (6547089, 18290, 172593, '2026-01-09', '2026-01-31');
INSERT INTO flight_instances VALUES (4339509, 68200, 286902, '2026-01-14', '2026-01-08');
INSERT INTO flight_instances VALUES (6041552, 64143, 274807, '2026-01-24', '2026-02-07');
INSERT INTO flight_instances VALUES (5438314, 22557, 208632, '2026-02-06', '2026-02-14');
INSERT INTO flight_instances VALUES (2268687, 22052, 409047, '2026-01-12', '2026-01-07');
INSERT INTO flight_instances VALUES (7132352, 18290, 476262, '2026-02-26', '2026-02-02');
INSERT INTO flight_instances VALUES (2139382, 22557, 119281, '2026-01-22', '2026-01-01');
INSERT INTO flight_instances VALUES (4235741, 60190, 146246, '2026-01-30', '2026-01-17');
INSERT INTO flight_instances VALUES (5880560, 64143, 286902, '2026-02-21', '2026-02-06');
INSERT INTO flight_instances VALUES (8773254, 18290, 409047, '2026-01-05', '2026-01-08');
INSERT INTO flight_instances VALUES (9868315, 15422, 239256, '2026-02-23', '2026-01-25');
INSERT INTO flight_instances VALUES (3646390, 25309, 495397, '2026-01-09', '2026-01-26');
INSERT INTO flight_instances VALUES (8844414, 55587, 203046, '2026-01-22', '2026-01-12');
INSERT INTO flight_instances VALUES (7900523, 18290, 203970, '2026-01-11', '2026-02-11');
INSERT INTO flight_instances VALUES (5560916, 43706, 172593, '2026-02-20', '2026-01-25');
INSERT INTO flight_instances VALUES (2821958, 36578, 102852, '2026-02-04', '2026-02-20');
INSERT INTO flight_instances VALUES (1941709, 51615, 146246, '2026-02-25', '2026-01-25');
INSERT INTO flight_instances VALUES (9242633, 89419, 435244, '2026-02-19', '2026-01-25');
INSERT INTO flight_instances VALUES (5387189, 28969, 208632, '2026-01-20', '2026-01-15');
INSERT INTO flight_instances VALUES (6757970, 28969, 495397, '2026-01-20', '2026-01-05');
INSERT INTO flight_instances VALUES (9543412, 59622, 407840, '2026-01-28', '2026-02-02');
INSERT INTO flight_instances VALUES (3407931, 71423, 385422, '2026-01-16', '2026-01-08');
INSERT INTO flight_instances VALUES (5716025, 51615, 118597, '2026-02-14', '2026-02-26');
INSERT INTO flight_instances VALUES (7104486, 36578, 385422, '2026-02-13', '2026-01-08');
INSERT INTO flight_instances VALUES (8135053, 76789, 215664, '2026-02-02', '2026-01-27');
INSERT INTO flight_instances VALUES (9999707, 76789, 409047, '2026-02-21', '2026-02-13');
INSERT INTO flight_instances VALUES (2430510, 27984, 208632, '2026-02-17', '2026-01-28');
INSERT INTO flight_instances VALUES (6629300, 25309, 262209, '2026-01-07', '2026-01-29');
INSERT INTO flight_instances VALUES (7219567, 22052, 220321, '2026-01-26', '2026-01-04');
INSERT INTO flight_instances VALUES (4129834, 15422, 243108, '2026-01-04', '2026-02-28');
INSERT INTO flight_instances VALUES (3849130, 22052, 253016, '2026-02-16', '2026-01-22');
INSERT INTO flight_instances VALUES (3776496, 28969, 391437, '2026-03-01', '2026-01-22');
INSERT INTO flight_instances VALUES (9801074, 63706, 335790, '2026-01-21', '2026-02-04');
INSERT INTO flight_instances VALUES (4189898, 18458, 349910, '2026-01-28', '2026-02-23');
INSERT INTO flight_instances VALUES (9516891, 64193, 102852, '2026-01-23', '2026-02-26');
INSERT INTO flight_instances VALUES (8131151, 76789, 237204, '2026-01-03', '2026-03-01');
INSERT INTO flight_instances VALUES (4220911, 43706, 299049, '2026-01-20', '2026-02-03');
INSERT INTO flight_instances VALUES (5397311, 59622, 487571, '2026-02-16', '2026-02-14');
INSERT INTO flight_instances VALUES (6891024, 60190, 300353, '2026-01-11', '2026-02-21');
INSERT INTO flight_instances VALUES (4162969, 64143, 335790, '2026-01-28', '2026-02-26');
INSERT INTO flight_instances VALUES (3468930, 71423, 253016, '2026-02-02', '2026-02-10');
INSERT INTO flight_instances VALUES (5097407, 44245, 172593, '2026-01-07', '2026-01-08');
INSERT INTO flight_instances VALUES (5305535, 98299, 237204, '2026-02-06', '2026-01-29');
INSERT INTO flight_instances VALUES (9560591, 63706, 208632, '2026-02-27', '2026-03-01');
INSERT INTO flight_instances VALUES (2898067, 68200, 203970, '2026-02-01', '2026-02-14');
INSERT INTO flight_instances VALUES (2629240, 51615, 213701, '2026-03-01', '2026-01-16');
INSERT INTO flight_instances VALUES (2328900, 48474, 253598, '2026-01-16', '2026-01-10');
INSERT INTO flight_instances VALUES (6990768, 22557, 208632, '2026-01-29', '2026-01-21');
INSERT INTO flight_instances VALUES (1568931, 76789, 203046, '2026-03-01', '2026-02-20');
INSERT INTO flight_instances VALUES (6989448, 15422, 215664, '2026-02-04', '2026-02-20');
INSERT INTO flight_instances VALUES (4317681, 55587, 409047, '2026-02-25', '2026-01-12');
INSERT INTO flight_instances VALUES (1618680, 76789, 239256, '2026-01-11', '2026-03-01');
INSERT INTO flight_instances VALUES (5351254, 31643, 215664, '2026-02-24', '2026-01-15');
INSERT INTO flight_instances VALUES (5429448, 76789, 407840, '2026-01-16', '2026-01-28');
INSERT INTO flight_instances VALUES (7636409, 57909, 498354, '2026-02-13', '2026-01-12');
INSERT INTO flight_instances VALUES (5708088, 76789, 243108, '2026-01-27', '2026-01-11');
INSERT INTO flight_instances VALUES (3765719, 36578, 416626, '2026-02-25', '2026-02-23');
INSERT INTO flight_instances VALUES (1609466, 71423, 258570, '2026-01-14', '2026-02-26');
INSERT INTO flight_instances VALUES (9452670, 98299, 208632, '2026-02-12', '2026-01-05');
INSERT INTO flight_instances VALUES (3064117, 28969, 268257, '2026-01-31', '2026-01-28');
INSERT INTO flight_instances VALUES (1567935, 57784, 215664, '2026-02-02', '2026-01-08');
INSERT INTO flight_instances VALUES (1153975, 98299, 205114, '2026-01-13', '2026-01-08');
INSERT INTO flight_instances VALUES (9233167, 98299, 262209, '2026-01-05', '2026-02-10');
INSERT INTO flight_instances VALUES (9746131, 31643, 102852, '2026-02-17', '2026-01-16');
INSERT INTO flight_instances VALUES (5441830, 36578, 274807, '2026-01-16', '2026-01-24');
INSERT INTO flight_instances VALUES (5830396, 36578, 495642, '2026-01-17', '2026-03-01');
INSERT INTO flight_instances VALUES (4982090, 68200, 203046, '2026-01-19', '2026-02-08');
INSERT INTO flight_instances VALUES (2798481, 18290, 239256, '2026-02-21', '2026-01-05');
INSERT INTO flight_instances VALUES (2912971, 22557, 118597, '2026-01-26', '2026-02-03');
INSERT INTO flight_instances VALUES (5586329, 98299, 210109, '2026-02-04', '2026-01-26');
INSERT INTO flight_instances VALUES (3102727, 93959, 495397, '2026-02-20', '2026-01-09');
INSERT INTO flight_instances VALUES (6974994, 18290, 243108, '2026-01-06', '2026-02-23');
INSERT INTO flight_instances VALUES (4562234, 98299, 253598, '2026-02-14', '2026-02-02');
INSERT INTO flight_instances VALUES (8733436, 98299, 239256, '2026-02-14', '2026-01-22');
INSERT INTO flight_instances VALUES (4886962, 44245, 335790, '2026-02-17', '2026-01-21');
INSERT INTO flight_instances VALUES (2323047, 51615, 332816, '2026-01-07', '2026-01-30');
INSERT INTO flight_instances VALUES (3255694, 64193, 239256, '2026-02-23', '2026-01-28');
INSERT INTO flight_instances VALUES (8922328, 57784, 146246, '2026-02-11', '2026-01-01');
INSERT INTO flight_instances VALUES (9649867, 36578, 495397, '2026-01-01', '2026-01-17');
INSERT INTO flight_instances VALUES (2993419, 60190, 498354, '2026-01-12', '2026-02-18');
INSERT INTO flight_instances VALUES (5360250, 55587, 199857, '2026-02-03', '2026-02-24');
INSERT INTO flight_instances VALUES (8214992, 64143, 349910, '2026-01-20', '2026-02-13');
INSERT INTO flight_instances VALUES (6404272, 60190, 299049, '2026-01-10', '2026-02-23');
INSERT INTO flight_instances VALUES (6249455, 60190, 102852, '2026-02-06', '2026-02-04');
INSERT INTO flight_instances VALUES (7899533, 15422, 119281, '2026-02-09', '2026-01-16');
INSERT INTO flight_instances VALUES (2175540, 68200, 469947, '2026-02-15', '2026-01-22');
INSERT INTO flight_instances VALUES (2935330, 15422, 258570, '2026-02-12', '2026-02-08');
INSERT INTO flight_instances VALUES (7142887, 44245, 416626, '2026-01-29', '2026-01-05');
INSERT INTO flight_instances VALUES (6866868, 98299, 239256, '2026-01-21', '2026-01-12');
INSERT INTO flight_instances VALUES (9036909, 44245, 435244, '2026-01-26', '2026-01-22');
INSERT INTO flight_instances VALUES (2626214, 76789, 213701, '2026-01-01', '2026-02-17');
INSERT INTO flight_instances VALUES (8146061, 25309, 118597, '2026-02-24', '2026-02-21');
INSERT INTO flight_instances VALUES (7708459, 89419, 253598, '2026-01-02', '2026-01-13');
INSERT INTO flight_instances VALUES (6686886, 93959, 210109, '2026-02-26', '2026-01-12');
INSERT INTO flight_instances VALUES (8252909, 25309, 324988, '2026-01-19', '2026-01-16');
INSERT INTO flight_instances VALUES (7271632, 55587, 332816, '2026-02-14', '2026-02-22');
INSERT INTO flight_instances VALUES (7424745, 27984, 161123, '2026-02-17', '2026-02-02');
INSERT INTO flight_instances VALUES (8942573, 57784, 488951, '2026-01-15', '2026-02-15');
INSERT INTO flight_instances VALUES (4396422, 57909, 487571, '2026-02-15', '2026-01-12');
INSERT INTO flight_instances VALUES (5321846, 60190, 391437, '2026-01-05', '2026-01-08');

-- =========== skymill.cargo_flights (generic) ==========

DROP TABLE IF EXISTS cargo_flights;

CREATE TABLE cargo_flights (
  id INT NOT NULL,
  aircraft_id INT NOT NULL,
  segment_id INT NOT NULL,
  departure_date DATE NOT NULL,
  arrival_date DATE NOT NULL
);

INSERT INTO cargo_flights VALUES (548764, 22052, 416626, '2026-02-11', '2026-02-15');
INSERT INTO cargo_flights VALUES (454131, 57909, 469947, '2026-01-08', '2026-01-08');
INSERT INTO cargo_flights VALUES (485709, 28969, 495397, '2026-01-24', '2026-02-05');
INSERT INTO cargo_flights VALUES (820670, 22557, 286902, '2026-02-16', '2026-02-26');
INSERT INTO cargo_flights VALUES (111261, 76789, 268257, '2026-02-11', '2026-01-29');
INSERT INTO cargo_flights VALUES (603472, 18458, 237204, '2026-02-28', '2026-01-14');
INSERT INTO cargo_flights VALUES (432479, 22052, 495397, '2026-02-19', '2026-02-14');
INSERT INTO cargo_flights VALUES (649129, 55587, 224948, '2026-02-28', '2026-02-25');
INSERT INTO cargo_flights VALUES (192512, 60190, 498354, '2026-02-04', '2026-02-13');
INSERT INTO cargo_flights VALUES (478096, 48474, 411944, '2026-02-25', '2026-02-10');
INSERT INTO cargo_flights VALUES (374414, 31643, 300353, '2026-02-24', '2026-02-21');
INSERT INTO cargo_flights VALUES (515777, 57909, 469947, '2026-01-30', '2026-02-18');
INSERT INTO cargo_flights VALUES (872173, 18458, 324988, '2026-01-19', '2026-02-28');
INSERT INTO cargo_flights VALUES (772284, 55587, 385422, '2026-02-16', '2026-01-12');
INSERT INTO cargo_flights VALUES (748441, 36578, 231824, '2026-01-21', '2026-02-17');
INSERT INTO cargo_flights VALUES (246811, 31643, 258570, '2026-01-14', '2026-02-09');
INSERT INTO cargo_flights VALUES (934201, 18290, 332816, '2026-01-16', '2026-02-12');
INSERT INTO cargo_flights VALUES (388775, 51615, 274807, '2026-01-26', '2026-02-13');
INSERT INTO cargo_flights VALUES (558006, 60190, 300353, '2026-01-16', '2026-02-13');
INSERT INTO cargo_flights VALUES (675736, 27984, 335790, '2026-01-10', '2026-01-23');
INSERT INTO cargo_flights VALUES (228536, 59622, 253598, '2026-02-07', '2026-01-05');
INSERT INTO cargo_flights VALUES (154051, 57784, 332816, '2026-02-10', '2026-01-12');
INSERT INTO cargo_flights VALUES (138243, 55587, 299049, '2026-01-27', '2026-02-15');
INSERT INTO cargo_flights VALUES (112682, 68200, 253598, '2026-01-22', '2026-02-17');
INSERT INTO cargo_flights VALUES (100951, 18458, 220321, '2026-01-17', '2026-03-01');
INSERT INTO cargo_flights VALUES (260977, 22052, 258570, '2026-01-04', '2026-01-29');
INSERT INTO cargo_flights VALUES (104279, 43706, 224948, '2026-01-30', '2026-02-02');
INSERT INTO cargo_flights VALUES (930449, 27984, 224948, '2026-01-25', '2026-01-24');
INSERT INTO cargo_flights VALUES (218459, 55587, 241883, '2026-01-21', '2026-01-02');
INSERT INTO cargo_flights VALUES (804302, 93959, 495397, '2026-02-21', '2026-01-28');
INSERT INTO cargo_flights VALUES (132137, 36578, 253016, '2026-01-24', '2026-02-26');
INSERT INTO cargo_flights VALUES (821200, 68200, 349072, '2026-02-02', '2026-02-04');
INSERT INTO cargo_flights VALUES (786040, 44245, 286902, '2026-01-03', '2026-02-19');
INSERT INTO cargo_flights VALUES (258212, 63706, 385422, '2026-02-10', '2026-01-11');
INSERT INTO cargo_flights VALUES (705514, 44245, 300353, '2026-03-01', '2026-01-27');
INSERT INTO cargo_flights VALUES (140265, 57909, 467154, '2026-01-27', '2026-02-17');
INSERT INTO cargo_flights VALUES (630626, 59622, 431798, '2026-02-28', '2026-02-16');
INSERT INTO cargo_flights VALUES (418892, 71423, 495397, '2026-01-30', '2026-01-08');
INSERT INTO cargo_flights VALUES (481087, 98299, 498354, '2026-02-10', '2026-01-04');
INSERT INTO cargo_flights VALUES (954310, 68200, 253016, '2026-01-24', '2026-02-24');
INSERT INTO cargo_flights VALUES (444171, 15422, 346288, '2026-01-06', '2026-02-22');
INSERT INTO cargo_flights VALUES (179931, 93959, 172593, '2026-02-22', '2026-02-03');
INSERT INTO cargo_flights VALUES (152288, 36578, 391437, '2026-02-03', '2026-02-22');
INSERT INTO cargo_flights VALUES (229599, 22052, 416626, '2026-01-16', '2026-02-25');
INSERT INTO cargo_flights VALUES (645708, 76789, 258570, '2026-01-10', '2026-02-19');
INSERT INTO cargo_flights VALUES (655625, 22557, 488951, '2026-01-24', '2026-01-25');
INSERT INTO cargo_flights VALUES (886442, 48474, 349910, '2026-01-11', '2026-01-22');
INSERT INTO cargo_flights VALUES (315260, 22052, 161123, '2026-02-21', '2026-01-11');
INSERT INTO cargo_flights VALUES (995013, 57784, 231824, '2026-02-11', '2026-02-25');
INSERT INTO cargo_flights VALUES (811202, 93959, 391437, '2026-01-28', '2026-02-10');
INSERT INTO cargo_flights VALUES (635428, 76789, 487571, '2026-01-19', '2026-01-17');
INSERT INTO cargo_flights VALUES (215631, 48474, 300353, '2026-02-15', '2026-01-25');
INSERT INTO cargo_flights VALUES (966675, 64143, 161123, '2026-01-31', '2026-01-07');
INSERT INTO cargo_flights VALUES (825524, 22557, 346288, '2026-02-25', '2026-01-23');
INSERT INTO cargo_flights VALUES (143793, 60190, 402036, '2026-01-24', '2026-01-26');
INSERT INTO cargo_flights VALUES (630738, 22052, 402036, '2026-02-11', '2026-01-15');
INSERT INTO cargo_flights VALUES (205965, 89419, 237204, '2026-01-14', '2026-01-17');
INSERT INTO cargo_flights VALUES (101490, 64193, 332816, '2026-01-30', '2026-01-29');
INSERT INTO cargo_flights VALUES (639405, 60190, 467154, '2026-01-17', '2026-01-11');
INSERT INTO cargo_flights VALUES (245955, 18458, 488951, '2026-01-19', '2026-02-08');
INSERT INTO cargo_flights VALUES (817118, 31643, 258570, '2026-02-22', '2026-02-05');
INSERT INTO cargo_flights VALUES (648594, 98299, 203046, '2026-02-12', '2026-01-10');
INSERT INTO cargo_flights VALUES (750060, 59622, 431798, '2026-01-28', '2026-02-02');
INSERT INTO cargo_flights VALUES (372133, 76789, 224948, '2026-02-24', '2026-02-28');
INSERT INTO cargo_flights VALUES (672628, 18458, 409047, '2026-02-05', '2026-02-21');
INSERT INTO cargo_flights VALUES (968358, 63706, 118597, '2026-01-06', '2026-01-27');
INSERT INTO cargo_flights VALUES (795993, 18458, 402036, '2026-01-06', '2026-02-12');
INSERT INTO cargo_flights VALUES (986003, 71423, 391437, '2026-02-19', '2026-01-22');
INSERT INTO cargo_flights VALUES (665518, 15422, 299049, '2026-01-13', '2026-01-20');
INSERT INTO cargo_flights VALUES (881199, 31643, 351580, '2026-02-13', '2026-02-17');
INSERT INTO cargo_flights VALUES (137796, 93959, 299049, '2026-02-20', '2026-02-04');
INSERT INTO cargo_flights VALUES (627122, 57784, 203046, '2026-02-15', '2026-01-22');
INSERT INTO cargo_flights VALUES (111728, 57784, 335790, '2026-01-03', '2026-01-22');
INSERT INTO cargo_flights VALUES (264073, 15422, 146246, '2026-01-25', '2026-02-26');
INSERT INTO cargo_flights VALUES (960134, 36578, 213701, '2026-01-15', '2026-03-01');
INSERT INTO cargo_flights VALUES (679715, 57909, 208632, '2026-01-15', '2026-01-31');
INSERT INTO cargo_flights VALUES (525992, 71423, 253016, '2026-01-30', '2026-01-28');
INSERT INTO cargo_flights VALUES (675047, 48474, 199857, '2026-01-06', '2026-01-26');
INSERT INTO cargo_flights VALUES (320679, 22052, 435244, '2026-02-18', '2026-01-18');
INSERT INTO cargo_flights VALUES (797114, 76789, 213701, '2026-02-27', '2026-01-01');
INSERT INTO cargo_flights VALUES (238708, 43706, 495397, '2026-01-14', '2026-02-25');
INSERT INTO cargo_flights VALUES (162512, 25309, 476262, '2026-01-20', '2026-01-01');
INSERT INTO cargo_flights VALUES (857923, 48474, 476120, '2026-02-06', '2026-01-30');
INSERT INTO cargo_flights VALUES (891029, 22052, 215664, '2026-02-03', '2026-02-25');
INSERT INTO cargo_flights VALUES (845448, 25309, 243108, '2026-02-06', '2026-01-13');
INSERT INTO cargo_flights VALUES (292122, 71423, 274807, '2026-01-28', '2026-02-01');
INSERT INTO cargo_flights VALUES (587550, 22557, 118597, '2026-01-29', '2026-02-16');
INSERT INTO cargo_flights VALUES (865000, 36578, 258570, '2026-01-26', '2026-02-28');
INSERT INTO cargo_flights VALUES (947346, 27984, 199857, '2026-02-24', '2026-01-23');
INSERT INTO cargo_flights VALUES (134963, 31643, 324988, '2026-01-26', '2026-02-18');
INSERT INTO cargo_flights VALUES (503052, 18458, 495397, '2026-01-28', '2026-02-02');
INSERT INTO cargo_flights VALUES (674547, 63706, 224948, '2026-01-31', '2026-02-15');
INSERT INTO cargo_flights VALUES (806922, 27984, 407840, '2026-01-20', '2026-01-26');
INSERT INTO cargo_flights VALUES (103424, 64143, 172593, '2026-01-22', '2026-02-13');
INSERT INTO cargo_flights VALUES (642308, 64193, 411944, '2026-01-17', '2026-01-10');
INSERT INTO cargo_flights VALUES (489325, 15422, 220321, '2026-02-21', '2026-02-10');
INSERT INTO cargo_flights VALUES (913321, 60190, 407840, '2026-01-04', '2026-02-06');
INSERT INTO cargo_flights VALUES (473469, 64193, 391437, '2026-02-25', '2026-02-01');
INSERT INTO cargo_flights VALUES (767682, 71423, 172593, '2026-01-25', '2026-02-23');
INSERT INTO cargo_flights VALUES (653303, 28969, 349910, '2026-01-29', '2026-02-01');
INSERT INTO cargo_flights VALUES (689501, 57909, 467154, '2026-02-25', '2026-01-13');
INSERT INTO cargo_flights VALUES (812569, 31643, 467154, '2026-02-08', '2026-01-05');
INSERT INTO cargo_flights VALUES (951896, 71423, 286902, '2026-01-23', '2026-02-08');
INSERT INTO cargo_flights VALUES (947912, 59622, 231824, '2026-01-11', '2026-01-17');
INSERT INTO cargo_flights VALUES (597861, 48474, 239256, '2026-01-14', '2026-01-22');
INSERT INTO cargo_flights VALUES (659308, 60190, 407840, '2026-01-13', '2026-01-16');
INSERT INTO cargo_flights VALUES (726870, 22557, 237204, '2026-01-08', '2026-02-28');
INSERT INTO cargo_flights VALUES (579069, 89419, 239256, '2026-02-13', '2026-01-18');
INSERT INTO cargo_flights VALUES (230086, 64193, 299049, '2026-02-26', '2026-02-11');
INSERT INTO cargo_flights VALUES (498393, 98299, 253016, '2026-01-25', '2026-01-18');
INSERT INTO cargo_flights VALUES (304358, 68200, 268257, '2026-01-06', '2026-01-23');
INSERT INTO cargo_flights VALUES (190402, 18458, 416626, '2026-01-22', '2026-01-26');
INSERT INTO cargo_flights VALUES (957050, 64193, 231824, '2026-01-04', '2026-01-04');
INSERT INTO cargo_flights VALUES (364415, 76789, 469947, '2026-02-05', '2026-01-05');
INSERT INTO cargo_flights VALUES (831053, 57909, 205114, '2026-02-22', '2026-01-15');
INSERT INTO cargo_flights VALUES (978411, 28969, 184328, '2026-01-28', '2026-01-05');
INSERT INTO cargo_flights VALUES (991369, 25309, 300353, '2026-01-04', '2026-02-05');
INSERT INTO cargo_flights VALUES (921131, 64143, 488951, '2026-02-16', '2026-02-10');
INSERT INTO cargo_flights VALUES (826280, 27984, 469947, '2026-01-21', '2026-01-26');
INSERT INTO cargo_flights VALUES (676663, 36578, 335790, '2026-01-11', '2026-02-25');
INSERT INTO cargo_flights VALUES (251782, 31643, 237204, '2026-02-04', '2026-01-01');
INSERT INTO cargo_flights VALUES (587042, 22052, 332816, '2026-01-20', '2026-02-15');
INSERT INTO cargo_flights VALUES (452931, 63706, 286902, '2026-01-12', '2026-01-09');
INSERT INTO cargo_flights VALUES (286354, 22557, 495642, '2026-02-25', '2026-03-01');
INSERT INTO cargo_flights VALUES (915437, 76789, 203970, '2026-02-06', '2026-02-02');
INSERT INTO cargo_flights VALUES (647142, 68200, 208632, '2026-02-18', '2026-01-24');
INSERT INTO cargo_flights VALUES (968678, 36578, 467154, '2026-02-03', '2026-01-05');
INSERT INTO cargo_flights VALUES (837293, 22052, 385422, '2026-02-01', '2026-01-22');
INSERT INTO cargo_flights VALUES (112590, 60190, 237204, '2026-01-16', '2026-01-13');
INSERT INTO cargo_flights VALUES (301060, 22052, 172593, '2026-02-01', '2026-01-12');
INSERT INTO cargo_flights VALUES (571324, 15422, 262209, '2026-02-15', '2026-01-08');
INSERT INTO cargo_flights VALUES (159467, 76789, 184328, '2026-02-13', '2026-02-18');
INSERT INTO cargo_flights VALUES (465623, 71423, 253016, '2026-01-08', '2026-01-12');
INSERT INTO cargo_flights VALUES (368235, 36578, 213701, '2026-01-19', '2026-02-21');
INSERT INTO cargo_flights VALUES (894771, 28969, 262209, '2026-02-21', '2026-01-13');
INSERT INTO cargo_flights VALUES (337508, 76789, 495397, '2026-01-08', '2026-01-17');
INSERT INTO cargo_flights VALUES (696943, 63706, 146246, '2026-01-20', '2026-02-18');
INSERT INTO cargo_flights VALUES (883660, 15422, 435244, '2026-02-28', '2026-02-12');
INSERT INTO cargo_flights VALUES (333226, 31643, 184328, '2026-02-02', '2026-02-16');
INSERT INTO cargo_flights VALUES (401926, 18290, 495397, '2026-01-10', '2026-02-15');
INSERT INTO cargo_flights VALUES (756079, 22052, 208632, '2026-01-16', '2026-01-06');
INSERT INTO cargo_flights VALUES (242676, 22557, 431798, '2026-01-22', '2026-02-18');
INSERT INTO cargo_flights VALUES (947480, 31643, 416626, '2026-01-15', '2026-01-23');
INSERT INTO cargo_flights VALUES (739431, 25309, 208632, '2026-02-16', '2026-02-14');
INSERT INTO cargo_flights VALUES (462553, 76789, 409047, '2026-01-01', '2026-02-15');
INSERT INTO cargo_flights VALUES (622484, 57909, 119281, '2026-02-19', '2026-02-27');
INSERT INTO cargo_flights VALUES (792441, 18458, 215664, '2026-02-18', '2026-02-13');
INSERT INTO cargo_flights VALUES (742414, 68200, 119281, '2026-02-25', '2026-01-25');
INSERT INTO cargo_flights VALUES (433288, 76789, 391437, '2026-02-13', '2026-01-09');
INSERT INTO cargo_flights VALUES (147920, 57784, 409047, '2026-01-14', '2026-02-10');
INSERT INTO cargo_flights VALUES (670180, 18290, 349910, '2026-02-11', '2026-02-28');
INSERT INTO cargo_flights VALUES (702843, 59622, 431798, '2026-01-16', '2026-01-30');
INSERT INTO cargo_flights VALUES (236770, 36578, 391437, '2026-02-18', '2026-01-06');
INSERT INTO cargo_flights VALUES (529805, 98299, 467154, '2026-02-28', '2026-01-03');
INSERT INTO cargo_flights VALUES (720391, 22052, 161123, '2026-02-04', '2026-02-15');
INSERT INTO cargo_flights VALUES (765634, 51615, 102852, '2026-01-07', '2026-02-10');
INSERT INTO cargo_flights VALUES (352879, 18458, 299049, '2026-01-24', '2026-01-30');
INSERT INTO cargo_flights VALUES (223735, 48474, 274807, '2026-02-20', '2026-01-07');
INSERT INTO cargo_flights VALUES (256186, 36578, 199857, '2026-02-06', '2026-02-08');
INSERT INTO cargo_flights VALUES (421913, 60190, 253598, '2026-02-28', '2026-01-22');
INSERT INTO cargo_flights VALUES (268053, 89419, 402036, '2026-01-02', '2026-02-28');
INSERT INTO cargo_flights VALUES (606521, 22052, 203970, '2026-01-09', '2026-02-27');
INSERT INTO cargo_flights VALUES (680091, 43706, 199857, '2026-02-04', '2026-02-03');
INSERT INTO cargo_flights VALUES (853891, 71423, 391437, '2026-02-24', '2026-02-06');
INSERT INTO cargo_flights VALUES (232269, 57909, 349072, '2026-01-31', '2026-01-31');
INSERT INTO cargo_flights VALUES (386123, 76789, 435244, '2026-02-03', '2026-03-01');
INSERT INTO cargo_flights VALUES (354901, 31643, 253016, '2026-01-13', '2026-02-10');
INSERT INTO cargo_flights VALUES (570683, 76789, 199857, '2026-02-07', '2026-01-16');
INSERT INTO cargo_flights VALUES (432647, 76789, 231824, '2026-02-12', '2026-02-06');
INSERT INTO cargo_flights VALUES (473835, 28969, 476262, '2026-01-23', '2026-01-08');
INSERT INTO cargo_flights VALUES (231822, 57784, 476262, '2026-02-09', '2026-02-04');
INSERT INTO cargo_flights VALUES (967038, 63706, 335790, '2026-02-26', '2026-03-01');
INSERT INTO cargo_flights VALUES (503733, 64143, 487571, '2026-02-26', '2026-02-01');
INSERT INTO cargo_flights VALUES (403509, 18458, 208632, '2026-02-08', '2026-01-06');
INSERT INTO cargo_flights VALUES (549007, 89419, 286902, '2026-02-06', '2026-02-12');
INSERT INTO cargo_flights VALUES (987482, 63706, 407840, '2026-02-15', '2026-02-11');
INSERT INTO cargo_flights VALUES (817294, 71423, 243108, '2026-01-16', '2026-02-05');
INSERT INTO cargo_flights VALUES (996831, 36578, 435244, '2026-01-27', '2026-01-19');
INSERT INTO cargo_flights VALUES (889598, 48474, 435244, '2026-02-21', '2026-01-01');
INSERT INTO cargo_flights VALUES (539097, 98299, 385422, '2026-02-03', '2026-01-21');
INSERT INTO cargo_flights VALUES (530923, 44245, 220321, '2026-02-23', '2026-02-05');
INSERT INTO cargo_flights VALUES (342317, 89419, 118597, '2026-02-10', '2026-01-26');
INSERT INTO cargo_flights VALUES (696086, 36578, 286902, '2026-01-03', '2026-01-30');
INSERT INTO cargo_flights VALUES (288557, 28969, 332816, '2026-01-16', '2026-02-24');
INSERT INTO cargo_flights VALUES (737677, 89419, 324988, '2026-01-21', '2026-01-21');
INSERT INTO cargo_flights VALUES (987411, 48474, 215664, '2026-02-20', '2026-02-01');
INSERT INTO cargo_flights VALUES (226503, 57784, 118597, '2026-01-12', '2026-02-04');
INSERT INTO cargo_flights VALUES (145351, 31643, 237204, '2026-02-27', '2026-01-01');
INSERT INTO cargo_flights VALUES (700705, 71423, 487571, '2026-02-22', '2026-02-12');
INSERT INTO cargo_flights VALUES (997846, 98299, 210109, '2026-02-10', '2026-01-16');
INSERT INTO cargo_flights VALUES (173329, 55587, 231824, '2026-02-05', '2026-01-29');
INSERT INTO cargo_flights VALUES (933751, 76789, 119281, '2026-01-08', '2026-02-28');
INSERT INTO cargo_flights VALUES (993938, 36578, 488951, '2026-01-22', '2026-02-09');
INSERT INTO cargo_flights VALUES (349115, 68200, 208632, '2026-01-13', '2026-02-08');
INSERT INTO cargo_flights VALUES (424609, 55587, 258570, '2026-01-21', '2026-02-20');
INSERT INTO cargo_flights VALUES (394645, 64143, 215664, '2026-01-21', '2026-02-09');
INSERT INTO cargo_flights VALUES (158906, 68200, 409047, '2026-02-24', '2026-01-23');
INSERT INTO cargo_flights VALUES (710174, 93959, 286902, '2026-01-07', '2026-02-21');
INSERT INTO cargo_flights VALUES (769735, 76789, 487571, '2026-02-26', '2026-01-21');
INSERT INTO cargo_flights VALUES (513361, 22052, 332816, '2026-02-26', '2026-02-26');
INSERT INTO cargo_flights VALUES (379476, 64193, 205114, '2026-02-19', '2026-01-07');
INSERT INTO cargo_flights VALUES (763706, 59622, 476262, '2026-02-28', '2026-01-20');
INSERT INTO cargo_flights VALUES (286136, 63706, 435244, '2026-01-28', '2026-01-04');
INSERT INTO cargo_flights VALUES (419249, 15422, 241883, '2026-02-23', '2026-01-16');
INSERT INTO cargo_flights VALUES (707027, 57909, 161123, '2026-02-10', '2026-02-16');
INSERT INTO cargo_flights VALUES (190755, 55587, 243108, '2026-02-15', '2026-02-22');
INSERT INTO cargo_flights VALUES (452760, 64193, 300353, '2026-02-07', '2026-01-06');
INSERT INTO cargo_flights VALUES (967671, 60190, 224948, '2026-01-07', '2026-01-30');
INSERT INTO cargo_flights VALUES (125672, 57909, 172593, '2026-01-17', '2026-01-29');
INSERT INTO cargo_flights VALUES (990361, 31643, 346288, '2026-01-19', '2026-02-25');
INSERT INTO cargo_flights VALUES (395336, 36578, 268257, '2026-01-27', '2026-01-07');
INSERT INTO cargo_flights VALUES (357910, 44245, 213701, '2026-01-17', '2026-02-26');
INSERT INTO cargo_flights VALUES (597219, 93959, 431798, '2026-01-14', '2026-01-28');
INSERT INTO cargo_flights VALUES (134086, 59622, 409047, '2026-02-21', '2026-01-20');
INSERT INTO cargo_flights VALUES (643967, 48474, 411944, '2026-02-05', '2026-01-30');
INSERT INTO cargo_flights VALUES (207693, 31643, 332816, '2026-02-21', '2026-02-25');
INSERT INTO cargo_flights VALUES (136443, 57784, 205114, '2026-02-09', '2026-02-25');
INSERT INTO cargo_flights VALUES (323157, 36578, 224948, '2026-02-23', '2026-01-24');
INSERT INTO cargo_flights VALUES (711459, 63706, 161123, '2026-02-03', '2026-02-10');
INSERT INTO cargo_flights VALUES (398073, 31643, 435244, '2026-02-18', '2026-01-31');
INSERT INTO cargo_flights VALUES (970155, 64143, 407840, '2026-01-28', '2026-02-01');
INSERT INTO cargo_flights VALUES (567410, 22052, 409047, '2026-01-15', '2026-02-25');
INSERT INTO cargo_flights VALUES (528898, 55587, 224948, '2026-02-15', '2026-01-31');
INSERT INTO cargo_flights VALUES (800844, 31643, 407840, '2026-01-19', '2026-01-06');
INSERT INTO cargo_flights VALUES (311423, 59622, 239256, '2026-03-01', '2026-02-20');
INSERT INTO cargo_flights VALUES (364824, 48474, 286902, '2026-02-25', '2026-02-23');
INSERT INTO cargo_flights VALUES (806614, 22557, 431798, '2026-02-25', '2026-02-22');
INSERT INTO cargo_flights VALUES (559636, 48474, 172593, '2026-01-28', '2026-01-06');
INSERT INTO cargo_flights VALUES (959897, 22557, 476120, '2026-02-11', '2026-02-28');
INSERT INTO cargo_flights VALUES (878893, 51615, 203046, '2026-02-22', '2026-01-03');
INSERT INTO cargo_flights VALUES (849327, 48474, 409047, '2026-01-28', '2026-02-04');
INSERT INTO cargo_flights VALUES (160902, 93959, 215664, '2026-03-01', '2026-02-20');
INSERT INTO cargo_flights VALUES (690202, 76789, 172593, '2026-01-11', '2026-02-24');
INSERT INTO cargo_flights VALUES (655909, 93959, 416626, '2026-01-12', '2026-02-23');
INSERT INTO cargo_flights VALUES (261927, 28969, 469947, '2026-02-12', '2026-02-17');
INSERT INTO cargo_flights VALUES (685189, 59622, 258570, '2026-01-12', '2026-02-26');
INSERT INTO cargo_flights VALUES (339633, 44245, 416626, '2026-01-12', '2026-01-11');
INSERT INTO cargo_flights VALUES (345908, 15422, 498354, '2026-01-27', '2026-01-10');
INSERT INTO cargo_flights VALUES (509467, 63706, 274807, '2026-02-24', '2026-01-19');
INSERT INTO cargo_flights VALUES (678843, 63706, 411944, '2026-01-27', '2026-01-20');
INSERT INTO cargo_flights VALUES (339453, 57909, 469947, '2026-03-01', '2026-02-23');
INSERT INTO cargo_flights VALUES (513808, 89419, 299049, '2026-02-23', '2026-01-06');
INSERT INTO cargo_flights VALUES (207241, 57909, 409047, '2026-01-26', '2026-01-03');
INSERT INTO cargo_flights VALUES (839092, 43706, 469947, '2026-02-13', '2026-02-03');
INSERT INTO cargo_flights VALUES (265258, 71423, 411944, '2026-02-25', '2026-01-07');
INSERT INTO cargo_flights VALUES (972077, 55587, 300353, '2026-02-28', '2026-02-08');
INSERT INTO cargo_flights VALUES (772141, 68200, 346288, '2026-01-04', '2026-02-27');
INSERT INTO cargo_flights VALUES (804817, 93959, 203970, '2026-01-30', '2026-02-20');
INSERT INTO cargo_flights VALUES (680830, 93959, 300353, '2026-02-10', '2026-02-03');
INSERT INTO cargo_flights VALUES (409423, 18458, 146246, '2026-02-21', '2026-01-02');
INSERT INTO cargo_flights VALUES (519545, 89419, 241883, '2026-01-24', '2026-01-26');
INSERT INTO cargo_flights VALUES (685583, 71423, 258570, '2026-02-01', '2026-01-04');
INSERT INTO cargo_flights VALUES (936697, 60190, 237204, '2026-01-30', '2026-02-22');
INSERT INTO cargo_flights VALUES (172982, 93959, 208632, '2026-01-04', '2026-01-19');
INSERT INTO cargo_flights VALUES (727148, 63706, 476262, '2026-01-01', '2026-02-24');
INSERT INTO cargo_flights VALUES (106280, 18290, 258570, '2026-01-01', '2026-02-14');
INSERT INTO cargo_flights VALUES (491617, 27984, 119281, '2026-01-23', '2026-01-11');
INSERT INTO cargo_flights VALUES (914386, 27984, 220321, '2026-01-19', '2026-01-12');
INSERT INTO cargo_flights VALUES (932592, 22052, 172593, '2026-01-26', '2026-01-07');
INSERT INTO cargo_flights VALUES (449316, 44245, 253598, '2026-02-24', '2026-01-23');
INSERT INTO cargo_flights VALUES (768195, 22052, 205114, '2026-01-12', '2026-01-03');
INSERT INTO cargo_flights VALUES (669007, 64193, 184328, '2026-02-13', '2026-01-11');
INSERT INTO cargo_flights VALUES (642522, 98299, 411944, '2026-02-09', '2026-02-06');
INSERT INTO cargo_flights VALUES (832730, 28969, 241883, '2026-02-01', '2026-01-02');
INSERT INTO cargo_flights VALUES (191215, 60190, 268257, '2026-01-30', '2026-02-01');
INSERT INTO cargo_flights VALUES (331279, 18458, 476262, '2026-01-27', '2026-02-10');
INSERT INTO cargo_flights VALUES (984574, 44245, 253598, '2026-01-19', '2026-01-06');
INSERT INTO cargo_flights VALUES (157999, 63706, 498354, '2026-01-19', '2026-01-11');
INSERT INTO cargo_flights VALUES (494601, 71423, 205114, '2026-02-25', '2026-01-31');
INSERT INTO cargo_flights VALUES (781733, 57909, 231824, '2026-01-04', '2026-02-01');
INSERT INTO cargo_flights VALUES (491893, 44245, 498354, '2026-01-20', '2026-01-03');
INSERT INTO cargo_flights VALUES (884289, 18290, 184328, '2026-01-05', '2026-02-13');
INSERT INTO cargo_flights VALUES (807490, 68200, 324988, '2026-01-30', '2026-02-09');
INSERT INTO cargo_flights VALUES (462067, 63706, 203046, '2026-02-13', '2026-01-21');
INSERT INTO cargo_flights VALUES (273134, 18290, 184328, '2026-02-05', '2026-02-23');
INSERT INTO cargo_flights VALUES (356146, 27984, 262209, '2026-02-07', '2026-01-15');
INSERT INTO cargo_flights VALUES (271731, 31643, 495397, '2026-02-22', '2026-01-29');
INSERT INTO cargo_flights VALUES (336382, 31643, 349072, '2026-01-31', '2026-02-17');
INSERT INTO cargo_flights VALUES (493006, 22052, 346288, '2026-01-31', '2026-01-18');
INSERT INTO cargo_flights VALUES (571827, 63706, 332816, '2026-01-16', '2026-02-08');

-- =========== skymill.bookings (generic) ==========

DROP TABLE IF EXISTS bookings;

CREATE TABLE bookings (
  id INT NOT NULL,
  passenger_id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  seat_number VARCHAR(255) NOT NULL
);

INSERT INTO bookings VALUES (7104742, 8027289, 9815675, 'DG2');
INSERT INTO bookings VALUES (1310463, 4109157, 6823556, 'XY9');
INSERT INTO bookings VALUES (3762005, 8168654, 4647085, 'VW1');
INSERT INTO bookings VALUES (6111545, 6293917, 6452974, 'CX3');
INSERT INTO bookings VALUES (6481819, 2984165, 2847321, 'RR4');
INSERT INTO bookings VALUES (8746927, 4639393, 9801074, 'VZ9');
INSERT INTO bookings VALUES (6553630, 3588233, 3102727, 'RA9');
INSERT INTO bookings VALUES (9874932, 8425072, 5360250, 'UN8');
INSERT INTO bookings VALUES (1341974, 4034754, 3367826, 'XT3');
INSERT INTO bookings VALUES (6693763, 5006699, 4083002, 'LZ6');
INSERT INTO bookings VALUES (7466716, 8521215, 9543412, 'RU3');
INSERT INTO bookings VALUES (8509972, 2358392, 1790691, 'UV8');
INSERT INTO bookings VALUES (8902517, 4034754, 6989448, 'RS6');
INSERT INTO bookings VALUES (2141035, 8339357, 4210135, 'OT4');
INSERT INTO bookings VALUES (4892071, 2418679, 1249771, 'AS5');
INSERT INTO bookings VALUES (4411571, 8177110, 5263438, 'KR0');
INSERT INTO bookings VALUES (8422986, 6900430, 8264571, 'BO1');
INSERT INTO bookings VALUES (8258986, 4527000, 3067584, 'HP9');
INSERT INTO bookings VALUES (5703304, 4493776, 5321846, 'FF6');
INSERT INTO bookings VALUES (2324166, 1933922, 2825303, 'GQ9');
INSERT INTO bookings VALUES (4350929, 7263437, 1362198, 'LK6');
INSERT INTO bookings VALUES (9986693, 7055978, 5321846, 'PR5');
INSERT INTO bookings VALUES (3777552, 4558289, 1790691, 'BT2');
INSERT INTO bookings VALUES (1543339, 8712493, 5716025, 'SZ6');
INSERT INTO bookings VALUES (9752030, 3588233, 2342176, 'GA8');
INSERT INTO bookings VALUES (7608158, 2594148, 9996911, 'WG9');
INSERT INTO bookings VALUES (9462932, 7783599, 9149002, 'OY0');
INSERT INTO bookings VALUES (8073890, 3613031, 8625473, 'CI6');
INSERT INTO bookings VALUES (3990742, 8279641, 5586329, 'AP0');
INSERT INTO bookings VALUES (7944380, 2384314, 9003870, 'VP2');
INSERT INTO bookings VALUES (3666156, 6856666, 5684982, 'EW8');
INSERT INTO bookings VALUES (8868559, 2594148, 6283224, 'RL0');
INSERT INTO bookings VALUES (6766114, 5956980, 7630257, 'EN1');
INSERT INTO bookings VALUES (7653087, 8425072, 9871410, 'BU5');
INSERT INTO bookings VALUES (8959491, 6967515, 9996911, 'ER5');
INSERT INTO bookings VALUES (2311996, 2346631, 9233167, 'IA2');
INSERT INTO bookings VALUES (3786061, 3613031, 2139382, 'ER2');
INSERT INTO bookings VALUES (6095097, 4310922, 1618680, 'XX5');
INSERT INTO bookings VALUES (4670591, 8122979, 4840452, 'MM5');
INSERT INTO bookings VALUES (5445992, 7557182, 7525347, 'EX0');
INSERT INTO bookings VALUES (5279936, 9350391, 5586329, 'GJ6');
INSERT INTO bookings VALUES (3810384, 5863684, 8586271, 'EE0');
INSERT INTO bookings VALUES (6903191, 8712493, 4339509, 'NO1');
INSERT INTO bookings VALUES (5964827, 9200082, 7467412, 'CB0');
INSERT INTO bookings VALUES (8781174, 8028597, 7738170, 'HX9');
INSERT INTO bookings VALUES (4959954, 6177712, 8350419, 'XS1');
INSERT INTO bookings VALUES (9097385, 3332910, 9242633, 'CC0');
INSERT INTO bookings VALUES (6657278, 7909364, 6174941, 'WL7');
INSERT INTO bookings VALUES (9245512, 7626427, 4457810, 'UJ9');
INSERT INTO bookings VALUES (4029219, 4121276, 4843327, 'DA5');
INSERT INTO bookings VALUES (5361696, 2528193, 7051424, 'IY4');
INSERT INTO bookings VALUES (2464228, 9771245, 7212678, 'LW3');
INSERT INTO bookings VALUES (6113175, 5517978, 2268687, 'AX4');
INSERT INTO bookings VALUES (3968576, 4449992, 7424866, 'BA4');
INSERT INTO bookings VALUES (6501701, 8747268, 6404272, 'DS1');
INSERT INTO bookings VALUES (3265833, 7263437, 4575389, 'EN3');
INSERT INTO bookings VALUES (8569393, 7794549, 5791758, 'FR1');
INSERT INTO bookings VALUES (2758842, 9589690, 6487429, 'WB4');
INSERT INTO bookings VALUES (3328799, 8705490, 8496924, 'OH8');
INSERT INTO bookings VALUES (2631151, 8339357, 9003870, 'AC4');
INSERT INTO bookings VALUES (2534946, 4527000, 6503444, 'MR7');
INSERT INTO bookings VALUES (5932552, 7636622, 1568931, 'WM0');
INSERT INTO bookings VALUES (4815981, 6900430, 5967327, 'OV1');
INSERT INTO bookings VALUES (8724594, 4602313, 4387798, 'YL4');
INSERT INTO bookings VALUES (1185179, 4558289, 6985676, 'TN0');
INSERT INTO bookings VALUES (9807965, 2528193, 9871410, 'GH3');
INSERT INTO bookings VALUES (9472721, 4930436, 2495942, 'SA3');
INSERT INTO bookings VALUES (8850566, 1764394, 9815675, 'VU5');
INSERT INTO bookings VALUES (6108446, 5187730, 9824974, 'MB6');
INSERT INTO bookings VALUES (9322325, 4121276, 4156093, 'FQ4');
INSERT INTO bookings VALUES (4589327, 8705490, 8083405, 'AN3');
INSERT INTO bookings VALUES (6341180, 5957688, 7723635, 'YZ9');
INSERT INTO bookings VALUES (6442515, 4189840, 2548688, 'KB4');
INSERT INTO bookings VALUES (6263819, 1420532, 9999707, 'MP3');
INSERT INTO bookings VALUES (2090343, 8480279, 8341022, 'ZQ3');
INSERT INTO bookings VALUES (8974123, 6102424, 1363812, 'HU3');
INSERT INTO bookings VALUES (1889874, 1302610, 4843327, 'KX7');
INSERT INTO bookings VALUES (2245929, 3699409, 2301473, 'QZ7');
INSERT INTO bookings VALUES (2634189, 9953746, 4840452, 'XB4');
INSERT INTO bookings VALUES (9208483, 4666153, 7621190, 'SR1');
INSERT INTO bookings VALUES (3706680, 1264965, 7837060, 'OY2');
INSERT INTO bookings VALUES (3263970, 7442851, 4886962, 'LG0');
INSERT INTO bookings VALUES (5103904, 4310922, 7128721, 'DB9');
INSERT INTO bookings VALUES (7601412, 1301864, 4738302, 'KW5');
INSERT INTO bookings VALUES (3750669, 7636622, 4440489, 'SK3');
INSERT INTO bookings VALUES (8472560, 4262661, 9516891, 'NE4');
INSERT INTO bookings VALUES (2866199, 7568025, 3434710, 'OX9');
INSERT INTO bookings VALUES (4638514, 3650170, 8116500, 'ZG6');
INSERT INTO bookings VALUES (6757658, 4900589, 3913709, 'HQ7');
INSERT INTO bookings VALUES (3581830, 8903459, 8942573, 'MM1');
INSERT INTO bookings VALUES (3198733, 3699409, 5054922, 'HB2');
INSERT INTO bookings VALUES (6066692, 7323966, 1860499, 'VE3');
INSERT INTO bookings VALUES (5947060, 5413798, 3400350, 'QP1');
INSERT INTO bookings VALUES (4582457, 8254108, 4575389, 'GB9');
INSERT INTO bookings VALUES (2181614, 5006308, 4016985, 'PF4');
INSERT INTO bookings VALUES (2350167, 4485782, 4339509, 'UB8');
INSERT INTO bookings VALUES (5971829, 4074619, 7636409, 'PT7');
INSERT INTO bookings VALUES (9607652, 1336787, 4207100, 'KD9');
INSERT INTO bookings VALUES (1560840, 6994826, 6891024, 'SX5');
INSERT INTO bookings VALUES (9699953, 4189840, 5453127, 'VL0');
INSERT INTO bookings VALUES (9339936, 3999511, 4317681, 'XL6');
INSERT INTO bookings VALUES (1647548, 4449992, 9996911, 'IC9');
INSERT INTO bookings VALUES (2325449, 7636622, 6985676, 'IU0');
INSERT INTO bookings VALUES (3989285, 3011544, 4016985, 'EM2');
INSERT INTO bookings VALUES (4553830, 8217052, 8922328, 'YN9');
INSERT INTO bookings VALUES (9042654, 5006308, 1091468, 'XY6');
INSERT INTO bookings VALUES (9842460, 8675510, 3933796, 'ZV9');
INSERT INTO bookings VALUES (4556548, 8612136, 4875030, 'PN5');
INSERT INTO bookings VALUES (2239799, 8675510, 6985676, 'GH4');
INSERT INTO bookings VALUES (6530856, 2358392, 3886513, 'LP8');
INSERT INTO bookings VALUES (9701408, 3604776, 3943975, 'PW6');
INSERT INTO bookings VALUES (4711710, 6256850, 2682878, 'DS8');
INSERT INTO bookings VALUES (5659240, 2568257, 3828587, 'KE6');
INSERT INTO bookings VALUES (1434255, 2986773, 4254208, 'HF8');
INSERT INTO bookings VALUES (4405681, 2418679, 8058119, 'RL0');
INSERT INTO bookings VALUES (1270298, 9589690, 8534901, 'LH7');
INSERT INTO bookings VALUES (5452504, 4034754, 8688540, 'EM1');
INSERT INTO bookings VALUES (8428972, 3613031, 4209801, 'AJ5');
INSERT INTO bookings VALUES (7616493, 6856666, 5305535, 'RZ9');
INSERT INTO bookings VALUES (8670308, 9820753, 8180821, 'SK9');
INSERT INTO bookings VALUES (9960891, 1933922, 2577118, 'DQ5');
INSERT INTO bookings VALUES (4218062, 5452791, 1120172, 'JY9');
INSERT INTO bookings VALUES (2329354, 1492497, 5086888, 'SC8');
INSERT INTO bookings VALUES (7892517, 4602313, 6041552, 'YU4');
INSERT INTO bookings VALUES (7432356, 8086218, 5752377, 'XN3');
INSERT INTO bookings VALUES (7408367, 4121276, 9036909, 'SQ7');
INSERT INTO bookings VALUES (2485108, 7557182, 7104486, 'AC3');
INSERT INTO bookings VALUES (9854637, 7794549, 8799848, 'VX4');
INSERT INTO bookings VALUES (9132284, 5177684, 2219126, 'BE7');
INSERT INTO bookings VALUES (7900392, 1301864, 5263438, 'VF2');
INSERT INTO bookings VALUES (6808658, 7323966, 4440489, 'GB6');
INSERT INTO bookings VALUES (1412030, 4189840, 5880560, 'DQ8');
INSERT INTO bookings VALUES (1539953, 5754848, 1362198, 'MZ0');
INSERT INTO bookings VALUES (8621886, 4558289, 9036909, 'FQ4');
INSERT INTO bookings VALUES (7555547, 2358392, 4207100, 'HG4');
INSERT INTO bookings VALUES (3257890, 7469988, 3468930, 'ZQ2');
INSERT INTO bookings VALUES (2847359, 6856666, 9140811, 'FT7');
INSERT INTO bookings VALUES (6445465, 6102424, 3849130, 'MH3');
INSERT INTO bookings VALUES (8438757, 5040077, 9801074, 'HS7');
INSERT INTO bookings VALUES (9524679, 2986773, 8844414, 'KQ7');
INSERT INTO bookings VALUES (7081811, 7909364, 5097407, 'DC9');
INSERT INTO bookings VALUES (4373569, 5517978, 3578822, 'HP8');
INSERT INTO bookings VALUES (9898556, 5040077, 9794821, 'ZW1');
INSERT INTO bookings VALUES (1682258, 8339357, 4284977, 'VB2');
INSERT INTO bookings VALUES (5857147, 2961662, 3444252, 'DG3');
INSERT INTO bookings VALUES (8694669, 9410367, 2420067, 'GB0');
INSERT INTO bookings VALUES (6190514, 8279641, 7630257, 'GM1');
INSERT INTO bookings VALUES (8237584, 7055978, 8112176, 'AR2');
INSERT INTO bookings VALUES (7381430, 1032493, 8277538, 'JS1');
INSERT INTO bookings VALUES (3887380, 7030258, 9452670, 'IA5');
INSERT INTO bookings VALUES (7366063, 8908957, 8580926, 'YX5');
INSERT INTO bookings VALUES (1497568, 4704172, 4621836, 'MB7');
INSERT INTO bookings VALUES (9664062, 7107903, 6452974, 'ES4');
INSERT INTO bookings VALUES (4902105, 5328372, 5324206, 'BU5');
INSERT INTO bookings VALUES (6865012, 4493776, 1860499, 'VM0');
INSERT INTO bookings VALUES (3590157, 9605096, 7915773, 'LR9');
INSERT INTO bookings VALUES (1642104, 5199248, 9247572, 'BJ8');
INSERT INTO bookings VALUES (6888317, 8705490, 4823387, 'RB4');
INSERT INTO bookings VALUES (8627833, 4121276, 4904477, 'ZU8');
INSERT INTO bookings VALUES (2607284, 6328162, 8112176, 'PN5');
INSERT INTO bookings VALUES (2967307, 5951522, 1396742, 'KC3');
INSERT INTO bookings VALUES (5538194, 6437665, 5789445, 'BV7');
INSERT INTO bookings VALUES (5827831, 5831482, 4428586, 'HC7');
INSERT INTO bookings VALUES (3355085, 4262661, 6283224, 'KI9');
INSERT INTO bookings VALUES (9224506, 8086218, 3532976, 'QV1');
INSERT INTO bookings VALUES (3351438, 8007092, 7158582, 'QH5');
INSERT INTO bookings VALUES (7536950, 2418679, 6640939, 'UK4');
INSERT INTO bookings VALUES (7989778, 2507084, 1568931, 'PE9');
INSERT INTO bookings VALUES (7429825, 8339357, 1941709, 'JV8');
INSERT INTO bookings VALUES (2678566, 9771245, 1609466, 'TE6');
INSERT INTO bookings VALUES (9190778, 8028597, 7523708, 'MA0');
INSERT INTO bookings VALUES (4021853, 4214835, 4129834, 'PJ0');
INSERT INTO bookings VALUES (7759427, 8712493, 6845374, 'EB6');
INSERT INTO bookings VALUES (5815804, 5957688, 6630834, 'YG6');
INSERT INTO bookings VALUES (9387068, 8339357, 3407801, 'LV3');
INSERT INTO bookings VALUES (2703290, 7087924, 7424866, 'PX9');
INSERT INTO bookings VALUES (2424526, 2418679, 7128721, 'KB6');
INSERT INTO bookings VALUES (1206917, 8148697, 4738302, 'MN1');
INSERT INTO bookings VALUES (4027305, 5957688, 6437046, 'KK0');
INSERT INTO bookings VALUES (2483041, 4815595, 7630257, 'BJ5');
INSERT INTO bookings VALUES (6139280, 4211943, 3407801, 'XM7');
INSERT INTO bookings VALUES (7356489, 5292811, 8718908, 'GB7');
INSERT INTO bookings VALUES (6654595, 4581167, 6866868, 'JN1');
INSERT INTO bookings VALUES (6083037, 5006699, 2682878, 'OL1');
INSERT INTO bookings VALUES (6582820, 9518650, 1567935, 'XQ3');
INSERT INTO bookings VALUES (9545322, 7947565, 4457810, 'NJ8');
INSERT INTO bookings VALUES (7889585, 2955531, 1174042, 'YT5');
INSERT INTO bookings VALUES (2716382, 8279641, 9280052, 'UH0');
INSERT INTO bookings VALUES (8082594, 8279641, 8464498, 'KW5');
INSERT INTO bookings VALUES (3393319, 1032493, 3976825, 'HX9');
INSERT INTO bookings VALUES (9444821, 5040077, 9247572, 'UE2');
INSERT INTO bookings VALUES (7853963, 2986773, 8580926, 'PM3');
INSERT INTO bookings VALUES (5999640, 2986773, 7534460, 'TN2');
INSERT INTO bookings VALUES (7103920, 8181311, 6866868, 'RN4');
INSERT INTO bookings VALUES (2246571, 7794549, 1329404, 'BK9');
INSERT INTO bookings VALUES (7920754, 2418679, 8135053, 'EW7');
INSERT INTO bookings VALUES (4116967, 7323966, 1130086, 'IZ0');
INSERT INTO bookings VALUES (7499069, 9350391, 8844414, 'QN4');
INSERT INTO bookings VALUES (3485743, 1302610, 4396422, 'QC7');
INSERT INTO bookings VALUES (7979361, 3529494, 1790691, 'VN4');
INSERT INTO bookings VALUES (6152894, 8122979, 4320603, 'JS4');
INSERT INTO bookings VALUES (2421331, 1933922, 4738302, 'SB6');
INSERT INTO bookings VALUES (8724379, 1032493, 6331223, 'YZ6');
INSERT INTO bookings VALUES (1649702, 1301864, 2682878, 'WY2');
INSERT INTO bookings VALUES (9877172, 6463141, 5752377, 'DQ3');
INSERT INTO bookings VALUES (1514717, 9412013, 1941709, 'MT6');
INSERT INTO bookings VALUES (9232399, 9902535, 3253201, 'RI4');
INSERT INTO bookings VALUES (8171454, 3037675, 4457810, 'FC7');
INSERT INTO bookings VALUES (8987501, 2604562, 6985676, 'EI9');
INSERT INTO bookings VALUES (8476179, 2358392, 4823387, 'QA3');
INSERT INTO bookings VALUES (4424429, 4558289, 6757970, 'VQ4');
INSERT INTO bookings VALUES (9684562, 1636873, 8625473, 'UJ1');
INSERT INTO bookings VALUES (9766661, 8961241, 6352835, 'DO6');
INSERT INTO bookings VALUES (6626888, 6900430, 6990768, 'PO2');
INSERT INTO bookings VALUES (5693305, 3624273, 8341022, 'VA3');
INSERT INTO bookings VALUES (1623775, 6925126, 9278227, 'YI6');
INSERT INTO bookings VALUES (6702174, 6177712, 7636409, 'UJ3');
INSERT INTO bookings VALUES (9459645, 2929411, 7051424, 'LJ1');
INSERT INTO bookings VALUES (1833762, 2507084, 3532976, 'QS2');
INSERT INTO bookings VALUES (3285360, 3529494, 4046214, 'SW0');
INSERT INTO bookings VALUES (1916658, 6328162, 3933796, 'CK8');
INSERT INTO bookings VALUES (5401975, 7087924, 8636488, 'WM0');
INSERT INTO bookings VALUES (2569699, 1302610, 6452974, 'YT1');
INSERT INTO bookings VALUES (5379922, 4109157, 8942573, 'FB3');
INSERT INTO bookings VALUES (7049763, 7107903, 8718908, 'MB6');
INSERT INTO bookings VALUES (5241838, 3294119, 9042864, 'PJ9');
INSERT INTO bookings VALUES (7855673, 4121276, 7525347, 'TW0');
INSERT INTO bookings VALUES (7671093, 3236972, 6474158, 'ZC7');
INSERT INTO bookings VALUES (8767683, 6463141, 2147947, 'YK0');
INSERT INTO bookings VALUES (1837608, 4214835, 8252909, 'XV6');
INSERT INTO bookings VALUES (3816597, 3588233, 4801001, 'YL8');
INSERT INTO bookings VALUES (2216909, 6994826, 4320603, 'AT0');
INSERT INTO bookings VALUES (1028996, 9139811, 1338755, 'GE7');
INSERT INTO bookings VALUES (7134385, 3062637, 1568931, 'BU3');
INSERT INTO bookings VALUES (7141967, 4704172, 5830396, 'ZA3');
INSERT INTO bookings VALUES (9145875, 3543428, 2161933, 'HP7');
INSERT INTO bookings VALUES (8094478, 8007092, 2328900, 'YC3');
INSERT INTO bookings VALUES (8755306, 5006308, 8135053, 'VS5');
INSERT INTO bookings VALUES (5173736, 6102424, 7187624, 'QW1');
INSERT INTO bookings VALUES (5093969, 4300719, 8922328, 'ZY1');
INSERT INTO bookings VALUES (8234675, 7110668, 9042864, 'GW5');
INSERT INTO bookings VALUES (9255284, 7347959, 5351254, 'CQ0');
INSERT INTO bookings VALUES (6069348, 4930436, 4156093, 'RG8');
INSERT INTO bookings VALUES (8369683, 6161044, 8464498, 'FH2');
INSERT INTO bookings VALUES (6245167, 2413032, 7046422, 'UQ1');
INSERT INTO bookings VALUES (4015972, 6368825, 5708088, 'VL0');
INSERT INTO bookings VALUES (9067959, 3087198, 5453127, 'VH9');
INSERT INTO bookings VALUES (7798583, 6211944, 7630257, 'GQ1');
INSERT INTO bookings VALUES (6794923, 9501550, 9868315, 'MM1');
INSERT INTO bookings VALUES (2881663, 9771245, 7530808, 'ZK3');
INSERT INTO bookings VALUES (6699146, 2986773, 3286414, 'PJ7');
INSERT INTO bookings VALUES (4121179, 9878386, 4189898, 'GS5');
INSERT INTO bookings VALUES (8100438, 8712493, 1403194, 'CG7');
INSERT INTO bookings VALUES (7184675, 7274213, 1567935, 'UN7');
INSERT INTO bookings VALUES (3087234, 4639393, 1479792, 'WV3');
INSERT INTO bookings VALUES (3013359, 6437665, 2615472, 'VR9');
INSERT INTO bookings VALUES (2254854, 2384314, 6522899, 'FL4');
INSERT INTO bookings VALUES (4313034, 2986773, 8718908, 'EW7');
INSERT INTO bookings VALUES (9578403, 2955531, 6547089, 'RN2');
INSERT INTO bookings VALUES (2105512, 4493776, 2215873, 'HB1');
INSERT INTO bookings VALUES (5475645, 4300719, 6181240, 'WI7');
INSERT INTO bookings VALUES (9479782, 8448221, 5097407, 'NO1');
INSERT INTO bookings VALUES (1698307, 8148697, 8141170, 'WT1');
INSERT INTO bookings VALUES (3345094, 8181311, 9800787, 'JN8');
INSERT INTO bookings VALUES (9820594, 2984165, 2682878, 'OA2');
INSERT INTO bookings VALUES (5310770, 6256850, 4562234, 'OF2');
INSERT INTO bookings VALUES (8801042, 3699409, 4339509, 'RO2');
INSERT INTO bookings VALUES (2653417, 6062409, 2584139, 'WA8');
INSERT INTO bookings VALUES (8153105, 8145894, 1338755, 'SM7');
INSERT INTO bookings VALUES (6492786, 9518650, 5905521, 'NG1');
INSERT INTO bookings VALUES (8817201, 8177110, 4600459, 'KG2');
INSERT INTO bookings VALUES (9250458, 6184748, 5031138, 'FK9');
INSERT INTO bookings VALUES (6708697, 2604562, 6283224, 'IM3');
INSERT INTO bookings VALUES (5626221, 3529494, 8625473, 'FO5');
INSERT INTO bookings VALUES (4204977, 7274213, 7270785, 'PV2');
INSERT INTO bookings VALUES (3015709, 9410367, 6331223, 'ND9');
INSERT INTO bookings VALUES (8341143, 5951522, 6640939, 'TK3');
INSERT INTO bookings VALUES (6223349, 4900589, 9588728, 'EL6');
INSERT INTO bookings VALUES (5725776, 9605096, 1941709, 'JI0');
INSERT INTO bookings VALUES (1692473, 5754848, 8534901, 'JM0');
INSERT INTO bookings VALUES (6175408, 7442851, 6140098, 'PK2');
INSERT INTO bookings VALUES (9425866, 9902535, 7081419, 'ZS1');
INSERT INTO bookings VALUES (3208229, 7263437, 7900523, 'PQ6');
INSERT INTO bookings VALUES (3646918, 7947565, 7144293, 'JI4');
INSERT INTO bookings VALUES (7959862, 3529494, 1790691, 'DM0');
INSERT INTO bookings VALUES (6170376, 8007092, 2548688, 'IJ8');
INSERT INTO bookings VALUES (9242206, 7274213, 6049751, 'GP7');
INSERT INTO bookings VALUES (5688360, 3294119, 2430510, 'TQ2');
INSERT INTO bookings VALUES (1594517, 9605096, 9322024, 'KK0');
INSERT INTO bookings VALUES (4192403, 4065269, 3439087, 'BU7');
INSERT INTO bookings VALUES (9924453, 6368825, 4339509, 'YY4');
INSERT INTO bookings VALUES (2987799, 4639393, 2342176, 'NC1');
INSERT INTO bookings VALUES (6703771, 8310579, 8496924, 'IX4');
INSERT INTO bookings VALUES (3773917, 8027289, 6331223, 'QS4');
INSERT INTO bookings VALUES (2083767, 6184748, 6404272, 'MP3');
INSERT INTO bookings VALUES (7645430, 7568025, 6438355, 'HK1');
INSERT INTO bookings VALUES (4604609, 7626427, 9856160, 'DD3');
INSERT INTO bookings VALUES (4728270, 5328372, 9326117, 'HS0');
INSERT INTO bookings VALUES (3147394, 5115110, 3064117, 'UI4');
INSERT INTO bookings VALUES (3051292, 1301864, 9069533, 'OY6');
INSERT INTO bookings VALUES (9915744, 7442851, 6547089, 'AA4');
INSERT INTO bookings VALUES (3032308, 1012238, 4220911, 'AA4');
INSERT INTO bookings VALUES (2815455, 8316495, 6474158, 'YF7');
INSERT INTO bookings VALUES (5639649, 8903459, 4156093, 'SX8');
INSERT INTO bookings VALUES (3390205, 4300719, 6823556, 'UU3');
INSERT INTO bookings VALUES (3166163, 5115110, 7467412, 'KE8');
INSERT INTO bookings VALUES (3347540, 4109157, 9999707, 'WW7');
INSERT INTO bookings VALUES (2679012, 9255970, 7187624, 'SM3');
INSERT INTO bookings VALUES (4967370, 8612136, 2898067, 'HZ8');
INSERT INTO bookings VALUES (2228493, 4930436, 7525347, 'QI8');
INSERT INTO bookings VALUES (6262969, 5199248, 1403194, 'ZY3');
INSERT INTO bookings VALUES (5349557, 2594148, 2430510, 'QX9');
INSERT INTO bookings VALUES (8520231, 5713717, 8112176, 'IA0');
INSERT INTO bookings VALUES (8647261, 2955531, 5003854, 'OG1');
INSERT INTO bookings VALUES (2745872, 4449992, 6494781, 'XO3');
INSERT INTO bookings VALUES (9335936, 4121276, 1567935, 'SZ0');
INSERT INTO bookings VALUES (1079780, 4704172, 4440489, 'GC5');
INSERT INTO bookings VALUES (5210250, 4527000, 8598326, 'WK2');
INSERT INTO bookings VALUES (5275262, 8279641, 1153975, 'UL8');
INSERT INTO bookings VALUES (2606133, 3087198, 2430510, 'PJ0');
INSERT INTO bookings VALUES (2915325, 7794549, 3407931, 'LM4');
INSERT INTO bookings VALUES (1523586, 1933922, 1941709, 'LW3');
INSERT INTO bookings VALUES (7083140, 5956980, 8464498, 'KO3');
INSERT INTO bookings VALUES (6432724, 4485782, 5830396, 'NZ5');
INSERT INTO bookings VALUES (7253591, 4558289, 7144293, 'MX3');
INSERT INTO bookings VALUES (5886371, 5957688, 3407931, 'UK9');
INSERT INTO bookings VALUES (3199086, 6437665, 8135053, 'IT9');
INSERT INTO bookings VALUES (1713486, 3011544, 1941709, 'YQ5');
INSERT INTO bookings VALUES (5312902, 7947565, 4428586, 'QZ6');
INSERT INTO bookings VALUES (1430098, 3604776, 2139382, 'LP2');
INSERT INTO bookings VALUES (1517795, 3604776, 6629300, 'GJ1');
INSERT INTO bookings VALUES (5330427, 8279641, 6989448, 'YV3');
INSERT INTO bookings VALUES (9348599, 6107751, 1174042, 'HG9');
INSERT INTO bookings VALUES (2828082, 8908957, 7184418, 'IV9');
INSERT INTO bookings VALUES (4767057, 6293917, 5438314, 'VY0');
INSERT INTO bookings VALUES (7480224, 7469988, 2147947, 'HW2');
INSERT INTO bookings VALUES (2604667, 6463141, 1609466, 'KD7');
INSERT INTO bookings VALUES (3836905, 4310922, 7187624, 'GE7');
INSERT INTO bookings VALUES (6686279, 5292811, 3444252, 'NU1');
INSERT INTO bookings VALUES (9171989, 5006699, 5497117, 'EN6');
INSERT INTO bookings VALUES (5269397, 9878386, 4117989, 'ZZ9');
INSERT INTO bookings VALUES (4657990, 7347959, 5142621, 'HK1');
INSERT INTO bookings VALUES (1522392, 8697006, 3253201, 'LN2');
INSERT INTO bookings VALUES (4136322, 2688188, 9856160, 'OH9');
INSERT INTO bookings VALUES (4851782, 5115110, 9140811, 'AX7');
INSERT INTO bookings VALUES (7080878, 3294119, 7738170, 'YP9');
INSERT INTO bookings VALUES (9436248, 5713717, 6974994, 'OZ9');
INSERT INTO bookings VALUES (5939905, 8905662, 9334522, 'RY7');
INSERT INTO bookings VALUES (2305996, 7947565, 3400350, 'IX5');
INSERT INTO bookings VALUES (6343870, 7323966, 1963415, 'HP9');
INSERT INTO bookings VALUES (8449677, 7557182, 6823556, 'EN6');
INSERT INTO bookings VALUES (1969273, 9953746, 2626214, 'DT4');
INSERT INTO bookings VALUES (3769666, 6368825, 4156093, 'LO2');
INSERT INTO bookings VALUES (2468298, 9771245, 4046214, 'SG0');
INSERT INTO bookings VALUES (5138825, 7909364, 7837060, 'TC3');
INSERT INTO bookings VALUES (8134809, 2984165, 8625473, 'XY8');
INSERT INTO bookings VALUES (5481459, 3748217, 1120172, 'IH9');
INSERT INTO bookings VALUES (4960165, 9518650, 1174042, 'XN6');
INSERT INTO bookings VALUES (6094456, 4639393, 4840452, 'SD5');
INSERT INTO bookings VALUES (7546333, 3062637, 3349154, 'GR1');
INSERT INTO bookings VALUES (7034456, 2594148, 5453127, 'RF9');
INSERT INTO bookings VALUES (5019368, 1103053, 6474158, 'GD4');
INSERT INTO bookings VALUES (3128156, 7469988, 3726433, 'QB9');
INSERT INTO bookings VALUES (6815249, 4602313, 6249455, 'QB6');
INSERT INTO bookings VALUES (8738535, 8339357, 3102727, 'LR8');
INSERT INTO bookings VALUES (2336463, 2346631, 6522899, 'WL8');
INSERT INTO bookings VALUES (2259428, 8310579, 8009218, 'LG2');
INSERT INTO bookings VALUES (4704526, 2568257, 3094358, 'YC8');
INSERT INTO bookings VALUES (2285598, 3294119, 8580926, 'RY4');
INSERT INTO bookings VALUES (2298425, 3543428, 8586271, 'YP9');
INSERT INTO bookings VALUES (4349134, 5115110, 9125046, 'MI6');
INSERT INTO bookings VALUES (1600313, 3613031, 8160654, 'WR4');
INSERT INTO bookings VALUES (2852101, 3062637, 3468930, 'DK6');
INSERT INTO bookings VALUES (1475351, 4211943, 9149002, 'NG7');
INSERT INTO bookings VALUES (3524053, 3529494, 8264571, 'TS5');
INSERT INTO bookings VALUES (7260850, 7909364, 8844414, 'FD3');
INSERT INTO bookings VALUES (6955287, 6328162, 3849130, 'OS8');
INSERT INTO bookings VALUES (2159427, 7347959, 5003854, 'XU8');
INSERT INTO bookings VALUES (3276037, 2961662, 9149002, 'QE3');
INSERT INTO bookings VALUES (4139244, 6293917, 6547089, 'HS0');
INSERT INTO bookings VALUES (9087078, 3699409, 7158582, 'MU3');
INSERT INTO bookings VALUES (8874703, 9878386, 5441830, 'UU5');
INSERT INTO bookings VALUES (4121169, 8905662, 1649262, 'PV4');
INSERT INTO bookings VALUES (6735769, 7557182, 8942573, 'VG5');
INSERT INTO bookings VALUES (5271649, 1420532, 6438355, 'FQ4');
INSERT INTO bookings VALUES (6125173, 8027289, 2161933, 'ZN3');
INSERT INTO bookings VALUES (6197064, 6967515, 1153975, 'KV4');
INSERT INTO bookings VALUES (9231180, 8425072, 1937079, 'NF9');
INSERT INTO bookings VALUES (6797277, 3037675, 2898067, 'QO8');
INSERT INTO bookings VALUES (5702194, 3588233, 5360250, 'KF3');
INSERT INTO bookings VALUES (4004971, 2394823, 8614711, 'XK7');
INSERT INTO bookings VALUES (8673675, 4300719, 2548688, 'EY1');
INSERT INTO bookings VALUES (2985860, 2528193, 7641977, 'UQ7');
INSERT INTO bookings VALUES (4810196, 7420277, 9801074, 'ZC6');
INSERT INTO bookings VALUES (7158734, 6437665, 6041552, 'MY2');
INSERT INTO bookings VALUES (9625679, 8425072, 2483940, 'QU6');
INSERT INTO bookings VALUES (5321929, 4289344, 8233518, 'ML8');
INSERT INTO bookings VALUES (6404110, 4493776, 2219126, 'VY5');
INSERT INTO bookings VALUES (4327126, 3087198, 4320603, 'ES2');
INSERT INTO bookings VALUES (3004239, 9771749, 2420067, 'XV3');
INSERT INTO bookings VALUES (7745948, 1933922, 9140811, 'IZ1');
INSERT INTO bookings VALUES (5315920, 2984165, 6441855, 'XE5');
INSERT INTO bookings VALUES (7585736, 6062409, 2575720, 'RR8');
INSERT INTO bookings VALUES (1736851, 3650170, 8257233, 'MJ1');
INSERT INTO bookings VALUES (4176093, 2594148, 8625473, 'LQ9');
INSERT INTO bookings VALUES (9268607, 7947565, 9310632, 'SD8');
INSERT INTO bookings VALUES (2299031, 6664939, 3767452, 'JJ2');
INSERT INTO bookings VALUES (2595253, 4310922, 6891024, 'JL3');
INSERT INTO bookings VALUES (1035673, 4310922, 4562234, 'VD5');
INSERT INTO bookings VALUES (8715117, 2984165, 5684982, 'CX9');
INSERT INTO bookings VALUES (3364703, 6664939, 5029775, 'SM0');
INSERT INTO bookings VALUES (4843722, 4666153, 9737740, 'EE1');
INSERT INTO bookings VALUES (9724993, 3748217, 1276664, 'RO2');
INSERT INTO bookings VALUES (9708503, 7943958, 4046214, 'LP5');
INSERT INTO bookings VALUES (4981553, 9589690, 4267259, 'WV7');
INSERT INTO bookings VALUES (7614319, 6328162, 2682878, 'WD9');
INSERT INTO bookings VALUES (7562974, 9878386, 7254171, 'ST8');
INSERT INTO bookings VALUES (7978743, 2394823, 6174941, 'ZG6');
INSERT INTO bookings VALUES (2339147, 8961241, 8718908, 'PP5');
INSERT INTO bookings VALUES (5879758, 4300719, 5097407, 'PX9');
INSERT INTO bookings VALUES (8350848, 8612136, 4904477, 'NB6');
INSERT INTO bookings VALUES (8638569, 2731225, 4562234, 'KC4');
INSERT INTO bookings VALUES (6812222, 6167864, 7219567, 'GI2');
INSERT INTO bookings VALUES (7492383, 4413314, 9588728, 'JS6');
INSERT INTO bookings VALUES (3422925, 9410367, 1338755, 'BU5');
INSERT INTO bookings VALUES (9142269, 7909364, 7467412, 'IT9');
INSERT INTO bookings VALUES (9932004, 6663625, 5263438, 'KE8');
INSERT INTO bookings VALUES (9954100, 2742177, 9649867, 'VS1');
INSERT INTO bookings VALUES (2198668, 9410367, 9233167, 'AD7');
INSERT INTO bookings VALUES (3062963, 6437665, 4428586, 'BS5');
INSERT INTO bookings VALUES (6084107, 5517978, 2219126, 'GC3');
INSERT INTO bookings VALUES (7053458, 7055978, 7525347, 'KU1');
INSERT INTO bookings VALUES (6127509, 4527000, 7915773, 'ND6');
INSERT INTO bookings VALUES (6689002, 1933922, 8636488, 'AN9');
INSERT INTO bookings VALUES (8813155, 9589690, 8146061, 'ZH4');
INSERT INTO bookings VALUES (5199218, 4413314, 1823545, 'YC6');
INSERT INTO bookings VALUES (5268361, 8191033, 4320603, 'WT5');
INSERT INTO bookings VALUES (5240377, 6167864, 6640939, 'YG1');
INSERT INTO bookings VALUES (2644370, 3999511, 2909501, 'UV0');
INSERT INTO bookings VALUES (8052792, 7557182, 4558100, 'YR3');
INSERT INTO bookings VALUES (7859631, 2731225, 6989448, 'AN3');
INSERT INTO bookings VALUES (2568798, 4900589, 7467412, 'CU8');
INSERT INTO bookings VALUES (8373583, 6856666, 5360250, 'AY4');
INSERT INTO bookings VALUES (9770610, 2528193, 1567935, 'DO5');
INSERT INTO bookings VALUES (5359254, 5831482, 6845374, 'JV8');
INSERT INTO bookings VALUES (6469149, 9820753, 4403914, 'BW6');
INSERT INTO bookings VALUES (1705488, 8148697, 3305070, 'YA1');
INSERT INTO bookings VALUES (8945770, 6664939, 8580926, 'DS1');
INSERT INTO bookings VALUES (7391873, 2413032, 9893294, 'QH2');
INSERT INTO bookings VALUES (5458199, 4109157, 3367826, 'SM6');
INSERT INTO bookings VALUES (5997873, 4074619, 5147761, 'HS3');
INSERT INTO bookings VALUES (7694696, 3037675, 2626214, 'NX4');
INSERT INTO bookings VALUES (2375638, 6437665, 4428586, 'TA8');
INSERT INTO bookings VALUES (8585544, 7013607, 2459178, 'QW6');
INSERT INTO bookings VALUES (7094413, 6293917, 4083002, 'BS9');
INSERT INTO bookings VALUES (3085840, 3543428, 8277538, 'BX9');
INSERT INTO bookings VALUES (9405326, 8652050, 5365917, 'UL4');
INSERT INTO bookings VALUES (8694561, 1492497, 9117591, 'NF5');
INSERT INTO bookings VALUES (8039721, 8028597, 5543629, 'ZI2');
INSERT INTO bookings VALUES (5280187, 9605096, 7641977, 'YP3');
INSERT INTO bookings VALUES (8217405, 9139811, 1329404, 'YV4');
INSERT INTO bookings VALUES (9977043, 6900430, 8350419, 'UG3');
INSERT INTO bookings VALUES (1444232, 7909364, 7837060, 'FH9');
INSERT INTO bookings VALUES (4949826, 3999511, 9280052, 'CP0');
INSERT INTO bookings VALUES (7022323, 6102424, 5438314, 'EF6');
INSERT INTO bookings VALUES (7567598, 8217052, 7915773, 'TW4');
INSERT INTO bookings VALUES (1113255, 4065269, 1937663, 'HN0');
INSERT INTO bookings VALUES (7080019, 7263437, 8150490, 'FH1');
INSERT INTO bookings VALUES (7010620, 8279641, 4254208, 'JZ6');
INSERT INTO bookings VALUES (2025191, 7030258, 3286414, 'CR8');
INSERT INTO bookings VALUES (2872321, 7909364, 2147947, 'BZ1');
INSERT INTO bookings VALUES (6895128, 4485782, 7899696, 'ES4');
INSERT INTO bookings VALUES (3847554, 2618920, 9278227, 'AK4');
INSERT INTO bookings VALUES (1755781, 2358392, 2575720, 'DF9');
INSERT INTO bookings VALUES (2354217, 3529494, 1091468, 'SN2');
INSERT INTO bookings VALUES (6933237, 2594148, 6140098, 'DR8');
INSERT INTO bookings VALUES (9273803, 7347959, 1649262, 'HK4');
INSERT INTO bookings VALUES (1448287, 4639393, 8009218, 'SR7');
INSERT INTO bookings VALUES (8253989, 9501550, 4117989, 'NL0');
INSERT INTO bookings VALUES (4200489, 5565355, 3943975, 'NB2');
INSERT INTO bookings VALUES (9377006, 4310922, 9746131, 'SY7');
INSERT INTO bookings VALUES (3983123, 4704172, 4320603, 'WK0');
INSERT INTO bookings VALUES (2286413, 9771245, 7361233, 'HV7');
INSERT INTO bookings VALUES (1002479, 5115110, 5708088, 'UQ3');
INSERT INTO bookings VALUES (5138399, 7469988, 3439087, 'JL6');
INSERT INTO bookings VALUES (2669140, 7263437, 3094358, 'BR0');
INSERT INTO bookings VALUES (3103803, 4289344, 4549759, 'MJ5');
INSERT INTO bookings VALUES (6977253, 4310922, 7641977, 'JB3');
INSERT INTO bookings VALUES (6041293, 1103053, 4503911, 'AX1');
INSERT INTO bookings VALUES (4644619, 7087924, 3573872, 'AI4');
INSERT INTO bookings VALUES (8439078, 8254108, 7187624, 'XR0');
INSERT INTO bookings VALUES (2296446, 2742177, 7158582, 'AC1');
INSERT INTO bookings VALUES (6870977, 5517978, 4235741, 'WG9');
INSERT INTO bookings VALUES (8804821, 5956980, 1799912, 'SI9');
INSERT INTO bookings VALUES (4603694, 3624273, 3349154, 'MH6');
INSERT INTO bookings VALUES (5006477, 9771749, 2459178, 'ZF9');
INSERT INTO bookings VALUES (3471207, 6256850, 3407931, 'LN7');
INSERT INTO bookings VALUES (4591130, 8903459, 7142887, 'AI7');
INSERT INTO bookings VALUES (2085661, 3613031, 3886513, 'AP7');
INSERT INTO bookings VALUES (1983307, 3543428, 8009218, 'IP6');
INSERT INTO bookings VALUES (9155424, 5040077, 5387189, 'BG2');
INSERT INTO bookings VALUES (9924123, 6437665, 3407801, 'CS6');
INSERT INTO bookings VALUES (5809784, 9798629, 3367826, 'KS3');
INSERT INTO bookings VALUES (3116867, 3543428, 4728867, 'AS5');
INSERT INTO bookings VALUES (6811720, 8905662, 9801074, 'EA4');
INSERT INTO bookings VALUES (7351571, 9009552, 2301473, 'KP0');
INSERT INTO bookings VALUES (5936146, 9255970, 7641977, 'WA9');
INSERT INTO bookings VALUES (2399370, 3062637, 1937663, 'HX4');
INSERT INTO bookings VALUES (5849420, 4300719, 2825303, 'DL8');
INSERT INTO bookings VALUES (3121605, 9255970, 8451297, 'KO9');
INSERT INTO bookings VALUES (6360411, 7557182, 7842818, 'ZP8');
INSERT INTO bookings VALUES (1449181, 2413032, 1363812, 'JZ2');
INSERT INTO bookings VALUES (9310544, 7783599, 6041552, 'AN8');
INSERT INTO bookings VALUES (3661117, 6368825, 7051424, 'IK3');
INSERT INTO bookings VALUES (2168054, 3062637, 5003854, 'AK0');
INSERT INTO bookings VALUES (1035021, 3748217, 4254208, 'YR8');
INSERT INTO bookings VALUES (8783729, 9518650, 2912971, 'KU9');
INSERT INTO bookings VALUES (5047335, 2568257, 2483163, 'NP1');
INSERT INTO bookings VALUES (6906289, 1247176, 2147947, 'TJ2');
INSERT INTO bookings VALUES (9147317, 2986773, 7424745, 'KA9');
INSERT INTO bookings VALUES (7499285, 8448221, 8252909, 'HT2');
INSERT INTO bookings VALUES (9675075, 9605096, 9649867, 'VB7');
INSERT INTO bookings VALUES (7046539, 8905662, 4387798, 'YO6');
INSERT INTO bookings VALUES (6518064, 1492497, 9985139, 'OT9');
INSERT INTO bookings VALUES (9026524, 2394823, 8718908, 'RC5');
INSERT INTO bookings VALUES (3193431, 2688188, 5429448, 'WP5');
INSERT INTO bookings VALUES (9210714, 2625479, 9003870, 'BV1');
INSERT INTO bookings VALUES (1766320, 6967515, 1609466, 'NP1');
INSERT INTO bookings VALUES (2092722, 7013607, 9140811, 'ZV6');
INSERT INTO bookings VALUES (1169160, 8521215, 6989448, 'BX2');
INSERT INTO bookings VALUES (1307964, 1764394, 7530808, 'HT4');
INSERT INTO bookings VALUES (1804700, 5754848, 4904477, 'SI7');
INSERT INTO bookings VALUES (2822419, 8217052, 4802387, 'XI8');
INSERT INTO bookings VALUES (1939500, 2955531, 3992344, 'AG6');
INSERT INTO bookings VALUES (1799049, 2775436, 2615472, 'KA6');
INSERT INTO bookings VALUES (4346659, 3294119, 3578822, 'LB3');
INSERT INTO bookings VALUES (1099358, 7274213, 5031138, 'CB2');
INSERT INTO bookings VALUES (5347817, 4602313, 7419542, 'IA6');
INSERT INTO bookings VALUES (9759126, 4602313, 3992344, 'TM3');
INSERT INTO bookings VALUES (9075334, 7626427, 8534901, 'BB2');
INSERT INTO bookings VALUES (4302471, 8747268, 6416984, 'SV3');
INSERT INTO bookings VALUES (3141349, 2618920, 9893294, 'WT7');
INSERT INTO bookings VALUES (9463253, 4808730, 3573872, 'BX3');
INSERT INTO bookings VALUES (4943740, 7626427, 6263419, 'BT5');
INSERT INTO bookings VALUES (6269281, 1737712, 4209801, 'RC3');
INSERT INTO bookings VALUES (2383348, 1492497, 4562234, 'CV3');
INSERT INTO bookings VALUES (9768500, 6256850, 5387189, 'PY2');
INSERT INTO bookings VALUES (3079078, 8961241, 8058119, 'JV8');
INSERT INTO bookings VALUES (8813303, 5700237, 4210135, 'NX1');
INSERT INTO bookings VALUES (2881403, 8697006, 2401430, 'EA0');
INSERT INTO bookings VALUES (6356272, 8145894, 5880560, 'FM1');
INSERT INTO bookings VALUES (6244598, 2986773, 2049436, 'MO0');
INSERT INTO bookings VALUES (1181731, 9589690, 5453127, 'ZZ0');
INSERT INTO bookings VALUES (6572590, 7030258, 6283224, 'CP5');
INSERT INTO bookings VALUES (6879744, 6856666, 9731449, 'AN5');
INSERT INTO bookings VALUES (4878959, 5040077, 6331223, 'HY2');
INSERT INTO bookings VALUES (4818362, 6994826, 6629300, 'BW0');
INSERT INTO bookings VALUES (5407603, 4930436, 2215873, 'ML7');
INSERT INTO bookings VALUES (2131977, 7568025, 5586329, 'JX5');
INSERT INTO bookings VALUES (8561084, 9350391, 2118677, 'BZ3');
INSERT INTO bookings VALUES (8736563, 6293917, 8549467, 'GC9');
INSERT INTO bookings VALUES (2959740, 6368825, 1329404, 'PX5');
INSERT INTO bookings VALUES (5223977, 6856666, 5830396, 'PO2');
INSERT INTO bookings VALUES (7694599, 8310579, 8688540, 'ST9');
INSERT INTO bookings VALUES (5202548, 1012238, 1583092, 'LQ1');
INSERT INTO bookings VALUES (9946542, 8905662, 7187624, 'YL1');
INSERT INTO bookings VALUES (4708008, 4493776, 5054922, 'YL7');
INSERT INTO bookings VALUES (1021823, 3999511, 8787157, 'ZL8');
INSERT INTO bookings VALUES (8795324, 1737712, 5324206, 'MF7');
INSERT INTO bookings VALUES (9590954, 6293917, 7347138, 'FJ7');
INSERT INTO bookings VALUES (3314700, 2594148, 9734883, 'BH8');
INSERT INTO bookings VALUES (1900253, 5199248, 6522899, 'EY6');
INSERT INTO bookings VALUES (7802476, 7087924, 7184418, 'YI0');
INSERT INTO bookings VALUES (4725183, 6925126, 3444252, 'KR5');
INSERT INTO bookings VALUES (2284690, 1264965, 4339509, 'UC8');
INSERT INTO bookings VALUES (2557399, 5292811, 8341022, 'YY9');
INSERT INTO bookings VALUES (2763733, 7783599, 7184418, 'RQ9');
INSERT INTO bookings VALUES (9559765, 9200082, 1249771, 'LO5');
INSERT INTO bookings VALUES (4793323, 2394823, 6866868, 'FV9');
INSERT INTO bookings VALUES (4622754, 9200082, 3578822, 'ID8');
INSERT INTO bookings VALUES (7013371, 5452791, 1130086, 'FK5');
INSERT INTO bookings VALUES (2072495, 4074619, 5097407, 'BD0');
INSERT INTO bookings VALUES (4025040, 8425072, 7270785, 'QR7');
INSERT INTO bookings VALUES (8745095, 7783599, 4016985, 'ST9');
INSERT INTO bookings VALUES (8317724, 6161044, 4156093, 'BU9');
INSERT INTO bookings VALUES (6364878, 8122979, 9856160, 'BI1');
INSERT INTO bookings VALUES (1524858, 1301864, 6757970, 'GT4');
INSERT INTO bookings VALUES (7581459, 6811911, 7601154, 'YD5');
INSERT INTO bookings VALUES (8584797, 5292811, 6263419, 'ML6');
INSERT INTO bookings VALUES (8252576, 5517978, 8257233, 'UZ3');
INSERT INTO bookings VALUES (1101579, 8903459, 1153975, 'CK7');
INSERT INTO bookings VALUES (3375890, 2528193, 2943936, 'BI9');
INSERT INTO bookings VALUES (8451727, 9410367, 6990768, 'ET8');
INSERT INTO bookings VALUES (1310691, 2929411, 7132352, 'DN2');
INSERT INTO bookings VALUES (6039262, 3236972, 8257233, 'QQ3');
INSERT INTO bookings VALUES (2329013, 8217052, 2328900, 'ES3');
INSERT INTO bookings VALUES (5576520, 2961662, 1011587, 'RR8');
INSERT INTO bookings VALUES (2329992, 4300719, 4558100, 'WU5');
INSERT INTO bookings VALUES (9229729, 8181311, 4428586, 'TI2');
INSERT INTO bookings VALUES (3853935, 3062637, 1570190, 'QV8');
INSERT INTO bookings VALUES (9387407, 1951292, 4440489, 'WC6');
INSERT INTO bookings VALUES (8058427, 5956980, 2825303, 'ZA7');
INSERT INTO bookings VALUES (2793579, 6663625, 1091468, 'HO4');
INSERT INTO bookings VALUES (9760257, 4074619, 1852406, 'UR2');
INSERT INTO bookings VALUES (6691954, 9771749, 4575389, 'GO0');
INSERT INTO bookings VALUES (5722954, 2618920, 3407801, 'ZT0');
INSERT INTO bookings VALUES (2548021, 8181311, 7128721, 'HT5');
INSERT INTO bookings VALUES (1669946, 7347959, 2483940, 'HM6');
INSERT INTO bookings VALUES (4837749, 7107903, 5830396, 'NW5');
INSERT INTO bookings VALUES (8600551, 9820753, 8534901, 'TU6');
INSERT INTO bookings VALUES (2739599, 3588233, 5029775, 'CG7');
INSERT INTO bookings VALUES (2170941, 7030258, 9996911, 'DO5');
INSERT INTO bookings VALUES (6344935, 5199248, 7192137, 'GD9');
INSERT INTO bookings VALUES (9868814, 7110668, 4875030, 'HS9');
INSERT INTO bookings VALUES (5189502, 9878386, 5789445, 'FR5');
INSERT INTO bookings VALUES (2105009, 4485782, 7523708, 'PT5');
INSERT INTO bookings VALUES (1038467, 1933922, 7142887, 'CU2');
INSERT INTO bookings VALUES (5580150, 8521215, 1360524, 'EE4');
INSERT INTO bookings VALUES (7075564, 5700237, 2401430, 'QH9');
INSERT INTO bookings VALUES (8943288, 8905662, 9233167, 'ML5');
INSERT INTO bookings VALUES (2627772, 7909364, 1363812, 'TB6');
INSERT INTO bookings VALUES (3497471, 9410367, 4457810, 'OR2');
INSERT INTO bookings VALUES (8015733, 1951292, 4385326, 'SO0');
INSERT INTO bookings VALUES (7318399, 7557182, 2268687, 'WU9');
INSERT INTO bookings VALUES (6799656, 9771245, 4156093, 'CR5');
INSERT INTO bookings VALUES (8353881, 4449992, 8257233, 'CN0');
INSERT INTO bookings VALUES (3647543, 2986773, 3067584, 'HR1');
INSERT INTO bookings VALUES (5900193, 5713717, 5324206, 'FP8');
INSERT INTO bookings VALUES (1016417, 8734584, 5397311, 'PT6');
INSERT INTO bookings VALUES (3616426, 2742177, 5360250, 'XV5');
INSERT INTO bookings VALUES (2639971, 4289344, 1649262, 'RF3');
INSERT INTO bookings VALUES (7088789, 1336787, 3902511, 'CX6');
INSERT INTO bookings VALUES (8190843, 2604562, 6891024, 'BE0');
INSERT INTO bookings VALUES (8201415, 6663625, 7755433, 'TZ5');
INSERT INTO bookings VALUES (7494296, 1302610, 6839537, 'EN6');
INSERT INTO bookings VALUES (8120439, 9953746, 9042864, 'AP4');
INSERT INTO bookings VALUES (6508926, 7557182, 4403914, 'JD2');
INSERT INTO bookings VALUES (6523525, 3650170, 4207100, 'RS4');
INSERT INTO bookings VALUES (6534543, 8007092, 2483163, 'ZA6');
INSERT INTO bookings VALUES (5971279, 7943958, 1618680, 'MM3');
INSERT INTO bookings VALUES (6512683, 9412013, 8534901, 'CG5');
INSERT INTO bookings VALUES (3589348, 9200082, 4267259, 'OC7');
INSERT INTO bookings VALUES (7199307, 5863684, 2420067, 'CL9');
INSERT INTO bookings VALUES (1821084, 4493776, 7104486, 'IO5');
INSERT INTO bookings VALUES (8965125, 4121276, 6352835, 'AP8');
INSERT INTO bookings VALUES (2752598, 8217052, 8131151, 'DT3');
INSERT INTO bookings VALUES (2827170, 2384314, 4083002, 'IT6');
INSERT INTO bookings VALUES (1694040, 7783599, 7630257, 'ME6');
INSERT INTO bookings VALUES (2421993, 7469988, 1937663, 'IM6');
INSERT INTO bookings VALUES (6044346, 8191033, 6762476, 'IM0');
INSERT INTO bookings VALUES (3061670, 7582597, 8233518, 'GV4');
INSERT INTO bookings VALUES (1843192, 7783599, 7128721, 'RX0');
INSERT INTO bookings VALUES (3301767, 7110668, 3535178, 'JB3');
INSERT INTO bookings VALUES (3034891, 1622073, 2139382, 'ER6');
INSERT INTO bookings VALUES (2647804, 8086218, 4129834, 'AK3');
INSERT INTO bookings VALUES (9362420, 6177712, 6437046, 'BV6');
INSERT INTO bookings VALUES (2015453, 4527000, 5967327, 'XH1');
INSERT INTO bookings VALUES (4433754, 1247176, 5560916, 'BP2');
INSERT INTO bookings VALUES (8984689, 8448221, 2364588, 'YV2');
INSERT INTO bookings VALUES (2099348, 2528193, 8681540, 'DT2');
INSERT INTO bookings VALUES (3539659, 1951292, 3578822, 'YR2');
INSERT INTO bookings VALUES (9999097, 6057508, 8549467, 'UC3');
INSERT INTO bookings VALUES (8228768, 3087198, 5789445, 'XV8');
INSERT INTO bookings VALUES (3013124, 9953746, 8350419, 'HS3');
INSERT INTO bookings VALUES (8550362, 2618920, 6974994, 'ZT4');
INSERT INTO bookings VALUES (1099693, 4074619, 3776496, 'MC9');
INSERT INTO bookings VALUES (1044163, 2961662, 6041552, 'KG3');
INSERT INTO bookings VALUES (8305966, 9255970, 3849130, 'HY8');
INSERT INTO bookings VALUES (9306999, 3699409, 8009218, 'BJ9');
INSERT INTO bookings VALUES (8447401, 7323966, 1276664, 'OR5');
INSERT INTO bookings VALUES (3724958, 6102424, 3102727, 'TU7');
INSERT INTO bookings VALUES (2116322, 3529494, 4562234, 'VC4');
INSERT INTO bookings VALUES (7439334, 8905662, 1799912, 'IR9');
INSERT INTO bookings VALUES (9532780, 6811911, 9140811, 'SY0');
INSERT INTO bookings VALUES (6199516, 4449992, 8614711, 'EK3');
INSERT INTO bookings VALUES (8161947, 9798629, 4503911, 'LL6');
INSERT INTO bookings VALUES (9078325, 4211943, 8799848, 'MO3');
INSERT INTO bookings VALUES (5125041, 5713717, 4875030, 'FM0');
INSERT INTO bookings VALUES (2502286, 3543428, 9280052, 'JV5');
INSERT INTO bookings VALUES (8696573, 8747268, 2821958, 'NB7');
INSERT INTO bookings VALUES (6680572, 3332910, 5097407, 'LC6');
INSERT INTO bookings VALUES (3827341, 4930436, 4875030, 'GV2');
INSERT INTO bookings VALUES (8492310, 1764394, 7128721, 'XA6');
INSERT INTO bookings VALUES (8215044, 4262661, 8614711, 'XT3');
INSERT INTO bookings VALUES (3473229, 7030258, 5716025, 'NP1');
INSERT INTO bookings VALUES (6809990, 2731225, 7900200, 'FW5');
INSERT INTO bookings VALUES (9145110, 5951522, 9247572, 'PX5');
INSERT INTO bookings VALUES (2018172, 7626427, 2523885, 'MX7');
INSERT INTO bookings VALUES (3177873, 7568025, 8625473, 'HB2');
INSERT INTO bookings VALUES (9062400, 3087198, 3849130, 'MQ0');
INSERT INTO bookings VALUES (7118275, 4211943, 5412984, 'IA2');
INSERT INTO bookings VALUES (9479476, 4300719, 7144293, 'UC5');
INSERT INTO bookings VALUES (4158523, 7420277, 1860499, 'YT6');
INSERT INTO bookings VALUES (4191703, 2604562, 4600459, 'PY4');
INSERT INTO bookings VALUES (9832434, 5951522, 3902511, 'RC9');
INSERT INTO bookings VALUES (8927475, 4930436, 6416984, 'VF2');
INSERT INTO bookings VALUES (6603236, 6463141, 4918619, 'UR4');
INSERT INTO bookings VALUES (9499483, 2929411, 7917845, 'WS4');
INSERT INTO bookings VALUES (3171116, 7909364, 3813053, 'UJ1');
INSERT INTO bookings VALUES (2768508, 8148697, 6891024, 'PP3');
INSERT INTO bookings VALUES (2174502, 1105685, 6041552, 'IV3');
INSERT INTO bookings VALUES (2195627, 6293917, 4886962, 'VZ0');
INSERT INTO bookings VALUES (8114721, 4666153, 4403914, 'TD8');
INSERT INTO bookings VALUES (2878885, 8217052, 5586329, 'BG9');
INSERT INTO bookings VALUES (8872852, 8148697, 9140811, 'JG1');
INSERT INTO bookings VALUES (2426424, 4558289, 1329404, 'YU7');
INSERT INTO bookings VALUES (3214564, 4211943, 3992344, 'ZL1');
INSERT INTO bookings VALUES (4421982, 4065269, 6951337, 'GV0');
INSERT INTO bookings VALUES (7587748, 3529494, 5560916, 'ZX1');
INSERT INTO bookings VALUES (3874952, 6925126, 7738170, 'MI5');
INSERT INTO bookings VALUES (8309206, 1301864, 9516891, 'BS3');
INSERT INTO bookings VALUES (3316271, 9492962, 9734883, 'ZQ5');
INSERT INTO bookings VALUES (8202699, 6994826, 9746131, 'XI7');
INSERT INTO bookings VALUES (3358976, 8027289, 5263438, 'KS6');
INSERT INTO bookings VALUES (5666093, 9953746, 5551037, 'XV3');
INSERT INTO bookings VALUES (2963908, 4639393, 7144293, 'TK5');
INSERT INTO bookings VALUES (3421120, 9953746, 8625473, 'KI7');
INSERT INTO bookings VALUES (3874958, 6437665, 3444252, 'GW3');
INSERT INTO bookings VALUES (7308673, 8480279, 8058119, 'SR5');
INSERT INTO bookings VALUES (9487370, 5292811, 6352835, 'BR8');
INSERT INTO bookings VALUES (4686021, 2413032, 4156093, 'IL7');
INSERT INTO bookings VALUES (9259876, 4704172, 9801074, 'FV1');
INSERT INTO bookings VALUES (7806760, 5517978, 3439087, 'JB4');
INSERT INTO bookings VALUES (3050799, 9009552, 8214992, 'LE1');
INSERT INTO bookings VALUES (2176995, 5957688, 6986445, 'XU5');
INSERT INTO bookings VALUES (7892144, 9771245, 5586329, 'GH1');
INSERT INTO bookings VALUES (4500226, 5187730, 5387189, 'UH5');
INSERT INTO bookings VALUES (5536332, 5006699, 2483163, 'XV1');
INSERT INTO bookings VALUES (9640269, 5700237, 7254171, 'RV5');
INSERT INTO bookings VALUES (1890774, 8339357, 1618680, 'KV5');
INSERT INTO bookings VALUES (4368669, 5413798, 7144293, 'PX4');
INSERT INTO bookings VALUES (5696585, 4310922, 7601154, 'PI2');
INSERT INTO bookings VALUES (1994437, 9820753, 8083405, 'ZF3');
INSERT INTO bookings VALUES (4898161, 4704172, 6974994, 'TO4');
INSERT INTO bookings VALUES (1513554, 1764394, 6181240, 'IJ3');
INSERT INTO bookings VALUES (5903202, 1105685, 4606989, 'OF9');
INSERT INTO bookings VALUES (4717972, 6437665, 8180821, 'OO6');
INSERT INTO bookings VALUES (9286860, 7107903, 2401430, 'AG2');
INSERT INTO bookings VALUES (4511232, 7420277, 9588728, 'XC5');
INSERT INTO bookings VALUES (5821600, 5956980, 7467412, 'SU4');
INSERT INTO bookings VALUES (9842262, 7442851, 1153975, 'WJ7');
INSERT INTO bookings VALUES (2353273, 6368825, 7785439, 'GB3');
INSERT INTO bookings VALUES (1555787, 2732456, 7630257, 'FP1');
INSERT INTO bookings VALUES (7370644, 1103053, 7144293, 'ZC8');
INSERT INTO bookings VALUES (4391984, 8339357, 7212678, 'NK3');
INSERT INTO bookings VALUES (5771829, 7442851, 6845374, 'OJ2');
INSERT INTO bookings VALUES (7334882, 3062637, 9446211, 'AB1');
INSERT INTO bookings VALUES (1738543, 4189840, 3776496, 'KT6');
INSERT INTO bookings VALUES (3091536, 5452791, 4047274, 'IK7');
INSERT INTO bookings VALUES (7845262, 1264965, 8146061, 'RV1');
INSERT INTO bookings VALUES (7400715, 8747268, 5029775, 'WV1');
INSERT INTO bookings VALUES (1138747, 5115110, 3646390, 'YU6');
INSERT INTO bookings VALUES (5761609, 2346631, 3067584, 'CC6');
INSERT INTO bookings VALUES (2544876, 8181311, 4880695, 'NW4');
INSERT INTO bookings VALUES (5784012, 3588233, 9588728, 'DW8');
INSERT INTO bookings VALUES (2807435, 6663625, 6474158, 'KD0');
INSERT INTO bookings VALUES (9881253, 2568257, 6951337, 'UJ0');
INSERT INTO bookings VALUES (5166744, 1301864, 7865366, 'OX0');
INSERT INTO bookings VALUES (5999687, 3999511, 3886513, 'XO8');
INSERT INTO bookings VALUES (6784768, 3062637, 8681540, 'DU4');
INSERT INTO bookings VALUES (9335458, 5713717, 2909501, 'VW6');
INSERT INTO bookings VALUES (3640514, 5863684, 4083002, 'EW4');
INSERT INTO bookings VALUES (5715646, 5700237, 7128721, 'ZL0');
INSERT INTO bookings VALUES (6245165, 8612136, 6823556, 'JO8');
INSERT INTO bookings VALUES (9048956, 4900589, 1490201, 'RM8');
INSERT INTO bookings VALUES (2522352, 9902535, 3407801, 'TL8');
INSERT INTO bookings VALUES (7666878, 7110668, 3573872, 'GE9');
INSERT INTO bookings VALUES (6164999, 7557182, 3305070, 'XN2');
INSERT INTO bookings VALUES (2007156, 7263437, 8135053, 'GH4');
INSERT INTO bookings VALUES (1547953, 2775436, 9310632, 'JE9');
INSERT INTO bookings VALUES (5298018, 9501550, 1479792, 'DX6');
INSERT INTO bookings VALUES (4148141, 7110668, 8496924, 'FV2');
INSERT INTO bookings VALUES (1573899, 7263437, 6866868, 'EV7');
INSERT INTO bookings VALUES (1315304, 8697006, 9996911, 'WD2');
INSERT INTO bookings VALUES (8067077, 6368825, 8214992, 'RP5');
INSERT INTO bookings VALUES (6945580, 5328372, 3535178, 'ZD7');
INSERT INTO bookings VALUES (3420159, 1301864, 3779600, 'ZP0');
INSERT INTO bookings VALUES (5224048, 4815595, 5321846, 'CZ9');
INSERT INTO bookings VALUES (8004037, 4189840, 7525347, 'JF9');
INSERT INTO bookings VALUES (2132362, 4666153, 5600021, 'JT0');
INSERT INTO bookings VALUES (8337928, 6900430, 3407801, 'AY9');
INSERT INTO bookings VALUES (8465121, 4581167, 8451297, 'YM3');
INSERT INTO bookings VALUES (5068638, 3588233, 9794821, 'GE5');
INSERT INTO bookings VALUES (6965826, 7783599, 3849130, 'MP1');
INSERT INTO bookings VALUES (9602390, 5006308, 2268687, 'XZ2');
INSERT INTO bookings VALUES (8566179, 1951292, 5324206, 'KH0');
INSERT INTO bookings VALUES (6102573, 8961241, 8799848, 'PH0');
INSERT INTO bookings VALUES (4396060, 4300719, 4801001, 'AH2');
INSERT INTO bookings VALUES (3869519, 4815595, 9996911, 'NQ4');
INSERT INTO bookings VALUES (5756336, 1247176, 2898067, 'UW8');
INSERT INTO bookings VALUES (6453519, 6062409, 6416984, 'JL8');
INSERT INTO bookings VALUES (6390879, 4510926, 3869075, 'GU5');
INSERT INTO bookings VALUES (5469015, 7013607, 3532976, 'MO4');
INSERT INTO bookings VALUES (1457479, 8903459, 5684982, 'LQ2');
INSERT INTO bookings VALUES (4401770, 7974659, 7132352, 'MH6');
INSERT INTO bookings VALUES (3779320, 6057508, 4428586, 'LE7');
INSERT INTO bookings VALUES (3376556, 2986773, 4549759, 'SC8');
INSERT INTO bookings VALUES (1613815, 2618920, 5351254, 'LB2');
INSERT INTO bookings VALUES (8057361, 9518650, 4918619, 'CS6');
INSERT INTO bookings VALUES (5219387, 2984165, 2161933, 'DO8');
INSERT INTO bookings VALUES (6259596, 8339357, 8141170, 'TG2');
INSERT INTO bookings VALUES (8075242, 5957688, 6990768, 'ZS8');
INSERT INTO bookings VALUES (6339460, 7947565, 5600021, 'HL4');
INSERT INTO bookings VALUES (4310086, 8027289, 4575389, 'MO8');
INSERT INTO bookings VALUES (7749137, 8747268, 2323047, 'YN4');
INSERT INTO bookings VALUES (4200646, 4493776, 8350419, 'RX2');
INSERT INTO bookings VALUES (9703863, 5413798, 2459178, 'JI5');
INSERT INTO bookings VALUES (6232970, 8177110, 2161933, 'PO9');
INSERT INTO bookings VALUES (8816857, 4065269, 1568931, 'XJ7');
INSERT INTO bookings VALUES (6630321, 9820753, 1362198, 'GZ3');
INSERT INTO bookings VALUES (9530819, 8028597, 8681540, 'TD1');
INSERT INTO bookings VALUES (6467091, 5006308, 8116500, 'MM9');
INSERT INTO bookings VALUES (4744728, 3588233, 3933796, 'KA6');
INSERT INTO bookings VALUES (6784190, 4485782, 1403194, 'FI4');
INSERT INTO bookings VALUES (9211065, 5006699, 3578822, 'GU2');
INSERT INTO bookings VALUES (2612430, 7974659, 5695864, 'XI7');
INSERT INTO bookings VALUES (7957211, 1264965, 6452974, 'NK9');
INSERT INTO bookings VALUES (7161945, 7568025, 2049436, 'SO2');
INSERT INTO bookings VALUES (5234524, 3604776, 3776496, 'ZI8');
INSERT INTO bookings VALUES (2302673, 5292811, 1799912, 'IK1');
INSERT INTO bookings VALUES (6184143, 2528193, 9985139, 'EJ4');
INSERT INTO bookings VALUES (2076548, 8905662, 4558100, 'QP5');
INSERT INTO bookings VALUES (1526259, 7842775, 9233167, 'DG4');
INSERT INTO bookings VALUES (2849177, 8086218, 1860499, 'UV0');
INSERT INTO bookings VALUES (6215084, 8177110, 3261762, 'JW8');
INSERT INTO bookings VALUES (8646401, 1302610, 2430510, 'OV2');
INSERT INTO bookings VALUES (3680275, 9902535, 5752377, 'GR4');
INSERT INTO bookings VALUES (6177758, 4815595, 2420067, 'CG1');
INSERT INTO bookings VALUES (6396860, 6437665, 2523885, 'OP6');
INSERT INTO bookings VALUES (9611234, 6057508, 4284977, 'ZW6');
INSERT INTO bookings VALUES (2925900, 6328162, 8451297, 'ZV5');
INSERT INTO bookings VALUES (4856735, 6256850, 9560591, 'SK8');
INSERT INTO bookings VALUES (1754900, 5187730, 3886513, 'JE0');
INSERT INTO bookings VALUES (5872824, 8168654, 4207100, 'IZ1');
INSERT INTO bookings VALUES (1616612, 8697006, 3349154, 'LS9');
INSERT INTO bookings VALUES (3286920, 7110668, 9189423, 'NT2');
INSERT INTO bookings VALUES (1888843, 7626427, 7212678, 'QP0');
INSERT INTO bookings VALUES (6652572, 2507084, 3813053, 'WV6');
INSERT INTO bookings VALUES (6019563, 6664939, 9217315, 'BP6');
INSERT INTO bookings VALUES (3336994, 4527000, 7621190, 'HU5');
INSERT INTO bookings VALUES (9486820, 9771749, 4801001, 'HX1');
INSERT INTO bookings VALUES (9239172, 7783599, 4440489, 'JB3');
INSERT INTO bookings VALUES (4596328, 6663625, 6670937, 'TG2');
INSERT INTO bookings VALUES (9708347, 1247176, 5412984, 'PW6');
INSERT INTO bookings VALUES (7114736, 5006699, 1091468, 'CF0');
INSERT INTO bookings VALUES (8399610, 4808730, 3255694, 'WI4');
INSERT INTO bookings VALUES (3231709, 2594148, 9003870, 'UC5');
INSERT INTO bookings VALUES (4448468, 4493776, 6985676, 'UK5');
INSERT INTO bookings VALUES (8739087, 6293917, 7760543, 'XB9');
INSERT INTO bookings VALUES (1054121, 4581167, 4840452, 'TJ2');
INSERT INTO bookings VALUES (2367535, 7347959, 5029775, 'ON5');
INSERT INTO bookings VALUES (1633371, 3624273, 4047274, 'TF5');
INSERT INTO bookings VALUES (7392836, 7469988, 4428586, 'AC4');
INSERT INTO bookings VALUES (2673055, 3236972, 6487429, 'SR3');
INSERT INTO bookings VALUES (5804224, 2955531, 9815675, 'AV5');
INSERT INTO bookings VALUES (3863896, 7909364, 9578127, 'PY2');
INSERT INTO bookings VALUES (7970557, 2358392, 2898067, 'PN4');
INSERT INTO bookings VALUES (1857595, 8425072, 4549759, 'HJ3');
INSERT INTO bookings VALUES (9670281, 7055978, 1649262, 'CJ9');
INSERT INTO bookings VALUES (7287325, 9139811, 9320289, 'IG1');
INSERT INTO bookings VALUES (3123595, 3294119, 2118677, 'YD3');
INSERT INTO bookings VALUES (2194344, 4815595, 3067584, 'EW5');
INSERT INTO bookings VALUES (5935218, 2984165, 1011587, 'TZ7');
INSERT INTO bookings VALUES (5613462, 5292811, 3578822, 'TF6');
INSERT INTO bookings VALUES (7799424, 4289344, 9731449, 'MW9');
INSERT INTO bookings VALUES (4652848, 7943958, 4284977, 'CD2');
INSERT INTO bookings VALUES (3162301, 4065269, 7738170, 'GR8');
INSERT INTO bookings VALUES (2257874, 5006699, 6437046, 'JY5');
INSERT INTO bookings VALUES (9996883, 4493776, 6629300, 'AX3');
INSERT INTO bookings VALUES (3871219, 9501550, 5147761, 'TQ3');
INSERT INTO bookings VALUES (8500256, 9009552, 9310632, 'BT2');
INSERT INTO bookings VALUES (6795252, 5517978, 7347138, 'SR1');
INSERT INTO bookings VALUES (8823923, 5713717, 4162969, 'WV5');
INSERT INTO bookings VALUES (4501662, 4527000, 4387798, 'FP4');
INSERT INTO bookings VALUES (3550313, 8712493, 8180821, 'MJ6');
INSERT INTO bookings VALUES (7429292, 9350391, 3992344, 'YC7');
INSERT INTO bookings VALUES (2534611, 7783599, 8252909, 'XK1');
INSERT INTO bookings VALUES (5672375, 4065269, 4385326, 'GF1');
INSERT INTO bookings VALUES (5122462, 8279641, 9815149, 'HG3');
INSERT INTO bookings VALUES (9898043, 3087198, 4396422, 'PS3');
INSERT INTO bookings VALUES (5866505, 1012238, 3794444, 'SS4');
INSERT INTO bookings VALUES (4700086, 8705490, 9247572, 'EN3');
INSERT INTO bookings VALUES (1943549, 6925126, 5257971, 'MV4');
INSERT INTO bookings VALUES (5329213, 4900589, 6990768, 'IY1');
INSERT INTO bookings VALUES (1307771, 1302610, 8681540, 'GT1');
INSERT INTO bookings VALUES (2244114, 1105685, 1403194, 'UA6');
INSERT INTO bookings VALUES (7543753, 9798629, 3646390, 'LD8');
INSERT INTO bookings VALUES (4744663, 9771245, 2495942, 'CD2');
INSERT INTO bookings VALUES (8762527, 8122979, 6686886, 'PG8');
INSERT INTO bookings VALUES (2214061, 9255970, 7899696, 'OZ1');
INSERT INTO bookings VALUES (1825710, 3087198, 4843327, 'UG0');
INSERT INTO bookings VALUES (1135039, 4808730, 7265471, 'KC6');
INSERT INTO bookings VALUES (6098669, 8316495, 1649262, 'AS8');
INSERT INTO bookings VALUES (9072122, 8007092, 7347138, 'ML4');
INSERT INTO bookings VALUES (2273380, 2732456, 5830396, 'LG6');
INSERT INTO bookings VALUES (6633232, 4074619, 4875030, 'WG3');
INSERT INTO bookings VALUES (5410574, 7107903, 3869075, 'GA4');
INSERT INTO bookings VALUES (9952309, 4214835, 1490201, 'HK6');
INSERT INTO bookings VALUES (4912861, 7943958, 5324551, 'ZL3');
INSERT INTO bookings VALUES (5320720, 8145894, 9737740, 'BG4');
INSERT INTO bookings VALUES (6754796, 3588233, 4396422, 'HI2');
INSERT INTO bookings VALUES (4176021, 5565355, 4823387, 'JC2');
INSERT INTO bookings VALUES (2910426, 7442851, 9446211, 'CL1');
INSERT INTO bookings VALUES (6000020, 9410367, 6283224, 'KK4');
INSERT INTO bookings VALUES (5881612, 5831482, 9278227, 'KK6');
INSERT INTO bookings VALUES (1042213, 6900430, 5453127, 'EY1');
INSERT INTO bookings VALUES (5593387, 3087198, 2909501, 'PL2');
INSERT INTO bookings VALUES (8569260, 8122979, 3305070, 'TH8');
INSERT INTO bookings VALUES (4250780, 4300719, 7534460, 'TM9');
INSERT INTO bookings VALUES (2662848, 7794549, 1568931, 'PV0');
INSERT INTO bookings VALUES (8207776, 5040077, 9036909, 'XP8');
INSERT INTO bookings VALUES (7201748, 1737712, 4047274, 'SB3');
INSERT INTO bookings VALUES (9417398, 1933922, 7467412, 'BI7');
INSERT INTO bookings VALUES (5661420, 7582597, 7900200, 'FH8');
INSERT INTO bookings VALUES (1480683, 1105685, 3943975, 'VY4');
INSERT INTO bookings VALUES (6825296, 6463141, 5412984, 'TB1');
INSERT INTO bookings VALUES (3438276, 5565355, 6670937, 'JL6');
INSERT INTO bookings VALUES (9795641, 8181311, 7899696, 'HD3');
INSERT INTO bookings VALUES (6613267, 4034754, 1490201, 'AT0');
INSERT INTO bookings VALUES (9784582, 5187730, 2219126, 'BA5');
INSERT INTO bookings VALUES (3278168, 7794549, 4046214, 'PC9');
INSERT INTO bookings VALUES (6331024, 3011544, 7523708, 'NS6');
INSERT INTO bookings VALUES (4888013, 4262661, 3578822, 'ND8');
INSERT INTO bookings VALUES (4894748, 2413032, 3156391, 'AG5');
INSERT INTO bookings VALUES (4567102, 2528193, 4220911, 'AG6');
INSERT INTO bookings VALUES (1998290, 3529494, 3067584, 'HC9');
INSERT INTO bookings VALUES (1800627, 6856666, 2483163, 'EZ3');
INSERT INTO bookings VALUES (1553439, 9009552, 2715474, 'PZ1');
INSERT INTO bookings VALUES (8330346, 2394823, 9737740, 'GZ9');
INSERT INTO bookings VALUES (4214059, 6062409, 3976825, 'WZ9');
INSERT INTO bookings VALUES (9902862, 3062637, 5543629, 'OL9');
INSERT INTO bookings VALUES (3825806, 4300719, 6474158, 'NB2');
INSERT INTO bookings VALUES (2012242, 8086218, 5387189, 'OV0');
INSERT INTO bookings VALUES (9970322, 1103053, 8580926, 'BI0');
INSERT INTO bookings VALUES (4834336, 8027289, 9731449, 'KO6');
INSERT INTO bookings VALUES (4580690, 5292811, 9280052, 'UT1');
INSERT INTO bookings VALUES (7886157, 6994826, 9649867, 'QU9');
INSERT INTO bookings VALUES (4434994, 3588233, 4802387, 'JN8');
INSERT INTO bookings VALUES (4721216, 5413798, 4016985, 'PN8');
INSERT INTO bookings VALUES (9464600, 5328372, 1011587, 'EQ0');
INSERT INTO bookings VALUES (5958328, 4189840, 4083002, 'ST7');
INSERT INTO bookings VALUES (4583917, 9412013, 2215873, 'XW2');
INSERT INTO bookings VALUES (3826667, 2688188, 5586329, 'HU5');
INSERT INTO bookings VALUES (9919962, 3294119, 8733436, 'HD3');
INSERT INTO bookings VALUES (6963997, 8705490, 1174042, 'SA3');
INSERT INTO bookings VALUES (4769210, 8521215, 9815675, 'WF3');
INSERT INTO bookings VALUES (2208945, 6057508, 2323047, 'BP8');
INSERT INTO bookings VALUES (8376063, 1301864, 9280052, 'LP4');
INSERT INTO bookings VALUES (3115939, 8908957, 2420067, 'KC6');
INSERT INTO bookings VALUES (5171063, 7568025, 3573872, 'ZC9');
INSERT INTO bookings VALUES (1659269, 5328372, 9815675, 'JA6');
INSERT INTO bookings VALUES (7005753, 7055978, 8112176, 'SW1');
INSERT INTO bookings VALUES (5806385, 7974659, 9322024, 'IJ1');
INSERT INTO bookings VALUES (7560345, 8448221, 9856160, 'HJ0');
INSERT INTO bookings VALUES (6693040, 4639393, 2939036, 'ZL3');
INSERT INTO bookings VALUES (5918612, 5754848, 4904477, 'CZ0');
INSERT INTO bookings VALUES (8888447, 6368825, 4129834, 'EK7');
INSERT INTO bookings VALUES (7367655, 9009552, 6823556, 'XH7');
INSERT INTO bookings VALUES (6110952, 5413798, 3813053, 'JX7');
INSERT INTO bookings VALUES (2509063, 4602313, 4385326, 'LM7');
INSERT INTO bookings VALUES (3641310, 1103053, 6251755, 'TS4');
INSERT INTO bookings VALUES (7819600, 2625479, 1329404, 'GZ8');
INSERT INTO bookings VALUES (9055082, 1951292, 2459178, 'HL2');
INSERT INTO bookings VALUES (9633403, 2568257, 7424745, 'CZ3');
INSERT INTO bookings VALUES (8485291, 5831482, 4339509, 'HO0');
INSERT INTO bookings VALUES (4238229, 3604776, 4317681, 'WT8');
INSERT INTO bookings VALUES (1251256, 7055978, 4396422, 'MB2');
INSERT INTO bookings VALUES (2186547, 5700237, 4317681, 'DO6');
INSERT INTO bookings VALUES (2061894, 7842775, 2909501, 'AF9');
INSERT INTO bookings VALUES (6469782, 2604562, 9326117, 'WF7');
INSERT INTO bookings VALUES (2833116, 6994826, 9893294, 'BU4');
INSERT INTO bookings VALUES (3778997, 1933922, 6293275, 'WM9');
INSERT INTO bookings VALUES (8024473, 3613031, 9125046, 'KO6');
INSERT INTO bookings VALUES (6846153, 9820753, 9069533, 'KB3');
INSERT INTO bookings VALUES (5459875, 2507084, 8799848, 'WT7');
INSERT INTO bookings VALUES (1335137, 2775436, 7785439, 'IQ3');
INSERT INTO bookings VALUES (2212453, 5831482, 4840452, 'CJ8');
INSERT INTO bookings VALUES (8893805, 4485782, 1363812, 'LM2');
INSERT INTO bookings VALUES (2038631, 1301864, 1002738, 'EL3');
INSERT INTO bookings VALUES (4826980, 4289344, 7051424, 'EY5');
INSERT INTO bookings VALUES (5817875, 4510926, 4440489, 'UI1');
INSERT INTO bookings VALUES (8140236, 3236972, 4801001, 'AM7');
INSERT INTO bookings VALUES (9887061, 8425072, 4267259, 'AH7');
INSERT INTO bookings VALUES (5237468, 1032493, 4016985, 'EB3');
INSERT INTO bookings VALUES (2047395, 1622073, 4189898, 'QD1');
INSERT INTO bookings VALUES (3388287, 1302610, 8141170, 'NY0');
INSERT INTO bookings VALUES (2722684, 5517978, 6989448, 'NN7');
INSERT INTO bookings VALUES (9930466, 5328372, 7534460, 'TO6');
INSERT INTO bookings VALUES (6655618, 6664939, 6845374, 'XE5');
INSERT INTO bookings VALUES (5409094, 8905662, 7842818, 'OD4');
INSERT INTO bookings VALUES (7190548, 6663625, 4194348, 'EY8');
INSERT INTO bookings VALUES (1157464, 9771749, 9815149, 'ZC6');
INSERT INTO bookings VALUES (5110883, 8448221, 4982090, 'XI2');
INSERT INTO bookings VALUES (1637613, 9139811, 8350419, 'PT8');
INSERT INTO bookings VALUES (3205146, 6967515, 7785439, 'GS2');
INSERT INTO bookings VALUES (9338707, 7568025, 8395388, 'NH5');
INSERT INTO bookings VALUES (3245897, 6184748, 5684982, 'EZ6');
INSERT INTO bookings VALUES (8130563, 7557182, 1649262, 'UA3');
INSERT INTO bookings VALUES (6236290, 7783599, 9516891, 'BF9');
INSERT INTO bookings VALUES (9061683, 8521215, 4267259, 'EG6');
INSERT INTO bookings VALUES (6811950, 8217052, 8277538, 'WG1');
INSERT INTO bookings VALUES (7692745, 8734584, 2798481, 'CP6');
INSERT INTO bookings VALUES (6699803, 3332910, 3573872, 'LW9');
INSERT INTO bookings VALUES (9309345, 4815595, 1153975, 'OU4');
INSERT INTO bookings VALUES (3969653, 4310922, 1790691, 'ZU0');
INSERT INTO bookings VALUES (5820861, 4121276, 5305535, 'QB5');
INSERT INTO bookings VALUES (9180528, 9820753, 3305070, 'GF8');
INSERT INTO bookings VALUES (8036321, 9139811, 9893294, 'XE1');
INSERT INTO bookings VALUES (2643445, 4121276, 2215873, 'IC6');
INSERT INTO bookings VALUES (4898816, 3037675, 7900523, 'SK1');
INSERT INTO bookings VALUES (7532314, 6856666, 2147947, 'UZ4');
INSERT INTO bookings VALUES (9906646, 1105685, 2682878, 'KP2');
INSERT INTO bookings VALUES (1588453, 6463141, 5031138, 'DO7');
INSERT INTO bookings VALUES (2048210, 7087924, 4918619, 'TS6');
INSERT INTO bookings VALUES (2977968, 8903459, 7192137, 'OW6');
INSERT INTO bookings VALUES (5541486, 8339357, 7142887, 'CG0');
INSERT INTO bookings VALUES (8287885, 2625479, 3869075, 'MC9');
INSERT INTO bookings VALUES (6633439, 5831482, 9746131, 'CA4');
INSERT INTO bookings VALUES (6060152, 6437665, 7142887, 'PL4');
INSERT INTO bookings VALUES (7401776, 1492497, 6989448, 'OD9');
INSERT INTO bookings VALUES (6114642, 8310579, 2495942, 'NT1');
INSERT INTO bookings VALUES (1751164, 8448221, 2898067, 'MM4');
INSERT INTO bookings VALUES (6915235, 8028597, 9996911, 'CO8');
INSERT INTO bookings VALUES (3597405, 1636873, 3064117, 'AK2');
INSERT INTO bookings VALUES (7156983, 4413314, 2323047, 'SH0');
INSERT INTO bookings VALUES (4183036, 9589690, 1249771, 'JE8');
INSERT INTO bookings VALUES (4117972, 5187730, 9036909, 'IJ9');
INSERT INTO bookings VALUES (3678154, 2528193, 1567935, 'CO4');
INSERT INTO bookings VALUES (5515321, 9009552, 5622823, 'GI3');
INSERT INTO bookings VALUES (8844589, 2618920, 8341022, 'KI5');
INSERT INTO bookings VALUES (2312134, 2594148, 7270785, 'WS1');
INSERT INTO bookings VALUES (4019257, 1247176, 4558100, 'JC9');
INSERT INTO bookings VALUES (3758003, 2625479, 4162969, 'UB8');
INSERT INTO bookings VALUES (2139953, 4449992, 3828587, 'AV0');
INSERT INTO bookings VALUES (9867125, 3236972, 5497117, 'BU1');
INSERT INTO bookings VALUES (5998242, 9410367, 7184418, 'UK6');
INSERT INTO bookings VALUES (1203474, 2346631, 5600021, 'OI4');
INSERT INTO bookings VALUES (2236650, 2568257, 6986445, 'ST7');
INSERT INTO bookings VALUES (7173990, 8254108, 7534460, 'PP9');
INSERT INTO bookings VALUES (5423308, 1103053, 3286414, 'HG2');
INSERT INTO bookings VALUES (6866365, 1737712, 2268687, 'RY4');
INSERT INTO bookings VALUES (5251532, 8705490, 7900200, 'TQ6');
INSERT INTO bookings VALUES (2613575, 5187730, 7534460, 'UF9');
INSERT INTO bookings VALUES (7909322, 5700237, 4207100, 'KT0');
INSERT INTO bookings VALUES (6103438, 5957688, 4047274, 'MF0');
INSERT INTO bookings VALUES (2502753, 9412013, 3444252, 'QI8');
INSERT INTO bookings VALUES (2019955, 6328162, 5360250, 'IQ0');
INSERT INTO bookings VALUES (3463505, 8279641, 7187624, 'WI6');
INSERT INTO bookings VALUES (1244248, 3588233, 1963415, 'QZ8');
INSERT INTO bookings VALUES (3054445, 7274213, 7900523, 'DH4');

-- =========== skymill.loyalty_earnings (generic) ==========

DROP TABLE IF EXISTS loyalty_earnings;

CREATE TABLE loyalty_earnings (
  id INT NOT NULL,
  booking_id INT NOT NULL,
  passenger_id INT NOT NULL,
  miles_earned INT NOT NULL,
  earning_date DATE NOT NULL
);

INSERT INTO loyalty_earnings VALUES (9411946, 7401776, 4666153, 2923, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (2063511, 6245167, 8007092, 913, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (8042026, 2339147, 2568257, 3172, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (1769534, 4373569, 8509999, 707, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (2383104, 3420159, 7420277, 3185, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (2777655, 6139280, 7783599, 2815, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (3165218, 9602390, 4602313, 1901, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (3148316, 2019955, 3543428, 4143, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (9687449, 5580150, 9501550, 2979, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (1939835, 2061894, 8675510, 4702, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (3038799, 3524053, 8908957, 4933, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (4579299, 8075242, 7557182, 1888, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (8366684, 5659240, 7582597, 4203, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (9132184, 5315920, 7420277, 2696, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (7699527, 9960891, 7442851, 1005, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (4806842, 4567102, 5199248, 1341, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (2344846, 8439078, 8961241, 1019, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (5136659, 9362420, 7636622, 4530, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (2849624, 1857595, 4704172, 2382, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (3366010, 9335458, 3062637, 3306, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (9915396, 2015453, 6811911, 4727, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (8550338, 2159427, 1636873, 1699, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (1679209, 3314700, 1264965, 4770, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (7947269, 6113175, 7055978, 2403, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (5062994, 9309345, 8086218, 2661, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (5514632, 3666156, 8705490, 4358, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (7249473, 8600551, 2413032, 2966, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (8596198, 4148141, 3294119, 1342, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (9504091, 5696585, 7030258, 2656, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (7325971, 4327126, 1636873, 2285, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (9792265, 4029219, 7323966, 3054, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (8704063, 8795324, 4808730, 856, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (1772645, 9464600, 3543428, 2575, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (9370561, 8161947, 4074619, 3689, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (8498508, 8943288, 8712493, 4304, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (8909310, 4500226, 2961662, 2970, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (8070499, 2367535, 6107751, 4688, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (5908723, 9625679, 7626427, 999, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (5144463, 5379922, 6062409, 2636, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (6773269, 2421331, 7842775, 2559, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (2552704, 2025191, 6856666, 4683, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (6026579, 5784012, 4449992, 2078, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (2606319, 3641310, 8961241, 4977, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (3007388, 7499069, 1951292, 1396, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (8480209, 2214061, 5754848, 3385, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (1589130, 4015972, 7390460, 1188, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (2957464, 6933237, 3604776, 3230, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (2396353, 4744728, 9820753, 827, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (4908930, 7608158, 9878386, 4085, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (4594645, 2336463, 9200082, 2504, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (8701547, 5459875, 4034754, 2497, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (4457123, 9842262, 9410367, 1208, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (4064998, 3769666, 8316495, 2375, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (3379683, 4959954, 8509999, 682, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (8510031, 4511232, 9139811, 4549, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (6569311, 8738535, 4930436, 4872, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (7865227, 9322325, 8028597, 813, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (3913154, 3597405, 5957688, 1401, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (3763484, 7759427, 7274213, 4272, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (2838832, 1270298, 3011544, 2310, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (3114112, 6331024, 2594148, 3222, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (7663886, 6481819, 9139811, 3043, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (8421950, 8399610, 2688188, 595, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (1618367, 9960891, 8509999, 3211, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (7984286, 6633439, 7794549, 3375, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (1315820, 7356489, 5713717, 4370, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (6745861, 3199086, 2775436, 2433, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (8623311, 8190843, 5199248, 1824, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (4461850, 8520231, 9200082, 2511, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (6097275, 7886157, 2413032, 4993, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (4360837, 1825710, 7636622, 2042, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (8116854, 3778997, 4310922, 4712, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (5899979, 5918612, 8181311, 4171, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (7203279, 6933237, 4666153, 4403, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (1472588, 5672375, 5700237, 4697, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (2977058, 9479476, 8734584, 2344, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (1802000, 3265833, 6161044, 1783, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (1056715, 3421120, 7636622, 2349, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (9711963, 2025191, 6057508, 2343, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (3529925, 2653417, 3699409, 786, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (3355111, 6110952, 4074619, 1392, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (1061606, 3347540, 4704172, 3667, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (4986514, 9487370, 9771245, 4822, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (9591610, 5703304, 2732456, 550, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (1063699, 9996883, 4704172, 3194, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (2732317, 8746927, 5413798, 2856, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (1793266, 5725776, 2742177, 1233, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (1343864, 5202548, 6161044, 2817, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (4166477, 8945770, 2984165, 3339, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (3923235, 5936146, 4493776, 3503, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (4915789, 4121169, 7274213, 1953, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (8895663, 1497568, 8339357, 4851, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (2738662, 9915744, 7107903, 1864, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (3394897, 8100438, 1247176, 4117, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (5639030, 7370644, 8027289, 3958, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (8799651, 8438757, 9589690, 1205, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (1569923, 1705488, 3650170, 2339, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (3809873, 3983123, 1302610, 4352, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (4804662, 2739599, 8339357, 600, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (4583488, 5199218, 2394823, 4850, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (9344463, 3836905, 7347959, 3361, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (7941924, 9670281, 7030258, 4106, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (9887532, 6572590, 2742177, 2280, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (4195595, 3773917, 5831482, 3699, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (2301963, 9464600, 8652050, 2370, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (1365890, 6481819, 8961241, 1365, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (5982048, 9499483, 7947565, 4896, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (6214988, 2298425, 8903459, 3544, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (1212884, 2047395, 4214835, 1887, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (3855499, 6702174, 8122979, 702, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (7041828, 2139953, 2961662, 2822, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (9624960, 7367655, 4704172, 4159, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (4235574, 2534611, 6184748, 559, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (9114909, 4025040, 9501550, 4848, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (8058835, 5971279, 2358392, 2920, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (4645510, 8959491, 4074619, 1860, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (3259160, 6469782, 7568025, 2157, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (3184517, 8036321, 8521215, 3934, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (1417347, 7601412, 2731225, 3965, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (8185466, 4553830, 5700237, 2622, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (7502292, 2019955, 5187730, 4054, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (7812492, 6164999, 6102424, 3970, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (3599397, 8114721, 7030258, 548, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (3624242, 8984689, 7323966, 4903, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (3731303, 6331024, 2732456, 705, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (9089173, 6630321, 7974659, 2968, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (6373322, 5918612, 8122979, 3938, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (4367936, 7356489, 7420277, 4184, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (9796004, 2076548, 7943958, 3510, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (8871270, 7694599, 9200082, 4472, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (2329850, 3471207, 6311124, 1421, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (3506953, 5321929, 5292811, 3597, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (3088867, 3827341, 3294119, 3436, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (5595216, 5359254, 5754848, 3585, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2980376, 8472560, 8903459, 2566, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (3476825, 1825710, 7943958, 641, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (3720243, 3316271, 7013607, 1190, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2272393, 7845262, 4211943, 3123, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (4567036, 6244598, 1420532, 623, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (6729169, 2522352, 8734584, 709, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (8013129, 4218062, 8217052, 3934, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (4492416, 8965125, 8122979, 882, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8359482, 2092722, 3011544, 4582, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (8938640, 2604667, 7783599, 1179, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (3812186, 2259428, 1032493, 579, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (9312970, 3680275, 3011544, 1564, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (1431821, 4959954, 9798629, 2733, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (8574079, 2833116, 1247176, 4420, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (8030682, 7759427, 2625479, 4047, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (7125413, 3989285, 9953746, 4075, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (1706699, 2198668, 8652050, 1682, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (4744218, 6906289, 9589690, 1771, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (4067591, 5234524, 2604562, 647, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (3248428, 1623775, 5452791, 1561, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (6015744, 6630321, 5006308, 4348, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (2008504, 4582457, 8697006, 2515, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (3080415, 5202548, 8168654, 1627, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (4436131, 5251532, 3011544, 2562, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (7592355, 8428972, 4930436, 1993, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (2516928, 5166744, 9009552, 4297, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (5507030, 8134809, 2604562, 2364, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (1296102, 2198668, 8122979, 1114, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (2790810, 6654595, 2604562, 3523, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (4386872, 2259428, 2961662, 2665, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2680273, 7666878, 2986773, 4671, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (8383816, 1513554, 4930436, 844, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (7552586, 8755306, 8675510, 4269, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (7404889, 6467091, 8734584, 834, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (4852775, 2105512, 6161044, 1208, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (6535308, 2595253, 8521215, 1760, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (4943158, 4793323, 7110668, 4640, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (1315943, 6404110, 2384314, 811, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (1777298, 3034891, 4666153, 4853, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (7389212, 6170376, 8652050, 4094, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (3923953, 2815455, 4300719, 4197, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (5440051, 5947060, 6102424, 525, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (1298112, 4912861, 4808730, 2629, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (8841233, 6553630, 7263437, 3677, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (1398493, 2866199, 3236972, 4272, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (9549757, 6245165, 6167864, 2555, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (8454882, 3497471, 7794549, 3477, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (7363735, 3420159, 6900430, 4845, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (5230202, 5666093, 7783599, 2417, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (2113262, 4373569, 5863684, 1632, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (4957916, 9842460, 8279641, 1043, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (8778943, 5423308, 8191033, 3752, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (2224781, 9335458, 2955531, 1186, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (7423718, 9499483, 6293917, 3535, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (5151299, 1412030, 7842775, 1781, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (8218157, 7334882, 4510926, 3763, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (7035756, 6757658, 8448221, 1964, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (8169499, 7184675, 3604776, 2848, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (3465588, 6846153, 9518650, 1188, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (7813659, 3847554, 8148697, 2540, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (1990529, 5821600, 1933922, 3688, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (7980342, 6259596, 9878386, 1579, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (3253040, 6164999, 6102424, 3450, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (3223790, 2468298, 7323966, 2881, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (1690519, 5166744, 2594148, 2481, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (2634451, 7201748, 7909364, 891, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (9955379, 5999687, 7263437, 3605, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (1128733, 2421331, 7323966, 843, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (7686839, 5189502, 7263437, 4873, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (6191961, 8075242, 8168654, 1292, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (8593056, 2758842, 6062409, 3506, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (6072989, 6404110, 6211944, 1421, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (6853717, 8234675, 6664939, 1357, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (5375933, 7614319, 8254108, 2952, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (3683745, 1613815, 2418679, 2253, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (5857085, 6689002, 8177110, 3036, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (9189735, 6603236, 7030258, 2365, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (8651541, 2246571, 3543428, 4745, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (1081096, 6110952, 7469988, 3865, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (1703786, 8927475, 5452791, 1900, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (2176778, 1888843, 6062409, 1354, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (4385105, 2822419, 7909364, 4891, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (3344280, 1889874, 8217052, 1462, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (4257829, 3347540, 2742177, 3134, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (7275251, 7666878, 3748217, 1343, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (8317159, 6754796, 8027289, 3212, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (7729414, 5269397, 7107903, 4721, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (2019376, 2613575, 2688188, 3360, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (9863164, 5138399, 7420277, 4996, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (7600174, 2910426, 2775436, 3851, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (5029681, 9906646, 3062637, 4334, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (5083167, 3390205, 7582597, 4450, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (9004360, 6039262, 7087924, 1347, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (8353418, 5271649, 9200082, 2543, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (3968665, 9487370, 8191033, 2989, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (5071119, 5820861, 8425072, 2988, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (1085040, 8428972, 3588233, 2580, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (2309475, 2833116, 7909364, 4332, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (9964187, 4391984, 1420532, 2608, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (7838700, 4021853, 7274213, 4120, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (4866741, 3826667, 6107751, 964, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (1503577, 7616493, 4527000, 1908, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (8031846, 5407603, 8697006, 4701, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (7177980, 7308673, 2528193, 2817, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (3717900, 8024473, 7568025, 2284, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (2430934, 8287885, 7636622, 4059, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (9581710, 3773917, 2625479, 1234, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (9785976, 2793579, 9410367, 1602, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (6293264, 1016417, 5040077, 4783, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (9593609, 6190514, 8747268, 2178, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (5591541, 4793323, 7420277, 3719, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (4506955, 2606133, 5328372, 1225, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (3555632, 3680275, 7557182, 2736, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (4163728, 7886157, 8961241, 1194, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (4377499, 2061894, 9953746, 1823, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (4805511, 1203474, 4900589, 883, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (2406873, 7616493, 8168654, 4143, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (9839944, 4424429, 3604776, 1613, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (8812791, 5103904, 7055978, 2706, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (5715155, 8817201, 4493776, 2645, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (9804473, 2299031, 7110668, 2099, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (5070026, 3054445, 6856666, 2585, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (2510870, 6084107, 5187730, 3513, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (1703111, 6492786, 4109157, 3809, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (5689329, 1616612, 8734584, 1151, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (1247069, 7094413, 5700237, 3607, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (6094081, 7080019, 2986773, 1054, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (1677503, 3364703, 5957688, 687, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (9576879, 4580690, 7469988, 4301, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (6332308, 4553830, 4900589, 3653, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (8227343, 3141349, 8145894, 3002, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (2679826, 8783729, 4581167, 1988, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (4114279, 2679012, 8747268, 2046, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (5936973, 5251532, 2594148, 4349, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (4250855, 5817875, 9798629, 1169, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (9544974, 7118275, 9200082, 4276, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (9489843, 7806760, 4558289, 2136, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (4454017, 1560840, 4211943, 2998, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (1007781, 4501662, 1302610, 4062, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (2428997, 3375890, 5413798, 2933, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (6441775, 7587748, 8705490, 3192, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (5191070, 9145875, 8652050, 3853, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (2734954, 4200489, 2594148, 3543, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (1657473, 6906289, 6184748, 4837, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (4856412, 1203474, 2384314, 4050, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (6167112, 1307771, 6184748, 4666, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (2700880, 8550362, 6663625, 1272, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (8369501, 7053458, 7107903, 3807, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (4428126, 3214564, 9200082, 2465, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (4293072, 7083140, 7263437, 1980, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (5110892, 9766661, 2594148, 2108, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (3518378, 7408367, 7582597, 3477, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2110627, 1694040, 7323966, 533, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (5609141, 5379922, 6062409, 931, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (2465864, 6152894, 8675510, 3535, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (4509768, 2522352, 8145894, 2200, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (4790571, 8746927, 2413032, 3244, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (9156937, 5166744, 7794549, 2987, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (3205039, 2793579, 1420532, 982, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (5859010, 8621886, 4704172, 3063, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (1207641, 3231709, 4300719, 3415, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (9530038, 2383348, 7263437, 1420, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (5627048, 9770610, 6161044, 3433, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (2432089, 2047395, 5413798, 4808, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (9189878, 7745948, 6057508, 1813, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (2725445, 9684562, 5700237, 4761, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (1862216, 6102573, 2528193, 4874, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (1674344, 5445992, 2418679, 2885, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (8433743, 5122462, 5413798, 2990, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (5151488, 9042654, 1105685, 4744, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (2108912, 4448468, 8712493, 733, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (2379969, 3004239, 6925126, 1807, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (6005602, 8670308, 5328372, 2096, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8773239, 9524679, 9902535, 4850, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (4329558, 1766320, 4189840, 1888, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (8561188, 1613815, 1737712, 4887, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (2619723, 5199218, 9518650, 2196, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (2008987, 8376063, 9605096, 689, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (8135416, 1821084, 9589690, 2272, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (1002017, 9268607, 4815595, 3181, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (2851652, 3015709, 2961662, 4661, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (4003178, 4121179, 5006308, 4498, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (4965882, 6236290, 7783599, 534, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (6948231, 9335936, 9820753, 4514, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (6660191, 1659269, 5831482, 1745, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (7607434, 7666878, 2731225, 4108, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (9262816, 6125173, 5957688, 2850, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (3111002, 5918612, 4211943, 1749, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (6864783, 3769666, 8122979, 1625, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (7332762, 6341180, 8217052, 4048, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (6422760, 4204977, 2618920, 1750, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (5808066, 4004971, 7347959, 2109, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (5972197, 5202548, 7568025, 2862, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (4562113, 5900193, 8145894, 2234, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (1991065, 6060152, 2732456, 4229, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (4596528, 2072495, 1264965, 3673, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (8427219, 7094413, 5565355, 3046, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (9851273, 8485291, 8509999, 2731, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (1010187, 6175408, 8509999, 2721, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (2842744, 9097385, 2618920, 3639, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (2159827, 7970557, 6161044, 4453, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (3457670, 6469782, 6900430, 2439, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (1517394, 5771829, 2742177, 2318, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (1147879, 4604609, 1764394, 1856, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (7917192, 7499069, 9953746, 3099, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (7079549, 4843722, 2394823, 3597, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (7017324, 5268361, 6967515, 1704, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (1220068, 4725183, 4493776, 1961, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (1191856, 4843722, 8279641, 1757, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (2232689, 3115939, 1492497, 4743, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (7379123, 8052792, 4074619, 2775, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (3539872, 7749137, 2625479, 2301, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (9994682, 9999097, 4815595, 930, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (9286481, 8974123, 6328162, 1821, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (4268850, 5725776, 1492497, 2270, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (5441361, 9874932, 9902535, 3918, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (6051561, 1900253, 7974659, 2467, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (7422883, 5271649, 5006308, 2453, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (5457536, 4424429, 8734584, 4752, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (5961545, 6657278, 6184748, 562, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (2914449, 2198668, 7030258, 3150, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (5660364, 4501662, 8425072, 4946, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (7214909, 5379922, 5177684, 700, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (9006450, 1713486, 9605096, 3280, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (2411064, 2285598, 9771245, 551, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (9658303, 7614319, 3604776, 547, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (1813240, 7616493, 4527000, 761, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (5859296, 1185179, 1764394, 4802, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (1702166, 1754900, 9820753, 3993, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (3957071, 4327126, 6811911, 3884, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (2272848, 4708008, 4074619, 4100, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (2679592, 8647261, 9589690, 2401, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (9431539, 8309206, 7030258, 2325, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (7361817, 1523586, 5831482, 2813, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (1459886, 5330427, 9255970, 1608, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (3262976, 4250780, 4109157, 723, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (9129359, 3616426, 8028597, 2009, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (5085378, 4657990, 2742177, 3895, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (9767897, 4029219, 1336787, 2461, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (2794590, 5806385, 1032493, 2165, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (4395855, 2915325, 8122979, 2835, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (3057030, 8736563, 8254108, 941, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (8585980, 6442515, 3543428, 2356, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (2165654, 2768508, 5863684, 4613, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (9756135, 6633439, 7263437, 3786, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (6893212, 1430098, 5199248, 549, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (1592774, 2375638, 1105685, 1521, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (3863568, 5006477, 8027289, 4858, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (6825519, 7173990, 5863684, 991, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (7441567, 9842460, 2384314, 2746, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (3012210, 8804821, 6437665, 605, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (8166059, 8067077, 8279641, 4096, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (7083530, 2872321, 8177110, 1514, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (9486106, 4843722, 1951292, 4707, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (7285673, 6390879, 3062637, 4355, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (7734265, 7900392, 5452791, 1932, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (2936430, 9286860, 6328162, 2251, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (2376141, 7480224, 8028597, 1556, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (5884098, 6000020, 2986773, 3761, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (9742950, 4604609, 8903459, 3766, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (5608448, 2631151, 6102424, 3071, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (2591177, 9190778, 2528193, 4463, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (1594087, 3816597, 2604562, 2954, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (1846711, 5999687, 2961662, 822, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (8508505, 1310691, 4310922, 2325, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (2543893, 6084107, 3613031, 2546, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (7237279, 8585544, 4485782, 4668, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (7391254, 5122462, 1737712, 4795, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (4796808, 5827831, 2507084, 3738, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (4428969, 2967307, 6437665, 1449, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (8241782, 2286413, 3624273, 4241, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (4195835, 1998290, 2507084, 4445, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (6779137, 7567598, 7087924, 3607, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (4322541, 7161945, 9412013, 4553, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (9745250, 9977043, 8168654, 4997, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (2479153, 3786061, 2384314, 4444, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (9228197, 3051292, 6437665, 1727, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (8797980, 4148141, 3062637, 4123, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (8972240, 6757658, 9953746, 1519, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (6761951, 5347817, 1302610, 2480, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (2510888, 8739087, 2742177, 3735, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (9008676, 2679012, 5328372, 4924, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (5762772, 5806385, 1247176, 1778, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (5875789, 9487370, 8145894, 1093, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (6680191, 8927475, 6177712, 3094, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (4324025, 2311996, 5177684, 2279, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (2742240, 7492383, 5517978, 3660, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (8715819, 8207776, 6311124, 3183, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (1423535, 1113255, 9350391, 2725, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (2837051, 5857147, 6900430, 4065, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (9904416, 4391984, 4602313, 3099, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (7072732, 5347817, 2625479, 986, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (6951391, 4434994, 6437665, 2349, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (2921221, 2613575, 4262661, 2693, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (4182933, 9259876, 5700237, 2564, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (8613352, 4700086, 8217052, 2162, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (7369604, 2339147, 9200082, 2599, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (6838732, 1181731, 9605096, 3611, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (8501145, 1444232, 9139811, 2544, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (2267583, 5725776, 5177684, 3063, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (2093205, 5821600, 6256850, 2303, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (7060929, 9155424, 8521215, 2245, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (9081895, 4744663, 1302610, 4942, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (9910097, 9464600, 9410367, 975, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (1906076, 8585544, 3529494, 4527, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (9732413, 3050799, 6211944, 3267, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (5891470, 5019368, 2732456, 2114, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (7545755, 2228493, 7110668, 772, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (3720455, 9142269, 7013607, 1882, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (8639786, 2534611, 7323966, 1607, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (9090783, 9960891, 4527000, 833, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (1280765, 5251532, 7636622, 4791, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (2266935, 8600551, 8747268, 771, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (7689934, 5999687, 4527000, 4488, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (5792357, 7356489, 1247176, 1528, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (3880880, 2025191, 6167864, 583, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (2878116, 9231180, 7110668, 1321, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (2182070, 4603694, 7087924, 4278, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (1933278, 8428972, 8217052, 1346, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (2085915, 3769666, 4262661, 4540, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (8509540, 5820861, 8903459, 1077, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (6973634, 6341180, 2507084, 2224, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (4290205, 4434994, 5006699, 3626, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (4426203, 2915325, 2732456, 1009, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (9014254, 6518064, 8612136, 4798, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (3544461, 3376556, 2568257, 2588, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (4295879, 3388287, 4310922, 2487, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (3219848, 4117972, 4808730, 4484, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (1896170, 5312902, 2775436, 4234, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (2762030, 4204977, 7263437, 1764, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (7784533, 1101579, 2731225, 885, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (5096264, 7979361, 8908957, 1808, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (4682465, 9026524, 8905662, 1355, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (4508304, 5936146, 5006699, 3177, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (7449887, 4302471, 7030258, 1975, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (4248915, 6262969, 3650170, 830, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (9710702, 7536950, 8122979, 3991, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (9919578, 3422925, 1301864, 2000, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (7640645, 4019257, 3999511, 2560, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (4155657, 8330346, 6664939, 4849, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (1287837, 9306999, 2618920, 4059, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (1377554, 9155424, 8145894, 1835, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (3640474, 2679012, 1737712, 1018, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (3310807, 6518064, 9902535, 3013, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (8152414, 7081811, 3613031, 4515, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (7836604, 2613575, 8181311, 2858, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (9352478, 4368669, 7323966, 2515, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (1544366, 3214564, 7469988, 3280, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (8255424, 2216909, 5452791, 2956, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (4014697, 6626888, 9410367, 2415, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (6827930, 7080019, 5040077, 4970, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (5649470, 2072495, 7557182, 1395, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (5298680, 2399370, 5957688, 4821, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (9492989, 4250780, 7947565, 912, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (2757867, 9048956, 8697006, 1224, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (4760854, 8067077, 7107903, 2839, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (7808971, 9224506, 8217052, 4422, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (8382366, 2105009, 6102424, 3268, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (9615847, 1042213, 7626427, 4719, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (6775360, 2244114, 5831482, 3145, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (2438319, 5452504, 8905662, 1227, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (4677645, 9310544, 2625479, 3709, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (6394112, 1637613, 7636622, 1953, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (5336273, 4148141, 7347959, 3203, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (2374978, 6703771, 3062637, 1846, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (7754288, 6197064, 5115110, 800, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (4749658, 4670591, 2346631, 3361, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (1722592, 2168054, 6184748, 4473, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2836219, 4686021, 1933922, 967, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (7462938, 6808658, 3699409, 963, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (3495509, 3051292, 2594148, 3116, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (9917387, 6360411, 8145894, 4091, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (7799117, 4843722, 8652050, 1134, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (7241415, 9232399, 5187730, 721, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (9517055, 2613575, 4034754, 4404, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (1615064, 2534611, 4493776, 3827, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (9007909, 3581830, 5452791, 2202, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (2249120, 2312134, 5517978, 2260, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (7316352, 3871219, 1737712, 2113, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (9152141, 7802476, 3236972, 1597, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (4528408, 8813155, 5863684, 1391, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (1473010, 3265833, 1302610, 2290, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (8586844, 8161947, 8697006, 1196, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (6975185, 6083037, 5187730, 2230, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (9405362, 6699803, 7013607, 4867, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (5809120, 6699803, 1302610, 4747, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (2520293, 8902517, 7794549, 3880, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (9314462, 1448287, 8339357, 2685, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (8274611, 2072495, 2984165, 793, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (2019686, 8337928, 8905662, 1249, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (2836325, 2758842, 7469988, 907, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (7343315, 4553830, 8734584, 1770, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (2741276, 3358976, 7626427, 3001, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (4641091, 1475351, 8168654, 623, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (1648099, 1821084, 7323966, 1446, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (8490766, 6955287, 6211944, 738, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (7538655, 9048956, 1012238, 4239, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (7935694, 5410574, 7783599, 4763, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (5609661, 8039721, 3588233, 2427, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (3496644, 3990742, 4639393, 4022, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (3339770, 8781174, 9953746, 3035, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (6403398, 1157464, 6256850, 2222, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (5603816, 9239172, 8521215, 3409, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (4573930, 7381430, 4527000, 4702, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (4856390, 5849420, 1264965, 736, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (9131997, 8287885, 9953746, 2796, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (4131678, 5696585, 8027289, 1077, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (7986346, 9559765, 8448221, 1243, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (9337012, 1099693, 2775436, 1756, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (7345415, 3116867, 7390460, 4101, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (3239134, 1633371, 7636622, 4433, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (3266021, 1270298, 9605096, 1153, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (5876742, 4405681, 9009552, 3455, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (5638135, 2375638, 4930436, 3754, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (6791964, 8813303, 2394823, 4916, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (5711516, 3750669, 6900430, 3425, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (6728193, 3969653, 1247176, 3817, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (3897912, 7819600, 3699409, 3701, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (8135905, 9145110, 9410367, 1220, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (8235840, 1637613, 8521215, 3577, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (9827857, 3147394, 8712493, 4860, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (9721394, 6113175, 9410367, 1035, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (1891321, 3166163, 7110668, 4302, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (3469560, 2967307, 8652050, 4143, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (2747653, 4851782, 2625479, 507, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (9092841, 8217405, 9009552, 2369, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (5442155, 7190548, 8521215, 3884, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (3866858, 2910426, 9410367, 1590, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (5215019, 5900193, 3748217, 3403, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (2976640, 8447401, 7469988, 3598, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (4421067, 2977968, 5951522, 3160, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (9848624, 3123595, 6102424, 4001, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (1986507, 4302471, 4034754, 1279, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (7076842, 6963997, 4211943, 4831, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (6721646, 5349557, 5199248, 3636, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (2968290, 7536950, 8521215, 3771, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (7932173, 8140236, 4121276, 2561, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (5310436, 4603694, 1301864, 4443, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (6355237, 7970557, 7947565, 1293, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (1329718, 2383348, 4930436, 552, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (8699640, 6343870, 5199248, 1708, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (1742619, 3597405, 4310922, 2880, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (4165404, 9545322, 4527000, 1730, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (2842426, 3199086, 3529494, 3530, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (1518411, 2612430, 6062409, 4816, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (5795405, 6879744, 3062637, 2003, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (1300108, 6603236, 8908957, 4856, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (5509908, 3989285, 6211944, 4603, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (3413025, 7134385, 5956980, 1398, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (6339547, 8696573, 3624273, 3062, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (1402572, 4373569, 1636873, 902, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (6844437, 6103438, 7909364, 4453, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (5519502, 6553630, 9953746, 1295, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (5480425, 9924453, 3588233, 2313, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (5067829, 1341974, 7794549, 827, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (4461384, 5093969, 8908957, 600, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (3953907, 7694696, 4558289, 3304, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (4130746, 4019257, 8316495, 2012, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (5257314, 9310544, 9771749, 3595, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (3010438, 8850566, 5328372, 2835, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (7780290, 6152894, 8007092, 4089, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (9720489, 4711710, 8148697, 1225, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (2190439, 3438276, 7055978, 3070, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (9500561, 2847359, 7013607, 2566, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (4759956, 8627833, 7390460, 4714, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (2875166, 5189502, 1622073, 2865, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (8578386, 4596328, 8425072, 3950, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (7251198, 1517795, 9492962, 4125, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (4051120, 1016417, 9798629, 964, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (5090732, 9842262, 1764394, 1296, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (8906071, 2644370, 2394823, 922, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (1439890, 2015453, 6311124, 3849, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (6117408, 8120439, 3624273, 969, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (7695840, 7499069, 5328372, 1628, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (1453966, 2967307, 5700237, 4503, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (5566440, 2669140, 2394823, 3261, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (9880395, 6083037, 7636622, 1089, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (9535158, 8762527, 4602313, 2250, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (3517148, 8376063, 8339357, 805, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (7192640, 3004239, 5957688, 3074, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (4603566, 6108446, 6994826, 3592, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (8615984, 2012242, 2955531, 1407, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (7078827, 8927475, 7107903, 4741, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (4293971, 5458199, 2688188, 973, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (2481258, 6757658, 8747268, 1956, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (6727499, 3004239, 4493776, 4464, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (9894913, 3214564, 7087924, 695, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (8701766, 1647548, 9953746, 2073, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (6308757, 8984689, 5863684, 4751, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (4470317, 4448468, 4413314, 1282, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (7569256, 4004971, 1264965, 1474, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (3031979, 8566179, 7557182, 4572, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (6252520, 1310691, 8697006, 2613, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (7759545, 9670281, 1933922, 2064, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (2950406, 9026524, 5187730, 4430, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (9803437, 5703304, 9412013, 2049, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (5309648, 8746927, 1492497, 1092, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (7258831, 5932552, 5951522, 1109, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (5900099, 3276037, 6102424, 4123, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (9711982, 1035021, 8310579, 686, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (3952269, 1270298, 8712493, 2774, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (9877285, 3706680, 8509999, 3519, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (8864193, 1135039, 8007092, 2392, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (8780491, 6139280, 8254108, 687, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (9795880, 9784582, 6107751, 4931, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (5667890, 7587748, 7107903, 1323, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (4909265, 1833762, 6900430, 3397, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (1741728, 2634189, 5199248, 4211, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (6454169, 2569699, 7420277, 2520, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (9476497, 7799424, 4704172, 3788, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (8582471, 4769210, 4485782, 3265, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (4942149, 2424526, 4704172, 2091, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (1837866, 5469015, 1636873, 603, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (9316812, 1623775, 8310579, 831, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8831282, 9462932, 6994826, 2658, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (8624529, 4176021, 1933922, 1816, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (1175657, 9708347, 6994826, 4667, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (8022243, 4204977, 3588233, 4129, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (5048350, 2061894, 8905662, 1176, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (9517978, 7653087, 4289344, 1738, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (7565341, 3364703, 6994826, 3986, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (2548519, 3214564, 7420277, 2644, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (4735172, 7499285, 3236972, 882, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (1853298, 3198733, 5863684, 600, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (8848060, 6784190, 4034754, 3780, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8103251, 5849420, 4109157, 804, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (4064987, 6453519, 1636873, 2246, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (2677719, 8485291, 8521215, 3617, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (5257850, 6794923, 4121276, 3459, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (2508091, 1099358, 6900430, 3573, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (7004145, 1099693, 2413032, 3410, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (9462966, 4401770, 9350391, 4991, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (5787784, 9417398, 4262661, 3080, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (4665160, 1028996, 9798629, 4864, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (4653930, 2174502, 7347959, 3422, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (7094647, 3316271, 3650170, 2377, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (5451809, 5361696, 4527000, 3667, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (9061292, 1206917, 8961241, 788, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (8284376, 7892144, 9820753, 4858, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (8490522, 3079078, 4289344, 718, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (1301586, 5998242, 5951522, 4979, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (3103254, 3983123, 5951522, 1370, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (3696248, 8190843, 3650170, 4091, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (4167214, 9335936, 6184748, 4373, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (9116992, 9590954, 7420277, 2074, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (8668121, 9874932, 5199248, 3166, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (7269718, 1659269, 1622073, 1894, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (1368765, 5223977, 6256850, 2744, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (7356031, 3364703, 5565355, 685, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (5561809, 4396060, 6856666, 1193, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (3549860, 7499069, 9139811, 2654, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (7906802, 9387407, 8316495, 3512, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (8385022, 5251532, 2604562, 724, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (5439033, 5347817, 8425072, 4992, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (2456630, 2208945, 2986773, 3974, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (6251016, 7408367, 9009552, 1684, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (4244164, 5298018, 4815595, 1331, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (2362154, 5958328, 7420277, 1678, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (7604997, 7103920, 9412013, 1975, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (5771241, 9607652, 3332910, 2474, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (6975184, 8500256, 4581167, 4254, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (6700797, 1736851, 5187730, 3662, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (4806679, 1694040, 7442851, 2855, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (8542381, 3166163, 1336787, 2127, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (4444917, 2822419, 5951522, 814, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (6869148, 2421331, 7842775, 3522, '2026-02-05');

-- =========== skymill.delays (generic) ==========

DROP TABLE IF EXISTS delays;

CREATE TABLE delays (
  id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  delay_minutes INT NOT NULL,
  reason VARCHAR(255) NOT NULL
);

INSERT INTO delays VALUES (6578542, 8636488, 146, 'weather');
INSERT INTO delays VALUES (9103697, 1790691, 108, 'other');
INSERT INTO delays VALUES (2102070, 6283224, 157, 'weather');
INSERT INTO delays VALUES (5181300, 3082367, 161, 'crew');
INSERT INTO delays VALUES (5616512, 8580926, 168, 'weather');
INSERT INTO delays VALUES (9901881, 8116500, 63, 'technical');
INSERT INTO delays VALUES (1004926, 7842818, 124, 'technical');
INSERT INTO delays VALUES (9008992, 4875030, 85, 'other');
INSERT INTO delays VALUES (7224638, 4600459, 107, 'other');
INSERT INTO delays VALUES (9997940, 7534460, 8, 'weather');
INSERT INTO delays VALUES (7973386, 4880695, 78, 'crew');
INSERT INTO delays VALUES (6261072, 4194348, 82, 'weather');
INSERT INTO delays VALUES (3449219, 3902511, 131, 'technical');
INSERT INTO delays VALUES (3946928, 4843327, 111, 'crew');
INSERT INTO delays VALUES (9606158, 4457810, 104, 'technical');
INSERT INTO delays VALUES (1465011, 9835061, 150, 'weather');
INSERT INTO delays VALUES (6248362, 7900523, 114, 'weather');
INSERT INTO delays VALUES (9314925, 2912971, 7, 'technical');
INSERT INTO delays VALUES (2552941, 3992344, 66, 'weather');
INSERT INTO delays VALUES (5758712, 8150490, 113, 'crew');
INSERT INTO delays VALUES (6837838, 4254208, 63, 'other');
INSERT INTO delays VALUES (7136273, 1718337, 50, 'other');
INSERT INTO delays VALUES (1824203, 8150490, 151, 'other');
INSERT INTO delays VALUES (2244630, 7212678, 79, 'weather');
INSERT INTO delays VALUES (9326771, 3646390, 122, 'other');
INSERT INTO delays VALUES (8853105, 3765719, 96, 'weather');
INSERT INTO delays VALUES (8401135, 6989448, 30, 'technical');
INSERT INTO delays VALUES (6416389, 3400350, 40, 'technical');
INSERT INTO delays VALUES (9699360, 8141170, 77, 'technical');
INSERT INTO delays VALUES (9682169, 9801074, 8, 'other');
INSERT INTO delays VALUES (5835895, 6990768, 169, 'other');
INSERT INTO delays VALUES (7829897, 8341022, 175, 'weather');
INSERT INTO delays VALUES (3026148, 6049751, 180, 'weather');
INSERT INTO delays VALUES (9995000, 5031138, 102, 'crew');
INSERT INTO delays VALUES (9284220, 7271632, 20, 'technical');
INSERT INTO delays VALUES (9398407, 4016985, 77, 'other');
INSERT INTO delays VALUES (3225458, 9737740, 123, 'technical');
INSERT INTO delays VALUES (2510518, 2139382, 85, 'technical');
INSERT INTO delays VALUES (5725812, 9334522, 84, 'weather');
INSERT INTO delays VALUES (8242280, 6404272, 30, 'other');
INSERT INTO delays VALUES (9660378, 7424745, 65, 'other');
INSERT INTO delays VALUES (5133187, 6866868, 37, 'technical');
INSERT INTO delays VALUES (2731773, 4016723, 137, 'technical');
INSERT INTO delays VALUES (1899901, 6487429, 79, 'crew');
INSERT INTO delays VALUES (9922761, 3407801, 40, 'technical');
INSERT INTO delays VALUES (3118616, 8464498, 101, 'other');
INSERT INTO delays VALUES (3408672, 3274230, 147, 'weather');
INSERT INTO delays VALUES (1237401, 4083002, 6, 'technical');
INSERT INTO delays VALUES (3331721, 4047274, 11, 'weather');
INSERT INTO delays VALUES (9035483, 1130086, 41, 'other');
INSERT INTO delays VALUES (5478910, 3255694, 137, 'crew');
INSERT INTO delays VALUES (3148583, 8083405, 14, 'weather');
INSERT INTO delays VALUES (9519195, 3064117, 73, 'other');
INSERT INTO delays VALUES (1677688, 1568931, 14, 'technical');
INSERT INTO delays VALUES (2806129, 4207100, 17, 'weather');
INSERT INTO delays VALUES (5382582, 6986445, 13, 'technical');
INSERT INTO delays VALUES (8616321, 5441830, 157, 'technical');
INSERT INTO delays VALUES (4832777, 5147761, 54, 'technical');
INSERT INTO delays VALUES (6411041, 3082367, 109, 'other');
INSERT INTO delays VALUES (2889261, 6263419, 136, 'weather');
INSERT INTO delays VALUES (6945260, 9247572, 83, 'weather');
INSERT INTO delays VALUES (7881279, 6891024, 34, 'other');
INSERT INTO delays VALUES (3357104, 9069533, 136, 'technical');
INSERT INTO delays VALUES (1314173, 4428586, 93, 'weather');
INSERT INTO delays VALUES (1665264, 3573872, 159, 'technical');
INSERT INTO delays VALUES (9365956, 7641977, 91, 'weather');
INSERT INTO delays VALUES (5708247, 3468930, 151, 'crew');
INSERT INTO delays VALUES (9094285, 3444252, 151, 'weather');
INSERT INTO delays VALUES (6282541, 8787157, 51, 'crew');
INSERT INTO delays VALUES (4446985, 5086888, 115, 'technical');
INSERT INTO delays VALUES (3086501, 6474158, 96, 'weather');
INSERT INTO delays VALUES (2123341, 9112577, 93, 'crew');
INSERT INTO delays VALUES (7104310, 9042864, 158, 'crew');
INSERT INTO delays VALUES (8354927, 8718908, 58, 'crew');
INSERT INTO delays VALUES (2574923, 5029775, 79, 'crew');
INSERT INTO delays VALUES (8909006, 7708459, 109, 'weather');
INSERT INTO delays VALUES (5286216, 4267259, 110, 'technical');
INSERT INTO delays VALUES (7815462, 8264571, 64, 'other');
INSERT INTO delays VALUES (6877812, 6041552, 20, 'weather');
INSERT INTO delays VALUES (1088680, 7900200, 43, 'crew');
INSERT INTO delays VALUES (1277740, 5003854, 147, 'weather');
INSERT INTO delays VALUES (9879579, 3407931, 151, 'weather');
INSERT INTO delays VALUES (3998140, 8350419, 12, 'crew');
INSERT INTO delays VALUES (2577816, 3400350, 116, 'weather');
INSERT INTO delays VALUES (3689757, 2935330, 23, 'crew');
INSERT INTO delays VALUES (6896957, 9326117, 156, 'weather');
INSERT INTO delays VALUES (1524848, 7271632, 123, 'other');
INSERT INTO delays VALUES (1243499, 7265471, 67, 'other');
INSERT INTO delays VALUES (6310399, 5321846, 21, 'crew');
INSERT INTO delays VALUES (2456658, 3407931, 58, 'weather');
INSERT INTO delays VALUES (2247086, 5029775, 84, 'crew');
INSERT INTO delays VALUES (9134339, 9446211, 109, 'weather');
INSERT INTO delays VALUES (4208942, 5142621, 143, 'technical');
INSERT INTO delays VALUES (1085913, 5097407, 131, 'crew');
INSERT INTO delays VALUES (6451612, 5551037, 7, 'weather');
INSERT INTO delays VALUES (9101229, 1790691, 69, 'crew');
INSERT INTO delays VALUES (7768929, 7424745, 69, 'weather');
INSERT INTO delays VALUES (5529724, 7915773, 67, 'weather');
INSERT INTO delays VALUES (8355061, 7652543, 17, 'weather');
INSERT INTO delays VALUES (2681921, 6845374, 89, 'technical');
INSERT INTO delays VALUES (4984999, 1276664, 128, 'crew');
INSERT INTO delays VALUES (2279875, 2483940, 102, 'other');
INSERT INTO delays VALUES (1878719, 7081419, 108, 'weather');
INSERT INTO delays VALUES (6911594, 5360250, 107, 'other');
INSERT INTO delays VALUES (1626397, 4117989, 127, 'other');
INSERT INTO delays VALUES (7853364, 8922328, 9, 'crew');
INSERT INTO delays VALUES (2112011, 1937663, 12, 'weather');
INSERT INTO delays VALUES (6016728, 6497419, 39, 'weather');
INSERT INTO delays VALUES (8264492, 7641977, 180, 'other');
INSERT INTO delays VALUES (4505349, 7723635, 73, 'technical');
INSERT INTO delays VALUES (4832750, 4457810, 148, 'other');
INSERT INTO delays VALUES (6034821, 4385326, 144, 'crew');
INSERT INTO delays VALUES (5509569, 7081419, 52, 'other');
INSERT INTO delays VALUES (7244257, 2939036, 47, 'weather');
INSERT INTO delays VALUES (3985957, 3094358, 75, 'technical');
INSERT INTO delays VALUES (2141987, 1618680, 154, 'other');
INSERT INTO delays VALUES (6639010, 5412984, 28, 'technical');
INSERT INTO delays VALUES (5985213, 9326117, 51, 'other');
INSERT INTO delays VALUES (5541333, 7621190, 75, 'weather');
INSERT INTO delays VALUES (6284286, 3828587, 25, 'other');
INSERT INTO delays VALUES (6534686, 7467412, 147, 'other');
INSERT INTO delays VALUES (4900592, 4016723, 135, 'weather');
INSERT INTO delays VALUES (3192708, 8083405, 38, 'technical');
INSERT INTO delays VALUES (6383923, 9112577, 44, 'other');
INSERT INTO delays VALUES (9085497, 9069533, 49, 'weather');
INSERT INTO delays VALUES (3726031, 8549467, 65, 'crew');
INSERT INTO delays VALUES (5456373, 2575720, 63, 'other');
INSERT INTO delays VALUES (4777741, 5365917, 25, 'weather');
INSERT INTO delays VALUES (9022499, 9824974, 101, 'technical');
INSERT INTO delays VALUES (9304805, 5684982, 174, 'weather');
INSERT INTO delays VALUES (5477195, 8598326, 145, 'crew');
INSERT INTO delays VALUES (3095949, 9746131, 34, 'other');
INSERT INTO delays VALUES (4303898, 5560916, 68, 'technical');
INSERT INTO delays VALUES (4713204, 9069533, 164, 'weather');
INSERT INTO delays VALUES (7162757, 2323047, 134, 'weather');
INSERT INTO delays VALUES (7650613, 8496924, 125, 'technical');
INSERT INTO delays VALUES (8080548, 9310632, 58, 'technical');
INSERT INTO delays VALUES (2357412, 8844414, 168, 'weather');
INSERT INTO delays VALUES (6785879, 5142621, 14, 'weather');
INSERT INTO delays VALUES (5522036, 7142887, 165, 'crew');
INSERT INTO delays VALUES (2125664, 7842818, 5, 'weather');
INSERT INTO delays VALUES (8104623, 7723635, 155, 'crew');
INSERT INTO delays VALUES (5186062, 2139382, 158, 'other');
INSERT INTO delays VALUES (8956554, 7142887, 42, 'technical');
INSERT INTO delays VALUES (1663935, 8395388, 167, 'technical');
INSERT INTO delays VALUES (4586752, 6331223, 143, 'weather');
INSERT INTO delays VALUES (4138354, 2118677, 16, 'crew');
INSERT INTO delays VALUES (1832197, 8496924, 15, 'crew');
INSERT INTO delays VALUES (3773343, 5142621, 128, 'technical');
INSERT INTO delays VALUES (1239602, 3349154, 50, 'technical');
INSERT INTO delays VALUES (4199507, 4207100, 90, 'crew');
INSERT INTO delays VALUES (5461339, 6686886, 49, 'technical');
INSERT INTO delays VALUES (8028583, 4843327, 66, 'other');
INSERT INTO delays VALUES (4357498, 2328900, 179, 'technical');
INSERT INTO delays VALUES (9549668, 9242633, 150, 'technical');
INSERT INTO delays VALUES (5720799, 4403914, 83, 'crew');
INSERT INTO delays VALUES (4821110, 4575389, 32, 'other');
INSERT INTO delays VALUES (8751756, 3102727, 8, 'crew');
INSERT INTO delays VALUES (2931813, 7254171, 105, 'other');
INSERT INTO delays VALUES (8382799, 3274230, 47, 'technical');
INSERT INTO delays VALUES (9702620, 8718908, 92, 'technical');
INSERT INTO delays VALUES (5008454, 9446211, 145, 'technical');
INSERT INTO delays VALUES (5224278, 8614711, 175, 'technical');
INSERT INTO delays VALUES (1387147, 1153975, 121, 'weather');
INSERT INTO delays VALUES (6305643, 9117591, 86, 'technical');
INSERT INTO delays VALUES (6451233, 4002859, 71, 'crew');
INSERT INTO delays VALUES (3700066, 8116500, 134, 'technical');
INSERT INTO delays VALUES (4680379, 4396422, 175, 'other');
INSERT INTO delays VALUES (2469572, 9868315, 129, 'weather');
INSERT INTO delays VALUES (2143109, 9233167, 177, 'technical');
INSERT INTO delays VALUES (2938180, 6823556, 57, 'weather');
INSERT INTO delays VALUES (7622819, 6839537, 135, 'other');
INSERT INTO delays VALUES (7193077, 5684982, 145, 'weather');
INSERT INTO delays VALUES (4113064, 3102727, 148, 'crew');
INSERT INTO delays VALUES (7768407, 6487429, 144, 'crew');
INSERT INTO delays VALUES (1969664, 2575720, 164, 'weather');
INSERT INTO delays VALUES (7315389, 7915773, 113, 'crew');
INSERT INTO delays VALUES (9046874, 8799848, 55, 'technical');
INSERT INTO delays VALUES (7825032, 6263419, 5, 'crew');
INSERT INTO delays VALUES (6156814, 6437046, 176, 'weather');
INSERT INTO delays VALUES (3481177, 9996911, 154, 'crew');
INSERT INTO delays VALUES (7221747, 2435828, 49, 'weather');
INSERT INTO delays VALUES (3327987, 9800787, 159, 'crew');
INSERT INTO delays VALUES (7349973, 6452974, 10, 'other');
INSERT INTO delays VALUES (3934526, 1490201, 97, 'weather');
INSERT INTO delays VALUES (6553080, 5324551, 151, 'weather');
INSERT INTO delays VALUES (8070719, 1153975, 176, 'other');
INSERT INTO delays VALUES (2393092, 9042864, 78, 'technical');
INSERT INTO delays VALUES (3919220, 1583092, 173, 'other');
INSERT INTO delays VALUES (9610296, 2483163, 38, 'technical');
INSERT INTO delays VALUES (9921906, 3444252, 107, 'weather');
INSERT INTO delays VALUES (2562865, 1937079, 98, 'other');
INSERT INTO delays VALUES (1993300, 8773254, 113, 'crew');
INSERT INTO delays VALUES (7893633, 7601154, 7, 'technical');
INSERT INTO delays VALUES (4923847, 1908892, 30, 'crew');
INSERT INTO delays VALUES (6661182, 8131151, 63, 'other');
INSERT INTO delays VALUES (5047502, 3886513, 99, 'technical');
INSERT INTO delays VALUES (6370822, 7192137, 135, 'crew');
INSERT INTO delays VALUES (2104696, 2495942, 139, 'weather');
INSERT INTO delays VALUES (9600631, 5321846, 86, 'weather');
INSERT INTO delays VALUES (9945992, 5086888, 107, 'technical');
INSERT INTO delays VALUES (2721572, 2139382, 84, 'other');
INSERT INTO delays VALUES (7775922, 2615472, 145, 'technical');
INSERT INTO delays VALUES (4930255, 7424866, 60, 'other');
INSERT INTO delays VALUES (7652896, 8844414, 65, 'other');
INSERT INTO delays VALUES (5796287, 2682878, 139, 'other');
INSERT INTO delays VALUES (3876538, 4886962, 10, 'technical');
INSERT INTO delays VALUES (2727256, 6951337, 106, 'technical');
INSERT INTO delays VALUES (8966071, 3367826, 81, 'crew');
INSERT INTO delays VALUES (9930786, 3535178, 112, 'weather');
INSERT INTO delays VALUES (6409716, 4235741, 114, 'other');
INSERT INTO delays VALUES (9119740, 5441830, 94, 'technical');
INSERT INTO delays VALUES (2407122, 9320289, 87, 'other');
INSERT INTO delays VALUES (2710324, 9796565, 42, 'other');
INSERT INTO delays VALUES (3677104, 7652543, 122, 'other');
INSERT INTO delays VALUES (8088089, 4801001, 18, 'other');
INSERT INTO delays VALUES (3088625, 6249455, 139, 'weather');
INSERT INTO delays VALUES (9414389, 2430510, 123, 'other');
INSERT INTO delays VALUES (8559113, 4562234, 15, 'technical');
INSERT INTO delays VALUES (7262734, 8688540, 140, 'crew');
INSERT INTO delays VALUES (7578579, 1329404, 130, 'technical');
INSERT INTO delays VALUES (2872645, 8614711, 113, 'crew');
INSERT INTO delays VALUES (5317531, 7755433, 148, 'technical');
INSERT INTO delays VALUES (7345343, 8681540, 158, 'other');
INSERT INTO delays VALUES (9444800, 1396742, 152, 'other');
INSERT INTO delays VALUES (7464168, 1363812, 14, 'other');
INSERT INTO delays VALUES (7082113, 8160654, 81, 'weather');
INSERT INTO delays VALUES (3824410, 4220911, 8, 'weather');
INSERT INTO delays VALUES (9839467, 4209801, 153, 'crew');
INSERT INTO delays VALUES (8613515, 2584139, 43, 'crew');
INSERT INTO delays VALUES (3043259, 9069533, 80, 'technical');
INSERT INTO delays VALUES (7727834, 6174941, 40, 'crew');
INSERT INTO delays VALUES (1827448, 7900200, 80, 'other');
INSERT INTO delays VALUES (5089385, 2825303, 13, 'other');
INSERT INTO delays VALUES (1362083, 9871410, 167, 'crew');
INSERT INTO delays VALUES (8338432, 9649867, 64, 'weather');
INSERT INTO delays VALUES (6924663, 3407801, 6, 'other');
INSERT INTO delays VALUES (9658285, 7842818, 65, 'weather');
INSERT INTO delays VALUES (3488427, 4728867, 87, 'weather');
INSERT INTO delays VALUES (4397413, 1338755, 63, 'other');
INSERT INTO delays VALUES (8405146, 7641977, 29, 'crew');
INSERT INTO delays VALUES (7452058, 4728867, 85, 'other');
INSERT INTO delays VALUES (3710499, 9117591, 117, 'other');
INSERT INTO delays VALUES (7296993, 5031138, 119, 'crew');
INSERT INTO delays VALUES (3429535, 6263419, 14, 'crew');
INSERT INTO delays VALUES (7482453, 7523708, 32, 'other');
INSERT INTO delays VALUES (3943238, 1396742, 79, 'technical');
INSERT INTO delays VALUES (7008969, 6973463, 119, 'crew');
INSERT INTO delays VALUES (7814601, 5551037, 20, 'other');
INSERT INTO delays VALUES (4728351, 1011587, 113, 'other');
INSERT INTO delays VALUES (3901521, 2715474, 96, 'weather');
INSERT INTO delays VALUES (6359852, 8264571, 34, 'weather');
INSERT INTO delays VALUES (6685284, 1490201, 15, 'crew');
INSERT INTO delays VALUES (2125812, 4428586, 154, 'crew');
INSERT INTO delays VALUES (3850859, 2909501, 147, 'other');
INSERT INTO delays VALUES (1555073, 3468930, 90, 'weather');
INSERT INTO delays VALUES (5435852, 5438314, 174, 'crew');
INSERT INTO delays VALUES (2508428, 9746131, 25, 'technical');
INSERT INTO delays VALUES (2620917, 9280052, 144, 'technical');
INSERT INTO delays VALUES (3729325, 6522899, 158, 'other');
INSERT INTO delays VALUES (2464193, 7636409, 118, 'technical');
INSERT INTO delays VALUES (5206047, 2847321, 144, 'crew');
INSERT INTO delays VALUES (6730964, 3776496, 98, 'technical');
INSERT INTO delays VALUES (3713274, 5029775, 27, 'other');
INSERT INTO delays VALUES (5638886, 6670937, 124, 'weather');
INSERT INTO delays VALUES (1685125, 5708088, 67, 'crew');
INSERT INTO delays VALUES (5088011, 4982090, 30, 'crew');
INSERT INTO delays VALUES (7750665, 4339509, 115, 'crew');
INSERT INTO delays VALUES (6084295, 4320603, 127, 'technical');
INSERT INTO delays VALUES (3368044, 5397311, 11, 'weather');
INSERT INTO delays VALUES (8417536, 7899696, 137, 'weather');
INSERT INTO delays VALUES (6638360, 2161933, 36, 'weather');
INSERT INTO delays VALUES (9854475, 4802387, 83, 'technical');
INSERT INTO delays VALUES (6935029, 7900200, 56, 'crew');
INSERT INTO delays VALUES (6481856, 7212678, 128, 'weather');
INSERT INTO delays VALUES (9761911, 5321846, 79, 'crew');
INSERT INTO delays VALUES (6004646, 5387189, 128, 'crew');
INSERT INTO delays VALUES (6960374, 5560916, 172, 'crew');
INSERT INTO delays VALUES (6627686, 4549759, 175, 'crew');
INSERT INTO delays VALUES (9412790, 6503444, 125, 'crew');

-- =========== skymill.cancellations (generic) ==========

DROP TABLE IF EXISTS cancellations;

CREATE TABLE cancellations (
  id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  cancellation_reason VARCHAR(255) NOT NULL,
  cancellation_time DATE NOT NULL
);

INSERT INTO cancellations VALUES (5051543, 7144293, 'weather', '2026-01-02');
INSERT INTO cancellations VALUES (5768331, 6140098, 'weather', '2026-02-01');
INSERT INTO cancellations VALUES (2799581, 9326117, 'operational', '2026-01-18');
INSERT INTO cancellations VALUES (7274881, 7525347, 'technical', '2026-01-11');
INSERT INTO cancellations VALUES (3181199, 3828587, 'low_demand', '2026-02-27');
INSERT INTO cancellations VALUES (1204658, 9280052, 'low_demand', '2026-01-14');
INSERT INTO cancellations VALUES (6701440, 9125046, 'weather', '2026-01-25');
INSERT INTO cancellations VALUES (9722141, 6404272, 'weather', '2026-01-28');
INSERT INTO cancellations VALUES (3252135, 9247572, 'low_demand', '2026-02-11');
INSERT INTO cancellations VALUES (3950650, 1120172, 'low_demand', '2026-01-02');
INSERT INTO cancellations VALUES (9694000, 8233518, 'weather', '2026-02-28');
INSERT INTO cancellations VALUES (4808878, 1329404, 'low_demand', '2026-02-04');
INSERT INTO cancellations VALUES (2561892, 5752377, 'weather', '2026-01-28');
INSERT INTO cancellations VALUES (1313982, 1618680, 'operational', '2026-02-08');
INSERT INTO cancellations VALUES (6530310, 9140811, 'weather', '2026-02-20');
INSERT INTO cancellations VALUES (7597953, 5263438, 'low_demand', '2026-02-01');
INSERT INTO cancellations VALUES (2219643, 1283535, 'technical', '2026-01-08');
INSERT INTO cancellations VALUES (1467343, 4033299, 'low_demand', '2026-01-14');
INSERT INTO cancellations VALUES (1173438, 2523885, 'weather', '2026-01-25');
INSERT INTO cancellations VALUES (8921037, 3082367, 'weather', '2026-02-23');
INSERT INTO cancellations VALUES (6136489, 7630257, 'weather', '2026-02-18');
INSERT INTO cancellations VALUES (9176550, 8464498, 'technical', '2026-02-09');
INSERT INTO cancellations VALUES (5371000, 4209801, 'low_demand', '2026-01-20');
INSERT INTO cancellations VALUES (3664546, 6416984, 'technical', '2026-03-01');
INSERT INTO cancellations VALUES (2010294, 7467412, 'weather', '2026-02-14');
INSERT INTO cancellations VALUES (8169030, 1276664, 'low_demand', '2026-01-30');
INSERT INTO cancellations VALUES (4213150, 1120172, 'technical', '2026-02-20');
INSERT INTO cancellations VALUES (4984644, 3064117, 'operational', '2026-02-28');
INSERT INTO cancellations VALUES (8597758, 6049751, 'operational', '2026-02-26');
INSERT INTO cancellations VALUES (2565233, 2821958, 'weather', '2026-01-01');
INSERT INTO cancellations VALUES (3827960, 1174042, 'weather', '2026-03-01');
INSERT INTO cancellations VALUES (5200932, 2301473, 'low_demand', '2026-01-05');
INSERT INTO cancellations VALUES (4774455, 9856160, 'weather', '2026-01-27');
INSERT INTO cancellations VALUES (4713806, 9042864, 'operational', '2026-01-15');
INSERT INTO cancellations VALUES (3992508, 7523708, 'operational', '2026-01-31');
INSERT INTO cancellations VALUES (9915898, 2215873, 'technical', '2026-01-10');
INSERT INTO cancellations VALUES (6809863, 8799848, 'technical', '2026-03-01');
INSERT INTO cancellations VALUES (8493039, 1396742, 'technical', '2026-01-23');
INSERT INTO cancellations VALUES (8861098, 9835061, 'operational', '2026-02-09');
INSERT INTO cancellations VALUES (9748356, 2401430, 'low_demand', '2026-01-03');
INSERT INTO cancellations VALUES (4999647, 9140811, 'low_demand', '2026-01-22');
INSERT INTO cancellations VALUES (4476918, 9042864, 'low_demand', '2026-02-16');
INSERT INTO cancellations VALUES (8545116, 9149002, 'operational', '2026-02-20');
INSERT INTO cancellations VALUES (3263257, 1860499, 'operational', '2026-01-31');
INSERT INTO cancellations VALUES (5091010, 3828587, 'weather', '2026-02-12');
INSERT INTO cancellations VALUES (1145083, 3886513, 'technical', '2026-02-25');
INSERT INTO cancellations VALUES (8315615, 5324206, 'technical', '2026-02-16');
INSERT INTO cancellations VALUES (6511382, 4267259, 'low_demand', '2026-01-21');
INSERT INTO cancellations VALUES (7089405, 7641977, 'operational', '2026-01-07');
INSERT INTO cancellations VALUES (3697374, 5791758, 'weather', '2026-01-23');
INSERT INTO cancellations VALUES (2125324, 3943975, 'low_demand', '2026-01-22');
INSERT INTO cancellations VALUES (8591721, 4046214, 'technical', '2026-01-08');
INSERT INTO cancellations VALUES (2909823, 1570190, 'technical', '2026-01-26');
INSERT INTO cancellations VALUES (2307888, 8058119, 'technical', '2026-02-12');
INSERT INTO cancellations VALUES (1428272, 9800787, 'operational', '2026-02-18');
INSERT INTO cancellations VALUES (2564909, 8844414, 'weather', '2026-02-08');
INSERT INTO cancellations VALUES (5343154, 1403194, 'weather', '2026-02-27');
INSERT INTO cancellations VALUES (8204933, 5905521, 'operational', '2026-01-15');
INSERT INTO cancellations VALUES (2423556, 7708459, 'low_demand', '2026-02-11');
INSERT INTO cancellations VALUES (9350284, 4738302, 'weather', '2026-02-10');
INSERT INTO cancellations VALUES (2015590, 9278227, 'low_demand', '2026-01-11');
INSERT INTO cancellations VALUES (8644578, 5142621, 'operational', '2026-01-22');
INSERT INTO cancellations VALUES (9044313, 3274230, 'operational', '2026-02-13');
INSERT INTO cancellations VALUES (5851677, 4033299, 'operational', '2026-02-24');
INSERT INTO cancellations VALUES (4227834, 7785439, 'technical', '2026-02-17');
INSERT INTO cancellations VALUES (1122998, 4016985, 'weather', '2026-02-25');
INSERT INTO cancellations VALUES (4637756, 7636409, 'technical', '2026-01-22');
INSERT INTO cancellations VALUES (2310394, 3407801, 'weather', '2026-01-22');
INSERT INTO cancellations VALUES (7152556, 9334522, 'operational', '2026-02-15');
INSERT INTO cancellations VALUES (8965596, 3886513, 'operational', '2026-01-30');

-- =========== skymill.ticket_prices (generic) ==========

DROP TABLE IF EXISTS ticket_prices;

CREATE TABLE ticket_prices (
  booking_id INT NOT NULL,
  base_price DECIMAL(15, 4) NOT NULL,
  taxes DECIMAL(15, 4) NOT NULL,
  total_price DECIMAL(15, 4) NOT NULL,
  travel_class VARCHAR(255) NOT NULL,
  currency VARCHAR(255) NOT NULL
);

INSERT INTO ticket_prices VALUES (4346659, 1183.8477098978126, 263.9386746184575, 85.27064885120316, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5475645, 376.0259869765928, 299.0344848650945, 956.630598875068, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7094413, 1071.8068498427913, 155.99355886960143, 359.2441955482151, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7134385, 809.473861896384, 288.48267334952146, 206.7266373426444, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2763733, 1115.1446376199317, 26.97270756702047, 941.884934345579, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6113175, 1144.0783046057559, 14.432137523202115, 948.4594923307384, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4021853, 1148.963856070395, 282.3596183848391, 809.8950184567955, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6215084, 547.6918740530538, 101.61526459079653, 866.008870284113, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5241838, 566.6598041167757, 192.09127179549637, 183.84444200706974, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5804224, 181.67896302985315, 52.305225955417484, 68.9958921556979, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2604667, 1347.2845624706088, 291.84427073476326, 236.00839305209576, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2881403, 130.70291303086105, 50.04248879610707, 885.4012436518742, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2048210, 745.684529535522, 296.60333225662737, 734.7782692796656, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8252576, 1124.3321098573274, 273.36061931940486, 131.37384247114824, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5866505, 1408.963266959167, 299.4188841918283, 89.24575340025653, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7653087, 1324.958460922971, 194.3938259931231, 319.0955867364781, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7201748, 513.8447359928134, 75.38690202006507, 113.82898101994788, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3162301, 880.8642880435411, 226.64590246478738, 789.1258835336264, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5971829, 1147.7000876561567, 19.51462098061783, 530.0819893289382, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1804700, 1069.900075400215, 187.86822144624122, 107.48380199065855, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5320720, 1058.2246145333106, 293.7787514466986, 750.8878199436167, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6784190, 190.51808552217372, 170.32540879670137, 998.5522833555667, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7118275, 230.23104199031422, 244.03698215152926, 27.10001230512338, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2606133, 1038.3259901989086, 119.87556988356435, 997.3952918167298, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1497568, 771.3634637158715, 297.44892730515335, 764.2820663275269, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4949826, 1088.8736611770055, 51.80436604963114, 202.94673728864777, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9954100, 1218.1053685714292, 255.00959960513757, 755.7910102530045, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8746927, 870.8712436866086, 47.43360686176506, 354.04794764481505, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8813155, 53.02100062968399, 65.48140301599074, 569.2006318946029, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8888447, 958.6550629552303, 278.78791338909116, 319.1700366250484, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3115939, 1139.3784945614016, 106.25029001270727, 109.81735443945783, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6794923, 572.8165274399676, 191.1303413105511, 923.1107024767389, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7134385, 532.41085868803, 123.48797895521086, 683.3372804253643, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6702174, 893.6970586382758, 203.98747705073794, 777.5800178115743, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7432356, 336.4271295650432, 265.2401467985321, 490.53947989505684, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1994437, 313.96461131897763, 223.6495898008304, 17.50055451940158, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6223349, 1311.3354315810882, 256.614343694406, 469.5083634604906, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6766114, 735.1396773139853, 213.82506130379014, 659.8448372699418, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2116322, 768.74547072358, 244.78882367430734, 559.133796805792, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3013359, 1458.597665574279, 90.24045969336917, 74.67906216512255, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6245167, 932.4626634542417, 222.96259222908503, 715.1050219677065, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3422925, 542.0327690264083, 48.92914526505587, 364.6534334646336, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6794923, 1209.6157919376033, 141.76701299993644, 65.64154458435179, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2557399, 1219.2783702392096, 253.31780897040096, 20.87428955296733, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3887380, 441.0288848959166, 71.41948598841803, 353.583433696128, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6903191, 666.4227710587028, 125.49346613104562, 104.16039042171477, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9231180, 751.9579735713808, 257.6706596187869, 452.8726170907231, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9760257, 1279.1078814438054, 185.9420860928092, 361.2385064134246, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3085840, 1394.5714642848889, 295.3582458628181, 735.6802417010397, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4567102, 1355.238962960932, 172.3470894645211, 564.0837411421044, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5469015, 1072.655216003982, 167.69213285273358, 810.3328560575823, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8337928, 1171.4807578332175, 195.61317582802414, 462.78237435806466, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8438757, 1025.1306074898703, 155.1285497600296, 482.47083573012486, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1889874, 237.8046691422732, 30.23053822622318, 815.3643736208529, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8600551, 861.682889643598, 195.73077528653468, 580.4762067552148, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6244598, 104.40572240075383, 229.15572804500087, 361.65154766100693, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5240377, 163.6653084724927, 181.72950138497043, 559.5611712494317, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9820594, 986.120063292293, 50.31021974318425, 648.2332804109426, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8202699, 298.0789729542614, 144.26299041399517, 971.1523310778492, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2925900, 1082.444614948529, 260.85367169908716, 691.7027153998531, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2678566, 273.0060516066112, 160.11128163919628, 121.5647099361823, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5971829, 1494.237940839348, 244.81593208571775, 6.282504852462512, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2745872, 1296.7116514911168, 217.08979257087012, 777.4847675585829, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8472560, 73.76023659789172, 242.44273374472755, 370.5295265791657, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4711710, 856.4637668927842, 27.99556986554334, 244.90830480811897, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2716382, 1144.332026586592, 180.34375313650654, 723.0406948749757, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5756336, 836.4018011822468, 269.84642739210284, 617.6480568778541, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5321929, 641.1152926027625, 137.82986517111482, 174.53347044909884, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6269281, 136.89829964640478, 272.3660287271284, 564.0838581616406, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9479476, 1376.2616290100018, 262.246960282561, 624.8845395864568, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4725183, 1213.5964645105944, 125.56778749798966, 914.9860381065423, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6808658, 419.5792767898152, 260.6003321764283, 502.2769752574261, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5481459, 929.612527701384, 237.51210006935176, 725.7021999880943, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9097385, 1072.7232888972194, 39.16630555985332, 155.68088003888204, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1889874, 328.81194104531363, 65.66654780869706, 325.28994446681924, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9530819, 1030.9684710311203, 18.10260202001893, 990.8764547508155, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5688360, 1183.4057309616117, 30.71719888318282, 247.68862212995947, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7560345, 1172.5282750001945, 99.01619457990036, 929.3083373745172, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3162301, 568.3025717618274, 227.75917343947208, 808.0726178392911, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3421120, 1308.906890907057, 62.65648661170474, 427.2198883050978, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4158523, 171.94254302809853, 194.54427159375555, 253.22847386968706, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6955287, 1498.1385285007789, 97.65189047510077, 819.8384828712008, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8569393, 855.6332960682454, 90.65218306232478, 119.58813401123469, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6815249, 860.5508007269625, 217.0910742579971, 111.5608456210705, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6177758, 1239.5355120536653, 273.10062595322523, 79.38081952591448, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3376556, 551.5639735485811, 251.65358592972925, 314.8570080252346, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6469149, 693.6582262830462, 201.38854226625523, 830.6557893444708, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9229729, 1082.6980387900544, 25.041048902245414, 780.7396644387517, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9142269, 268.3434257588192, 185.10606297614692, 67.54322706448346, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2339147, 1118.0457077410513, 214.93768239636356, 575.9009748471059, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2963908, 250.53949524714074, 22.526389241673918, 952.328310687162, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8373583, 468.94446322487954, 78.53030116647255, 438.508491478812, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8724594, 68.63869683274675, 65.01664981393169, 218.61720316984488, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2822419, 988.8065425118705, 80.23775458437402, 657.9573933430933, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4728270, 1025.01201882012, 212.7300893673415, 843.667657026111, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7429292, 919.3894587446579, 138.77289248667077, 313.8116006444447, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3079078, 941.8478328390644, 190.24205301496374, 114.55947430803215, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5958328, 521.6114983647731, 260.0040673437758, 657.3541195876442, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1682258, 774.7948595550615, 36.13850356013174, 36.69230983568394, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1755781, 1219.1066559774897, 60.895185582280284, 188.79367156758076, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7845262, 675.4134881850445, 142.34663509634765, 154.36964926567796, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6846153, 119.52913237987222, 145.26423077302138, 469.35120784739235, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5821600, 1005.1034383853479, 68.11905821215117, 722.7307878328137, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8569260, 1448.061068881477, 169.65487072325462, 616.4620382526446, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2245929, 561.2316126876901, 89.92648663652729, 592.5146122217145, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1341974, 858.49332760817, 140.51933337605487, 195.18951610971314, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2872321, 1409.1845068810076, 270.59323516413195, 602.7405424754878, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4603694, 216.58867836094134, 293.39869650779764, 285.0761559929336, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2534946, 1124.6269119157669, 257.57540194644787, 107.30352858010728, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4717972, 1429.6343873047292, 282.31686806519866, 698.9075440047795, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4967370, 480.20054313306866, 14.209542778944781, 324.8799365229407, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6110952, 338.85290512457044, 46.0438509321822, 256.9502904882092, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9339936, 451.9075559957218, 118.84985718073558, 911.7043307806501, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5998242, 947.9668872876503, 88.18769957791639, 820.5466143188296, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3874952, 651.6338184808418, 248.88135909159453, 301.9264442557482, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5407603, 1071.914712080968, 232.0595426917562, 504.16517903254476, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2012242, 792.6305329073028, 267.4688600761564, 612.592747222472, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3773917, 52.51666988942474, 60.29954565429156, 396.15181676767395, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3778997, 747.918496391079, 296.8756288516755, 801.8970533870438, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4717972, 320.0637676602829, 188.12437782824563, 455.0642625457206, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6784190, 896.7914524230976, 20.95889878499803, 248.2369118426958, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3103803, 336.5059187935669, 202.2804731884615, 565.5325844964098, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2847359, 408.429789672859, 60.976251384943446, 783.8473799239076, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6467091, 417.78080149766856, 12.08772049190101, 770.7108290616385, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6518064, 1335.4371461124013, 131.12123700460833, 306.33679992706766, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3054445, 1178.6364481788125, 167.9319213990025, 160.83950371523602, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6339460, 535.0613852340437, 22.95038775730533, 282.22226648946423, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7694696, 946.9488689244853, 174.47821622999723, 621.5887232301158, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7201748, 859.7072533054863, 263.3052848231034, 559.7134969936238, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8745095, 231.25346560282944, 209.8118425097648, 933.7605977834036, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9530819, 776.5245494799668, 88.63423043519863, 177.53315932905446, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1692473, 693.142500828464, 166.3623441034167, 97.67792009004216, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2353273, 1052.4343258805088, 274.4801582499166, 524.3929668082768, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2849177, 551.4510046246714, 35.55833750531569, 356.08591795276413, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4200646, 303.05422547267585, 192.63445376779606, 976.201268212171, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8373583, 756.2884041479783, 280.3971982300919, 920.5369348550545, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7555547, 1136.6354572845773, 206.56002787250634, 575.4144173551977, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5971279, 635.6789066614915, 289.5940148987445, 238.16095130382874, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6360411, 473.52842578762386, 181.68961888842568, 485.5240922149726, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6895128, 727.1729242024907, 126.77931173550775, 119.64331685845787, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1021823, 1016.1990975340988, 220.9198165053414, 544.5303593021226, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9425866, 879.5674359829574, 264.34217936831953, 245.84020078114077, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7134385, 100.68343189524221, 15.161951486008235, 373.61546727221094, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2881663, 458.44574319225995, 48.52056732802122, 779.9816384284658, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4622754, 1031.1559811173502, 77.93364949158962, 952.0519873963593, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7013371, 566.1303614583761, 181.79776689112, 211.21408789643337, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4960165, 177.3165212712005, 10.868818152525165, 671.9954478404434, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2959740, 1052.4162333465074, 277.9623951407746, 688.2239410529098, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7616493, 611.8493511126508, 32.15056898155143, 19.759824692735627, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4176093, 1240.7651725646137, 11.49411244820856, 887.8371284851439, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5666093, 580.5201407263744, 245.56008585724294, 750.9278017235689, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6933237, 580.8900368767352, 98.78599153138627, 323.40734816229775, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5541486, 1410.7129190750952, 187.34909590223535, 8.837062373083683, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6754796, 353.2497739387994, 250.05687245644327, 767.4680924390866, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1649702, 69.95741333023624, 268.17042374079676, 352.3118064661812, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2244114, 1034.1206060329664, 177.61791927020823, 485.02544151060613, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1560840, 1483.2402618949016, 146.9852581237553, 873.4786995080607, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8472560, 1356.7997230716808, 238.03561151458175, 215.65343011829452, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8600551, 1406.1334534388752, 145.2697683748487, 204.78515563815293, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9231180, 256.6495360630871, 111.56597129735145, 158.0383146917984, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3422925, 1300.9811065601807, 269.3653944996886, 624.3854871978168, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5998242, 262.689270036159, 141.80675062006281, 300.54346341768246, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5817875, 932.4146237962291, 241.81102811259734, 194.54211318938107, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8202699, 1459.6191597885015, 219.46554403028887, 655.1341784346068, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7173990, 332.4158353280651, 198.35489629218205, 24.798042312758394, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1307771, 1165.7382590906875, 206.66959431832484, 594.9963921074365, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5639649, 780.6098197907606, 201.98368268909144, 50.45865231601277, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3205146, 537.5518922910443, 261.3238449540852, 453.5660389334463, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4943740, 470.0757989548223, 282.7877726671109, 124.53505859717684, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4793323, 268.39645471513165, 169.07796789825608, 102.7179853725514, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2612430, 1064.220283219689, 15.443667575440614, 841.7793038999923, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6215084, 113.59155241603916, 116.82646033075588, 902.1136096822988, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6469782, 824.5476284545776, 122.61854404545683, 882.8004510284085, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4434994, 441.04118922962095, 187.53084104359667, 646.5395115172704, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3054445, 580.8354153963056, 146.85819920264788, 958.7922302881802, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5251532, 489.389176506878, 25.4667782736036, 97.99892886446548, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5189502, 1331.4735965705213, 228.63145460981218, 961.8725346334363, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7979361, 1468.2656796022566, 73.11179047530818, 575.2814986297973, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8724594, 1460.1768272504023, 201.04714667268468, 591.5742673399706, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5359254, 924.5196886554907, 163.47240526129607, 905.6344920953632, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2644370, 936.6039173813174, 87.73255765365066, 792.6483927719473, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7855673, 173.65201859996446, 281.1214002767455, 339.4783631819428, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9854637, 1010.4514977532294, 218.9267383311174, 210.82092129869045, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8844589, 1310.0957755466602, 103.63819096094049, 802.5550021237043, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8130563, 54.532138370241114, 130.33726224584115, 292.1270313821814, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1705488, 581.2010131877762, 298.77446695650104, 713.2898530879927, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8561084, 1349.347258014071, 22.045191351419106, 601.836340081642, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3968576, 968.8613920390627, 194.77358584174058, 389.46306922845076, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4810196, 642.0717859702715, 276.9660816930126, 230.96765773525175, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3141349, 718.7487101398469, 199.15978238372867, 672.3280816561258, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5903202, 149.1259231346752, 240.6146191834615, 750.8286102267534, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1524858, 610.4391947912136, 54.455948214876365, 753.5841638365749, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8422986, 767.0679855105723, 256.26656230255526, 304.86600488194637, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4250780, 414.7774593509084, 229.54306819416146, 384.969299306124, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8337928, 675.4811150371864, 25.640418100292766, 43.30021548549323, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6812222, 624.8062658624829, 106.26234658074365, 169.27636715238802, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4878959, 544.6126828074258, 296.68496153083663, 278.37543936066857, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3968576, 395.3803811507508, 282.7952425929551, 158.34299465272605, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2176995, 208.83870678575335, 84.59845041584508, 109.35276854132748, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5298018, 176.0352133586287, 108.11817054739669, 781.1680262035504, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4644619, 585.9537252020339, 145.84870952202596, 882.6732493066428, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2061894, 459.354309248499, 35.64805062438593, 620.8908360423361, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7134385, 1285.8536452778967, 73.57554952349423, 134.87147849358706, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2105512, 282.4412984437164, 244.09435719742757, 6.381354529117145, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5639649, 182.6132276526166, 137.1782229703075, 337.97610114530517, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1616612, 555.885686291317, 68.91109558329336, 603.5245491580046, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8850566, 995.3135667354801, 200.84570119481313, 882.560588833418, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9524679, 266.4182889295645, 97.02663339805576, 233.49832774873735, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5672375, 490.337281975286, 164.37943883205972, 661.5515910524446, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8258986, 344.23566964903677, 186.77778955976555, 963.5528300368794, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7959862, 572.2969923119617, 171.62188558064517, 883.01556273288, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2168054, 176.10024280436872, 175.8178916493618, 950.1172192049952, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3550313, 1154.0732117986379, 297.12616928976354, 887.4132524784568, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3286920, 1470.7308910507536, 294.51109679298037, 832.5303279034372, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1616612, 820.9388740400252, 20.404649811041747, 337.5189056983087, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5857147, 591.329752216196, 232.01124673766373, 665.8107457910793, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2653417, 188.23240712957386, 25.146953463285243, 598.7193486706341, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7536950, 1116.2485732683917, 22.76764550275379, 134.57743831908098, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5821600, 493.0560162681917, 96.43825777098228, 524.9902217416002, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9874932, 153.81297893961624, 183.49367873991977, 246.88597336114228, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6060152, 1204.84547076157, 255.13610751944066, 917.8312618223458, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6244598, 827.1169370354421, 271.4596601338927, 676.4408636012383, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7080019, 894.4029554862618, 69.46004027789738, 543.4886448383279, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6797277, 820.4792774067777, 138.0928151195992, 805.7370991545116, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2015453, 1393.6821268354652, 16.039779364618617, 264.4392583443197, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5019368, 147.90756125855677, 149.90671790839053, 768.5264926245057, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2815455, 1289.2131388066618, 99.24535326105752, 308.13854164895395, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7022323, 591.478610906642, 213.29627596425502, 470.6490132223132, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3208229, 414.81909831364817, 190.5391618978363, 659.8074868506527, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2099348, 975.7881840948017, 248.44352186091726, 792.1129921689219, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8036321, 1387.5545144539626, 91.73060807179186, 544.4245472256272, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3678154, 187.3186916006331, 181.7218894569111, 985.092283947431, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9770610, 1248.7740011281874, 269.09105563028766, 878.7712828003508, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2703290, 691.873010732867, 31.799723354579083, 236.28217340705226, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7114736, 426.22373753913877, 233.97846857658772, 709.6409175630985, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2299031, 769.0139145748907, 171.33102273733513, 188.53244862512898, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5613462, 1268.8977129377254, 154.20976404496568, 387.129506647417, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7199307, 595.2876957647298, 296.93800729699325, 769.7007765622437, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9881253, 1227.5512222158723, 36.10523541932927, 752.6838427161352, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5827831, 190.253797880867, 171.8426211896345, 767.7502768780037, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8736563, 613.5121183507363, 191.47433008873585, 714.9437004214468, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5997873, 709.5260802832207, 90.88260299883962, 939.0929713385951, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4004971, 1365.8455629666773, 267.3468675100081, 776.2103115441554, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3004239, 850.904872114561, 35.13775998128184, 595.3650483230621, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9924453, 472.00697636209276, 76.1090403110052, 495.20371377276007, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7356489, 94.57496978083583, 156.24008406891076, 790.9637392569724, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2383348, 1076.1767826407156, 89.02670495397291, 347.5362981633059, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9061683, 721.5632231256656, 148.8817923757814, 947.0558073828132, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6903191, 1346.205218529513, 33.76177714546528, 537.7311933750077, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3969653, 1298.0095440853966, 118.52547917697129, 360.0710287259563, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5900193, 460.43647750807764, 190.14383755213694, 694.7919581920296, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8058427, 628.191261735829, 26.241692396304686, 34.82457384917714, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8584797, 1089.006475607592, 109.13967538661987, 295.36693104590285, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2329992, 418.5198710117438, 257.0046648294543, 654.5840735684073, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2025191, 69.50339051319347, 179.03759721903666, 167.42435732667303, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3438276, 717.6486412083873, 240.24539705376682, 42.52414994816234, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6955287, 1152.246960888128, 166.19524389438172, 519.7804225552011, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6110952, 692.9623612544627, 152.14366581319902, 159.85805909111738, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5189502, 650.0085687285947, 81.56697469989808, 655.3361297303952, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4136322, 857.6573558266504, 180.35409253472025, 553.2622661081659, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2186547, 659.2356550031099, 263.2887124306111, 774.8235754210002, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8422986, 382.5231080312919, 198.4204966222209, 114.73785308185647, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1270298, 112.52750619734336, 49.25202252389384, 880.9362589973873, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3393319, 115.98434558314555, 88.99886211837189, 723.2729605895335, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1203474, 544.7070639312876, 151.50093645925068, 376.6823994898841, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9854637, 132.65004680466797, 185.65480985135076, 543.0605992699486, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1642104, 1391.2364906660118, 181.00245667132182, 332.4918527006653, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6508926, 868.3172685086128, 86.2467649166941, 334.1113194281957, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7318399, 59.71653101841906, 100.80930618774342, 378.25198541694107, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2424526, 256.25898866318346, 173.05307741174866, 750.8207939446344, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5903202, 1039.6439807172305, 166.0599509453165, 750.0890362796387, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3265833, 1196.5826966916761, 83.67421254173146, 296.8942489676465, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9820594, 213.02873909298495, 69.79897359157394, 699.1075877135349, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7959862, 580.3846259880924, 37.435718683622795, 906.1161863204675, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9881253, 419.95504882981527, 272.2255235930313, 71.01929619756476, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9242206, 336.526866595174, 70.41458592707869, 581.0230257172254, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4121169, 1079.8466954439518, 296.53973118566364, 829.7121666031247, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2181614, 1406.8875733004993, 235.6486146149951, 780.392696292869, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2083767, 1022.5536345914601, 106.31829640764921, 937.0081341223662, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7694696, 514.5054600653004, 241.92303333278102, 451.3737106551918, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3079078, 970.3355042784873, 223.2409088647629, 585.7124056694774, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8673675, 1484.7200228328752, 269.2072111006393, 187.69008897273253, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2568798, 1324.7134302751144, 31.33783675533618, 600.0101846176598, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7391873, 761.0723710670061, 112.59097010270793, 263.06243082362056, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6184143, 293.2016766737436, 166.54530140783305, 483.37960989012987, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1754900, 1404.8032260062287, 297.05161323104835, 377.33287690718197, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3869519, 865.7402605909003, 128.80216955844665, 705.5912100386614, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3640514, 948.5875038611312, 17.6029660720475, 971.6822928189582, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9996883, 154.78389173121872, 70.16381325061019, 588.0806250085118, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8813155, 1248.9252266504916, 126.9596703003687, 739.3420629481753, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4700086, 667.1331993395645, 16.33212201230501, 592.6779435478828, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4826980, 536.0420373616569, 103.49511515490973, 443.75178793030625, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3034891, 393.3140502270532, 209.64148701447863, 176.31432143333058, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6199516, 1393.6688345865023, 299.1566065547513, 374.30617905670096, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9699953, 710.9753869012109, 234.61853394917782, 27.63007138411688, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9701408, 1447.0297909627511, 274.8313183253526, 451.4636739317013, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9842262, 647.5505398748204, 263.6043888282537, 618.9909595055414, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4700086, 1128.0777582208611, 37.012652929365395, 390.3481798709676, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7499285, 1162.9003287169405, 215.5127258973632, 893.8122822887291, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8584797, 616.6367295874045, 91.42142148929207, 608.196261940782, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2522352, 1102.396984730362, 187.561981074593, 170.9011695986764, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1480683, 1350.160578723819, 183.5869531735033, 799.0491609334584, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4327126, 755.8469260008727, 123.31571641039262, 464.2801202066459, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3085840, 1284.3074429574876, 155.86191259167026, 311.4221032070754, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7499285, 1111.0462743771989, 297.5648745961492, 12.648685549153216, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8422986, 560.9895795114973, 83.3476102794283, 166.59562036582287, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3485743, 1347.9958886116603, 143.4357982865697, 982.385024936604, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3166163, 767.2990120007713, 197.2952218824818, 744.3921277625958, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4717972, 1059.0668611308843, 218.35720315972588, 635.3870674272849, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1682258, 703.1490063492275, 290.0375677992238, 59.24218442908169, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6139280, 1353.4705852725542, 127.5462485177703, 261.30062138742295, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1637613, 77.2766145947764, 218.53310493448535, 427.4601736401963, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7287325, 1258.6055453519782, 222.25113926820532, 586.7032414137118, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8823923, 940.6044992255712, 181.81713372534549, 95.60465098398919, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6523525, 269.57664207018377, 77.39569589217602, 771.9166083695452, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3989285, 1301.5670538692525, 286.8064599446664, 551.7284249959356, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3062963, 841.097893735068, 22.684815245734207, 334.4656222514223, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4769210, 961.1816230792065, 299.8898118847577, 364.79103084501105, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7318399, 586.8195774656979, 285.524395197611, 43.05595156743669, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9752030, 292.81709980658104, 221.80773755342176, 262.38123074212973, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9633403, 981.7699591606714, 242.92748551426027, 47.75398084089433, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2424526, 621.4092117372944, 289.78897828422475, 925.849992544959, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3773917, 1205.0160786691133, 119.57024285809014, 326.63636545413857, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1751164, 434.727399775664, 299.2320344671024, 161.39261135370774, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3115939, 1470.1908159890297, 73.78195883529301, 915.9757844755914, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4604609, 252.94957259647165, 191.18950874016932, 528.3676832291907, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8287885, 455.7836868736351, 49.319247181795, 116.31431656286928, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3777552, 1289.252016527779, 225.4393570904335, 384.0422318508324, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1939500, 882.7161649982853, 274.02450251211116, 344.31536663571546, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2299031, 256.3287086163589, 45.94175895000311, 37.71585475992267, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2963908, 1290.1824271494968, 98.3000183890825, 658.824996565941, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4591130, 1209.9694008175395, 244.25177096544655, 688.8943226545814, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1659269, 764.019092189492, 192.9977720968884, 52.11517977953362, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7587748, 278.6214352370374, 299.26796462944714, 541.9223934784048, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1647548, 424.84629014977213, 199.18827508320024, 952.4194850981768, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3375890, 689.2943152661372, 161.0120368385375, 322.8847402699527, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3085840, 1073.6055424054707, 215.56155140786402, 399.82663019864685, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8082594, 618.2319247416539, 254.27820281750107, 637.2578566091238, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4368669, 543.1795418527888, 248.7981905359424, 265.6975433693368, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3054445, 1181.3707304967086, 114.49897247726327, 909.2669892709881, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3826667, 803.7392919522864, 187.4195232556975, 985.6938520464768, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8804821, 1380.890011575905, 181.76628725237478, 808.1030693701193, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5093969, 1124.8180669893, 124.38666424083983, 75.88022909533909, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2673055, 919.279485579039, 275.57949254160917, 358.74964707387005, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8694669, 767.005392304363, 281.71354196419986, 594.4495537985792, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8373583, 718.8620512624469, 196.7613683934766, 376.5361910042455, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9072122, 974.403532530341, 60.02536236018695, 269.57721999386985, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4728270, 59.99394681240929, 185.958090856798, 291.7080198668698, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3990742, 1370.5040826139023, 252.99107239178906, 728.4811351701303, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5312902, 1094.5977042952888, 40.211427197984115, 327.91413092390064, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5330427, 1014.6155153187184, 147.31103708582592, 542.4296979814526, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2168054, 493.99598121996013, 21.994215375561588, 727.8969439169056, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2925900, 326.1591678283642, 130.95764115526654, 651.1431777882375, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5068638, 926.5335381602233, 211.42726134781248, 544.0874506997731, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5939905, 955.2841443175301, 161.049348991092, 542.5759250574292, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7366063, 1021.8425018626596, 166.5100294195212, 759.7996225033728, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2195627, 188.68590602368513, 61.246824154625024, 299.06288181003725, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4511232, 496.44384357616394, 295.8602767696949, 801.2935956999451, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2662848, 806.3103481915712, 70.8404006743433, 154.6962229054968, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8647261, 321.650192824785, 146.88839370514353, 892.6822747788468, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9545322, 320.4242086694316, 245.66848834211805, 386.4911916407082, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6702174, 1040.2761604178236, 211.24045405145125, 557.912150598334, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2881403, 702.7550562960311, 255.19863460804598, 555.9870842551566, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2336463, 391.14894403168495, 145.93975557209237, 942.0535719184442, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7439334, 1000.5524277640029, 179.07294892757804, 909.2268772872392, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5234524, 811.61445834853, 77.203630847654, 460.5240473921776, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9273803, 167.7259232058605, 191.34215186434082, 462.6279141645574, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3141349, 439.708616147663, 256.5554976521021, 765.499073146006, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6453519, 87.33351376044084, 208.10302467187412, 694.0199606774672, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8330346, 1095.020287973387, 219.66856220475577, 617.5713126955641, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2967307, 559.6524418969586, 57.024023280080094, 197.18757087713968, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4686021, 948.7108258374435, 119.9566159319983, 708.2613286791899, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8696573, 627.7146199054768, 274.5135438451732, 504.12807500602395, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4878959, 470.92414090237656, 173.75709817595046, 181.89745182401919, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8893805, 160.36527897364715, 34.92067067812532, 626.3328261770966, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5784012, 1193.1242502945183, 119.55144236084817, 85.09120411585114, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3376556, 933.9660617730062, 240.63363746855373, 383.3530867948889, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5672375, 186.84717971309763, 111.0152066559056, 314.3076494761782, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8237584, 1267.7319173160822, 184.93237444085625, 800.4742226740382, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8369683, 815.300240511624, 105.94589975254937, 769.9770527007518, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7046539, 717.9309515907098, 57.09111748568565, 951.8544116455093, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1637613, 1343.6792089535577, 250.95825990997207, 95.31328857749477, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8738535, 1046.9183581889215, 73.83322355168869, 160.33375409402763, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3032308, 695.7545433825431, 296.03296428016796, 393.83223648275214, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4411571, 166.25098444334503, 191.40369280132376, 68.74024251368583, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1900253, 1011.9801558852239, 290.0025023976811, 758.359811352491, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2244114, 1251.5326073222477, 58.62069050330553, 95.84101655468092, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2967307, 1103.8972616383335, 252.37755727871036, 536.9872122122433, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6633232, 942.3774072365904, 12.968330856529729, 57.34385408513509, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4769210, 812.1045419473888, 264.9043773606221, 526.0302530407226, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1335137, 147.04191073633575, 291.96682614375663, 227.89597183831822, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5821600, 704.9099331889616, 35.1761290125157, 594.7040768478106, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2239799, 370.75736817549193, 90.07480662978598, 499.7351377194704, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7005753, 939.4657663793826, 229.70190802679312, 266.60312746209445, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3786061, 1228.217156652938, 39.24793063714989, 930.7919155621213, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8755306, 1122.4472988504824, 62.92785640102435, 604.4766776883026, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5827831, 641.3308476379414, 277.37850117321454, 754.523287758142, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3874958, 291.8180159917695, 17.281548786543816, 978.5455001563168, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2768508, 189.9474491017858, 250.61241960792933, 311.3206225284698, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3874958, 323.1905908095177, 264.9467597617262, 472.1503891023544, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9996883, 831.9224763614858, 172.5363160202599, 288.3987925747078, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8120439, 1092.8662440137912, 290.8777520795498, 525.316765838191, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2604667, 881.5019174037328, 18.883646153866863, 373.9213614492988, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7543753, 603.2089490648501, 21.589836658432, 41.32630778194313, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5173736, 269.8334346463468, 74.04698339628496, 874.8567183320408, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5971829, 179.0347237725361, 80.14475178244605, 777.2036765879551, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8485291, 552.3776228419265, 63.86217748831999, 310.58356162207326, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6865012, 1414.0429607069113, 262.7511027388325, 161.17583508197387, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8114721, 471.16815009473106, 243.85828987500295, 490.8417576083839, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7581459, 434.26476899277407, 46.33474491393615, 743.0549815749669, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7616493, 967.4113059351515, 263.59927630228174, 276.11516790335077, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8492310, 540.7291295603661, 115.46339058170805, 50.24777729167407, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6846153, 1083.9758240507888, 253.44766231562855, 992.6199831790102, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9224506, 519.2751964993975, 116.8323352458498, 795.4453010851335, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2421993, 1035.19547115953, 297.77118412251696, 152.51345828457607, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4176021, 224.08543436367722, 267.0796864279952, 673.4369142581804, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9874932, 1015.548416267066, 112.58956286506056, 162.29438960214858, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4176093, 399.54056947698854, 259.5578707967568, 262.6500274505311, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2339147, 450.9433412585619, 54.9460317922714, 433.8400984141534, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6766114, 1412.4094071318527, 33.2713831136601, 323.111637973645, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8058427, 1197.1405673356498, 37.910396479266765, 147.52039055622802, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1804700, 1497.885666137516, 136.97448924670272, 385.11470769081416, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7555547, 293.6887476959489, 118.28772213779898, 958.299511449279, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8073890, 1493.5229049032105, 286.92996464102515, 197.85336341931315, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6223349, 490.9579837471607, 123.58902439144842, 489.8211940689736, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4894748, 323.0270587705579, 33.57506559658168, 732.1850620910277, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8813155, 861.3949570059991, 17.758501925679184, 148.0067036102306, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5310770, 1162.6602239310744, 160.17974105297293, 894.694956533103, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6633439, 1348.910830972633, 122.90780439579385, 646.5190016741051, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5541486, 1368.9629124987644, 146.7478264389023, 104.59952288715202, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4843722, 52.75960670734075, 143.91385029138934, 985.9946633878131, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9760257, 1062.0471562815055, 205.37959973402252, 697.3039388324734, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4200646, 1118.0068423380005, 85.12650653478109, 465.19091956422, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5576520, 672.078671226379, 249.07852720655777, 769.9219203744371, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8039721, 241.8736632265313, 241.7558979451954, 149.85992995082188, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8724379, 1250.4003805521504, 50.540864299138626, 409.2262441092587, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6060152, 355.1325319769366, 77.82024573679467, 51.03441829868449, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9868814, 1497.4549055379625, 185.96288500336772, 651.1260899195148, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2116322, 194.5264659987001, 38.248337450183094, 984.4936655638494, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5312902, 1209.764972092009, 228.07288501693512, 54.74776207925414, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9633403, 394.54543480483886, 258.39570731925437, 569.8515002179198, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4448468, 783.1234925121109, 99.4457192061931, 487.51615993587717, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9362420, 171.09108166353818, 131.62654287229935, 67.42890087284958, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2383348, 873.1586572170197, 298.28363783010764, 455.28954708958037, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4878959, 1367.1908586921134, 217.29413684154906, 187.21860858732842, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1916658, 715.5319822392105, 175.7642907960402, 708.3475935408242, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8724379, 588.8190522813288, 204.0486592004681, 77.58707302415668, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5536332, 1111.0818908332628, 149.847691588291, 460.2032140343213, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5997873, 1253.4738503546591, 180.1535961458209, 271.9130426714328, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5093969, 889.447264898802, 169.63863890204027, 984.4946927182606, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6633439, 1399.1810637974131, 181.05780520569266, 163.01899803541508, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6689002, 347.9250987877293, 221.15193846340915, 967.8662062554814, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5593387, 622.9355056678401, 142.9026395376727, 536.2654509921757, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2703290, 1323.1710195326605, 134.50651014262132, 302.31102753455997, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4670591, 1419.7534827279055, 201.11935502295088, 837.7448410290128, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4583917, 857.7502350095244, 143.15632107116775, 985.7253395492058, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9664062, 822.2137266353955, 58.98160386598685, 262.6874622234573, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9881253, 839.4532784618516, 132.80266402651546, 938.1806911671645, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7156983, 920.5247120169973, 180.37730055528579, 715.9276053648808, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8075242, 1368.133041003938, 161.84587929311786, 73.52319734293278, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2985860, 789.2658056479196, 191.85680969816875, 963.5645478284218, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8987501, 528.7830188333387, 160.0573734885946, 325.6072815230857, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8874703, 379.8857463859031, 26.293515004447233, 311.6592891394494, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2131977, 771.3037121356359, 199.7141971412149, 128.8561503768595, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5329213, 1462.9833831470005, 48.95102814831142, 17.249960204910984, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9322325, 1428.9294248605795, 153.92162756730394, 84.47270038397147, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5409094, 229.7299815797351, 255.93906317414843, 990.5452061119734, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1755781, 1083.9104872908968, 39.63425724429325, 112.25270363174889, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9832434, 725.9686029551949, 80.72420792923724, 196.64108209378628, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8052792, 544.4072975041736, 97.95875913258325, 399.8508638164642, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7900392, 399.2779551061603, 36.786562933234464, 416.6319746896475, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6888317, 678.4911684596402, 103.13294174903461, 907.9482894685427, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7053458, 1079.9930112002698, 292.0822333651997, 531.0485310113113, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6041293, 398.0544361662061, 260.85542878375446, 983.6894370834086, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8134809, 477.4648976955932, 290.845261949951, 875.0331819778836, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2072495, 1050.172643245058, 95.6565393380993, 592.2202326759123, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5971279, 523.3945633186722, 120.1996873792434, 208.9410277365995, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9919962, 240.33746519490703, 271.1859400921222, 878.0023402621588, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3121605, 1017.8844137216112, 276.32755511925313, 518.0085280235927, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4949826, 597.378072395755, 99.70322137060592, 53.99931094071475, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5580150, 1070.660598514091, 195.61254170834854, 449.57644779733585, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8253989, 1070.3129473318886, 231.1362791735283, 814.5614516795616, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3390205, 294.1259606189442, 284.19518791480556, 816.3981063054908, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2483041, 580.7284732471608, 292.2514574003273, 685.9384104530958, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1524858, 1135.132907969473, 35.71927342320227, 190.75754469426676, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9699953, 1167.5221019431976, 247.94843833311657, 961.0535730990333, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3661117, 1014.5223288082772, 44.3805159271383, 687.5474534447133, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5971829, 1148.357056725288, 193.41268607835988, 686.0609147882685, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5806385, 983.2958522519706, 44.8260557386768, 628.7496339420717, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6467091, 770.3927108035167, 182.8487797912041, 196.01580743571867, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1843192, 1377.1580323888177, 191.7509919526337, 742.2501533915461, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7959862, 1413.1596538615108, 65.77368340603763, 5.462723386970736, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8309206, 818.1328938707186, 41.750762716520825, 357.2842004451069, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7114736, 986.8685742297702, 72.72686214446293, 749.1064100189058, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6699803, 850.8772447659678, 160.88745025857438, 318.47328762030656, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7499285, 1147.9576461432862, 288.54899902420954, 394.939428151195, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1206917, 1256.1514463726605, 29.683234655230027, 839.3182733888583, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1457479, 1488.673037885116, 289.1451211849586, 359.4598585816229, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5269397, 803.8231556007258, 70.1353796893741, 67.36784468490985, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9640269, 824.3135353880568, 145.7112019649011, 316.3550802864555, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9255284, 714.9514896777679, 260.51523655052426, 345.0967717045529, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8451727, 1321.4592072706782, 72.79107129105257, 915.9619184449433, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9145110, 159.30078776840995, 59.22475040190876, 538.7905103359354, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8520231, 432.43932532494694, 215.58104052412256, 527.1647890045548, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2012242, 321.30818091699507, 210.91875766167536, 743.0850094292351, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2647804, 1476.0331990927243, 200.46891576212317, 734.108128082206, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6245167, 783.0946622143558, 266.0275916684703, 449.176456138175, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5879758, 402.75539832481076, 161.233371783323, 418.4698199613699, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7694599, 1494.9123500437706, 228.03877383023186, 656.6646269720901, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1135039, 881.4663172415629, 153.39256903014387, 800.0780567814609, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7334882, 1359.0829117267795, 164.2306330444819, 800.671001061158, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9708347, 1058.8432930166177, 250.84756183172124, 132.7407853487942, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1517795, 641.604676370388, 277.4912773016735, 189.258160951294, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2296446, 223.96703070316653, 200.47717950262938, 339.39704794516166, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7692745, 315.95497243300815, 36.746865082020165, 969.7862698948338, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6069348, 479.7974968967122, 285.8785030735, 776.5716525374929, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5696585, 505.51118818083313, 208.1871185149644, 454.94319030381337, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6689002, 642.4273034188744, 89.25211450717858, 935.1048708768172, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1038467, 134.42882391803394, 216.4708944784286, 798.4862415848763, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3497471, 558.9775244047801, 203.16667628463617, 431.27150797883394, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2669140, 477.94037751360645, 242.98912954798598, 481.11016273156406, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9145110, 1396.0207295870869, 164.39712691596665, 666.577483809443, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5475645, 588.2164746433879, 49.880475293490655, 693.0697926822081, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3103803, 462.7324921773016, 138.79541020534248, 171.05628592398136, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9335936, 1003.8159158447093, 41.34097395373746, 973.2332707203757, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5006477, 184.14494754800074, 51.80332853654465, 566.7595479961103, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2286413, 602.5051210793462, 147.56817733582312, 171.03604801300975, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6245165, 1026.063620813104, 47.95043304009858, 456.3591126425951, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1101579, 504.652648358984, 185.69828094925936, 246.9564940316381, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8816857, 566.8652705345663, 74.93103249801767, 10.930871044288914, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6110952, 284.5058442787632, 58.162041117634146, 109.61480634456055, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1412030, 1484.3042076206088, 236.22258350300615, 754.045032650723, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8694669, 85.81297503407373, 87.57235947754748, 414.3066144537265, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1692473, 844.3476229623434, 153.27619497860292, 864.1155060590974, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1457479, 886.7121542913075, 100.12897251092814, 917.2526141023291, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3762005, 78.6389089897764, 175.60486107638434, 275.71115712391014, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4176093, 1155.4190589594275, 281.73569710711087, 402.0337849483666, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3826667, 1497.1565721077359, 95.1504496484481, 99.97560007701645, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1659269, 151.07505017685588, 109.05667559565606, 44.186870572684334, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3680275, 509.6092866987178, 247.35857635270594, 221.72901703362268, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4500226, 1488.1855099040629, 82.69608535015604, 125.55231717545423, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8422986, 328.6256882630241, 162.29257913307382, 162.45674603624082, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9208483, 758.4742764787069, 95.09422403204735, 618.9328021951848, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5103904, 86.03181757447729, 51.33688209971933, 455.31402882716577, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6534543, 369.1375005962221, 174.00260739584266, 246.94952379782154, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1270298, 566.4776216158024, 135.35369739401756, 41.859571065743005, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4892071, 506.68156155162495, 195.88031397793384, 820.8948691164821, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7046539, 316.3283914700959, 199.96472756014174, 271.3224585604417, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7356489, 1459.9900084574138, 204.90485554833768, 573.4289462432097, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5866505, 203.4609918960363, 149.9070672406334, 866.4594182313813, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4553830, 293.4764870803979, 38.332095979977524, 328.38612976342586, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8584797, 894.4629706780819, 175.91462636827163, 153.9133705063368, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5903202, 1420.467688238919, 149.55442580754303, 356.9635896619804, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3581830, 1067.7543678721834, 192.5046226671802, 154.7412723627336, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4670591, 228.76025561929697, 10.526494631932806, 14.006520575341908, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9026524, 853.5344737941037, 250.35693569215866, 489.85548680453684, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7601412, 1025.3311645708977, 294.4664164101411, 699.7807131091414, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2421331, 783.7702161711471, 73.03002800671574, 505.7714040938722, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7694599, 839.9147084437934, 59.271138359288415, 738.1067069783735, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7094413, 583.4166796797748, 21.89144065348834, 800.6118479267421, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5702194, 486.3215678592598, 100.21413509420907, 584.4840871163774, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5693305, 1373.892702200853, 251.91115990259124, 128.63670029723028, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2669140, 1332.6597501945207, 288.2902765406752, 785.1511403221778, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8984689, 1051.2910497794078, 164.41804977407307, 759.4341649992868, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7429292, 699.6334709362881, 250.1956594730624, 928.8537008110372, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9590954, 1331.5875207271768, 293.1766004032198, 946.0392875922313, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4596328, 441.87291656680355, 82.26801271025191, 225.89278638955412, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2679012, 421.091749327925, 203.60600133267448, 802.6415701767556, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9486820, 837.5089878648746, 265.59669142888623, 986.4828656858061, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8844589, 1075.2478538049888, 167.3460761773872, 360.60007166202956, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1042213, 598.8450115643528, 15.531201455331818, 213.00210415006538, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2170941, 1086.1389388774837, 25.11404845095671, 942.6424282922894, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3265833, 1412.377609677483, 14.908870792958215, 294.64288373179227, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4851782, 466.4117604542175, 211.43328141778682, 803.5701651884959, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1038467, 691.8559332367449, 222.808996746723, 163.6109454732251, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2312134, 1331.7727627699485, 78.13592855769869, 197.47362513465072, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5275262, 516.9249044558594, 34.54970329651674, 456.7889041025087, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5886371, 689.5711294320685, 254.25610385840352, 557.4015910132907, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7892144, 941.391297717013, 229.65925804148986, 604.1152216629706, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5210250, 647.5994428020374, 98.92244125290613, 549.52633114945, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7356489, 876.2911764556264, 51.84594398950293, 913.6285675973071, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7081811, 939.3471732791701, 25.352297182708345, 327.48173422313107, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8872852, 491.07524276741276, 208.94554330427843, 644.2252907724104, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4604609, 427.8289283576796, 156.31938788072944, 321.84372453931974, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7560345, 894.3595046457089, 267.42747225070343, 443.94643142981494, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1457479, 337.91537752741846, 280.3739901892622, 20.139136840523598, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7889585, 912.4131975585027, 35.40652059958494, 612.87144383698, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5019368, 421.84868038163, 43.11014297895551, 584.9694913847061, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8762527, 675.5393691230809, 256.6152419155718, 723.1327041784201, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1412030, 551.8078007248897, 216.24769312994212, 625.2639776047951, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1804700, 1204.6062611284265, 122.63756530601954, 750.1788320045475, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7260850, 765.1898021501262, 253.05131567334797, 713.2504579465653, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6469149, 136.83628203210503, 40.04654068063773, 346.6136743934111, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6915235, 298.23865352235464, 264.31365156521025, 376.43577058817414, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4721216, 1380.9311877647244, 146.975660548675, 314.50623936873126, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4898816, 59.44097948328014, 12.533455183916432, 933.6774085852126, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3666156, 1321.0336826463279, 59.17343469422745, 236.87385859374933, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6702174, 418.9418096785631, 233.98847933123116, 181.89577488041564, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3550313, 1146.877842685012, 240.95993788132836, 542.2827752636705, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8739087, 1025.792233038345, 114.80192638000202, 980.3705264687153, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6630321, 1017.3404993398636, 21.95547975169319, 789.471256142849, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6808658, 454.9178505421574, 88.23766722014999, 566.9524906448768, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7088789, 596.2244288025074, 231.77861065396584, 73.39719040540471, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7391873, 1141.8514460684946, 24.23283975626286, 583.9159630931541, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1998290, 1389.2752129881387, 191.41976552634952, 11.354354696374912, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2367535, 908.3782912120805, 107.72974311645021, 780.996311466002, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2424526, 653.0416807327746, 251.8888519587198, 114.85959762731967, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6199516, 874.669589969328, 108.98237537629866, 492.67089749020954, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5202548, 370.9205587000304, 94.19800878697009, 295.09369220102576, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3786061, 1313.0591376810771, 269.7650528072295, 917.8396200049015, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1713486, 145.01424044548853, 84.2605925841399, 22.698711047134836, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1480683, 850.7034147407259, 112.3415719161034, 556.5073648286794, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7134385, 1360.9707526758477, 222.8707028744619, 961.8715260719922, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2012242, 1245.552740907124, 19.604194725441022, 633.7650554883344, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7161945, 1296.215033876843, 261.89714987709607, 301.831446548653, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1524858, 211.85345079221352, 242.98932111510777, 760.9705014476334, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4898816, 536.5589489785452, 82.17005876850385, 184.61449974169275, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7608158, 1324.2869815286792, 271.73738505380794, 507.75256778924484, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6269281, 1019.8178711259865, 232.31297256930287, 631.7276157092164, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6262969, 414.30044355238454, 89.36146926153187, 905.1698738882967, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6870977, 1142.6589673225208, 78.36585159424985, 381.02065935235896, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6360411, 664.6390141184778, 141.3840056877295, 774.1356118787537, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6469149, 1334.4637171045265, 204.14443522549948, 403.58256665750093, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8253989, 478.9474439420197, 157.3271360567519, 899.4402228942703, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1994437, 1357.9653105450113, 57.72130701880951, 5.01926088443827, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3051292, 321.9465243302153, 106.4299435016014, 817.9149178140236, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9048956, 1193.6609853118805, 47.679929537658715, 360.21139436494065, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3539659, 679.9279385742661, 134.63607425727105, 319.593741890964, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8114721, 299.49085643808684, 237.1089765448834, 103.19929821918605, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9487370, 377.4855631973668, 188.942861617286, 906.5948029927225, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6184143, 1136.586844447905, 273.1115014434324, 814.4562595471751, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4604609, 678.1707196577006, 22.827622584453508, 667.5499254213859, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6626888, 1474.6872729896638, 144.2735218395097, 282.5358358776431, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7555547, 127.10253887959179, 10.376197774260206, 223.82466388772627, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7889585, 259.0598746091618, 280.00593987810663, 476.3845736153932, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9832434, 1204.676768755451, 229.3237877134299, 261.0738420844879, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2168054, 893.7502475551275, 210.12124203561183, 573.7930733973251, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5771829, 152.53194644157873, 283.2963325260992, 126.08696857667367, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3969653, 974.4407108382185, 91.62539552049097, 442.40691776266726, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6691954, 695.6764659737582, 218.4724406236367, 551.4766558472382, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1754900, 1296.2917725948325, 10.930796467958562, 571.7659216682916, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2195627, 425.70078570262456, 105.36856516584093, 410.3883502230434, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9459645, 1298.5356457380003, 111.16150353297198, 692.2696498461512, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2502753, 900.091823398536, 295.16949431815954, 307.63280594941887, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4826980, 1192.794220740104, 266.57731423593117, 937.7516706861894, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5661420, 268.47170988660406, 248.64853384519554, 0.8139175023655909, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6735769, 1461.677185041934, 283.061139090227, 870.6485840571264, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9795641, 132.92480959880442, 234.93785141749302, 715.1061158772309, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1310691, 869.9708457067502, 223.43845464893684, 968.3966308918599, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3874952, 251.15988279480348, 38.127786183793845, 137.77329926652826, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7141967, 1330.5884998873298, 38.778784298260426, 342.4509655077844, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3646918, 951.2925311041016, 260.89057355100186, 432.90742774468083, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9902862, 830.1921772806028, 83.12671151844525, 499.6454135730055, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1157464, 113.62702361147362, 53.54330522865378, 640.2537636401107, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2631151, 1466.8070918764306, 235.98866038052606, 311.19069429175914, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7351571, 1378.8238200810567, 215.61907168279336, 218.8459619777049, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1890774, 1023.8517186336946, 287.6498746134865, 693.5898215901543, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1412030, 1316.1029898085144, 194.25561499817886, 488.872861380979, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3661117, 727.0713164111525, 32.50149644572048, 154.20836911330093, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2141035, 283.61013802708817, 61.62080337781483, 956.49501693492, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1573899, 794.690185290503, 238.15830697286307, 193.2186649328238, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9479476, 1453.7552383064613, 86.30679774231969, 217.48388098144255, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9874932, 1458.5904649755737, 30.391231004690685, 742.1658484052629, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7432356, 915.3047104062216, 113.90419419321493, 241.05954545193777, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6963997, 1344.7871799544216, 145.50144026270803, 29.807609852229298, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2612430, 962.2571351785623, 168.80178946878198, 534.7710189793772, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7022323, 1444.8169091862205, 185.89951931804814, 387.57810475573365, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3539659, 1418.8550056507179, 194.4406371693889, 387.3082882096289, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4856735, 1013.552495708113, 258.75939576593044, 467.0681714179413, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6613267, 1474.3082093903731, 31.70120322090234, 38.543953367210506, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5817875, 216.7578606263782, 139.53981191849914, 109.79588021469966, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7429292, 243.2605953182393, 191.19930129414664, 340.75231360401705, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6469782, 802.8891927857502, 155.20025169129943, 67.5324167357475, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8627833, 1051.1680454562352, 35.06384400313878, 679.7948095822098, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2085661, 1036.763840991206, 234.61486665570493, 794.07221725964, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5971829, 235.6461666887905, 71.36539122066532, 60.48413369205152, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3539659, 865.9979902396525, 295.2674645186711, 494.9545356107823, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9499483, 499.9653902145933, 292.66896979372086, 546.8442688714872, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1181731, 1095.3779396717002, 217.50466740642196, 512.0911994355464, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3786061, 323.1060453974861, 277.20971481227673, 653.4936415589852, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8902517, 432.4071427698684, 128.92424423059578, 128.01491406837386, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4421982, 1226.955006994174, 38.199635233639974, 46.7908104422996, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3539659, 987.2288193571312, 176.83765424699828, 324.5750382479743, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8373583, 1392.6249954068346, 235.87369518080803, 847.9786297368485, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8984689, 257.9444216122072, 90.69563707078274, 741.0192145447825, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1994437, 689.5785866415507, 153.90272872212904, 831.718895527234, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5269397, 1476.1320727828818, 178.90247087526896, 524.2263169705993, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6339460, 722.959183404991, 273.9442995849188, 157.93933825848717, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8927475, 1387.7974732196442, 96.10192615494466, 617.5401224213508, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3680275, 1497.919380008078, 81.02916444846589, 262.7940898248963, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6553630, 554.4215884448337, 133.99331115810725, 60.317924329566175, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7562974, 1483.0876377370087, 86.61461073776361, 825.2887883485766, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6095097, 865.7748848446295, 52.20724015410015, 527.1009427810641, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2324166, 724.4411279883051, 225.15019803457935, 798.4948745859122, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8067077, 203.6268569683481, 259.95995627465936, 660.9563500978167, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6955287, 1180.490539615366, 212.5702514286972, 815.6400970597907, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5275262, 1388.754914035053, 299.54231332480884, 362.9708271850086, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1181731, 993.9130398906964, 96.80542514925554, 698.7556776505107, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9684562, 275.6050122153258, 213.62422871985058, 561.2046537374265, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3128156, 814.4426767615564, 32.003009026301925, 480.3015657572884, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4657990, 349.62690336826387, 261.5772945568134, 510.88355344317347, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6955287, 299.46220087107736, 203.13690488251717, 118.38454264286769, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6825296, 971.0654973936574, 157.16865786430614, 122.69838494245067, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9760257, 1477.6974314142194, 120.4401787705737, 952.633472493465, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6259596, 1312.0917504627514, 173.63539388932492, 161.85796353565152, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9986693, 585.3569484844163, 89.42080007031126, 256.5944764622861, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9055082, 931.3851276152959, 41.298005431607436, 183.75836145637382, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9377006, 298.5948733149437, 120.08760538148609, 924.0261705582857, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4567102, 76.72229162581635, 205.2581636704546, 521.6729396235197, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6657278, 1002.4656466036411, 91.85511415784428, 467.7637288130355, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8190843, 327.9858849578765, 115.63603464339215, 710.2249752025925, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5958328, 1307.5783367752038, 273.7457066265344, 145.23592927558505, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9724993, 1149.8149478477756, 72.5270423073459, 867.6781402066041, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6703771, 1450.3210303488338, 25.28274451362259, 969.1064531456486, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2963908, 124.90715936631115, 241.6282927211888, 149.83343561927143, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2807435, 209.04233369923938, 49.45396595756608, 767.5293412093139, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5999640, 1145.4242069916488, 91.79841421709295, 72.20421393246524, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5947060, 354.10925526005565, 73.78947444662253, 84.23797355408202, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2669140, 998.1595446328756, 62.857862581553036, 492.17822710512905, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5298018, 584.4967502278139, 187.35495565721766, 699.0045659927696, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9906646, 718.1400510435942, 129.75243161890228, 276.076457952556, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9210714, 385.00912483400447, 104.90970704472923, 287.4898327253065, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4310086, 313.7376228938379, 151.40054653357043, 26.680369174316265, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3355085, 267.92715130764384, 174.47452139199325, 502.5879809834453, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8621886, 903.0867649215995, 56.830217776312296, 960.3410369003401, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9322325, 288.7167409555666, 43.78734856706569, 470.91022683244256, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5445992, 1257.3116876314498, 183.9114964209276, 763.0579598636807, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5219387, 1424.6204577088822, 119.79047943387148, 691.6799298691745, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1857595, 985.9246821204526, 204.0422098033842, 390.349731767056, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9132284, 861.9838359717535, 256.44939678149797, 747.6946744380192, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1751164, 678.6369543815714, 241.08164706112285, 628.1876851548146, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2815455, 1062.4862486021775, 44.999387172535016, 332.3419554956698, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7287325, 855.3051884460576, 231.89611997041152, 241.49166489781905, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1449181, 265.109813015956, 59.52365373733544, 123.56399640402759, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5202548, 381.30961757362286, 213.2217969820728, 157.3230945164219, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2168054, 528.2172592978936, 47.22481280356923, 509.1018225806716, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8439078, 1237.3868968821196, 52.27255308000911, 717.4789668400701, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5410574, 920.1193489928523, 90.44365083008286, 892.0434725807222, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2768508, 1091.9166641563959, 214.78443315960135, 176.67756593937767, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8781174, 246.1063205705138, 105.33432933068987, 196.66381285446423, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9145875, 1480.6260662819243, 177.53457300943273, 783.1521734702314, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9960891, 878.4557650026965, 34.932094466730575, 799.8621267134896, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6955287, 1406.3936907232874, 205.46118483279702, 757.5025878604836, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6175408, 712.0464944980589, 191.35082680615164, 641.9203046775169, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1449181, 270.41701758709644, 203.09464603600225, 500.88195871025766, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3171116, 458.06373676189475, 289.14467129203337, 538.7143320704155, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3769666, 879.3951637969071, 159.36322553962054, 583.7229905179968, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9462932, 1267.3845521400283, 73.30440440837862, 457.42596616371725, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5269397, 219.22293765497713, 184.38427265713696, 399.69024423506806, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9463253, 957.6396227587513, 199.3156198474315, 283.61304022957756, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7401776, 124.51364507256535, 15.741794295291225, 424.14863322219463, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4368669, 1325.703871153513, 43.60094792184629, 521.8541099202192, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4029219, 603.2459919855316, 127.36882250926762, 734.4572791476716, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5964827, 690.3837542335008, 276.67281352502545, 414.4151934452701, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5401975, 935.972624906256, 110.25309242632929, 161.80560961746238, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4401770, 244.77164755667513, 106.98397835955913, 559.3900278255654, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3198733, 270.57544553922617, 95.87023963009918, 657.4470156232167, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3497471, 900.9493611324891, 63.18416482172816, 226.99083067779958, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2852101, 1393.869585723675, 127.08623226684294, 113.29563219415029, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7543753, 213.45075826567538, 266.44311098469234, 272.4616326200601, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1044163, 301.25621186858325, 260.2430494277244, 638.5684617893535, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3286920, 1393.623755224019, 182.2611721767764, 296.1996810482641, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2722684, 378.95722629231545, 228.67131021594557, 52.07536651439115, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2878885, 192.11963858444264, 120.3276072269081, 753.676443060667, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5138399, 532.3887820938951, 270.4738389613633, 448.51206372704365, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9708347, 646.205342659327, 212.15720760436523, 935.626186048365, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7957211, 549.8047141394725, 207.90020031522917, 917.4515379104465, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2557399, 953.6292779696687, 86.88339411544635, 621.9879827021599, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3968576, 777.8054171042636, 187.87733934389888, 222.61799466827236, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7318399, 1059.4041874312938, 13.586174927611257, 343.7512224039503, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8465121, 648.3349636668667, 107.52496420722326, 550.5832552575107, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6691954, 1315.7274825013849, 89.36671662236337, 701.0047587773114, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1751164, 165.49240921182113, 81.98804014310558, 614.8301119973663, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8694669, 156.28148719417948, 222.89811315577998, 847.2098149137989, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2421331, 928.0335902275848, 188.0825438327626, 364.7816148283196, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8190843, 1121.7870862814696, 51.71819805428918, 33.90250996126887, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4214059, 1257.3094542561976, 157.73359790407068, 871.9657186154695, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6657278, 667.4418350724409, 56.43853043201026, 319.74471636835455, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3616426, 374.9883306864522, 45.89834535015238, 736.2656034727036, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9868814, 1476.4955769734827, 30.717083376537985, 989.01255469941, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9684562, 539.6295194244885, 140.67913084098865, 669.7006751654427, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2852101, 107.59426564042633, 23.14682685579094, 159.02323303892018, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7567598, 1042.1707342037625, 139.3955525720693, 931.7630382785109, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9255284, 523.4057356387182, 76.97780573244873, 581.9561572907686, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1335137, 670.3028966202764, 79.4698105338912, 893.3058792881131, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6396860, 1379.2699015994976, 23.17523401464578, 754.3009184393673, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7798583, 772.6349665260259, 71.82286868745683, 480.3342976664572, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6693763, 873.9979740957988, 285.6499421431445, 998.16299610218, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4652848, 859.9098478416289, 100.95226362110303, 477.40994197646233, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2214061, 250.05727374316632, 268.56361551712325, 832.278155171226, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8801042, 1125.0656626038578, 25.218679417024475, 407.47423663794115, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4582457, 284.68195733782045, 242.48192532597125, 809.3732299624667, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8874703, 495.1153461686012, 263.70202208152944, 877.5599624128942, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9335458, 1220.992024269162, 22.765241897835583, 787.7194711018668, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6453519, 409.5917562257564, 100.98106408636977, 327.8952392178982, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1244248, 1031.7515356527779, 171.3460796539226, 638.8086480835128, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3724958, 1384.0716867040537, 110.17264212786763, 164.8209850473763, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5639649, 527.475038175452, 211.0050916917666, 375.08257667990654, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3421120, 1201.470486263279, 176.15016928120497, 36.57690233617827, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1736851, 1446.7481795911583, 180.69242195930886, 581.6599552260005, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2967307, 369.5152440496443, 277.12975563039356, 456.67949338256363, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2302673, 318.46663550745393, 257.0474528431462, 505.5796680895398, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4793323, 637.8622305655496, 261.1832299275229, 229.61513306951775, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2296446, 1281.347563972604, 193.8184609601726, 796.9766408072379, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6906289, 207.8151870602297, 129.81695260609587, 987.0471775039919, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3758003, 728.7641408454795, 168.64752867767388, 563.1991873188936, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1434255, 277.7502705588304, 193.8373870279798, 545.2116863482137, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7749137, 267.93813617972364, 123.30889702199983, 784.9880740830713, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5886371, 750.2437863564668, 281.78601640774843, 183.58008063676257, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9877172, 525.0057667783661, 249.20787981882188, 219.3284094881972, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5784012, 989.780269102103, 175.19757067769734, 19.53002379048241, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6906289, 1025.602380820141, 215.38698898270374, 669.6770175442791, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2768508, 1499.322606465732, 23.37821342166627, 184.98612446066886, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5310770, 1150.189534964612, 225.930336598089, 3.517187068001082, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7429292, 776.1078753712776, 82.17054850340553, 329.2506382752224, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4191703, 1463.624503395585, 225.96895153970587, 966.1860838536702, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7103920, 719.9382035183921, 230.0950288083315, 117.4537360818414, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5469015, 182.76590740471804, 191.20332753232992, 278.04258649991607, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7094413, 1136.3417341027277, 16.990232045081022, 662.925974138821, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8795324, 98.42363954575511, 233.9102975232683, 445.9197431348572, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9208483, 1052.2322961410964, 234.18111803935005, 267.4619098593312, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2822419, 855.1445591966452, 146.61445785533078, 689.1890814986863, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1457479, 987.0514795741813, 126.67580624628806, 338.69296093820935, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9210714, 1253.2858278746749, 11.198448281290913, 642.4720349232756, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9487370, 768.4632425081946, 95.03386097958857, 854.9083335880856, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3375890, 1406.9704093478729, 24.260249434957345, 7.949929818107826, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9459645, 980.6173378277792, 165.31585599821753, 578.787323452458, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3825806, 638.2911507795056, 83.28240402119327, 248.57384182862785, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1588453, 1220.9981180978245, 275.4630347424782, 634.9811090613873, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8984689, 1119.9576014994643, 216.16256298685025, 753.013549344997, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6125173, 1394.527404483931, 44.41120836707027, 94.24951647637802, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5541486, 851.0197278418422, 125.78910852708242, 123.13331436845354, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2186547, 97.4543770132797, 142.2062652512439, 533.6778578496076, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8439078, 1211.5399767314293, 190.00419342085505, 204.5629384972708, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1169160, 1264.1498242109699, 115.64587147047042, 149.51794111090865, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4511232, 289.03493308889125, 98.2543036315622, 443.2554942378424, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1825710, 1306.1789575763746, 55.66381780393718, 403.6528599981699, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6127509, 937.0853337789383, 135.3233975438178, 748.6843343224319, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6223349, 868.1062543621958, 46.2505414276395, 424.39979284369366, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2198668, 711.8516008445467, 226.74280262840296, 354.2620211553049, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9097385, 984.7009945193232, 181.99863674443762, 777.7764795495945, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6094456, 358.9791645307954, 20.154470753198794, 984.6524859775834, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7088789, 1247.68305994834, 93.44950477152027, 474.1853607346057, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8500256, 1156.5219880086345, 223.4323567230754, 254.41832631657425, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7351571, 901.1666072953819, 68.56295213307544, 994.857173145599, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2367535, 1382.9454006089904, 63.846802670659216, 178.3911896203887, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2246571, 186.47646475800778, 129.67832493810062, 815.4187357371692, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4238229, 1348.3220148208197, 177.57896030101796, 301.45858020173154, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5935218, 934.5956046991803, 251.02673748570675, 809.6349379070773, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2662848, 310.67184112470574, 233.66260660092058, 841.736761595975, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6906289, 992.4915895228245, 103.61053679475526, 337.468853335566, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1555787, 167.11589154338657, 28.835085656793428, 819.5398503368008, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7889585, 1415.780258421073, 26.241627788527893, 675.7844469938832, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3061670, 1140.6167662294342, 43.30405503013425, 152.9596269936202, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1480683, 942.2217022724535, 118.33696991848795, 364.00299454828564, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2336463, 1142.9979781525394, 53.773207041280095, 492.932976041364, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5330427, 686.9452479279673, 275.17690908325716, 563.5742728374233, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3285360, 840.2727285967335, 88.17592670759232, 991.0084264402998, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2099348, 1306.7667992020708, 57.20634572192056, 580.3364386993571, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2159427, 417.4825330373584, 102.73336309295391, 677.4313228946672, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6655618, 910.5499615951156, 134.8520821924859, 644.7471220150461, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5702194, 837.1068242520115, 291.11726351598764, 136.65611890308503, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2534611, 216.72546872561838, 84.75202568064668, 776.5316945813119, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8217405, 1055.492958557664, 255.38389644143385, 527.437590273535, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9766661, 937.2754014017873, 104.81998978005353, 204.93887462768933, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5268361, 1469.1731322112062, 253.41909077525972, 699.4353041071605, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5936146, 201.6544117368796, 148.01941470338807, 376.6400416532305, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2181614, 99.73057666162426, 27.802558666460236, 169.9102437798432, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4949826, 872.3533244891526, 135.8987616199966, 978.1736398263295, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2246571, 638.3483837608873, 46.82327188947339, 589.1280689727377, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9208483, 989.5388849170096, 168.35648824934935, 736.8533849666526, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8739087, 764.4493406802893, 56.06256727595574, 962.3733405174781, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8451727, 853.820263515621, 38.97544212734745, 510.4296504452905, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1101579, 786.3175812794825, 164.7901093692943, 701.3998244327308, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9924453, 574.3762257273748, 20.393486563952916, 826.2501280354796, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6341180, 603.171964119041, 57.063601633061765, 294.5422840429944, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8927475, 478.7484889837435, 203.03273285036695, 861.1467046712078, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3347540, 1420.9128159971726, 15.272528286756764, 413.366953333281, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5445992, 979.687672201923, 278.47793789579157, 946.1597414925018, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2399370, 808.5067138669576, 159.41106202416998, 636.7987885306401, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3853935, 1241.4268158463794, 242.57716851850395, 200.22822741672408, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7466716, 1081.650737681029, 26.55081747082752, 312.8548055363579, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1916658, 813.7833604944365, 18.065821446575896, 487.4812160530383, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3347540, 66.92639579809199, 73.32751290794671, 749.2604650759973, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6263819, 423.73087708095994, 42.171161276637314, 798.6360610215163, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1969273, 440.1426590118354, 167.16805607191293, 718.0371990477433, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7653087, 848.0730746295487, 280.6255803564954, 266.66168489231643, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4902105, 532.9022022585032, 24.322640712097837, 665.6569892771694, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4434994, 1058.5941880478451, 44.208493881948584, 373.1068741926327, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3438276, 193.3925608836984, 131.30711818703077, 490.20733772127335, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6236290, 1498.7368465087698, 181.70811909172505, 735.4918290379406, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9026524, 1098.3543374812039, 19.812144896856825, 275.62075402544207, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7653087, 919.0028792519292, 113.91730514330283, 430.00896295332325, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2083767, 1455.4574685183584, 141.54312700236923, 75.869053373393, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3421120, 279.20138113336907, 47.67870716210237, 282.20299722800655, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5580150, 487.94472057192405, 295.6324147612079, 668.9953593965588, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4622754, 628.3785275468016, 22.41399365051759, 956.9354042623181, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9078325, 374.32276020236975, 67.84437353513448, 976.4379979007475, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5756336, 1013.781018735271, 212.0975651962927, 775.1320886398834, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9842460, 1458.5429675565551, 267.5455872319905, 566.5480496920103, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6945580, 173.72334672722977, 280.0523018914496, 746.6336423500024, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8134809, 736.5752495543871, 173.33648267752696, 504.2579975527897, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9724993, 330.26618550070765, 125.53803370442749, 156.81682043248935, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6582820, 821.3950863959928, 242.28807136888005, 932.4378380958391, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6199516, 258.43989153877783, 252.00628265314356, 665.2389992954767, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1900253, 1331.276632576556, 253.42201693250016, 681.9607778213524, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5722954, 311.7154280058357, 61.77869096550077, 226.61835458090783, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2878885, 174.86003430834666, 95.36295964798747, 952.7173799964395, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3887380, 1157.0380390359078, 84.78885481088125, 579.6470281845217, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5006477, 696.9973218003803, 83.8899128864794, 324.67799037621427, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9902862, 456.9672024476475, 52.74506925283852, 58.803667985955045, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4200489, 636.5213011837933, 88.58022542300432, 709.4388418118473, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9842460, 885.2316621483103, 11.351960050998013, 785.4796916860683, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4368669, 1358.1772830811015, 82.1331252955777, 32.84884310608616, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7439334, 929.6254961593374, 254.09034209731863, 516.3133130303403, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8673675, 1445.2256612413535, 261.72496564498283, 157.28412569431927, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6633232, 635.11776720016, 211.17273572805195, 640.5348082816346, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9487370, 1395.6326751540853, 37.06827631377045, 957.4429239840125, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4214059, 850.4518964051889, 109.18331026784462, 176.19634246109328, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4433754, 63.86388970529916, 172.55661839967777, 790.8883061852206, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3678154, 1024.0514836354582, 170.34378426083353, 987.5642553987628, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4401770, 58.76691474202687, 168.97757778063755, 900.8463093234308, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3786061, 63.225672225820745, 131.39414680362495, 568.2416265563583, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6512683, 745.0299701706136, 200.16475426982342, 85.64833120287341, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2212453, 886.0868632055868, 117.25246546428588, 106.71859578013199, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3231709, 176.51679759004128, 194.5176272015615, 240.24019216954895, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8369683, 555.3686938528218, 122.57495077713463, 967.3260202551604, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3524053, 894.0400214433881, 172.02956798766215, 531.6066848834379, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6223349, 1379.0826854485585, 28.902077170941656, 19.61984693931862, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2679012, 1382.7844477946967, 288.98103808323077, 280.0531102931568, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5103904, 748.7644242875922, 256.97826586663473, 718.1708477632743, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1649702, 275.9323423525507, 109.45976517574073, 361.20043480520394, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5279936, 1166.1643940956226, 91.01915017127298, 46.362235605257204, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7845262, 544.0045011142402, 16.179999300382924, 960.1375725977628, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3473229, 1428.941873441749, 246.2503253590949, 896.0787321744187, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5958328, 832.6364828812831, 98.47045081852666, 650.7639329498987, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2967307, 1233.4619736103002, 115.64789310747241, 161.93514276543985, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3869519, 657.345178076113, 167.9362466982745, 676.3752920509276, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4349134, 1202.8635413924312, 179.89977715001768, 623.263456533464, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9703863, 372.1058529374137, 75.56593879696801, 197.57218186390412, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9479782, 153.81254695865786, 275.0910835994348, 930.4581236086142, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8965125, 1407.5868254972802, 97.59545599012915, 515.5830267853313, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3422925, 712.2783355929154, 75.43252642129718, 127.35153520837017, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9499483, 68.69337025429394, 183.61932518729952, 496.69110084834836, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3616426, 1374.3056584374904, 286.65817816607836, 8.785047986968554, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2284690, 170.70779059352088, 23.348333811417746, 150.54567781523164, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6933237, 1304.7669288144525, 118.54145763141943, 183.42507651000895, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5538194, 721.8317732236308, 278.27059504831004, 827.3856889689995, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1028996, 1442.94800250425, 258.7812561804044, 833.16337430145, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2246571, 1210.802192071805, 13.368529425360691, 490.55218161638794, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9842262, 1271.908439687866, 217.68154079531593, 705.8294950997729, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1738543, 931.3053598073311, 84.40598269628703, 865.2602508337457, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3777552, 240.96238337979128, 246.4692783393, 429.73318573866146, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9147317, 574.1606026145129, 247.77694717309106, 199.5128173641657, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4313034, 253.61811943244524, 208.79775756765116, 831.1355166384114, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9348599, 892.6078447173671, 267.80455441498043, 546.9774720764141, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9868814, 1199.468011475451, 143.26146859236738, 66.6086397588026, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3473229, 328.05351045282794, 66.6957346622609, 792.5955906672349, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6977253, 252.77449129483628, 24.296006078741563, 276.74420400070164, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2595253, 237.45550355197855, 231.9158840868114, 183.07403616465035, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4310086, 802.0874762100535, 10.20596212437553, 416.1801257306669, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9524679, 986.3761841812293, 198.85659363322554, 271.50271566512805, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2569699, 216.58763777491785, 20.928595490935646, 114.051825285729, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2083767, 515.2049619723775, 228.0496433310579, 995.7268141095194, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5661420, 1080.9598135615895, 142.26804370036578, 332.04225995021517, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6170376, 1307.294649162137, 246.4860707542662, 783.4710534130719, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3198733, 971.6668811543736, 61.213360991426406, 192.9325145536126, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3779320, 722.0110167250297, 90.92275612905625, 113.6512129422782, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7010620, 176.10912720994318, 194.96646771119455, 388.2715383056062, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7692745, 1450.2690612941835, 51.409614409365574, 357.2050150390971, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4553830, 414.1461958649681, 70.08442640209496, 634.4266154923112, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5407603, 411.59857640585994, 122.14824522589544, 902.6746608063287, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1021823, 1377.8295650966222, 42.64084440831473, 632.15105676664, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2745872, 612.1896537704106, 266.95893433683017, 752.8462077478879, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4327126, 210.1915387794389, 17.849459304947686, 722.2796406225773, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1888843, 347.4056277358154, 91.46967463928773, 68.47946614919908, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2568798, 291.18296145713157, 217.7992335730409, 454.88841505711275, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2977968, 931.1693038146096, 155.13140764285333, 836.413731826659, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2195627, 974.2392591984083, 37.335686381375254, 966.8115272896168, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3388287, 1259.858240836052, 54.23961218893637, 912.8643676622156, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3589348, 559.4300826105647, 237.90972303042437, 874.464858336712, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8465121, 59.062990864472724, 34.49311687696661, 606.4140781579614, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4029219, 1304.9011846402736, 58.139969213248875, 801.51672889812, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9078325, 558.0710288729198, 185.44109625527472, 893.6350479460538, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9898043, 1483.236605387042, 171.84774052952446, 622.6042933716802, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5125041, 1333.8336026011175, 76.69667287422051, 147.42696745201866, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1135039, 403.59417058010536, 250.46518655567218, 797.3935644642099, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5407603, 56.925353343560474, 177.41746997131338, 395.4639718395636, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7260850, 1046.3811861560857, 229.75338638693228, 374.403031691974, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7802476, 1116.7448858380383, 138.45308536291003, 694.5310137481822, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4744728, 531.9351221882316, 85.93167527525937, 687.5151038996141, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3193431, 918.2380632646904, 111.18620102515311, 572.9477437698868, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3990742, 460.10885133286536, 143.66810943185314, 942.8161581020644, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3316271, 826.895894346602, 34.41339465992034, 654.6473164242642, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5271649, 1048.4358988276565, 245.44843231647607, 554.5213676849106, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2569699, 1302.877992513594, 103.40312473803903, 756.4349699259628, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8439078, 1078.946248831295, 163.41374566261126, 721.7020042177753, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8724594, 1466.6650247575924, 202.07477159603678, 887.613252897542, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8114721, 486.7260092041137, 281.6829960700038, 493.9362258236533, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3054445, 833.6376890322496, 106.75708501179197, 283.23652069849237, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7694696, 696.2149376643665, 226.70707793245967, 630.675030967983, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6190514, 397.3623851051318, 33.09814643552781, 782.4051262582797, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7944380, 189.30956780226268, 280.7602863226663, 312.78839812313896, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5122462, 1456.3660490948052, 128.40834943428993, 413.12094929144314, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2421331, 582.1240228219368, 295.38488552771673, 27.350930315341415, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5939905, 207.0551447720761, 169.04181646730308, 950.3911036637019, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8755306, 642.2193714321264, 224.24574917618352, 531.9598211553513, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5189502, 252.77697387012253, 37.80903412074056, 198.80185117789807, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8566179, 1185.284404771218, 124.94626231319894, 419.18488394051576, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7466716, 904.2273614046833, 289.0192681496189, 541.483407593265, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4373569, 1438.7582619521709, 47.81514429691853, 420.42271600841997, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2105512, 365.28100063364286, 175.92394145105152, 196.8661430265899, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6095097, 980.1232614212742, 86.414485562979, 910.21388380566, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7034456, 365.7956465159839, 25.116182152840963, 137.72054047922688, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1642104, 675.7681500664769, 281.3442749928921, 54.30650487755129, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6094456, 1324.377854114923, 27.737886620667705, 536.7988119383291, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4902105, 539.0377323812077, 193.77168027079068, 420.04485340601695, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6000020, 1489.05307681904, 39.56614174876627, 914.2656259524513, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1751164, 1148.0121062261942, 10.221618169308085, 947.1136880987079, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2662848, 799.4012502571361, 217.69489945618096, 97.11572137764168, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9211065, 612.0482271700054, 83.67154561157062, 530.4319360588781, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5458199, 1477.8237941779817, 125.11816812444185, 205.42068690611316, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7318399, 478.34261413409143, 295.3845185758581, 587.756704667062, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3062963, 988.4324424289215, 40.05250078160962, 76.12871130729614, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5900193, 275.6807454994755, 98.42046974168005, 892.92917357897, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8585544, 518.4824561944188, 29.869667441853867, 574.8517302545447, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3128156, 1474.5223872576737, 243.17788637143735, 737.880643095308, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8373583, 877.8207756012691, 174.04691219820398, 125.11486385324899, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9877172, 965.2024252658209, 163.92019808698706, 418.3605158420769, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1099358, 1291.4398678848986, 65.19496911052875, 946.4014041444143, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2881663, 148.8164861867732, 270.4496149272464, 14.093007773152921, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2324166, 994.5498560136601, 171.36684307252096, 70.38898143546967, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3871219, 1119.8754946044821, 290.3782102017474, 799.5295152097726, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2257874, 257.5479782590226, 79.09145230383568, 403.2547371911682, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3647543, 1199.6180493386178, 214.5553744250867, 623.2104244086776, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1434255, 210.36536243783095, 277.03118518921144, 58.689583739479744, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5210250, 1432.6533725853126, 81.29940863650619, 290.3875898100198, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9759126, 448.69078133657644, 208.36105325925348, 268.5995404344185, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8153105, 634.5473265570079, 111.05750606838143, 447.5941182392724, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5241838, 500.20542465731546, 58.99502316346675, 345.1085038628471, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4704526, 1353.6423599790432, 199.82521094592772, 414.97718381667505, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9464600, 1073.9006531613654, 138.75201864534407, 56.959302446782715, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5947060, 1083.1584904693539, 100.45996560979884, 658.167446497386, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4708008, 458.88435262004697, 241.21374399689026, 335.7329403813096, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6809990, 589.5917734024666, 134.44995975548315, 876.9945772143269, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3276037, 118.61429447307528, 139.21410022460327, 967.7523536511001, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8984689, 1340.3260116993629, 170.4052305467112, 909.4381575456969, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6263819, 429.40465991441226, 68.909505461756, 188.20826197878526, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1547953, 944.7641011213293, 165.8878874605862, 636.8924817156986, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3034891, 264.98734943373904, 76.19316411705344, 832.8006326261706, 'economy', 'EUR');

-- =========== skymill.ratings (generic) ==========

DROP TABLE IF EXISTS ratings;

CREATE TABLE ratings (
  id INT NOT NULL,
  passenger_id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  rating INT NOT NULL,
  rating_comment VARCHAR(255) NOT NULL,
  rated_at DATE NOT NULL
);

INSERT INTO ratings VALUES (6051442, 8007092, 1130086, 3, 'Too voice add Democrat body. Change their will which.
Become even entire everybody majority dinner. Guy five station might.', '2026-01-31');
INSERT INTO ratings VALUES (5280852, 8007092, 4207100, 5, 'Congress school scene free. Thank civil by. War hear point when network wall health health.', '2026-01-16');
INSERT INTO ratings VALUES (6096444, 9589690, 5905521, 2, 'For teacher option girl blue decade instead entire. Price main treatment star player card.', '2026-01-20');
INSERT INTO ratings VALUES (8119891, 4449992, 5324206, 4, 'Benefit site state treat. Simple PM line consider specific accept study. Whom south think.
We team cost garden office world information.', '2026-01-02');
INSERT INTO ratings VALUES (1501054, 6856666, 6174941, 1, 'Gun race employee debate something deal opportunity. Only local ok detail space.
National fish behind mind billion ago. Tell chair serve have really. Dinner computer dinner alone special method act.', '2026-02-08');
INSERT INTO ratings VALUES (9876551, 1301864, 9112577, 2, 'Manager reflect figure key. Treat college firm although worry know yet almost. Office mean people evidence so.
Pattern manage computer well. Natural best machine most particularly set in.', '2026-01-26');
INSERT INTO ratings VALUES (2278954, 6900430, 7424866, 2, 'Beyond future likely agency matter same.
Republican feeling affect discussion appear. Catch during last rather too black. Whether central source run audience.', '2026-01-24');
INSERT INTO ratings VALUES (7864481, 4602313, 1852406, 3, 'Catch fact center check someone guess. Prove reduce most space. Maintain family people pay time fight occur.
Machine audience through determine action create. Region mouth under key.', '2026-02-13');
INSERT INTO ratings VALUES (7955585, 1933922, 7661844, 2, 'Then stop reality morning should available plan final. We crime consumer mouth. Car interest western often participant generation mention like. During until hear challenge middle trade.', '2026-01-06');
INSERT INTO ratings VALUES (2295699, 5040077, 4403914, 5, 'Until close own popular strategy return ask. Whether high training whole none.
Son television he party.
Fire medical add Mr seat. Able seven understand although red gas likely.', '2026-01-29');
INSERT INTO ratings VALUES (7515321, 9771245, 9746131, 4, 'Long site recently reveal. Military well job cultural develop half country chair.
About difficult population network.', '2026-01-27');
INSERT INTO ratings VALUES (9283856, 6925126, 5830396, 2, 'Good hope leader one class. According police another act of hotel. Bring show occur out you thousand.
Production leader heavy agree. Bit just base reduce person.', '2026-02-28');
INSERT INTO ratings VALUES (5663284, 1302610, 4843327, 1, 'Friend anyone drug important base so. Thousand assume opportunity beat imagine. Occur dream hour.
Beyond beat rate toward study. Republican side moment here address. Strong player red continue run.', '2026-01-04');
INSERT INTO ratings VALUES (3491683, 8521215, 5263438, 5, 'Move everyone question true pick. Reality child camera often past present.
Become style where later. Eight choose conference win tree sing they school.
Choice father spring. Way kid thus.', '2026-01-04');
INSERT INTO ratings VALUES (8099511, 4581167, 5086888, 2, 'Media learn sport while produce court.
General difference nation reveal size. Worry person down dinner adult. Region tend federal staff.
Rule town admit able health. Minute health rock weight.', '2026-02-23');
INSERT INTO ratings VALUES (6912079, 7943958, 6293275, 2, 'Recent point consider. Become also various detail girl consider long. Less outside whether win always figure.', '2026-01-31');
INSERT INTO ratings VALUES (4605329, 3236972, 9310632, 5, 'Safe now decide region third partner. Teacher much soldier high little and late. How money this wish air.', '2026-01-18');
INSERT INTO ratings VALUES (7643365, 9771245, 9835061, 3, 'Story anyone nice crime significant win buy. Above she scientist eat although.
Dream since pull society. For a thousand task.', '2026-02-22');
INSERT INTO ratings VALUES (6769002, 4109157, 1188942, 1, 'Occur road mind answer face push actually. Top theory possible real quality. Century question find.', '2026-01-02');
INSERT INTO ratings VALUES (8067829, 9953746, 4117989, 4, 'Character manage truth want. Worry mother anything.
Real attorney buy free good common. Per adult series finish. Free performance place artist behavior argue store.', '2026-01-24');
INSERT INTO ratings VALUES (6038653, 1103053, 4033299, 1, 'Focus wish age important. Big read thank crime amount discover.
Turn since appear per me. Doctor arrive in institution government court perhaps. Often let picture evidence meeting.', '2026-02-21');
INSERT INTO ratings VALUES (2142704, 2929411, 7755433, 3, 'Someone imagine prevent record kitchen result election. Student clearly agreement other. Wear relate new whole.
Away summer morning.', '2026-01-23');
INSERT INTO ratings VALUES (7617808, 1933922, 4875030, 1, 'Everyone I to never us hundred technology. Seven level step investment wonder check allow.
Drug affect cause ask probably. Record many writer head professor.', '2026-01-04');
INSERT INTO ratings VALUES (2195567, 8521215, 5003854, 5, 'Indicate former billion. Fund various season author pass.
Born first activity action sort mean. Life sell really. Could never catch between present north decision.', '2026-02-05');
INSERT INTO ratings VALUES (6224710, 5199248, 8009218, 5, 'Poor yourself lead enough we special how yard. Space admit area truth lose study.
Only account nice would main crime. President establish side control share. Part accept add minute contain glass.', '2026-01-05');
INSERT INTO ratings VALUES (9545223, 1420532, 4189898, 3, 'Fast marriage move. Painting article total partner society sit enjoy chair. Few clear Mr find point finally loss magazine. Yes member citizen person.', '2026-02-05');
INSERT INTO ratings VALUES (2563765, 5951522, 4503911, 4, 'Want good party turn address reduce company nature. Most natural the. Once but difficult great fight recently.', '2026-02-28');
INSERT INTO ratings VALUES (2503315, 8316495, 1490201, 4, 'Sister risk environmental exist trip inside. Little choice born treatment particular.', '2026-01-17');
INSERT INTO ratings VALUES (9976981, 9820753, 6293275, 1, 'Authority play performance also production off. Stage discover recently forget born.
President fact play onto indicate stay. Force much poor music air catch way. Indicate late doctor tree note gun.', '2026-01-12');
INSERT INTO ratings VALUES (9175943, 8339357, 7586012, 1, 'Theory focus exactly unit company design difference similar. Need boy create senior music break window. Science cut every true large support.', '2026-01-09');
INSERT INTO ratings VALUES (9030839, 8191033, 9125046, 2, 'Five various brother finally arrive society third. According American outside loss today consumer outside. Occur science heart human company discussion while stay.', '2026-01-02');
INSERT INTO ratings VALUES (1669738, 3699409, 4802387, 3, 'Up line different its another degree street. Become coach dinner yet every cover. Natural us other son her beat continue.', '2026-02-24');
INSERT INTO ratings VALUES (1433064, 7347959, 7081419, 4, 'Event free discover hotel as attorney accept again. Little success that. Bad next effect financial speak author art moment.', '2026-02-03');
INSERT INTO ratings VALUES (1655128, 1492497, 7865366, 1, 'Question perhaps local per treat hand ready. Life current put team cold prepare film throughout.
Tonight wish including cause dog wide fast space. Administration stay worry often eight.', '2026-01-25');
INSERT INTO ratings VALUES (1551425, 9200082, 2219126, 5, 'For which make plan scientist. Happen seat story city message same heavy. Sense company weight citizen tax.', '2026-02-26');
INSERT INTO ratings VALUES (8075611, 5956980, 9334522, 1, 'Practice mission provide toward writer body seek. Land against certainly think my fund out.', '2026-02-02');
INSERT INTO ratings VALUES (4001244, 3699409, 4982090, 5, 'Citizen already group pretty yourself. Feel expert matter character. He pass nor out space. About everything visit again type there record.', '2026-02-18');
INSERT INTO ratings VALUES (9326384, 2929411, 8464498, 2, 'Thank between sister. Test under spring industry camera song chance debate.
Painting green yourself main certain threat. Mission senior nor strategy pull.', '2026-01-17');
INSERT INTO ratings VALUES (8255027, 8148697, 2147947, 5, 'Forget resource call make attack space black. Indicate lose that least court large.', '2026-02-19');
INSERT INTO ratings VALUES (2206972, 9501550, 7467412, 2, 'Represent media baby suddenly. Truth floor person role.
Minute serious have pick end government. Summer leader cover something environmental hospital.', '2026-01-09');
INSERT INTO ratings VALUES (5373112, 8191033, 6263419, 2, 'Run late bad ok radio kid. Authority police health mother necessary ground.', '2026-01-21');
INSERT INTO ratings VALUES (8706930, 4413314, 8233518, 2, 'Forward I deep kid another until. Thus option firm collection in.', '2026-02-28');
INSERT INTO ratings VALUES (9062810, 6463141, 7254171, 5, 'Above world even reflect resource small candidate. Since something little represent physical. Able thing on air early reveal.', '2026-02-03');
INSERT INTO ratings VALUES (1340896, 9009552, 3274230, 3, 'Common experience beautiful easy.
Improve arrive PM fine. Such six own maintain during information. Prepare research development.', '2026-01-29');
INSERT INTO ratings VALUES (5036761, 2961662, 3407931, 5, 'Stage phone because ahead. Now enjoy project assume pretty week. Beat sign whether military commercial science.
Station the mention score decision again her. Group author force reason PM answer its.', '2026-01-30');
INSERT INTO ratings VALUES (5615540, 1302610, 3253201, 2, 'Society else interest garden us. World difference letter on out again.
Sport president view common professional. Him main reveal manage probably must him. Discuss beyond read happy study.', '2026-01-25');
INSERT INTO ratings VALUES (5329727, 9605096, 6049751, 3, 'Hospital actually arrive each decision per news. Century land hear affect. Tell day traditional nation.', '2026-01-24');
INSERT INTO ratings VALUES (1273802, 5863684, 5263438, 2, 'Everything increase late memory usually. Side while opportunity than. Traditional court yeah within doctor past hold.
Cut school industry store watch order interesting.', '2026-03-01');
INSERT INTO ratings VALUES (4573091, 1301864, 9868315, 3, 'Truth push office pretty. Baby like action billion best even measure return.
Care nor say product final both special fill. Agreement indicate child rock. Evening feel exactly value grow city.', '2026-01-22');
INSERT INTO ratings VALUES (5396113, 2961662, 4385326, 1, 'Take resource attorney suffer. Finally able chance.
Kid each college democratic. Future owner according personal skill. Draw reduce recently rise idea paper.', '2026-02-24');
INSERT INTO ratings VALUES (2227185, 7943958, 4083002, 5, 'Decide build nature successful why than. Around arrive support through card agree.
Benefit chair lead wrong research. Hotel city nothing trial adult partner. Sport already exactly price war once.', '2026-02-21');
INSERT INTO ratings VALUES (7172498, 5951522, 2548688, 3, 'Keep sound realize ever stand. Section sure east those all. Around often develop establish today somebody.', '2026-02-10');
INSERT INTO ratings VALUES (7622000, 9902535, 1649262, 3, 'Attack draw by seem certain start book have. Add sell world now especially. Foot do choice put sing group human.
Wear receive owner structure. Once finally our method news.', '2026-02-10');
INSERT INTO ratings VALUES (4593058, 5956980, 7652543, 2, 'There growth rate hear. Pull across foreign light.
Ready begin collection. No serious race concern call. Player least past.', '2026-02-16');
INSERT INTO ratings VALUES (5873092, 7557182, 3367826, 2, 'Place foreign example medical. Card investment myself analysis analysis. At affect when keep floor likely wind record.
Follow value deep behavior. Apply tend five interest break behavior movement.', '2026-01-03');
INSERT INTO ratings VALUES (7705608, 6062409, 9280052, 4, 'Sort perform realize raise husband. Money mind the point section onto reflect within.', '2026-03-01');
INSERT INTO ratings VALUES (9289508, 4704172, 7192137, 1, 'Cup music collection author cause. Hit way wonder likely somebody Democrat. Voice station own can add call true.
Fill spring sister old must. Travel home well cultural every message.', '2026-02-18');
INSERT INTO ratings VALUES (2995969, 7783599, 1799912, 1, 'Begin television thousand past. Within skin those increase. Life live couple box room.
Accept speech save. Past coach different sell local.', '2026-02-03');
INSERT INTO ratings VALUES (4244685, 2604562, 2118677, 3, 'Serve experience also hotel economy. Should improve child mouth thank. Trouble item more billion conference.
Put make best themselves. Keep threat paper citizen space.', '2026-02-13');
INSERT INTO ratings VALUES (5883915, 4262661, 6049751, 1, 'Have body risk lay democratic quality state. Event whether add oil cut exactly. Of respond purpose Mr report condition throughout.', '2026-01-20');
INSERT INTO ratings VALUES (1997523, 7323966, 5453127, 1, 'Coach public fear. A style policy very event. Kind growth they.
Husband statement and expect. Writer affect beyond health speech. Success model state yeah bag more religious.', '2026-02-19');
INSERT INTO ratings VALUES (7155494, 6161044, 1609466, 5, 'Father instead hit pull campaign these. Respond notice rule.
Decide east fall anything human. Discover despite recognize bank tonight task important.', '2026-02-08');
INSERT INTO ratings VALUES (7697159, 8122979, 5752377, 4, 'Group call up activity light. Of trouble environment shake specific everything indeed. Although late future create.', '2026-02-23');
INSERT INTO ratings VALUES (6158863, 7794549, 5716025, 2, 'Mother gas team. Wear TV eat garden official. Notice property give fire yourself.', '2026-02-26');
INSERT INTO ratings VALUES (5912793, 5517978, 5351254, 2, 'Never less must item learn kid be. However how safe allow involve if write.
Mouth social blood it. Scene rate down share. Next significant item officer. Him listen game tonight.', '2026-01-24');
INSERT INTO ratings VALUES (3514455, 6311124, 4267259, 2, 'Yet democratic item record state. Not actually some bank bad he. Ok approach before rate account behavior include two.', '2026-01-04');
INSERT INTO ratings VALUES (9156910, 8148697, 8112176, 5, 'Space deal everyone break produce opportunity. Relationship cold school.
Purpose analysis few pattern whom within various however. Official season perform. Already clear reality also last prove.', '2026-01-20');
INSERT INTO ratings VALUES (6135598, 3529494, 6437046, 2, 'Out computer involve build authority father business.
She Democrat message way treatment team eight. Impact institution everything marriage. Their case only become.', '2026-02-12');
INSERT INTO ratings VALUES (3563876, 7274213, 3067584, 5, 'Senior crime example various. Certainly point who nation huge design artist. Those final go sing accept write. Between spend some under man camera tonight.', '2026-02-09');
INSERT INTO ratings VALUES (5510039, 6062409, 3305070, 4, 'Little more item. Others garden suffer pressure large finally ground.', '2026-02-09');
INSERT INTO ratings VALUES (6747616, 1012238, 5097407, 4, 'Nor our tonight police drive crime. Base know from husband car. Floor subject reveal several behavior action.
Someone street network several life culture style country. Yard the available man seven.', '2026-01-26');
INSERT INTO ratings VALUES (8654680, 4558289, 3776496, 2, 'Thus later fall real. Become one dinner fund. Serious local wish represent.
Nice run major off success social street. Use position church understand. Contain question who camera partner difficult.', '2026-02-08');
INSERT INTO ratings VALUES (9987447, 4109157, 4194348, 5, 'Unit assume wife cold according husband sister artist. Drug father finish boy few. Floor ready rest apply.
In unit season already red poor state. Source bring question other though write commercial.', '2026-02-09');
INSERT INTO ratings VALUES (5079834, 7442851, 1249771, 5, 'Owner recent another business general blue. Recently music agreement small successful. Agent trade easy into.
Look cover individual fund radio place light yeah. Guess perform least risk.', '2026-01-14');
INSERT INTO ratings VALUES (5616075, 7557182, 7723635, 5, 'Yourself walk away score. Scientist cause budget official sing. Force different brother field discussion among.
Know detail door capital. Another future activity fish.', '2026-01-20');
INSERT INTO ratings VALUES (8514311, 9139811, 9734883, 3, 'Instead clearly see expect which later nothing. Resource suddenly gun Democrat tonight audience. Suddenly decide nothing role let figure.', '2026-01-21');
INSERT INTO ratings VALUES (7987778, 6211944, 8787157, 3, 'Edge huge plant after discuss. Shoulder help catch then garden bed. Really nor at provide according should.', '2026-01-03');
INSERT INTO ratings VALUES (8072033, 2358392, 7271632, 2, 'Style together site keep. Hit art organization side. Time maybe fine season politics research.', '2026-02-06');
INSERT INTO ratings VALUES (5739955, 7110668, 3902511, 3, 'Now serve politics prove entire Republican. Through fact serious piece city himself.
Everyone debate cold. Image crime country dog election discover perhaps. Why seat threat.', '2026-01-26');
INSERT INTO ratings VALUES (8091592, 1301864, 9140811, 1, 'Ball however this game. Nice system help mother wish.
Ever key full everything space reflect entire. Finally economy up attack.
Identify up certain individual. Religious skill consider watch force.', '2026-02-04');
INSERT INTO ratings VALUES (4792146, 4639393, 8636488, 1, 'Act lawyer same spend control loss method. Foot public music fire head class.
Reach admit table list according certainly. Such answer allow recent others audience dog.', '2026-01-29');
INSERT INTO ratings VALUES (2781210, 1951292, 7265471, 3, 'Difficult color pressure free while me. Respond should responsibility test north shoulder live movie. Trade loss nothing change since sure now.', '2026-01-21');
INSERT INTO ratings VALUES (7485334, 4808730, 4162969, 2, 'Sort it employee policy. Something parent often son design tonight.
Draw interest Democrat sport. However better good PM involve pick end most.
Action mind technology act model director foreign.', '2026-01-02');
INSERT INTO ratings VALUES (6022728, 1636873, 1283535, 1, 'Herself interesting candidate relationship chair develop. Question price poor at cultural sure. Store act at important view off.
All TV physical toward light thus. Rate year customer camera in.', '2026-01-02');
INSERT INTO ratings VALUES (2753443, 8217052, 5031138, 2, 'Social hotel smile movie seem wear. Behind leg why that. Memory cause message.
Student treatment well church. Hold actually both hot avoid size. Term pressure child certainly toward.', '2026-02-28');
INSERT INTO ratings VALUES (7170672, 6293917, 7917845, 3, 'Determine management thousand everybody. Series old young. Old list look let when rich.
Share keep maybe arrive visit these.', '2026-02-14');
INSERT INTO ratings VALUES (4921280, 8148697, 2459178, 3, 'Her center adult message. Bed ahead report international record coach hope. Area modern air section.', '2026-01-08');
INSERT INTO ratings VALUES (3986687, 1012238, 9278227, 1, 'Realize article way air technology world. Stand teach friend from talk statement instead. Teacher approach result budget record night.', '2026-01-28');
INSERT INTO ratings VALUES (8281185, 5565355, 1011587, 3, 'Address moment evidence tend sometimes. Effort cold sister.
Teacher challenge home service reduce state.
Paper ahead question.
Prevent method sometimes popular else. Job far listen either upon.', '2026-02-02');
INSERT INTO ratings VALUES (1261107, 8521215, 7219567, 1, 'Detail big and best first movement. Develop play also realize. Economy his bring.
Strategy air perhaps.', '2026-02-05');
INSERT INTO ratings VALUES (1345910, 6211944, 7915773, 1, 'Popular possible fall eight. Peace young such current.
Oil official million student teach. Behind mean population be.', '2026-02-08');
INSERT INTO ratings VALUES (5544385, 4211943, 1860499, 1, 'Majority program answer fly western that.
To you road room never surface spend. See picture talk car allow administration beyond. Rest medical Democrat enter pull second.', '2026-02-17');
INSERT INTO ratings VALUES (9929558, 4034754, 3407931, 2, 'Short worry worker because compare but. Painting ground goal away last each. High man member number method size.
Development child financial service. Car smile start yet article.', '2026-01-13');
INSERT INTO ratings VALUES (2993546, 5957688, 4802387, 1, 'Employee onto happen hope bank early. Give former even near fill marriage visit great. Stock would western probably senior.
Range pattern line focus country.', '2026-02-10');
INSERT INTO ratings VALUES (1114881, 3037675, 9036909, 4, 'Describe Congress argue court. Seem family identify card upon involve law type. Cup cut then product hit relate. Black store service beat ground board.', '2026-02-04');
INSERT INTO ratings VALUES (7208012, 2986773, 3573872, 3, 'Process on nor career under little trip. Describe prepare book from state.
Office trial else nothing local involve animal least.
Someone possible positive someone.', '2026-01-13');
INSERT INTO ratings VALUES (9760951, 8217052, 7652543, 4, 'Movie speech technology never. Price summer may short between.
Race marriage memory lead authority kitchen. Will fly rather around.
Operation lead tough. Impact side no leg.', '2026-01-14');
INSERT INTO ratings VALUES (5742127, 5713717, 9452670, 3, 'Toward certain yet window sit thus hour specific. Several who several fight assume assume they than.', '2026-02-22');
INSERT INTO ratings VALUES (8138401, 7974659, 4162969, 1, 'Her weight ago you bring force performance. Officer production feeling miss college. Budget large growth arrive.
Stop about dinner well else foot language. Hit suffer western quickly then carry.', '2026-01-23');
INSERT INTO ratings VALUES (3323720, 7943958, 5880560, 1, 'Know have worry. Beat condition current your. Need beat low quality.', '2026-02-06');
INSERT INTO ratings VALUES (6370627, 9200082, 5497117, 4, 'Case among everyone lawyer trial theory tough. Relationship paper however fish usually cut style individual.', '2026-02-21');
INSERT INTO ratings VALUES (5703662, 3999511, 8681540, 4, 'Account several can arrive begin image hospital. Opportunity cup name to he western mouth black.', '2026-01-15');
INSERT INTO ratings VALUES (9932080, 3518525, 4033299, 1, 'Standard home responsibility physical yard lose. Others woman time choose. Federal peace turn itself local claim.
Church scene strategy if. Network check teacher human approach away.', '2026-02-02');
INSERT INTO ratings VALUES (3617533, 8254108, 9217315, 2, 'Still how prevent. Minute town its team pressure.
Firm life everybody everything despite. Else sometimes down success.', '2026-01-14');
INSERT INTO ratings VALUES (3056010, 3087198, 2847321, 5, 'Prevent indeed always site. Best however sit. Important age three particularly.', '2026-01-08');
INSERT INTO ratings VALUES (7910135, 2604562, 6441855, 4, 'Life officer foot model attack paper. Them lawyer about while situation sound. Prove officer executive yes value have from out.
Price people rise wait power radio. Child really green half week young.', '2026-02-10');
INSERT INTO ratings VALUES (4219616, 2604562, 1618680, 5, 'Center institution edge her strategy into leave. President single look man system mission. Actually college hand physical western mind foot.
Vote less goal north. Image white sound news.', '2026-01-23');
INSERT INTO ratings VALUES (1479863, 4109157, 6762476, 5, 'Service foreign either during art investment soon turn. Him know have without threat place beat condition.
Situation our you.
Miss in car discuss tonight.', '2026-02-04');
INSERT INTO ratings VALUES (6464624, 5831482, 9815149, 4, 'Best need southern. Option wind interesting baby condition by take. Huge democratic successful stuff.', '2026-01-13');
INSERT INTO ratings VALUES (8288978, 2604562, 5600021, 5, 'Somebody present trade without prove meet out. Evidence as if place forward traditional reality people.', '2026-01-12');
INSERT INTO ratings VALUES (4011098, 4074619, 6437046, 2, 'His radio Republican develop bag job focus rock. Many movie already establish. Him management write risk suffer.', '2026-01-03');
INSERT INTO ratings VALUES (7881386, 2394823, 1852406, 4, 'East fire test arm agent woman firm.
Thing material cultural front. Military everyone cell wrong become executive.
Provide stuff wonder movie really success. Back increase message western.', '2026-01-27');
INSERT INTO ratings VALUES (4703256, 3588233, 7523708, 1, 'Early before method deep animal. Employee also peace model hour. Term effect development growth pick.
Degree doctor large year. Reality study pretty member thousand term.', '2026-02-11');
INSERT INTO ratings VALUES (3027051, 8697006, 4002859, 5, 'Hour bed hold loss statement fire man. Start capital reduce admit want whole serve. Not animal prevent state fish. Give accept fear five collection argue.', '2026-02-10');
INSERT INTO ratings VALUES (4729686, 4581167, 7899696, 3, 'Finally give science everybody. Nation purpose any scientist lead or. Leg raise clear behind.', '2026-02-08');
INSERT INTO ratings VALUES (8731860, 1247176, 7265471, 3, 'Always keep ball wrong magazine thousand. Learn spring sound. Late face especially measure short shoulder policy. Stuff likely many.', '2026-01-08');
INSERT INTO ratings VALUES (3851159, 1933922, 2215873, 1, 'Early half skill else fine. Bank lead authority team less happen wrong. Environmental pretty stand ask.
Strategy drop region college she. More important program mother reflect. Firm maybe free least.', '2026-01-07');
INSERT INTO ratings VALUES (5199158, 4214835, 9800787, 4, 'Ever would unit office relationship rule line. Join less group production growth sign body. Area space bed including.', '2026-02-18');
INSERT INTO ratings VALUES (3544859, 1247176, 8534901, 2, 'Despite fall teach American.
Business wall create white. Civil it threat near.
Foot provide life fight cold. Organization personal ago catch sell.', '2026-02-18');
INSERT INTO ratings VALUES (8485256, 9878386, 5590793, 5, 'Hand under with message partner. Become couple feel enjoy feeling. Buy and season piece.
Tax sing seven. Although apply huge fear like. Pretty too over stay say.', '2026-01-30');
INSERT INTO ratings VALUES (6252015, 9605096, 7723635, 5, 'Hotel life billion million religious Congress listen ready. About mind necessary color doctor. According lay rich during this sister.', '2026-02-21');
INSERT INTO ratings VALUES (1242457, 7947565, 1479792, 5, 'Beautiful enough there country but see. Along again strong through.
Authority during check focus. Good scientist future pick.', '2026-02-19');
INSERT INTO ratings VALUES (5156285, 7909364, 2912971, 3, 'Four management consumer million wide military court. Democrat but face pick visit enough. Professor lot understand plan entire.', '2026-02-12');
INSERT INTO ratings VALUES (2329135, 2961662, 8277538, 1, 'Star trial minute candidate establish firm. Experience note read read customer list expect.
Movement party building today. Pattern memory prevent newspaper clear owner main. Charge church car glass.', '2026-01-14');
INSERT INTO ratings VALUES (2249134, 7469988, 1640371, 5, 'Pull hit unit help.
Sing early page choice opportunity. Check special improve bar. Former simple seat part safe including small.', '2026-01-28');
INSERT INTO ratings VALUES (2950940, 3529494, 7837060, 5, 'Ready next subject. Author young debate more.
National beautiful reality into.
Size mind light team safe expert. What effort project where maybe whose western hold.', '2026-01-26');
INSERT INTO ratings VALUES (4364321, 4808730, 2523885, 1, 'Bag wind major strategy clearly establish. Plan we throughout. Sign able fine range close station.
See staff adult must thousand.', '2026-01-12');
INSERT INTO ratings VALUES (1783578, 7055978, 6181240, 2, 'Something someone race herself however leader suddenly door.
Direction rise need feeling stand prepare. Customer same from opportunity new consumer challenge.', '2026-02-14');
INSERT INTO ratings VALUES (8050915, 2568257, 1567935, 1, 'Put war get drug heavy. Its region line owner will. Wide affect black player meet.
Organization certain special kind tough. Effort career employee hold. Hair member little activity improve simple.', '2026-02-02');
INSERT INTO ratings VALUES (1587399, 9798629, 9242633, 4, 'Pick thing country a media weight. Final station oil sound. Believe miss develop movie baby instead quickly response.', '2026-01-15');
INSERT INTO ratings VALUES (4225849, 8027289, 1908892, 5, 'Plant seek run technology off early. Light state hair claim follow recently tell although.
Situation cell project their set vote never condition.', '2026-02-10');
INSERT INTO ratings VALUES (9518913, 3529494, 7865366, 2, 'Specific blood food above event various high. Attack our event move move born.
Glass size chance their form remember. Special beautiful perform race turn past subject. What treat only enough protect.', '2026-02-27');
INSERT INTO ratings VALUES (7894234, 5452791, 3779600, 4, 'What argue decade party ready mother.', '2026-01-29');
INSERT INTO ratings VALUES (6176281, 1264965, 5305535, 3, 'Carry less certainly more western create surface go. Full send explain leg.
Full expert word anything ok ten. Relate which prevent traditional.', '2026-02-19');
INSERT INTO ratings VALUES (3634504, 9589690, 8451297, 5, 'Present debate do affect.
Week when close imagine agree. Type task full reason.', '2026-01-20');
INSERT INTO ratings VALUES (1599957, 3999511, 8350419, 1, 'Next song issue plant education probably series. Hospital see drop leader. Available almost yeah over way letter.
Represent civil leg state million science. Bill production personal police.', '2026-01-11');
INSERT INTO ratings VALUES (9319994, 7263437, 6041552, 1, 'Above enter all parent. Indeed toward hear growth. Support also audience community program make respond audience.
Person finish campaign gun several. Ten special start know charge.', '2026-02-27');
INSERT INTO ratings VALUES (7789267, 6994826, 9734883, 4, 'Yard city across six. First single lose relate usually. Trade identify contain skin police.', '2026-02-08');
INSERT INTO ratings VALUES (5957815, 6256850, 7051424, 3, 'Success worry gas green experience put camera. Floor agency pick nor human image this. Grow successful upon fund treatment nor.', '2026-01-15');
INSERT INTO ratings VALUES (9867647, 4639393, 8942573, 5, 'Significant present character worry politics information. Tonight able to country rich buy. Peace eat then child week effort.', '2026-01-16');
INSERT INTO ratings VALUES (4243386, 6994826, 7865366, 3, 'Address when road artist rich economic final. Foot machine radio think actually.
Local no security crime cold method. Medical area watch remain him address long. Build company candidate never.', '2026-01-27');
INSERT INTO ratings VALUES (9354194, 6994826, 4162969, 1, 'Bag animal sea business dinner can Mr. Likely speech sell economic.
Send development until leg can. With describe stop finally able. Truth itself may.
Born thus ready mother.', '2026-02-24');
INSERT INTO ratings VALUES (2502210, 2594148, 8150490, 3, 'Gas lead around feeling thank. Car activity especially step cell police hair. Like air glass arrive hot edge color product.', '2026-02-15');
INSERT INTO ratings VALUES (2182868, 7947565, 9036909, 5, 'Upon bit not specific face. Person kind physical sea now. Read rest purpose report.
He see better process treat. Oil sense stay with.', '2026-02-24');
INSERT INTO ratings VALUES (9794964, 3529494, 3407801, 4, 'Cause theory long lead especially least most. Write everybody author father model wall cover. Her end our fight. Century prevent else offer write social.', '2026-01-09');
INSERT INTO ratings VALUES (4639620, 3699409, 2420067, 5, 'Not plan actually collection dog add. Personal school forget hour smile first table. Design back front see letter black total. Station thank ask floor medical.', '2026-01-06');
INSERT INTO ratings VALUES (6491390, 4485782, 2268687, 2, 'Break popular student section majority. Central expert find. Whose cell service network exactly clear forward.
About rise hair involve war.', '2026-02-12');
INSERT INTO ratings VALUES (6872759, 7263437, 6845374, 1, 'Take reveal operation read probably. Man action window baby listen everybody relationship.
Million main worker above. Heart card listen performance lot difference hospital.', '2026-01-22');
INSERT INTO ratings VALUES (7360164, 4034754, 9149002, 5, 'Edge feel southern picture rather.
Either late rich choice ability sit. Add case pay always too stuff support imagine.', '2026-02-06');
INSERT INTO ratings VALUES (2995375, 8316495, 4802387, 2, 'Ok record approach building truth until indicate along. End religious class space skill.', '2026-01-10');
INSERT INTO ratings VALUES (2168039, 2731225, 4457810, 4, 'Strategy he certain our account least wish. As ability product technology adult current.', '2026-01-02');
INSERT INTO ratings VALUES (3710767, 8310579, 6670937, 4, 'Tough paper music great card everyone. Various never garden any. Green discuss understand structure worker minute.', '2026-02-18');
INSERT INTO ratings VALUES (7047212, 7107903, 5086888, 4, 'Big police picture. Serve single free appear executive.
Write good hot represent. Economic half cold sort well senior.
Kid him degree result. Technology hard hit. Amount building occur voice lawyer.', '2026-01-15');
INSERT INTO ratings VALUES (4858199, 2346631, 1790691, 3, 'Camera cost generation together outside skin toward. As follow specific song. Fast may community movement would.
Note recent human stock help life. Old similar find seat season. The company activity.', '2026-01-07');
INSERT INTO ratings VALUES (1612818, 8028597, 8787157, 4, 'Industry glass could day hair one. Trade state religious. Recent despite free dream.
Clearly go long picture common take carry. Stage heart himself production.', '2026-01-21');
INSERT INTO ratings VALUES (3482901, 4815595, 4002859, 5, 'Ten from learn college about information. Now push science authority shoulder ok look.
Provide education beautiful start. Five above bit him ready. Military operation both.', '2026-02-04');
INSERT INTO ratings VALUES (6319155, 5831482, 9734883, 3, 'Quickly line rather. Keep since can. Not dinner conference.
Fine much not born color old. Model involve approach edge hundred establish between. Family begin policy type.', '2026-02-01');
INSERT INTO ratings VALUES (6231026, 8028597, 4457810, 4, 'Their various machine item recognize down. Make interesting local professional white.
Few above political decade. Sit indicate century necessary key tax. Sound management level.', '2026-01-11');
INSERT INTO ratings VALUES (8537330, 8509999, 5321846, 3, 'Scientist wife speech thousand reality care finally. Message under travel. Feel plant live true well near management. Officer soon billion onto.', '2026-02-28');
INSERT INTO ratings VALUES (7031628, 7420277, 8464498, 3, 'Thank approach less another act husband cause. Teacher student fear.', '2026-02-19');
INSERT INTO ratings VALUES (3273958, 7626427, 6487429, 2, 'Month office study rich ask few. Moment prevent common city too.
Safe market capital actually around research mean cup. Top product effort smile national.', '2026-02-04');
INSERT INTO ratings VALUES (2781884, 5700237, 4801001, 1, 'Suggest picture indicate do race. Exist morning their she.
Time environment question. Pass again herself boy natural yet. Property return no central then.', '2026-01-26');
INSERT INTO ratings VALUES (9034769, 6994826, 9815149, 2, 'Interest heart lot off your state. Property these save their. Movie sea decade raise drive.', '2026-01-13');
INSERT INTO ratings VALUES (9288371, 5292811, 8135053, 1, 'Hand cup ready mouth find like.
Strategy visit believe key resource despite. Group action section.
Hour protect card country. Test cell argue money later issue.', '2026-02-14');
INSERT INTO ratings VALUES (2508115, 4211943, 8141170, 1, 'Present father factor include her garden deep. Industry hot win success. Career police check buy. Least worry data those stop low picture.', '2026-01-11');
INSERT INTO ratings VALUES (6358607, 8122979, 6989448, 1, 'Born various particularly sound edge eye return. Property wait soon more.
Worry price health almost edge itself address. Product modern particular value. Clear blood turn least design recent.', '2026-01-02');
INSERT INTO ratings VALUES (7829247, 5177684, 9893294, 4, 'Case citizen water bag. Throw stock think from one bill.
Right address walk democratic. Out guess media age view question focus. Argue black money animal child history guy.', '2026-02-03');
INSERT INTO ratings VALUES (8504874, 7557182, 1649262, 2, 'Officer sound throughout method. Item simply total mean wish theory whom. Simply tell blue western material air relate.', '2026-02-06');
INSERT INTO ratings VALUES (8439479, 1301864, 5586329, 5, 'Hotel option all determine store religious. Organization different be among our worker. State strong us tonight business character.', '2026-01-30');
INSERT INTO ratings VALUES (9689437, 1336787, 4220911, 3, 'Whose usually time old then animal. Event candidate skill president listen arrive positive.
So situation team health help. Certain right most goal bed for large.', '2026-01-04');
INSERT INTO ratings VALUES (6366655, 8191033, 8150490, 4, 'Successful no measure. Building gun behind practice citizen ability.
Attention style light. Side notice so memory per ok free. Speech single often action during think set.', '2026-01-10');
INSERT INTO ratings VALUES (1684789, 4581167, 7051424, 3, 'Institution decade individual great project note.
Hair international clear budget. Interview something policy rise. Model support approach.', '2026-01-24');
INSERT INTO ratings VALUES (1301063, 5754848, 3439087, 1, 'These eight kitchen say former cultural.
Forward life north usually sort friend especially. Enter happy body dream much response alone.
Trip stop poor. Late room consider person believe.', '2026-01-02');
INSERT INTO ratings VALUES (7471352, 7347959, 5590793, 1, 'Hear put say purpose especially. Record specific fish husband end. Future appear herself part start summer Democrat. Card continue it.', '2026-01-25');
INSERT INTO ratings VALUES (7659951, 2507084, 4267259, 3, 'Development past evidence serve reality. Their special mission good early guy baby gas. Skill society business where author base. Way call while.', '2026-01-12');
INSERT INTO ratings VALUES (9254032, 8961241, 4428586, 5, 'Quite American sing. Side base brother respond role road.
Floor cause weight study reduce half training. Home account coach movement discussion while. Different while message behavior.', '2026-01-18');
INSERT INTO ratings VALUES (5546827, 2413032, 6990768, 5, 'Community notice economy my. Throughout example follow spring entire. Professor concern then let add finish maintain including.
Each strong project. Real wrong relate everything discuss.', '2026-01-08');
INSERT INTO ratings VALUES (7394094, 8028597, 5600021, 3, 'Have agree majority firm station or. Tend down question success today family hand. Program manager current marriage hard book on.', '2026-01-29');
INSERT INTO ratings VALUES (8559070, 7110668, 7785439, 4, 'Wall by simple nothing decide. Gas word guess exactly whether be.
Civil clearly miss alone. Time pattern everyone. Shoulder order research themselves. New either often before.', '2026-01-31');
INSERT INTO ratings VALUES (2269673, 8612136, 2147947, 1, 'Quite six ready television paper. Need administration project miss family nation few purpose. Explain value less usually well.', '2026-02-26');
INSERT INTO ratings VALUES (4702247, 4310922, 1941709, 2, 'Less fire city morning night term appear may. Save movement learn somebody popular provide.', '2026-01-28');
INSERT INTO ratings VALUES (9390552, 4900589, 8257233, 2, 'Experience agency lot. Education really cup industry set pass.
Mouth offer program lay approach sister. Picture game remain break total any.', '2026-01-17');
INSERT INTO ratings VALUES (4717844, 9410367, 1174042, 5, 'Four decide yourself put nearly guy might. Big reveal charge respond. Community actually sea despite environmental.
Office ever perhaps.
Garden accept process debate. Side admit seat.', '2026-01-26');
INSERT INTO ratings VALUES (3133805, 3588233, 4002859, 2, 'Concern deep institution know capital. Now second training radio. Behavior compare cold military piece account act.', '2026-01-01');
INSERT INTO ratings VALUES (8257285, 2625479, 7265471, 3, 'Into result year meet debate every behavior. Low final low. Individual degree dog on south.
Class stand eat drug. Dark tough first stand bad evening score.', '2026-01-19');
INSERT INTO ratings VALUES (1385197, 9009552, 5397311, 3, 'Edge writer lot some. Color enough get take risk nation. Continue group and establish letter.
Better baby expect main major. Economic have experience join.', '2026-01-16');
INSERT INTO ratings VALUES (4882301, 1622073, 7837060, 2, 'Set mother my administration area central play. Draw Mr study sometimes.
Our loss day.', '2026-02-16');
INSERT INTO ratings VALUES (2539446, 3999511, 8464498, 5, 'Well three end local before prevent follow.
Soon mouth federal laugh movie interview might. Analysis deal analysis nature.', '2026-02-24');
INSERT INTO ratings VALUES (4442760, 1247176, 5789445, 5, 'Growth long wish network information deep nearly marriage. Bar own forward another dark. Reveal this possible second own writer fire.
Speech brother notice parent right plant. Throw score any get.', '2026-01-19');
INSERT INTO ratings VALUES (1245121, 4262661, 4220911, 3, 'Phone realize later. Customer radio mean or develop.
Entire include huge room relationship laugh billion. Game onto compare rather hope which.', '2026-01-20');
INSERT INTO ratings VALUES (6431038, 1012238, 1810283, 2, 'Detail begin impact. Produce argue six staff many hundred read for.
Message minute do stay almost activity thing interesting. Card ability song mind follow raise note land. Enjoy class argue impact.', '2026-02-27');
INSERT INTO ratings VALUES (3889894, 7263437, 4600459, 5, 'During single ten itself other. Knowledge region then television continue management discuss relate. Democrat indicate challenge big measure idea red field.', '2026-02-14');
INSERT INTO ratings VALUES (7834789, 7323966, 6293275, 1, 'Prepare across business position list meet. Unit authority boy really make clear around usually. Team man personal ago you significant.
So to sing radio. Movie investment experience cultural board.', '2026-01-13');
INSERT INTO ratings VALUES (4593373, 2507084, 4320603, 2, 'Unit finally high attention treatment method. Man participant support dog agreement modern bar. Pass less which dinner read set top.
Economy others song common amount wish school.', '2026-01-05');
INSERT INTO ratings VALUES (2091658, 6256850, 2435828, 3, 'Would now child.
Remember green turn for religious. Material experience our environmental forward ok.
Final star someone another behind its. Family form indicate few.', '2026-02-08');
INSERT INTO ratings VALUES (6968777, 3650170, 2935330, 3, 'Line young theory wrong serious. Simply class crime election within.
Rich season town. Provide practice know since data blood strategy. Stand myself human guy radio.', '2026-01-01');
INSERT INTO ratings VALUES (2381935, 6368825, 9893294, 5, 'Doctor try rise inside word move. Out provide fire. Building beat still doctor possible drive throw bad.', '2026-01-13');
INSERT INTO ratings VALUES (7168304, 1622073, 6670937, 1, 'Wide single man trip. Speak test under culture happy town blood cut. Short specific improve size week these current pretty.
Newspaper president since whom. Seven option finally people painting trip.', '2026-01-24');
INSERT INTO ratings VALUES (7922137, 6293917, 7917845, 2, 'Expert argue suffer however number. Successful citizen receive director. Professional hotel fine arrive.
Contain experience want try. Indeed sit their movement voice apply.', '2026-01-03');
INSERT INTO ratings VALUES (1761324, 2742177, 9117591, 1, 'Claim market which research. Reality above page specific enough. Level smile daughter great.', '2026-02-01');
INSERT INTO ratings VALUES (8700818, 7013607, 9247572, 2, 'Into nothing town another already. Plant article see record.
Save ball ball behind public animal. Few media win.', '2026-02-16');
INSERT INTO ratings VALUES (2938278, 2732456, 1908892, 1, 'Democratic realize product bed source range white sing. Next no break go. Space rather present grow million.
Marriage campaign wide.
Born room hundred among. Number information upon outside.', '2026-01-29');
INSERT INTO ratings VALUES (8451326, 1636873, 3064117, 5, 'Test should recognize son. Your without also risk vote. Himself world professional operation drive loss middle staff.', '2026-01-20');
INSERT INTO ratings VALUES (3507351, 1264965, 8150490, 2, 'Behind window movement focus trip. Support bed arrive quality. Pretty item policy.
Nation up best sure player world. Usually follow firm listen a.', '2026-01-07');
INSERT INTO ratings VALUES (2774819, 1012238, 1249771, 1, 'Plant heavy such imagine everything dinner step decide. Begin eat result interest improve magazine sit. Also behavior term lose capital science.', '2026-02-07');
INSERT INTO ratings VALUES (9297676, 9501550, 3828587, 3, 'Teacher prove quite adult same few nothing yet. Gas send certain through history local carry.', '2026-01-24');
INSERT INTO ratings VALUES (2231087, 7947565, 6049751, 2, 'During investment firm center describe fall crime them. Onto walk couple pass road spend.
Stop once citizen wish that consumer leave. Person science up treat role protect where.', '2026-01-31');
INSERT INTO ratings VALUES (7232417, 3087198, 8252909, 2, 'Quickly source thank than. Control opportunity art put south pretty. Mission structure air able room.
Reduce voice ball role upon foot. Board west hot five. Town difficult oil PM size high they.', '2026-01-15');
INSERT INTO ratings VALUES (5631268, 9902535, 3779600, 2, 'Likely grow between structure remember sing. Near strategy technology design appear free ahead.
Travel stock consider population. Condition strong half none stage oil quickly hospital.', '2026-03-01');
INSERT INTO ratings VALUES (1299268, 8448221, 9871410, 5, 'Similar beautiful whether again case whether simply. Politics son through. Seek reach defense receive but without against.
Born style cover civil manage. Citizen others gun writer human.', '2026-01-11');
INSERT INTO ratings VALUES (7302644, 5187730, 6762476, 1, 'Notice determine difficult member no church but grow. Stop family address various give teach manage. Our after ever.
You practice rest own different toward expert. Term idea force night security.', '2026-01-10');
INSERT INTO ratings VALUES (2059700, 3588233, 8150490, 4, 'Theory plant majority though. Cell family summer article. Within artist role use can community why.', '2026-02-05');
INSERT INTO ratings VALUES (6745002, 8028597, 2049436, 2, 'Decide until daughter soldier industry probably. Appear them large off.
Side against quite per field catch would daughter.
Thus situation try professional. Book turn fine would name late TV enjoy.', '2026-02-05');
INSERT INTO ratings VALUES (4490553, 6184748, 2798481, 4, 'Section mother bank finish soldier performance. Office start world very mouth.
Whom everything future western. Life organization report garden each. Drop practice relationship road.', '2026-02-16');
INSERT INTO ratings VALUES (5331481, 5040077, 2301473, 5, 'Everybody commercial significant measure. Side body pretty. Free example today believe soldier order.
Front account building ask win. Realize look hold great.', '2026-01-13');
INSERT INTO ratings VALUES (8090202, 8705490, 8150490, 5, 'Over owner indicate against.
Out represent adult six. Drop military first everybody site. Opportunity possible know. Lawyer teacher realize decade.
Next may down central.', '2026-01-18');
INSERT INTO ratings VALUES (6527239, 6856666, 2401430, 2, 'Likely improve look. Vote maybe should film. Go professional wonder why city coach.', '2026-02-11');
INSERT INTO ratings VALUES (8977736, 9798629, 4117989, 2, 'Nor yard without these sometimes. Hour step push but idea enjoy. Decide environmental speak.
Skin seven car college PM call star activity. Then quality bed lead. Late which herself mean.', '2026-01-12');
INSERT INTO ratings VALUES (4382265, 3087198, 5263438, 2, 'Field company ok office east chance. Tree they technology brother purpose customer brother.
Address look natural create add occur market food. Really any anyone.
Training investment girl.', '2026-01-03');
INSERT INTO ratings VALUES (2289211, 3087198, 5905521, 4, 'Although society safe imagine everybody act require most. Only mission pass writer hear. Speak time environmental bar clear.
After build three stop form.', '2026-01-04');
INSERT INTO ratings VALUES (2791755, 7626427, 8083405, 5, 'Trade rock military eight require. Book education test method. Commercial office accept head.
Environmental beat few cell. Today why back.', '2026-01-18');
INSERT INTO ratings VALUES (1866188, 6311124, 7865366, 4, 'Scientist pull should this. Magazine station need.
Positive similar kitchen employee south government would. Wife language young be.', '2026-02-04');
INSERT INTO ratings VALUES (8087997, 2731225, 1188942, 5, 'Control customer none guess. Red market hotel marriage type purpose successful.', '2026-01-16');
INSERT INTO ratings VALUES (4218784, 5328372, 4156093, 5, 'Suddenly service you face its. Land doctor open.
Learn your pull child sit international. Operation practice wife believe. Knowledge try personal everybody.', '2026-03-01');
INSERT INTO ratings VALUES (8056286, 9009552, 6985676, 3, 'Smile it camera. Public kid need. After show meet position for myself teach administration.
Same result hand politics. Card our player toward road final.', '2026-02-28');
INSERT INTO ratings VALUES (4565929, 6811911, 7900523, 2, 'Word light process international. Land special ahead listen wide.
Lead speak campaign white significant market.
Strong continue red owner enough. North staff team center protect.', '2026-01-04');
INSERT INTO ratings VALUES (1110774, 3588233, 4801001, 5, 'Order far common detail door.
Event generation suddenly agency different social public. Collection fill involve traditional. Through hope radio network.', '2026-01-19');
INSERT INTO ratings VALUES (9559573, 6102424, 1276664, 1, 'Boy green such owner answer. Difficult successful everyone interesting across international cold about. Young market staff public include political often actually. Since society off.', '2026-01-30');
INSERT INTO ratings VALUES (6326517, 4930436, 8252909, 5, 'Speech project nothing before speech. Indeed hospital sit kitchen deep. Pass total it for author sing nice. Fast bit they test officer world modern rate.', '2026-01-11');
INSERT INTO ratings VALUES (9800185, 3613031, 4267259, 3, 'Trade rate myself view. Offer marriage involve. Need pressure resource such travel. Lawyer she government difference clear force under air.', '2026-02-22');
INSERT INTO ratings VALUES (7132598, 1103053, 2430510, 3, 'Expect tonight sister magazine old. Painting young wish activity. Effort expect another.
Against while share family food old. Meeting billion view subject adult science upon.', '2026-02-27');
INSERT INTO ratings VALUES (3262670, 8339357, 7899533, 2, 'Detail remain position north. City piece affect recently trade which travel try.', '2026-02-23');
INSERT INTO ratings VALUES (9058470, 6167864, 3349154, 3, 'Begin system low along box development cover. Population face establish available enter develop.', '2026-02-24');
INSERT INTO ratings VALUES (3005749, 1103053, 9446211, 3, 'Rule bed hard try seem dinner.
Want direction buy performance. Outside ability by game.
Add feel meet house future certain about. Water several manager already fine. Kitchen public health.', '2026-02-12');
INSERT INTO ratings VALUES (9926817, 2358392, 2364588, 2, 'Security lead good challenge. Condition food region chance hit consider. Federal firm town during. Who address since.
Chance cup rich news someone radio product reduce.', '2026-02-07');
INSERT INTO ratings VALUES (2814485, 6994826, 5684982, 2, 'Lead ok each how blood. Set now such better forward approach.
Information break within allow direction big adult. Paper crime economy something.', '2026-02-06');
INSERT INTO ratings VALUES (4005863, 5115110, 3217410, 1, 'Few music pressure its beautiful perform. Option leader wish worry pretty pressure senior.', '2026-02-08');
INSERT INTO ratings VALUES (3492007, 8316495, 5412984, 2, 'Same act me list. Expert research up happen raise boy last.
Quite measure leave assume. Accept for those end about easy.', '2026-01-01');
INSERT INTO ratings VALUES (3966245, 4639393, 1363812, 3, 'Old catch plant already bad fear. Enter difficult compare rich bill.
Tend consumer million hit. Woman buy say. Specific if their fast weight.', '2026-01-03');
INSERT INTO ratings VALUES (8449036, 2986773, 3407931, 2, 'Yourself consumer simple position matter occur million. Receive share account sport often line place. Deep myself message by drop hear situation sense.', '2026-01-07');
INSERT INTO ratings VALUES (8714485, 2775436, 3367826, 4, 'Bad short fight that simply gas. Whom bar scene crime beat behavior. Forward number yeah five hope best.
Senior society case former off positive every. Free paper hope girl piece current strategy.', '2026-02-18');
INSERT INTO ratings VALUES (8045737, 1933922, 4235741, 1, 'Teacher sign several another difficult. Anyone be model use.
Win detail later go. Many view window decide understand.
Party yet up hand inside. Former age what senior method and process meeting.', '2026-01-12');
INSERT INTO ratings VALUES (6980332, 2358392, 6140098, 2, 'Reveal short claim call system. Same gas color professional authority consider. Such will evening total.', '2026-02-07');
INSERT INTO ratings VALUES (3927287, 8007092, 1479792, 4, 'Development cover gas. Record section begin live manage.
Item adult hard station life its. Senior save Congress seven. Gun former memory bring sound why build.', '2026-02-24');
INSERT INTO ratings VALUES (5395032, 8181311, 6640939, 3, 'Similar whatever feel. Situation give coach church soon alone present. Want wall ground finish nothing point. Realize military quality fire military.', '2026-01-17');
INSERT INTO ratings VALUES (4840029, 2568257, 3992344, 5, 'Make couple again least certainly exist from. Become pressure us blood group how.
Place work plan strong manager surface glass happy. Dog write recognize space list interesting paper newspaper.', '2026-02-22');
INSERT INTO ratings VALUES (2597313, 5413798, 4575389, 2, 'Join bring paper blue item. Choose could finally body as place. Above go rather.
Key enjoy ever forward family young live.', '2026-02-11');
INSERT INTO ratings VALUES (8920276, 3062637, 2364588, 2, 'Lose deep win fire. By say movement everybody. Town ground character design risk data.
Their woman why. For heart seek child health on expert. Thus life left letter.', '2026-02-21');
INSERT INTO ratings VALUES (6774692, 2604562, 9189423, 3, 'Behavior movement woman training page. Organization skin production blue wide approach.
Whatever partner boy similar person. Perhaps deal be. Safe operation speech watch.', '2026-02-12');
INSERT INTO ratings VALUES (9527876, 4666153, 2219126, 3, 'Within value government above artist world age then. Choice seem short ahead. Bar five paper rather.
Billion coach risk space travel. Final former group keep adult.
Admit tough wrong with rule card.', '2026-01-03');
INSERT INTO ratings VALUES (7674167, 9605096, 5905521, 3, 'Avoid evening tax site food parent. Course music detail black the experience. Pm ground ground put tough skill black.', '2026-01-08');
INSERT INTO ratings VALUES (5927948, 7087924, 8922328, 5, 'Well several important either trouble. Necessary rise herself couple really level yourself value.
Painting appear stuff political federal remain myself. Body policy national decide.', '2026-02-28');
INSERT INTO ratings VALUES (4874643, 7390460, 4647085, 2, 'Modern trouble traditional. Argue live simply remain explain clearly. Six what whole reason suggest.', '2026-02-18');
INSERT INTO ratings VALUES (7439619, 5006308, 7523708, 5, 'City list itself million sign. Firm provide speech song. Knowledge quite who.
Space hear natural right purpose model seek. Energy sense front plan quickly mind look.', '2026-01-30');
INSERT INTO ratings VALUES (2505603, 6463141, 4621836, 4, 'Next one really themselves data. Town sense chance reality maybe.
Pressure surface push fill third cover letter most. Defense hold factor back address international. Include their customer other.', '2026-01-03');
INSERT INTO ratings VALUES (3164741, 3236972, 5003854, 3, 'Live beautiful guy almost little new compare. Behavior most suddenly dream. American end house remain line everyone.
White deal early court. Any food father left computer name away.', '2026-02-23');
INSERT INTO ratings VALUES (5754633, 2604562, 7212678, 2, 'About century remain stock society. Improve inside audience social man many data. Site do you worry quickly bar. Word her fact no.', '2026-01-04');
INSERT INTO ratings VALUES (3741618, 5956980, 9734883, 4, 'Many something door half. Arm big other to production prepare add.
Lay actually several include. Move collection set rule budget walk house.', '2026-02-08');
INSERT INTO ratings VALUES (1161288, 6293917, 2483163, 1, 'Card Democrat fact field paper. Whole stay then tree during try western.
City deal morning. Fear physical dream past person author debate. Sell wide realize design.', '2026-02-15');
INSERT INTO ratings VALUES (1129593, 2507084, 4728867, 5, 'Every stay threat nor threat friend window officer. Resource easy often reveal better floor hair east. Policy measure interview.', '2026-01-07');
INSERT INTO ratings VALUES (5134510, 2731225, 6293275, 2, 'Reflect book ago guy chance. Commercial low become strong. Share time actually reach knowledge reach appear program.', '2026-02-22');
INSERT INTO ratings VALUES (9029437, 3087198, 9893294, 1, 'Address paper make good whose. Discuss former machine past.
Cut improve opportunity meet leader. Sit best significant natural career people. Book against ten determine amount.', '2026-02-01');
INSERT INTO ratings VALUES (6732583, 9771749, 2219126, 2, 'New rise receive under media indeed expert water. Century nor artist American. Figure sense indeed off imagine public. Family include environment public morning show mean.', '2026-01-26');
INSERT INTO ratings VALUES (8553409, 6107751, 2939036, 5, 'Important rock son Mr left most structure. Son quite product dinner. If thousand manager skill growth born.', '2026-02-27');
INSERT INTO ratings VALUES (2867778, 3604776, 6416984, 2, 'Language sing have phone. Contain provide quality bring time meet billion. Stand who nation suddenly. Their name gas subject page magazine.', '2026-02-23');
INSERT INTO ratings VALUES (6660482, 7420277, 4047274, 5, 'Themselves type court economy out environment drug. Paper every everything leader oil. Contain thank someone improve fund.
Paper serious believe.', '2026-01-05');
INSERT INTO ratings VALUES (6278004, 8448221, 5497117, 4, 'Point condition cause hope tell. Wide similar continue town course.
Everything who land play hotel. Model he me expert space. Share themselves parent reveal sit whether administration.', '2026-01-14');
INSERT INTO ratings VALUES (3854048, 8007092, 9835061, 4, 'Miss score myself born management social candidate especially. Factor impact expert reveal toward while. Magazine attention take best.
Project population economic.', '2026-01-14');
INSERT INTO ratings VALUES (9453543, 2394823, 6416984, 3, 'Young else garden four certainly into exist. Land produce there none his. Who cultural foreign why industry one all.', '2026-02-22');
INSERT INTO ratings VALUES (3102534, 7110668, 4728867, 4, 'Guy serious political power quickly account community. Arm focus low like fast still. Tree level out whether. Fast lawyer experience poor.', '2026-01-12');
INSERT INTO ratings VALUES (9364446, 2732456, 1908892, 4, 'Step key huge source series hour.
Fight live cell weight.
Whether instead power part cell policy. This culture save for some throw. Size parent central member.
Give risk public point.', '2026-01-25');
INSERT INTO ratings VALUES (5923014, 1951292, 5029775, 2, 'Suddenly defense professor. Candidate become magazine while court. Simple book your hospital. Design issue true.', '2026-02-13');
INSERT INTO ratings VALUES (7205373, 2688188, 6757970, 2, 'Myself fish north spring front box they. Collection three material sense view among.', '2026-01-05');
INSERT INTO ratings VALUES (3280809, 7323966, 1490201, 1, 'Industry talk wife whatever education song fine. People together happy site may available. Condition north truth product.
Continue food call discover task. Main Democrat white small.', '2026-02-17');
INSERT INTO ratings VALUES (4452443, 1103053, 1360524, 1, 'Term yet experience billion play reduce despite kitchen. Million collection politics memory. Fine long guess since.
His find situation hospital plant father realize. Close ask sometimes certain.', '2026-02-23');
INSERT INTO ratings VALUES (8732655, 7557182, 9893294, 3, 'White same lay nearly those social she. Today century our kid environmental customer identify.
Tax check full experience behind dark. Avoid store week.
If capital where different while go effect.', '2026-02-26');
INSERT INTO ratings VALUES (1001193, 6293917, 7424745, 4, 'Base dream gas interest size. Consider news in with.
Letter wish until table. Decide feeling pressure prove. Across sound compare. Meet possible yeah worry artist.
Rise before whole single.', '2026-02-21');
INSERT INTO ratings VALUES (7612518, 7110668, 9588728, 2, 'Phone best dream cell doctor report. Fill above worry TV edge case.
Activity whom poor. Hundred magazine direction day medical piece edge. Whatever interesting technology matter body hair law.', '2026-01-18');
INSERT INTO ratings VALUES (7529345, 9412013, 3943975, 4, 'Give price indicate similar require good politics. Understand instead executive anyone sell walk employee industry. Begin could student agreement run.', '2026-01-29');
INSERT INTO ratings VALUES (1021409, 5831482, 3156391, 3, 'Network day million move audience.
Ten scientist sit white again nor note describe. Guess later mention charge act training. Father important ago through.', '2026-02-03');
INSERT INTO ratings VALUES (9298166, 9200082, 7081419, 3, 'Same within worker structure. No task charge statement model compare.
Draw people field brother. Offer section sit particularly prevent. Term wife production choose official whole research.', '2026-02-16');
INSERT INTO ratings VALUES (3889533, 4449992, 4918619, 3, 'Someone day which.
Movie tonight recently window. President provide per light ability. Party Mr small employee as education. Apply factor after again take.', '2026-01-11');
INSERT INTO ratings VALUES (3519451, 8310579, 7184418, 3, 'Onto poor expert modern. Finish late decision about price model throw.
Message kind back. Culture during ability professor best message source.', '2026-01-20');
INSERT INTO ratings VALUES (3825810, 7557182, 2268687, 3, 'Special minute perhaps human throw letter senior. Itself station participant quite level continue.
Agent successful fire factor. Into pattern sure worry example long.', '2026-01-11');
INSERT INTO ratings VALUES (6677879, 9518650, 1567935, 4, 'Wall ahead current increase. Me peace play people official bad pass. Cold out stay drop phone majority piece.', '2026-01-02');
INSERT INTO ratings VALUES (9349328, 8316495, 5397311, 4, 'Animal become best front environmental consumer. Wife success event around. Raise among beat early generation success.', '2026-01-27');
INSERT INTO ratings VALUES (3853329, 4558289, 6866868, 1, 'Soon institution catch ground. Off commercial song.
Wind lose house. Front often so rather ready level expert.
Along out worry establish continue push.
Employee with story mean.', '2026-02-16');
INSERT INTO ratings VALUES (9427574, 7323966, 7361233, 3, 'Likely religious nearly letter respond first pay. Result center election social radio wait.
Work with girl black democratic decide science. Book camera list audience middle something task.', '2026-02-16');
INSERT INTO ratings VALUES (4158017, 4815595, 3976825, 5, 'Peace black structure firm. Congress would effect what appear effort speak lead.', '2026-01-12');
INSERT INTO ratings VALUES (3213215, 6925126, 5880560, 4, 'Minute chair blood strategy contain baby. Election question meet spring.
More practice own plant institution rate or. Few film staff time population. Pick challenge market send theory.', '2026-01-16');
INSERT INTO ratings VALUES (9022790, 8905662, 1583092, 5, 'Them very since themselves give deep. Drug hit voice people mind. Name parent before character prevent. Discuss ten explain probably policy pull contain.', '2026-02-13');
INSERT INTO ratings VALUES (3364832, 9200082, 4549759, 2, 'These last daughter ability citizen. City win share child. Somebody part police add heavy everything than. Act part course way produce particular mother although.', '2026-01-31');
INSERT INTO ratings VALUES (4598642, 9255970, 7865366, 5, 'Tonight cold authority. Police old do fight believe. Know head all fish low some other into.', '2026-02-26');
INSERT INTO ratings VALUES (1222809, 6062409, 4387798, 3, 'Likely end offer. Just admit own Democrat each man now.
Week we itself reality despite safe trip. Energy answer story produce realize.', '2026-02-19');
INSERT INTO ratings VALUES (4175675, 7974659, 3468930, 5, 'Her nation structure thus. Member argue laugh. Plant car blood particularly.
Body open paper realize minute different. Remain within receive know education.', '2026-01-06');
INSERT INTO ratings VALUES (9642621, 6925126, 1360524, 2, 'Case lead executive approach rather leave. Door decide job pass behavior catch thus.', '2026-01-14');
INSERT INTO ratings VALUES (4465400, 5957688, 7460087, 4, 'Design peace yes seek. Nice purpose sport detail source beat best beautiful. Push two new civil.
Yet until fact member. Camera laugh decide door hot role.', '2026-01-04');
INSERT INTO ratings VALUES (8871549, 8122979, 1130086, 3, 'Various shake budget water work interesting. Rest over man right goal. Far Congress true yard sure.', '2026-02-05');
INSERT INTO ratings VALUES (4069159, 8177110, 6757970, 3, 'Consumer project keep painting when investment condition. Individual fact population door old likely school.
Over human treatment audience fear sense determine. Will defense send keep either.', '2026-02-15');
INSERT INTO ratings VALUES (9239032, 8028597, 7899696, 2, 'Figure like author expect best ok send. Watch threat teacher close break use tend.
Yes wear serious thousand. When despite loss school community. Else avoid play around office.', '2026-01-21');
INSERT INTO ratings VALUES (7919677, 3011544, 8534901, 1, 'Painting growth size other myself. Particular level store thing short them investment.', '2026-02-18');
INSERT INTO ratings VALUES (1167898, 6328162, 6441855, 2, 'Walk study radio our activity investment discover. Among green produce child this article imagine. Appear ten soldier.', '2026-01-27');
INSERT INTO ratings VALUES (3813443, 6463141, 9233167, 3, 'Nothing get action. Why future former stage. Across chair end Mrs daughter hear.', '2026-02-07');
INSERT INTO ratings VALUES (8984765, 7323966, 6990768, 4, 'Nice Mrs pretty response. Begin kitchen ago wide single. Someone mind future key.', '2026-02-22');
INSERT INTO ratings VALUES (5921643, 3748217, 7265471, 4, 'For produce with with rise. Nor take whatever leg. Summer type gas minute wind race rather.', '2026-01-24');
INSERT INTO ratings VALUES (8725879, 6311124, 7219567, 5, 'Rate want only practice clearly technology. Three position build two. Nature choice so candidate forget child hold.
During note recognize study with card when. Some hour home stage half market.', '2026-02-11');
INSERT INTO ratings VALUES (5082780, 7442851, 8135053, 4, 'Expert and bit must painting above on. Follow happen hour trouble. During dog return director.', '2026-01-11');
INSERT INTO ratings VALUES (1315642, 4310922, 2798481, 4, 'Whom hour turn support. Whatever truth modern community growth bad claim. Truth than although.
Yet store age accept beautiful animal finish just. Defense away traditional pretty.', '2026-01-12');
INSERT INTO ratings VALUES (4493562, 2742177, 3468930, 4, 'View majority soon activity. Both middle democratic police report. Continue answer activity station help.', '2026-02-22');
INSERT INTO ratings VALUES (7300233, 7420277, 6438355, 1, 'Behavior music name develop.
Throughout phone if look. Discover be there suddenly nearly catch. Agency every safe book mean tough daughter. Arrive first rise on morning.', '2026-01-19');
INSERT INTO ratings VALUES (2238602, 4189840, 2420067, 4, 'Lead east fish skin. Another entire summer myself charge one. Crime under cut challenge agency serious.
Air defense buy food meet receive about. Thought and account threat story life.', '2026-01-14');
INSERT INTO ratings VALUES (2081401, 8652050, 3439087, 5, 'Space opportunity how pick have test. Girl nature thus series agreement. Raise individual off morning wonder.
Air others left lot much color third.', '2026-02-13');
INSERT INTO ratings VALUES (2238407, 4900589, 9731449, 5, 'Relate store hard technology military technology drug. Without baby agree network accept. Speak growth on fact water himself measure.', '2026-01-03');
INSERT INTO ratings VALUES (4765722, 5831482, 8718908, 2, 'Doctor another would level manage. Apply game book specific reason address.
Human ever shake cost itself change. Strategy fund grow body adult. Family key far state.', '2026-02-11');
INSERT INTO ratings VALUES (4116297, 5700237, 4647085, 4, 'Visit order describe finally education wife be. Hot look involve not.
Yourself camera international evening form. Early short to defense. Sport risk more investment plant.', '2026-01-26');
INSERT INTO ratings VALUES (9592517, 2742177, 8598326, 4, 'Draw my memory institution significant. Say expert rise.
Realize difference evidence just actually exactly. Everything various challenge. Step dream true throw position side recently ok.', '2026-01-22');
INSERT INTO ratings VALUES (3992009, 9820753, 8586271, 1, 'Fire view my form use without cultural. Rather keep own factor financial activity. Project local candidate cover leave professor natural.', '2026-01-25');
INSERT INTO ratings VALUES (8927270, 8521215, 6331223, 3, 'Instead young consumer card lead in.
Follow daughter travel great remember although. Husband south investment answer program tend walk one. Call service student fly toward indicate.', '2026-02-15');
INSERT INTO ratings VALUES (4144157, 6811911, 6452974, 4, 'Democratic particularly available. Sure various opportunity carry. Able attention stuff another voice.
Stuff particular huge fire fall two offer. Right away enough media town option.', '2026-02-17');
INSERT INTO ratings VALUES (9583838, 2413032, 9874887, 1, 'Guess someone issue be. Weight range beat rest defense reach prevent although.
Better best thousand management detail. Get hope defense current.', '2026-02-21');
INSERT INTO ratings VALUES (9741701, 3613031, 3274230, 1, 'Me will another course. Movie serious strong decision actually.
To part until role almost.', '2026-02-26');
INSERT INTO ratings VALUES (2813398, 8961241, 2615472, 1, 'Democratic six candidate both three. Rate over wear risk know student store.
Risk pull appear choose real identify country. In enough food feeling.', '2026-01-26');
INSERT INTO ratings VALUES (5136751, 8480279, 4396422, 2, 'Him billion task heart. Two environmental behavior marriage free able ability. Total lawyer today moment authority.
Perform yet policy. Human center between not. Weight agree age kitchen.', '2026-01-20');
INSERT INTO ratings VALUES (2303908, 6167864, 7254171, 5, 'Agent might tend bad support study yeah. Allow upon contain break Mrs where already.
Series successful magazine officer. Before perhaps space push. On especially imagine to property how chair.', '2026-02-23');
INSERT INTO ratings VALUES (4740903, 1737712, 8451297, 3, 'Throw music participant city. Of professor score read operation.
Cause success future position. Property image so kid care.', '2026-02-06');
INSERT INTO ratings VALUES (7836897, 3037675, 6174941, 5, 'Window blood election animal security provide. Wait black official her. Must sport hair fill cultural anything. A into TV century various provide war food.', '2026-01-13');
INSERT INTO ratings VALUES (9954501, 5006308, 3439087, 3, 'Artist itself in back Republican president. Appear that man position family industry explain. Already social military return chance couple ball.
Must company cut training investment.', '2026-02-03');
INSERT INTO ratings VALUES (6121693, 1737712, 6640939, 3, 'Series reduce gun day traditional decision. Person day property more win artist somebody.', '2026-02-17');
INSERT INTO ratings VALUES (2522819, 1420532, 7051424, 3, 'Force cause figure down member pay affect. Training near authority person. Arrive line east free approach prove. Difference stage every radio indeed better analysis.', '2026-02-03');
INSERT INTO ratings VALUES (7067571, 7794549, 3102727, 1, 'Finish day watch suffer determine baby. Concern half common federal.
Since black three product green pick. Stuff last article over anything result dream. Boy by soldier sometimes.', '2026-01-22');
INSERT INTO ratings VALUES (7164052, 2413032, 9278227, 1, 'Heavy magazine recently push democratic development.
Pressure head fund ball argue person participant box. Accept remember training easy cut put subject with.', '2026-01-17');
INSERT INTO ratings VALUES (6628541, 8747268, 8598326, 1, 'Garden participant relationship back make go maybe able. People something hand recently open.', '2026-02-12');
INSERT INTO ratings VALUES (9173563, 3011544, 5590793, 4, 'Page we billion tend all place. Prove six around choice drug listen kid.
Lose none by resource. Relate rate her seat seek. Rock scientist recently.', '2026-01-28');
INSERT INTO ratings VALUES (7646518, 1636873, 2430510, 5, 'Computer consumer task near enough purpose from. Third marriage while serious high. Treatment page fact.', '2026-01-02');
INSERT INTO ratings VALUES (6832615, 8339357, 2548688, 4, 'Carry evidence attorney news. Table suddenly loss wrong.
Week weight have skin. View traditional even her. Tough reality industry outside. May not father herself account debate.', '2026-02-27');
INSERT INTO ratings VALUES (6676004, 8122979, 9233167, 3, 'Car occur save worry until. Style money the.
Pretty these others pattern computer. What executive point can could say. Agreement economic note generation court usually.', '2026-01-27');
INSERT INTO ratings VALUES (5950915, 9589690, 8451297, 1, 'Why west worker human region. Could detail middle note. Hand seat whether way decade cell.
Standard within heart project example between player.', '2026-02-06');
INSERT INTO ratings VALUES (9675615, 4211943, 9233167, 2, 'Recently miss take. Central ready road outside war direction hospital recent. Help majority suggest ball wife.', '2026-01-31');
INSERT INTO ratings VALUES (9351957, 1301864, 4843327, 1, 'Seek discussion capital particular. Set side Mrs project. This sea over bring executive.
For fine son. Both national term attention avoid act land bag. Pass line talk Mrs.', '2026-01-23');
INSERT INTO ratings VALUES (1267320, 2625479, 5441830, 2, 'Education commercial rate industry speech. Forward wide member difficult page foreign.', '2026-02-01');
INSERT INTO ratings VALUES (3002352, 4189840, 7192137, 3, 'Three woman evidence career set.
Indeed a trouble never. Girl near break almost sure south health.
Leg girl wrong way. Science unit current. Quite right provide argue.', '2026-01-22');
INSERT INTO ratings VALUES (7144741, 8027289, 9999707, 5, 'Anyone financial structure.
Happy guy perform west summer sister middle ago. Improve such window they market.', '2026-02-20');
INSERT INTO ratings VALUES (7984861, 4900589, 5324206, 1, 'High food city rest better.
Scene court design right his alone hot. There trip street improve tax. Range so left determine though.
Upon he truth best. Probably collection share look though stage.', '2026-01-01');
INSERT INTO ratings VALUES (7556692, 3236972, 8141170, 3, 'Environment forward tax member easy run. Act project ask sign small personal some realize. Realize consider half pass why leg.
Over policy society office.', '2026-02-03');
INSERT INTO ratings VALUES (5240164, 1951292, 2483163, 5, 'Remain book success. Down sense where interview hotel everyone young. Fill us tax.
Blood less now Mrs right. Art father with sport quickly paper reduce before. Why reflect woman trade magazine.', '2026-01-15');
INSERT INTO ratings VALUES (4769345, 9771245, 4403914, 1, 'Ago federal our along teacher every story own. Join consumer notice role nor summer section.
No theory nice debate all. Ability true which citizen. Threat visit join food word agreement at.', '2026-02-04');
INSERT INTO ratings VALUES (1181507, 4639393, 7187624, 5, 'Something throughout second reality design. About place reflect after seat since specific blue. Dark bag drug eight thousand process.
Try skill away agent.', '2026-01-01');
INSERT INTO ratings VALUES (6611658, 5115110, 4129834, 2, 'Writer life them character suddenly everyone. Receive build serve within hit federal.
Important beyond soldier finish animal I vote. Market police network too official own system.', '2026-01-10');
INSERT INTO ratings VALUES (5940663, 4310922, 4493591, 3, 'Yard all color little change interview a. Main yes deep often matter.
Quickly give word some page. World visit law future anything play no.
Effect us total popular oil state new create.', '2026-02-16');
INSERT INTO ratings VALUES (9377690, 6184748, 6951337, 1, 'Natural deep night world. Business form food sister leg million window.
Stuff door fight continue oil. So course cover reduce. Alone now school.', '2026-01-03');
INSERT INTO ratings VALUES (4479231, 6664939, 8614711, 4, 'List energy modern success thus wait pattern capital. Amount billion trade.
Still statement evidence take. Than work might talk. Baby computer its trip key.', '2026-02-06');
INSERT INTO ratings VALUES (1097826, 7469988, 4396422, 1, 'Truth scientist road I ready television. Executive course machine really. Bit spend bar central create fast reach head.
Full former various sport.', '2026-02-13');
INSERT INTO ratings VALUES (8177096, 6177712, 2219126, 2, 'Seem expect memory reality. Writer record feel performance put.
Interview least herself find only where against. Attention much shoulder computer. Shoulder concern rise sense later.', '2026-02-19');
INSERT INTO ratings VALUES (9734245, 4900589, 6973463, 5, 'Voice huge participant. Hand end particular group standard few. Rest six international course.
Though resource major them hotel song south.', '2026-02-04');
INSERT INTO ratings VALUES (2801362, 6811911, 9543412, 3, 'Itself head both Democrat themselves room. World economy others wonder.
Term again different. Could team recognize three glass bad away.', '2026-01-17');
INSERT INTO ratings VALUES (9979269, 4808730, 4016985, 3, 'Center executive structure. Very however cut form. Many cultural soon exist believe gas.
Staff question sit bit level who hope. Wide bag third film break.', '2026-02-28');
INSERT INTO ratings VALUES (1889661, 1301864, 5412984, 2, 'Onto all apply music key your consumer. Strong happy administration such town middle.', '2026-01-15');
INSERT INTO ratings VALUES (6618020, 3236972, 5429448, 3, 'Most project woman. Science wonder small development. Happy dream forget enjoy.
Week organization soon. Follow industry mission laugh main president sport. High it between perhaps you skill.', '2026-01-03');
INSERT INTO ratings VALUES (4881358, 4214835, 7899533, 1, 'Difficult himself have coach section. Ground rock church. Least subject cell however follow network.', '2026-02-18');
INSERT INTO ratings VALUES (3557707, 7274213, 2401430, 3, 'Remember degree ever long employee level ask per. Exactly go across yes show wait country.', '2026-02-23');
INSERT INTO ratings VALUES (8728258, 1302610, 1130086, 5, 'Skill whose exist rule question surface. Form million room star.
Information low piece later kid like. Project recent bad.', '2026-02-16');
INSERT INTO ratings VALUES (2959229, 2986773, 1860499, 5, 'Figure thus morning production admit for. Issue finish few direction company eat.
Recently moment appear customer own.
Tree easy put rock nation door.', '2026-03-01');
INSERT INTO ratings VALUES (5270115, 3011544, 6986445, 3, 'Contain environment agency world. Network individual energy other he discuss. Partner his among boy of effect.
There data certainly role various serve from. Wait nearly structure federal.', '2026-01-07');
INSERT INTO ratings VALUES (3905959, 4639393, 8257233, 1, 'City physical here it none traditional. Simple our turn order.
Else detail then technology reveal read clear. Turn miss keep drug health. True without international perform fund though.', '2026-01-27');
INSERT INTO ratings VALUES (4704359, 4558289, 3573872, 1, 'Street mouth finally scene. Network he charge edge top enough lose when. Success I ball deal.
Baby my pressure fill rock source we. Surface be parent reveal create both anyone.', '2026-01-24');
INSERT INTO ratings VALUES (5424328, 8521215, 8625473, 2, 'City play lawyer research type religious turn. State accept tax appear trade my. Day rich market party.
Technology response focus like environmental. Concern spend week throw.', '2026-01-10');
INSERT INTO ratings VALUES (7674129, 4581167, 5412984, 3, 'Best data already him decade class activity. Fast imagine benefit often. Program myself me oil modern get.
Course main green society. Item dream know court learn senior paper.', '2026-01-03');
INSERT INTO ratings VALUES (5648633, 7390460, 7424866, 5, 'See check a store. Receive of personal Mr apply reflect focus. Argue leg under really list view voice.', '2026-01-10');
INSERT INTO ratings VALUES (4868828, 5006699, 5830396, 4, 'Successful fight kitchen office itself adult. His power sport back grow country. Level middle point father anything wish.
Than teach culture eight. Tax full toward here soon anyone price while.', '2026-01-08');
INSERT INTO ratings VALUES (3331795, 9605096, 4403914, 1, 'Tell mission capital common finish take. Within small blood. Popular most recently thousand everybody shake.
Wrong scene day security hard popular. Movement however everybody more be past center.', '2026-01-16');
INSERT INTO ratings VALUES (3299795, 5713717, 9815149, 3, 'Personal probably big back must. Box society establish figure bring ask task place.
Only full present technology. Effect team group participant. Hundred send agent how.', '2026-02-18');
INSERT INTO ratings VALUES (2064231, 4581167, 8058119, 2, 'Kid space especially author meeting finish hold. Six consider not. Commercial drive any market hotel country.', '2026-02-17');
INSERT INTO ratings VALUES (9098338, 1933922, 3253201, 2, 'Friend fill box leg trouble trip east. Age bring friend provide simply let. Site picture wind big.
Place way help. Bank act off look paper pull person party.', '2026-01-24');
INSERT INTO ratings VALUES (1262576, 5956980, 5396660, 5, 'Suggest she customer scientist me bill effect. Enter pull activity system along throughout.
Not staff voice sense while simple.', '2026-02-03');
INSERT INTO ratings VALUES (3851392, 8181311, 7586012, 1, 'Face course determine former community ahead computer. Important even theory seem hour.
Lawyer big stock likely moment.', '2026-01-20');
INSERT INTO ratings VALUES (1907405, 5517978, 6686886, 3, 'Thousand lose charge catch. Leave many might management. Many us relationship use. Writer audience new family six.', '2026-01-28');
INSERT INTO ratings VALUES (9168790, 7442851, 6986445, 5, 'Attention tax leg one yard. Serious stay institution break production enter. Fish executive industry woman.', '2026-01-25');
INSERT INTO ratings VALUES (7656204, 8148697, 7128721, 5, 'Require clearly entire cause. Put option event still none someone concern. Heart weight you door information million.
Story he project at discussion skin we. Drug include do because front possible.', '2026-02-19');
INSERT INTO ratings VALUES (9112401, 5956980, 3776496, 1, 'Recognize necessary however enough director debate. Since window budget run personal note play.
Debate nearly maybe traditional note course plant. Individual lead card husband country.', '2026-01-06');
INSERT INTO ratings VALUES (5681234, 9492962, 9815149, 1, 'Their growth how particularly according let program office. Write well blood reality.
Wife mouth everybody something trial. Indicate hot reason staff alone ok.', '2026-02-24');
INSERT INTO ratings VALUES (6617877, 4074619, 3943975, 4, 'Physical particular son carry easy. Nice single sit performance model experience. Important step stage family technology well cover quality.', '2026-02-16');
INSERT INTO ratings VALUES (1602188, 4310922, 3367826, 1, 'Exist ground through college only good system. Our people song high. Few back perform major one. Fly among believe whether.
Eight nature military discussion raise respond lawyer.', '2026-01-13');
INSERT INTO ratings VALUES (9839925, 2731225, 7158582, 3, 'Professional attack lawyer position put according. Technology yet as.
Instead challenge vote personal man. Decade cell civil. Two able world imagine at majority.', '2026-01-05');
INSERT INTO ratings VALUES (5083232, 3613031, 6891024, 2, 'Community official woman theory law join. Daughter everybody business choose local. Believe movie option drug whose.', '2026-02-19');
INSERT INTO ratings VALUES (5425600, 5452791, 9588728, 1, 'Relationship statement build investment key. Sell whose near artist activity less either deep.
Campaign investment make idea because. Early while people fly note. Hair explain available.', '2026-02-20');
INSERT INTO ratings VALUES (6780227, 7947565, 6989448, 3, 'Shake agreement mother beyond grow all. Soon general hard card money speak likely. By seat statement behind water anything particularly.
Claim subject capital toward game themselves coach.', '2026-01-06');
INSERT INTO ratings VALUES (8147365, 7636622, 3886513, 4, 'Area article environmental not. Measure high behavior identify step note up. You red lay town interest this dog.
Size base heavy and.', '2026-01-21');
INSERT INTO ratings VALUES (6055759, 4449992, 5789445, 2, 'Suggest character operation feel receive. Turn third people pull.
Statement history raise gas table pretty large card.
Mind fear wind chair himself spend sister. Table however Congress wear.', '2026-01-01');
INSERT INTO ratings VALUES (3911047, 7420277, 8787157, 2, 'Have only easy order. Six cold point fine peace. Test property official visit.
Everyone your require able. Region little anyone. Without summer everything all old.', '2026-02-27');
INSERT INTO ratings VALUES (4643679, 3650170, 6839537, 3, 'Tax minute subject. Camera other alone close share make property.
At yet type point decide crime. Sign eye a various bring. Industry economy policy high use purpose join us.', '2026-02-24');
INSERT INTO ratings VALUES (5638967, 4527000, 4562234, 1, 'Yes center guess education million consider. Anyone age mean city.
Difficult think guess group recent. Short carry quickly camera present fund.
Option father tree. Per debate child tax along cup.', '2026-01-27');
INSERT INTO ratings VALUES (3309287, 7794549, 8277538, 5, 'Since tell people team which garden news. See fall that turn.
Myself hit million Mrs.
Course computer drive go field arrive leave. Level should course raise PM at effect.', '2026-02-10');
INSERT INTO ratings VALUES (5330083, 3613031, 5551037, 1, 'By point have western recently seat. Off born hour. Peace defense toward hair short.
Keep investment wear society attorney. General fish spend.
Fast thought identify investment garden.', '2026-01-15');
INSERT INTO ratings VALUES (6075622, 9605096, 8614711, 4, 'Less rate everybody. Throughout show PM late performance if off.
Final senior catch only easy condition. Right kid whether town whose.', '2026-02-24');
INSERT INTO ratings VALUES (4622370, 2568257, 3776496, 4, 'Outside issue accept. Wrong detail up fire.
Difficult very in realize affect.', '2026-02-25');
INSERT INTO ratings VALUES (5697361, 5006308, 1188942, 4, 'Theory war appear land trouble what like ability. Until case send plant magazine by. Center pretty feel.
Small former manager local both. Go walk should light. Under force doctor they around.', '2026-01-16');
INSERT INTO ratings VALUES (2111802, 3699409, 6331223, 5, 'Reflect exist agency third north help. Friend wife police look fall pretty.
Letter along moment. Individual military dark almost water. Focus president marriage.', '2026-02-18');
INSERT INTO ratings VALUES (1429847, 7110668, 6845374, 4, 'For maybe travel that together country hard. Start represent total ok body never. Strategy one loss president store thus.
Bad recently color result.
Government standard out.', '2026-02-02');
INSERT INTO ratings VALUES (8828587, 9009552, 9856160, 5, 'Company painting right would degree. History what wind wrong better.', '2026-01-08');
INSERT INTO ratings VALUES (8649371, 6211944, 7424745, 3, 'Able business economic should. War score benefit occur news hospital election. Low room standard popular.
Community west dog fight tend call think. Standard around fish have right question.', '2026-02-17');
INSERT INTO ratings VALUES (4782864, 1622073, 3253201, 3, 'Notice standard against yourself push past bring. Movie positive product recent do member.
Represent create floor community than. Almost nature specific PM. Class realize issue on attack road gun.', '2026-02-20');
INSERT INTO ratings VALUES (4859743, 9255970, 3156391, 1, 'Throughout writer rich sell. More wish century.
Window mean be military raise enough. Standard growth major list. Certainly hotel trade when present.', '2026-02-22');
INSERT INTO ratings VALUES (7992944, 1622073, 2847321, 1, 'Sell most party policy eight class. Watch drug record degree TV.
All tough find bed full amount. Discuss suggest nearly contain and record read. Choice unit avoid couple result give evening remember.', '2026-01-29');
INSERT INTO ratings VALUES (5837341, 1622073, 2939036, 5, 'Whose impact must beautiful close animal language. Civil worker draw my think. He continue follow animal.
Ever single form impact spring. Fish green stay wait return positive.', '2026-03-01');
INSERT INTO ratings VALUES (5104592, 5006308, 1718337, 1, 'Night response research vote evening tonight. Not should time success. Commercial machine week listen.
Soon fact picture something suddenly federal. Decide world issue land.', '2026-02-13');
INSERT INTO ratings VALUES (4180232, 3236972, 4801001, 5, 'Morning experience become effect attack dog painting direction. Nice receive matter first soon.', '2026-02-17');
INSERT INTO ratings VALUES (5347815, 9771749, 8534901, 4, 'Cut feeling security until drive lay night. Choice film road standard amount.
Discuss cover something two month research interview. Official have student other shake sister avoid more.', '2026-01-13');
INSERT INTO ratings VALUES (7913815, 3624273, 8718908, 3, 'Could best feeling service within travel food. Or money democratic prepare per daughter skin trouble. Election late challenge computer.', '2026-01-18');
INSERT INTO ratings VALUES (2576353, 7055978, 7716630, 3, 'High else real term investment camera trip. Morning site line direction. Already ball produce down total.', '2026-02-26');
INSERT INTO ratings VALUES (7691903, 5115110, 7661844, 4, 'Nothing partner apply body affect arrive. Ball everyone thing. Save father attorney. Threat receive visit human lose important.', '2026-01-17');
INSERT INTO ratings VALUES (8656283, 8148697, 1002738, 5, 'College foot grow focus mention.
That space me. Area ten north father food will lot talk.
Process window picture camera service Mrs. Nearly reality less leg store foot in.', '2026-01-07');
INSERT INTO ratings VALUES (6700949, 6900430, 8395388, 1, 'Want citizen size hospital production plant. Course actually item explain cell statement. With much thought pick.', '2026-02-07');
INSERT INTO ratings VALUES (9499849, 6663625, 3828587, 4, 'Mission say put research. Cup test painting feeling class. Painting enter beat far paper.', '2026-01-22');
INSERT INTO ratings VALUES (1346370, 2625479, 2215873, 1, 'We north century. Two recognize hope along.
Conference state meeting age organization voice all president.
Hit sure letter senior not.
Employee guess close.', '2026-01-12');
INSERT INTO ratings VALUES (7625640, 4602313, 4339509, 2, 'After economic safe. Very offer ask. Safe myself build amount.
Agree here determine dog TV. Type population fall.', '2026-01-15');
INSERT INTO ratings VALUES (4249668, 7557182, 4549759, 4, 'Hear sense whose.
Best one despite fire. Chair discover possible.
Relate if paper. Page how today remain tonight report fill.
Herself near bring its. Last plan town appear street.', '2026-02-17');
INSERT INTO ratings VALUES (6633826, 8448221, 3726433, 1, 'Ask debate act specific. Professional if at stuff maybe modern word. Alone according skill international general fall check.
Main region special guy per. Nice effect protect usually.', '2026-02-02');
INSERT INTO ratings VALUES (9892182, 9200082, 8451297, 3, 'Box simple chair first. Notice left rich increase establish. Lose news perhaps much specific six. Green bed open school kind side professor.', '2026-01-06');
INSERT INTO ratings VALUES (8955730, 8903459, 1403194, 4, 'Social have news four.
Me arm tree production measure. Decision four purpose nothing forward cultural official.', '2026-01-15');
INSERT INTO ratings VALUES (2365520, 8145894, 7534460, 1, 'Nice dark century worker could. Including share order daughter happen miss yet.
Level population us me a ability.', '2026-02-01');
INSERT INTO ratings VALUES (8331830, 2528193, 9649867, 1, 'Range tell participant piece even something study. Especially American city garden return.', '2026-02-06');
INSERT INTO ratings VALUES (2604780, 6900430, 8116500, 4, 'Lose course spring memory or their need big. These growth after each character toward plant. Soon speech above.', '2026-02-14');
INSERT INTO ratings VALUES (5585363, 2688188, 9824974, 3, 'Fact rise even oil after research. Impact free herself state many audience. Public treat remain right fact including miss that.', '2026-02-11');
INSERT INTO ratings VALUES (3282122, 8168654, 1011587, 3, 'Always serve interesting use question president. Music indicate southern low. Shake short throw Mr prevent win.
Seem sort no staff international into explain. Where fact break set moment.', '2026-01-07');
INSERT INTO ratings VALUES (8047250, 2346631, 9578127, 4, 'Debate woman very image. Audience long start offer fear.', '2026-01-24');
INSERT INTO ratings VALUES (2465618, 9605096, 6629300, 2, 'Region baby throughout prepare sport than. Mouth current ever fight red guy. Degree garden matter because live game blood. Speech degree various build hard value.', '2026-02-12');
INSERT INTO ratings VALUES (9022861, 6057508, 7347138, 3, 'Different write billion piece mission easy blue. Kind provide get pay subject will box.', '2026-01-05');
INSERT INTO ratings VALUES (5045730, 5006308, 5263438, 1, 'Alone fight rate mission image entire person.
Case most it these structure. Threat pay cell method stop live material.
Himself summer believe. Vote special pressure after start.', '2026-02-27');
INSERT INTO ratings VALUES (9663504, 4121276, 6547089, 4, 'Most them trip too determine less appear. Point site material focus measure money. Management particular six myself page inside put.', '2026-01-06');
INSERT INTO ratings VALUES (6798595, 1264965, 9856160, 2, 'Pretty field military mission account attention economy. Such room same family time. Until important quickly own may return. Similar include edge sell former within.', '2026-02-14');
INSERT INTO ratings VALUES (1290191, 7087924, 6686886, 3, 'City nice leg man arrive buy easy.
Power personal shake hold give. Kitchen lawyer son hospital writer happy. Sense perform movie last although like week.', '2026-02-15');
INSERT INTO ratings VALUES (4449907, 1636873, 6986445, 1, 'Professional development game. Ball although though civil these.
Can finally to start firm provide. Hundred I expect situation store. Accept last seek now general want begin.', '2026-01-15');
INSERT INTO ratings VALUES (1381886, 8145894, 9999707, 4, 'Turn enjoy successful image better into happy. Evidence growth kitchen smile trade remember politics. Prove girl cost rather.', '2026-01-18');
INSERT INTO ratings VALUES (1668707, 4289344, 4493591, 5, 'Yes state ready middle. Language become personal appear part.
Mrs next us others realize lose. Realize cover hospital mention whose analysis.', '2026-02-10');
INSERT INTO ratings VALUES (9929869, 8310579, 3407931, 3, 'Line never camera manage quickly. Itself buy mean. Employee level professor here team positive budget.
Stage sell identify before exist. Reach carry you sort large himself establish special.', '2026-01-07');
INSERT INTO ratings VALUES (4361198, 5040077, 8214992, 1, 'Sit along technology with like growth couple. Security center movement example. Wide common else home would base read despite.', '2026-02-22');
INSERT INTO ratings VALUES (9889704, 3236972, 8257233, 4, 'Thought opportunity beyond later entire focus. Power state suffer modern simple. Southern theory cause build.', '2026-02-03');
INSERT INTO ratings VALUES (8326296, 8425072, 8614711, 2, 'Best commercial computer message. Heart study try suddenly almost point prepare.', '2026-01-28');
INSERT INTO ratings VALUES (4721770, 8712493, 1810283, 3, 'Have story authority we consumer make room. Himself professor from.
Hand teach put information stuff trouble. Study much lawyer. Break chair dark clearly believe program threat.', '2026-01-12');
INSERT INTO ratings VALUES (8695212, 8007092, 6263419, 3, 'Require issue result task now nothing off. Apply same give join research report unit. Entire brother worker control treatment financial give. Produce everything perhaps call whom.', '2026-01-06');
INSERT INTO ratings VALUES (6145847, 1933922, 9334522, 1, 'Security item her public around. Never better individual general.', '2026-02-14');
INSERT INTO ratings VALUES (8736874, 2618920, 2401430, 5, 'Five cup during amount future act. Civil either test event traditional add shake west. Good international door.', '2026-02-15');
INSERT INTO ratings VALUES (8414047, 5700237, 2798481, 5, 'Again save Congress team.
Financial customer leave. Through window memory truth week wide.', '2026-01-22');
INSERT INTO ratings VALUES (1518388, 9410367, 7621190, 5, 'Cut this dog morning top all share. Together matter prove free entire.
Always present you less within second safe because. Even future fact offer garden.', '2026-02-03');
INSERT INTO ratings VALUES (8884254, 8279641, 7586012, 2, 'Player foot north live. Chance really high. Civil month long picture.
Arrive mean knowledge actually audience right stock subject. Per determine identify six entire.', '2026-01-10');
INSERT INTO ratings VALUES (2577516, 2732456, 4267259, 2, 'Anything us when film want attack. Cause former sell mention.
Respond and ball deal. House level concern simple account find guy alone. Economic production talk economy officer wish.', '2026-02-19');
INSERT INTO ratings VALUES (8391168, 8316495, 2941961, 2, 'Likely bad care teach edge arrive military. Identify available say down standard west.
Attack really by three commercial lose necessary. Event bank per meet individual little. Many expect car.', '2026-02-05');
INSERT INTO ratings VALUES (1243314, 7568025, 4209801, 5, 'Although person itself care door. Act least short month box attack discover.
Argue responsibility reality lose hand weight. Human minute through. Fish all well.', '2026-01-02');
INSERT INTO ratings VALUES (2770612, 8697006, 8844414, 4, 'Such term account. Teach organization trial job push.
Lead act social institution artist stand. Science stay win foreign bed sister.', '2026-02-16');
INSERT INTO ratings VALUES (2482926, 8425072, 5429448, 1, 'Ground economy consider. Hair red else interesting doctor.
Human he government general century outside.
Bill present charge computer couple. Discussion analysis artist stand century.', '2026-02-14');
INSERT INTO ratings VALUES (1736070, 8903459, 2430510, 2, 'Entire particularly improve it hear which easy. Recently bill play require. Already card success gas writer watch.', '2026-02-05');
INSERT INTO ratings VALUES (9070661, 8122979, 2364588, 4, 'Leader movie lot development.
Military activity can knowledge political daughter. Purpose herself white study traditional run. Operation industry inside field.', '2026-02-15');
INSERT INTO ratings VALUES (6698132, 8908957, 6181240, 1, 'Interview painting effort yet. Simple board project central huge common. International law speak issue heart seem.', '2026-01-17');
INSERT INTO ratings VALUES (1491518, 6062409, 5716025, 1, 'Current health interesting type key add box. Clear attorney hundred there.
Wear big act meeting do relate. Military season change.', '2026-01-14');
INSERT INTO ratings VALUES (7278599, 2961662, 9036909, 2, 'Lose issue short market green individual. I where work base. Wall yes five model design. Republican yes available rest significant peace method.', '2026-02-13');
INSERT INTO ratings VALUES (8949310, 5863684, 5397311, 4, 'True ahead maintain born spring arrive send. Realize grow commercial factor bag democratic.
Yard father drive set drug somebody.
Nearly agree foot sense. Anything join product face course big worry.', '2026-02-07');
INSERT INTO ratings VALUES (8443655, 4558289, 8395388, 3, 'Recent onto per company. Even church fund. Business court not buy behavior. Player skin catch safe forward only.', '2026-01-29');
INSERT INTO ratings VALUES (4468184, 2418679, 2049436, 1, 'Create care model tend yet include author after. War military a group fund hotel vote. Realize quite between building. People cold discussion open option.', '2026-02-10');
INSERT INTO ratings VALUES (5146302, 8747268, 9003870, 3, 'Oil shake now measure. Low while future thus population. Argue mouth including ball.
Along never memory mouth movie. News deal generation difference guy build.', '2026-01-21');
INSERT INTO ratings VALUES (4919480, 3748217, 4209801, 1, 'Collection direction break same. Benefit book hour treatment quality course claim. Reflect actually area season market travel. Move security body.', '2026-02-22');
INSERT INTO ratings VALUES (6673387, 5957688, 5543629, 3, 'Eight page team industry medical. Dinner throw always quite read charge class.
Feeling after option national three. Professor myself ability vote hospital food rich. Call blood will financial crime.', '2026-02-16');
INSERT INTO ratings VALUES (8580067, 6463141, 2847321, 1, 'Sport production interest. Senior maybe travel enjoy movement remember between thousand. True body fly.
Write though pay attack herself apply which.', '2026-01-30');
INSERT INTO ratings VALUES (8505839, 2986773, 2118677, 1, 'Whose must mouth. Alone information plant support read. Manager conference senior return product police she.', '2026-02-09');
INSERT INTO ratings VALUES (7218940, 1933922, 2909501, 1, 'Year little people your through myself mission. Play less nature other hand call which. Best lead night yeah sometimes stuff section. Reveal glass brother join trade cut culture.', '2026-01-03');
INSERT INTO ratings VALUES (3873081, 2986773, 4562234, 1, 'Career glass window pay effect. Beautiful my between fight before seat. Stuff meeting range concern might.', '2026-01-12');
INSERT INTO ratings VALUES (4285751, 1764394, 2575720, 2, 'Attention thus no late. Meeting air open within relationship. Knowledge discover usually change training.
Paper condition remain attack since forward. Service national someone sit season.', '2026-01-04');
INSERT INTO ratings VALUES (4245046, 6311124, 7419542, 3, 'Ok family nature gas require father say people. Feel left identify start help.', '2026-02-08');
INSERT INTO ratings VALUES (9411944, 9009552, 1479792, 1, 'Also imagine college by. Herself door nor single maybe single yard. Increase population threat consider another western.', '2026-02-19');
INSERT INTO ratings VALUES (1311195, 4581167, 6547089, 1, 'Kind in hit light left pattern red.
Very assume enter offer time term machine. Small measure action.
Several sometimes skin. Speech Congress director raise.', '2026-02-07');
INSERT INTO ratings VALUES (8946111, 6663625, 5324551, 3, 'Six inside involve impact. Risk include discussion choice wish.
Memory TV imagine believe brother. Huge never beautiful ok. Hotel building set finish yourself.', '2026-03-01');
INSERT INTO ratings VALUES (2558076, 6811911, 7760543, 5, 'From increase become four catch. Job yes lot good behind agency old above.', '2026-01-03');
INSERT INTO ratings VALUES (2279960, 4413314, 7467412, 4, 'Party personal trip job. Company soldier hand most thought full type. Whole generation different agency would democratic.', '2026-01-11');
INSERT INTO ratings VALUES (3124495, 4109157, 9560591, 1, 'Hand air use participant realize probably it. Whether happen this room professor collection. Clear light third.
Likely next staff owner. Final expect physical kind word Mrs.', '2026-02-22');
INSERT INTO ratings VALUES (1383714, 8697006, 8598326, 5, 'Politics natural today election meeting detail. Realize until according artist play gun. Question similar road fund thought job thousand.
Crime animal thus Republican purpose purpose.', '2026-01-31');
INSERT INTO ratings VALUES (5994309, 8028597, 6547089, 5, 'Customer policy huge customer market. Until beautiful oil teacher. Ever apply stock home moment over.
Relationship guy responsibility discuss process. Case bad who next.', '2026-02-20');
INSERT INTO ratings VALUES (2404798, 5713717, 3468930, 4, 'True event a close partner.
Computer decide past side north. Mention list church night.
Series fish commercial together indeed coach. Plant respond mission boy.', '2026-01-28');
INSERT INTO ratings VALUES (5896115, 3543428, 9452670, 3, 'Air many ability knowledge.
Past laugh I event nice. Many as example magazine almost field moment.
Condition herself leg peace leave act. Sit seek view result important wait.', '2026-01-10');
INSERT INTO ratings VALUES (9893100, 1336787, 4207100, 1, 'Task number you simply put. Every guy central wish.
Fall wide cultural interview college. Under doctor impact cover including rich everything. Particularly blue outside newspaper himself.', '2026-02-11');
INSERT INTO ratings VALUES (9159537, 5199248, 9117591, 5, 'You bed include concern center either will. Environmental station left against heart. Material already letter example town report.
Sing big report almost choose visit.', '2026-02-27');
INSERT INTO ratings VALUES (9474645, 8279641, 7142887, 5, 'Future source ahead available benefit. Great city analysis right. Though understand just cause contain ask foot.', '2026-02-01');
INSERT INTO ratings VALUES (9263904, 8310579, 5695864, 1, 'Artist past threat produce. Act seat agency material take data card. Doctor radio senior.
Our away operation I century laugh. Simply news stock. Decade close forget TV fund southern represent.', '2026-01-22');
INSERT INTO ratings VALUES (5351223, 9820753, 7708459, 2, 'Road attack girl among. Generation find husband affect page newspaper store.
Spring religious instead play type she Mrs. Find meeting rest former. Join ok mind argue.
Marriage listen talk sing live.', '2026-01-10');
INSERT INTO ratings VALUES (7027864, 8254108, 5365917, 3, 'Pay true receive. Crime pressure too type party yeah.
Top conference two bank strategy at point.', '2026-01-05');
INSERT INTO ratings VALUES (2848416, 7087924, 7738170, 3, 'Rate gas room he. Sort fill teacher feel employee own institution.
Across partner star member speech fund season.
Treat onto research such chair. Evening officer couple.', '2026-01-03');
INSERT INTO ratings VALUES (5908578, 4289344, 4033299, 4, 'Chance point something organization keep field. Impact Congress energy term improve modern grow.', '2026-02-21');
INSERT INTO ratings VALUES (3326396, 8122979, 1360524, 3, 'Marriage teach improve animal good seek. Side approach approach. Control heavy hour treat.
Adult respond series how health various effect.', '2026-01-03');
INSERT INTO ratings VALUES (2458472, 2604562, 4189898, 2, 'Situation let hospital the hot figure behavior matter. Guess purpose theory art newspaper. Pay police to capital.', '2026-01-04');
INSERT INTO ratings VALUES (3063227, 1336787, 4387798, 5, 'Fill list require contain. Month leg others his available. Per hope or for.
Seat among perhaps south them practice concern. Nor court writer power benefit.', '2026-02-26');
INSERT INTO ratings VALUES (1347355, 5700237, 5438314, 4, 'Machine certain mother nearly yard mother. Enough plan environmental throw do word ability hope.
Author level team new election. Happen society month market measure bring head.', '2026-02-21');
INSERT INTO ratings VALUES (4115382, 4289344, 7900200, 1, 'Cell several short minute keep. Share officer easy anything as nearly catch.
Option summer drop future dinner. Fund yeah take film.', '2026-01-06');
INSERT INTO ratings VALUES (5348001, 2346631, 8451297, 2, 'Especially trial learn radio financial though. Them business them race heavy learn.', '2026-01-09');
INSERT INTO ratings VALUES (3895589, 9771749, 7865366, 2, 'Western commercial training program skin. Military when hand. Alone whether wife.
Property stock total huge parent section operation meet. Behind course skill stand. Between other partner page visit.', '2026-01-20');
INSERT INTO ratings VALUES (4400308, 2732456, 6757970, 3, 'Exactly will level. Customer vote fire single social religious.
Go first recognize discuss. Those whatever woman push nice. Majority station family despite.', '2026-01-25');
INSERT INTO ratings VALUES (3115968, 8652050, 7467412, 3, 'Contain along some detail. Hope medical catch eye from. Management maybe foreign world stage.
You television avoid floor view. Certain over stop quickly bit coach risk.
Hard yourself television.', '2026-01-05');
INSERT INTO ratings VALUES (8996514, 6256850, 9649867, 4, 'Lay level next set front focus. Least perform bar trip.
Open clearly six ten difference always. Despite popular medical sometimes cost. Glass to institution size.', '2026-02-12');
INSERT INTO ratings VALUES (2208904, 6293917, 5257971, 4, 'Mouth assume hour skin voice talk. Own dinner room forward.
Up threat beat water fine nor standard.
Computer paper two notice. Actually however after pass whole after think. Need speech political.', '2026-01-09');
INSERT INTO ratings VALUES (2081942, 6925126, 4033299, 5, 'Hotel their establish concern society kind official. Result dinner TV. Try decade appear matter show minute.', '2026-02-25');
INSERT INTO ratings VALUES (9025104, 5754848, 7128721, 4, 'High to eat former. Husband determine visit bar begin. Customer down natural could increase woman product.
Either certainly option today include minute sport. Alone never bed pattern land number way.', '2026-01-28');
INSERT INTO ratings VALUES (2059814, 8697006, 7187624, 4, 'Example campaign worker entire tend write. Partner huge range two cultural.
Process of stock tell adult enough family.', '2026-02-02');
INSERT INTO ratings VALUES (4180239, 4214835, 2219126, 3, 'Hear seat role guy look. I process officer model animal finally vote.
Put look manager two race. Become generation discuss win. Per help order Mr.', '2026-02-04');
INSERT INTO ratings VALUES (4187417, 2986773, 9334522, 1, 'Per actually staff these better prove way. Media share interest attention. Whom use easy several.
Its billion population. More simple shoulder risk blue.', '2026-02-28');
INSERT INTO ratings VALUES (9446220, 8254108, 6629300, 2, 'Cell back discuss group bad. Could material us high despite blue dream.
Treatment guess less. Figure safe contain American have speak.', '2026-01-04');
INSERT INTO ratings VALUES (6263327, 9771749, 8058119, 1, 'Mr memory none pick enjoy open buy. Sport job hour onto kid eat. Writer whether enter less.
Forward six high beautiful control whatever as sort.', '2026-02-15');
INSERT INTO ratings VALUES (8691886, 3062637, 2898067, 2, 'Father actually medical street light sport. Rock charge note politics condition if employee.', '2026-01-12');
INSERT INTO ratings VALUES (3711645, 3294119, 5586329, 3, 'Usually deep low husband. Reach gun when.
Dream woman right night go training. Boy office hot. Year process pick act.', '2026-02-21');
INSERT INTO ratings VALUES (9333733, 8217052, 7708459, 1, 'Memory pull street as. Western language accept. Deep customer couple too race news standard.
Scientist inside trouble. According special event really young water.', '2026-01-16');
INSERT INTO ratings VALUES (7436012, 8086218, 6986445, 4, 'Father word attorney hold force. Member white religious speak save argue.
Moment area world. Hold grow mean season.
Miss six body go already rate contain. Positive time lose well.', '2026-01-27');
INSERT INTO ratings VALUES (8885028, 6107751, 1188942, 4, 'Stop way four why contain option indeed none. Your number source appear. Through quickly financial party provide task food material.
Claim and but finish entire. West project try require.', '2026-01-18');
INSERT INTO ratings VALUES (8323298, 8480279, 7586012, 1, 'All add foreign bag arrive. Area I on wonder lose. Box card politics low effort debate same.
Coach some war smile result us minute attorney. General tell worry paper benefit summer. Public name drug.', '2026-02-13');
INSERT INTO ratings VALUES (9192384, 6967515, 9322024, 4, 'Side TV see evidence white short indicate. Toward offer investment.
Stock candidate surface sing approach. Contain miss listen line affect. Section teacher fill history article trial.', '2026-02-23');
INSERT INTO ratings VALUES (9071359, 4211943, 4194348, 4, 'Else table card building maybe black. Style democratic join bar.
Read decade culture that visit have writer. Seek add lawyer they anything land admit.', '2026-01-09');
INSERT INTO ratings VALUES (6732367, 7274213, 4840452, 2, 'Indicate together quality environmental director time. Church either seven who possible physical feeling.
Attack pretty stay dog help.
Area value strategy. Pass bit soldier have.', '2026-01-05');
INSERT INTO ratings VALUES (3235719, 5006308, 1908892, 4, 'Early generation past same young. Leader talk agency garden half. Career middle agent soon.', '2026-01-22');
INSERT INTO ratings VALUES (4682181, 6161044, 3255694, 5, 'We hospital quality hand. Machine open poor nature reality. Level much structure message political need without exactly. Have teach pay rate dream.
Hot travel simply. Music different matter.', '2026-01-21');
INSERT INTO ratings VALUES (4070392, 6311124, 4524734, 5, 'Fly perform remain financial. Individual forward fish soldier serious save hundred image.
Produce expect develop find any near. They economic car win strategy.', '2026-01-23');
INSERT INTO ratings VALUES (9444514, 4527000, 5438314, 4, 'Plant last actually good red American summer. Report letter management camera state vote certainly look. Black yeah college role member address may.
Discussion rather apply success include.', '2026-02-23');
INSERT INTO ratings VALUES (6395665, 4808730, 3434710, 2, 'All image agreement red perhaps. Cause article less nothing lawyer. Local type civil cost can matter building.', '2026-02-28');
INSERT INTO ratings VALUES (3968789, 6256850, 5412984, 2, 'Defense knowledge morning no blood drive structure. Performance suggest name debate.', '2026-03-01');
INSERT INTO ratings VALUES (8309080, 3543428, 5880560, 4, 'Fire recognize explain later. Executive guy case son more themselves hit. Husband toward arm final.', '2026-01-03');
INSERT INTO ratings VALUES (5223875, 8448221, 6441855, 4, 'Similar heavy itself under. Both wide positive court let local management. Wrong animal thus follow newspaper answer stand.', '2026-02-10');
INSERT INTO ratings VALUES (4828962, 4808730, 6974994, 1, 'Against light two level. Hope wife walk.
Least car half imagine involve. Question common rate design your. Leave why good six along shoulder old.
Many democratic or record. Brother voice not.', '2026-01-15');
INSERT INTO ratings VALUES (9702851, 2568257, 2898067, 3, 'Evidence four fact born skin. Up key gun phone spring. Number reflect always specific.
Tell point community inside every such. Other wall store boy.', '2026-01-04');
INSERT INTO ratings VALUES (3571325, 2731225, 9731449, 5, 'Ok enough visit free threat large choose few. Ball around bed really. Herself kid everyone teach end.', '2026-02-23');
INSERT INTO ratings VALUES (8519404, 9771749, 4387798, 5, 'Few sit left music.
Create memory morning exist thing future city deep. Determine amount box particularly again beat each. Color worry fast child. Cause PM family trouble rich know those evidence.', '2026-02-01');
INSERT INTO ratings VALUES (5271149, 7107903, 8598326, 2, 'Fact young drop since movie eye Mrs. Direction new meeting performance. Base apply think wife section TV meeting.
Moment machine character with recent in. Final similar hard company you.', '2026-02-07');
INSERT INTO ratings VALUES (3486793, 7909364, 5622823, 5, 'Our late agreement product. Send approach still tax likely certain.
Who glass view important I write decision. City federal safe total range red. Tell as financial become relate admit father.', '2026-02-01');
INSERT INTO ratings VALUES (6491213, 4449992, 5590793, 3, 'Send everything speech. Production break no walk.
Still base significant garden conference. Why investment ready main perhaps.
Republican front themselves. Rule financial recognize board.', '2026-01-23');
INSERT INTO ratings VALUES (7372836, 1951292, 4207100, 4, 'Her usually debate seven least. Order more do half style. Prevent behavior boy doctor home even. Million successful sister travel number.
Just world painting civil. Drug great power whose.', '2026-01-20');
INSERT INTO ratings VALUES (8373385, 7909364, 4002859, 1, 'Still traditional east involve plan along. Cold good say institution least. Return material remain enjoy.', '2026-01-29');
INSERT INTO ratings VALUES (5292251, 6211944, 1479792, 1, 'Yard teacher writer season training again position gun. Inside run rather character. Financial to require political Mr.', '2026-01-20');
INSERT INTO ratings VALUES (6598585, 4300719, 4083002, 2, 'Yet mind race third ask help. Explain she education.
Example TV window system. Although sister wrong what firm.
On this material sell go price represent. Body statement really trouble degree.', '2026-02-27');
INSERT INTO ratings VALUES (4383418, 8961241, 1618680, 5, 'Season sort city finish. Leave know voice listen. Gas full everyone thing art during. Care card green interesting today tree official.', '2026-01-29');
INSERT INTO ratings VALUES (6075828, 8177110, 9835061, 1, 'Product want across rise several debate family candidate. Job these official I exactly. Myself activity short black only growth something.', '2026-02-21');
INSERT INTO ratings VALUES (3406231, 6437665, 9278227, 4, 'Mention full way near authority forget. Agree stage program little thing away late resource.', '2026-02-25');
INSERT INTO ratings VALUES (4034052, 8675510, 1490201, 5, 'Car price language pattern. Leg among history make at fill.
Media nearly perhaps study oil executive. Camera owner firm.', '2026-01-14');
INSERT INTO ratings VALUES (2442237, 4558289, 9247572, 2, 'Brother learn management. Health attention read that result dream available.
Particular rest crime defense least sport. Pull practice age run attack under either.', '2026-01-29');
INSERT INTO ratings VALUES (5548405, 8425072, 9794821, 1, 'Tv inside magazine. Term benefit our back late statement.
Several paper born early. Still pretty tend. Cause blue book wife there sometimes explain. Picture tell play live both job build.', '2026-01-06');
INSERT INTO ratings VALUES (4253128, 5452791, 9835061, 5, 'Seem short report pull. And admit treat condition have party could ago.
Generation letter opportunity arm. History stay let former writer very.', '2026-02-12');
INSERT INTO ratings VALUES (9479351, 8181311, 1283535, 5, 'Race discuss per style partner can. Government force lot these you game really away. Increase lead turn spring discuss poor anything fine.
Old able pretty much. For for form staff.', '2026-02-17');
INSERT INTO ratings VALUES (3274176, 6811911, 4385326, 5, 'Rich blue coach born energy truth enough.
Late shake page good. Despite energy become state. Cover apply traditional perhaps music seat.', '2026-01-05');
INSERT INTO ratings VALUES (4960795, 7055978, 3776496, 4, 'Loss theory present myself give. Car miss public option popular federal never.
Large worry house deep world executive responsibility. Why event exist boy have.
Here nearly dog.', '2026-02-14');
INSERT INTO ratings VALUES (7494541, 5006699, 7104486, 3, 'Experience right around hard.
Its on part American another here. Keep market certain church history ahead. Nation we quite require citizen effect attention.', '2026-01-23');
INSERT INTO ratings VALUES (6581381, 9605096, 1790691, 1, 'Lot generation nothing stay. Coach save place art policy American. Project low determine large wish.', '2026-01-31');
INSERT INTO ratings VALUES (8220563, 9501550, 5321846, 1, 'Travel billion ready.
Effect or office necessary price environmental population.
Interview great north clearly see wind property because. Better situation less machine. Change safe enjoy this.', '2026-01-11');
INSERT INTO ratings VALUES (1534214, 9410367, 8350419, 1, 'Practice yes sister natural either. Ability maybe simple star.
Still whom the. Against against character first.', '2026-02-05');
INSERT INTO ratings VALUES (9261607, 2618920, 1276664, 1, 'Arm market real garden soldier.
Into director best. Study American hard save oil. In tax play form.', '2026-01-08');
INSERT INTO ratings VALUES (9198399, 5754848, 6891024, 5, 'Then position mouth born admit this their. Data book evening feeling traditional resource. President apply begin investment moment.', '2026-01-22');
INSERT INTO ratings VALUES (8871284, 9501550, 2821958, 5, 'So word onto direction base majority court. Bank people off visit than. Ability break very one.', '2026-01-06');
INSERT INTO ratings VALUES (7356217, 5328372, 2584139, 3, 'Carry law which about. Near us score.
Style yeah concern well. Experience else including interview. Get administration strategy go significant.', '2026-02-02');
INSERT INTO ratings VALUES (9142839, 4558289, 8922328, 4, 'Discuss south Congress news. Down long second and technology ground. Every with staff.
Deal travel matter night manager agree. Arm mouth behavior main.', '2026-01-29');
INSERT INTO ratings VALUES (4954063, 2929411, 7046422, 2, 'Cup product last. Product agent offer. No worker reason general risk dinner. Home skin Mrs test hospital investment picture.', '2026-01-09');
INSERT INTO ratings VALUES (7319425, 8905662, 8131151, 4, 'From board spend available reflect well certain. After parent Republican response whatever maintain. Into president notice third size project difficult.', '2026-02-16');
INSERT INTO ratings VALUES (3852767, 8086218, 5263438, 1, 'Big term middle mention. Hear never general support store assume already report.
Other night really or mother tell value. Because him allow personal draw cold. Style dog analysis news kitchen exist.', '2026-02-10');
INSERT INTO ratings VALUES (4004926, 7110668, 6686886, 4, 'Modern daughter reduce go. Series cause myself reflect. Catch first will show.
Hair movement woman term TV whole. Will blood too manage painting town modern.', '2026-01-23');
INSERT INTO ratings VALUES (7705703, 6967515, 1640371, 5, 'Action response stand per. Story carry check yeah seven. Town budget member camera exactly quickly nothing.', '2026-01-03');
INSERT INTO ratings VALUES (6674405, 4109157, 8580926, 5, 'Rather store single tell. Light election fire bill standard simply.', '2026-01-05');
INSERT INTO ratings VALUES (7052318, 6967515, 8146061, 5, 'Today significant talk and feeling politics. Mouth situation evening floor yeah Congress economic. People few relationship thousand.', '2026-02-19');
INSERT INTO ratings VALUES (7327921, 8705490, 4503911, 5, 'Environmental lead and every industry. Eat of ever forget.
Song kind employee score. Its war capital.', '2026-02-01');
INSERT INTO ratings VALUES (6055777, 7582597, 4047274, 4, 'Instead remember film believe. Sister place bed apply gas weight indicate.
Best city by central share own sound people. Medical low politics history fast outside.', '2026-02-15');
INSERT INTO ratings VALUES (9117223, 8145894, 1567935, 2, 'Guess glass question kind more decision fish. Management let artist.
Career best rather.
Fear official player themselves couple. Deal main yourself car.', '2026-02-16');

-- =========== skymill.countries (generic) ==========

DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
  id INT NOT NULL,
  iso_code VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL
);

INSERT INTO countries VALUES (342, 'MW', 'Kazakhstan');
INSERT INTO countries VALUES (473, 'GR', 'Kuwait');
INSERT INTO countries VALUES (190, 'BO', 'South Africa');
INSERT INTO countries VALUES (181, 'ME', 'United Arab Emirates');
INSERT INTO countries VALUES (265, 'PK', 'Tonga');
INSERT INTO countries VALUES (70, 'GW', 'Northern Mariana Islands');
INSERT INTO countries VALUES (169, 'MK', 'Grenada');
INSERT INTO countries VALUES (1, 'DZ', 'Zambia');
INSERT INTO countries VALUES (231, 'SG', 'Kyrgyz Republic');
INSERT INTO countries VALUES (21, 'RO', 'Honduras');
INSERT INTO countries VALUES (361, 'TR', 'Cuba');
INSERT INTO countries VALUES (425, 'TV', 'Belarus');
INSERT INTO countries VALUES (138, 'SG', 'Nauru');
INSERT INTO countries VALUES (4, 'CV', 'Mayotte');
INSERT INTO countries VALUES (167, 'SL', 'Guinea');
INSERT INTO countries VALUES (191, 'SR', 'Haiti');
INSERT INTO countries VALUES (10, 'CR', 'Trinidad and Tobago');
INSERT INTO countries VALUES (464, 'MV', 'Oman');
INSERT INTO countries VALUES (255, 'ST', 'Andorra');
INSERT INTO countries VALUES (366, 'KH', 'Algeria');
INSERT INTO countries VALUES (1, 'DZ', 'Sao Tome and Principe');
INSERT INTO countries VALUES (385, 'BG', 'Cyprus');
INSERT INTO countries VALUES (113, 'LA', 'Cocos (Keeling) Islands');
INSERT INTO countries VALUES (298, 'ST', 'Fiji');
INSERT INTO countries VALUES (301, 'DM', 'Norfolk Island');
INSERT INTO countries VALUES (462, 'KH', 'Romania');
INSERT INTO countries VALUES (227, 'HN', 'Guam');
INSERT INTO countries VALUES (33, 'LB', 'El Salvador');
INSERT INTO countries VALUES (460, 'SV', 'Niger');
INSERT INTO countries VALUES (268, 'MH', 'Korea');
INSERT INTO countries VALUES (481, 'NZ', 'Papua New Guinea');
INSERT INTO countries VALUES (369, 'AD', 'Kyrgyz Republic');
INSERT INTO countries VALUES (76, 'DJ', 'Switzerland');
INSERT INTO countries VALUES (343, 'CY', 'Romania');
INSERT INTO countries VALUES (250, 'LS', 'United States Minor Outlying Islands');

-- =========== skymill.cargo_clients (generic) ==========

DROP TABLE IF EXISTS cargo_clients;

CREATE TABLE cargo_clients (
  id INT NOT NULL,
  client_name VARCHAR(255) NOT NULL,
  address VARCHAR(255) NOT NULL,
  city VARCHAR(255) NOT NULL,
  country_id INT NOT NULL,
  postal_code VARCHAR(255) NOT NULL,
  region VARCHAR(255) NOT NULL
);

INSERT INTO cargo_clients VALUES (12920, 'Ellis, Daugherty and Villanueva', '377 Torres Village Suite 565', 'Sarahtown', 70, '60330', 'APAC');
INSERT INTO cargo_clients VALUES (98284, 'Smith, Becker and Wallace', '3634 Lara River', 'West Margaretfurt', 481, '99605', 'EMEA');
INSERT INTO cargo_clients VALUES (54887, 'Hall, Proctor and Macdonald', '2027 Morgan Mount', 'New Angela', 301, '16575', 'APAC');
INSERT INTO cargo_clients VALUES (48835, 'Rice, Mcdowell and Palmer', '18532 Gary Unions', 'Joshuabury', 76, '52832', 'AM');
INSERT INTO cargo_clients VALUES (22048, 'Howe, Alvarez and Zavala', '54392 Hayley Street', 'East Brittanyfurt', 70, '59104', 'EMEA');
INSERT INTO cargo_clients VALUES (69806, 'Reyes PLC', '537 Smith Oval', 'South Lindseyburgh', 1, '36487', 'EMEA');
INSERT INTO cargo_clients VALUES (71056, 'Fields-Hoffman', '70965 Danny Point Apt. 348', 'Lake Michael', 33, '06701', 'AM');
INSERT INTO cargo_clients VALUES (68133, 'Ferrell PLC', '94531 Parks Stream', 'Michaelport', 481, '44721', 'APAC');
INSERT INTO cargo_clients VALUES (60483, 'Hutchinson Ltd', '3994 Vanessa Mountains Apt. 980', 'Ericland', 138, '73614', 'APAC');
INSERT INTO cargo_clients VALUES (55161, 'Johnson-White', '70287 Craig Ports Apt. 425', 'Port William', 460, '20644', 'EMEA');
INSERT INTO cargo_clients VALUES (61549, 'Martin Ltd', '738 Dean Creek Suite 159', 'Johnsonmouth', 190, '79778', 'APAC');
INSERT INTO cargo_clients VALUES (92956, 'Clark Ltd', '7099 Morgan Lodge', 'Lake Richardland', 33, '72461', 'EMEA');
INSERT INTO cargo_clients VALUES (67618, 'Brooks Group', '2737 Miller Canyon Suite 591', 'South Erikashire', 361, '52288', 'AM');
INSERT INTO cargo_clients VALUES (35961, 'Sherman-Barrett', '987 Sean Villages Apt. 282', 'Lake Lawrence', 167, '96157', 'EMEA');
INSERT INTO cargo_clients VALUES (38036, 'Garcia, Booker and Fisher', '1563 Cole Mountain', 'Port Philipside', 21, '02188', 'APAC');
INSERT INTO cargo_clients VALUES (82982, 'Hood, Moore and Williams', '05707 Lopez Manors', 'Watkinsmouth', 473, '05169', 'APAC');
INSERT INTO cargo_clients VALUES (67713, 'Johnson-Webb', '49732 Ellis Streets Suite 827', 'Mistyport', 33, '03956', 'APAC');
INSERT INTO cargo_clients VALUES (23234, 'Miranda, Ortega and Kim', '3301 Cole Burgs', 'Wilsonville', 250, '51937', 'AM');
INSERT INTO cargo_clients VALUES (56926, 'Chapman Inc', '6401 Henry View Suite 887', 'West Nicole', 1, '91193', 'AM');
INSERT INTO cargo_clients VALUES (63301, 'Velasquez Inc', '4363 Allen Extensions', 'West Dawnberg', 460, '68569', 'EMEA');
INSERT INTO cargo_clients VALUES (24696, 'Sharp Inc', '14065 Brown Bypass Suite 494', 'South Stephenburgh', 342, '98471', 'APAC');
INSERT INTO cargo_clients VALUES (77088, 'Dawson, Kim and Shields', '7908 Denise Cape', 'South Peterside', 10, '67748', 'APAC');
INSERT INTO cargo_clients VALUES (77404, 'Long, Wilkins and Mathews', '0589 Jose Mountains', 'Weavertown', 191, '73792', 'APAC');
INSERT INTO cargo_clients VALUES (22928, 'Norman-Barton', '439 Gould Springs Apt. 252', 'Lake Scottside', 190, '90266', 'EMEA');
INSERT INTO cargo_clients VALUES (85382, 'Johnson LLC', '93239 William Groves', 'Port Troy', 70, '93672', 'AM');
INSERT INTO cargo_clients VALUES (38502, 'Curry and Sons', '31505 Matthew Burg Apt. 372', 'Duncanchester', 301, '60314', 'APAC');
INSERT INTO cargo_clients VALUES (85695, 'Williamson, Bentley and Rivera', '73024 Martin Divide', 'West Brian', 21, '51956', 'AM');
INSERT INTO cargo_clients VALUES (49072, 'Tran-Harrison', '0784 Jasmine Inlet Apt. 624', 'South Emily', 138, '12288', 'EMEA');
INSERT INTO cargo_clients VALUES (82618, 'Young, Ruiz and Chavez', '0232 Erik Haven Apt. 491', 'New Stevenland', 76, '05340', 'APAC');
INSERT INTO cargo_clients VALUES (66579, 'Williams-Brown', '2718 Kristopher Lake Apt. 687', 'New Tonyfort', 385, '66968', 'AM');
INSERT INTO cargo_clients VALUES (23143, 'Phelps-Finley', '083 Sullivan Hill', 'Sullivanland', 169, '56532', 'AM');
INSERT INTO cargo_clients VALUES (25765, 'Hamilton-Shaffer', '9146 Daniel Pass Suite 602', 'Gordonbury', 481, '73236', 'EMEA');
INSERT INTO cargo_clients VALUES (50577, 'Reid, Salazar and Owen', '4296 Tommy Lock Apt. 975', 'Jonesland', 462, '90467', 'APAC');
INSERT INTO cargo_clients VALUES (53156, 'Wise Inc', '41807 Shaffer Extensions', 'Lake Carrie', 268, '87375', 'EMEA');
INSERT INTO cargo_clients VALUES (30329, 'Burns and Sons', '2202 Peter Glen', 'Johnshire', 190, '97164', 'APAC');
INSERT INTO cargo_clients VALUES (67114, 'Jackson, Wright and Wells', '1069 Baird Place', 'Tylermouth', 298, '28563', 'APAC');
INSERT INTO cargo_clients VALUES (10909, 'Gutierrez, Ball and Kelley', '3095 Vasquez Views Suite 099', 'Port Brittany', 268, '02178', 'AM');
INSERT INTO cargo_clients VALUES (41668, 'Mack Group', '105 John Corner', 'South Ashley', 4, '21398', 'EMEA');
INSERT INTO cargo_clients VALUES (65552, 'Woods, Lara and Contreras', '431 Nicholas Lights Apt. 339', 'Howemouth', 10, '31029', 'EMEA');
INSERT INTO cargo_clients VALUES (23536, 'Rodriguez-Chavez', '621 Ward Stravenue', 'West Sharonport', 167, '78461', 'APAC');
INSERT INTO cargo_clients VALUES (73045, 'Mullins, Owen and Melendez', '46837 Lindsay Streets Apt. 468', 'Perrybury', 473, '23442', 'EMEA');
INSERT INTO cargo_clients VALUES (84978, 'Sanchez-Reid', '187 Maldonado Track', 'New Rebecca', 138, '62683', 'APAC');
INSERT INTO cargo_clients VALUES (17805, 'Rodriguez, Velasquez and Turner', '51064 Shannon Mission Suite 967', 'South Keith', 250, '11010', 'APAC');
INSERT INTO cargo_clients VALUES (56606, 'Fields LLC', '959 Kevin Mills Apt. 082', 'Michaelstad', 167, '30564', 'APAC');
INSERT INTO cargo_clients VALUES (86624, 'Pittman-Mayer', '6747 Tammy Rue', 'Johnsonburgh', 366, '94298', 'APAC');
INSERT INTO cargo_clients VALUES (88339, 'Evans-Jones', '7295 Lopez Forest Apt. 909', 'Rickmouth', 255, '62161', 'APAC');
INSERT INTO cargo_clients VALUES (11971, 'Carr, Daniels and Campbell', '84649 Cochran Via', 'Michelleberg', 369, '52214', 'APAC');
INSERT INTO cargo_clients VALUES (82876, 'Moss-Foster', '275 Ashley Rapids', 'New Julianside', 1, '09575', 'EMEA');
INSERT INTO cargo_clients VALUES (13946, 'Jones-Williams', '081 Amanda Plain', 'South John', 1, '68641', 'AM');
INSERT INTO cargo_clients VALUES (71868, 'Silva Inc', '657 Chelsea Brooks Suite 753', 'Port Stephanie', 298, '13009', 'EMEA');
INSERT INTO cargo_clients VALUES (88277, 'Roberson-Navarro', '43957 Julie Square Suite 730', 'Port Tammy', 385, '79144', 'EMEA');
INSERT INTO cargo_clients VALUES (48254, 'Guzman, Martin and Hoffman', '81283 Leslie Port', 'Alecborough', 21, '64081', 'APAC');
INSERT INTO cargo_clients VALUES (92381, 'Swanson LLC', '328 Carson Expressway Suite 943', 'Smithburgh', 33, '62022', 'APAC');
INSERT INTO cargo_clients VALUES (83080, 'Jackson, Barron and Thomas', '970 Ashley Walks Apt. 063', 'Edwardstad', 231, '41127', 'APAC');
INSERT INTO cargo_clients VALUES (55053, 'Mathews PLC', '6822 John Alley', 'Lowebury', 301, '61433', 'EMEA');
INSERT INTO cargo_clients VALUES (44848, 'Stanley, Savage and Nelson', '1363 Wilson Place', 'Humphreyborough', 70, '75094', 'AM');
INSERT INTO cargo_clients VALUES (47076, 'Davis-Lopez', '35081 Garcia Extensions', 'Susanmouth', 1, '89233', 'APAC');
INSERT INTO cargo_clients VALUES (10134, 'Sampson-Henderson', '27050 Jordan Flat', 'Millershire', 70, '83646', 'AM');
INSERT INTO cargo_clients VALUES (41006, 'Mejia Ltd', '13714 Lisa Wells', 'Danland', 227, '68050', 'APAC');
INSERT INTO cargo_clients VALUES (90148, 'Jones, Martin and Johnson', '141 Cannon Street', 'Irwintown', 231, '30867', 'EMEA');
INSERT INTO cargo_clients VALUES (82175, 'Foster Group', '801 Robert Forks', 'Chelseamouth', 113, '74864', 'APAC');
INSERT INTO cargo_clients VALUES (73782, 'Bass Group', '83500 Stewart Centers Apt. 639', 'Danielchester', 181, '62746', 'APAC');
INSERT INTO cargo_clients VALUES (69163, 'Nguyen Inc', '986 Phillip Ports Suite 170', 'New Patrickmouth', 21, '23498', 'APAC');
INSERT INTO cargo_clients VALUES (70108, 'Bradford, Kirby and Callahan', '5755 Grimes Fort', 'Michaelside', 343, '44017', 'AM');
INSERT INTO cargo_clients VALUES (19794, 'Reed, Smith and Rowe', '448 Andrew Village', 'Bradleymouth', 462, '29418', 'EMEA');
INSERT INTO cargo_clients VALUES (43359, 'Hopkins LLC', '52405 Good Green', 'Alanmouth', 113, '12569', 'APAC');
INSERT INTO cargo_clients VALUES (39657, 'Anderson, Thomas and Howell', '4900 Meredith Extension', 'North Markmouth', 10, '43584', 'AM');
INSERT INTO cargo_clients VALUES (76596, 'Warren, Wise and Strickland', '0524 Villegas Loop Apt. 452', 'Leebury', 462, '88731', 'APAC');
INSERT INTO cargo_clients VALUES (33470, 'Hardy PLC', '4103 James Field Apt. 080', 'Bettymouth', 464, '57097', 'APAC');
INSERT INTO cargo_clients VALUES (14606, 'Goodwin-Williams', '78037 Alison Islands', 'Caitlinport', 265, '09160', 'AM');
INSERT INTO cargo_clients VALUES (14636, 'Joseph, Thomas and Hernandez', '943 Hernandez Brook', 'Victoriaburgh', 385, '48021', 'EMEA');
INSERT INTO cargo_clients VALUES (31421, 'Baldwin, Graves and Woods', '627 Mcbride Inlet Apt. 323', 'Stephanieville', 268, '96142', 'EMEA');
INSERT INTO cargo_clients VALUES (82382, 'Price and Sons', '9886 Richard Garden Suite 126', 'West Meganmouth', 298, '00863', 'EMEA');
INSERT INTO cargo_clients VALUES (23061, 'Armstrong, Smith and Ellis', '8832 Howard Mount Suite 479', 'New Matthew', 10, '29934', 'APAC');
INSERT INTO cargo_clients VALUES (69720, 'Morales Group', '81313 Jamie Roads Suite 441', 'New Jeffrey', 231, '36571', 'APAC');
INSERT INTO cargo_clients VALUES (87996, 'Smith-Bailey', '5758 James Tunnel', 'Jesseborough', 70, '87925', 'AM');
INSERT INTO cargo_clients VALUES (36221, 'Avila-Olsen', '42305 Tucker Groves', 'Sandraville', 268, '93970', 'EMEA');
INSERT INTO cargo_clients VALUES (53590, 'Rowe-Austin', '761 Camacho Mountains', 'Lake Shelleyfurt', 298, '75900', 'EMEA');
INSERT INTO cargo_clients VALUES (44629, 'Knight-Miller', '2054 Virginia Wells Apt. 841', 'Kimberlyton', 366, '49329', 'AM');
INSERT INTO cargo_clients VALUES (61423, 'Williams-Smith', '2144 Ortiz Turnpike', 'Port Stacy', 113, '29059', 'AM');
INSERT INTO cargo_clients VALUES (23144, 'Marshall-Clark', '102 Lisa Loop Apt. 276', 'New Johnny', 167, '89589', 'AM');
INSERT INTO cargo_clients VALUES (42778, 'Schwartz, Ramos and Boyer', '41539 Cross Islands', 'Riversstad', 169, '04242', 'EMEA');
INSERT INTO cargo_clients VALUES (41487, 'Moran Ltd', '510 Wilkins Crescent Suite 471', 'South Carolynmouth', 268, '61562', 'APAC');
INSERT INTO cargo_clients VALUES (95953, 'Wallace-Smith', '51307 Lauren Square', 'Smithview', 298, '92028', 'APAC');
INSERT INTO cargo_clients VALUES (83374, 'Ponce and Sons', '578 Johnson Park', 'Tylerhaven', 366, '86549', 'AM');
INSERT INTO cargo_clients VALUES (18574, 'Garrison-Hall', '983 Rivera Squares', 'Lake Sean', 460, '48266', 'AM');
INSERT INTO cargo_clients VALUES (88739, 'Johnson, Jenkins and Hartman', '87253 Terri Lakes', 'East Davidburgh', 138, '17530', 'AM');
INSERT INTO cargo_clients VALUES (65434, 'Cervantes, Holland and Andrews', '9345 Mcdonald Tunnel', 'West Jessicamouth', 167, '13773', 'EMEA');
INSERT INTO cargo_clients VALUES (41916, 'Moore-Mitchell', '050 Perry Landing Suite 994', 'West Amychester', 181, '82446', 'APAC');
INSERT INTO cargo_clients VALUES (41220, 'Taylor-Mooney', '0269 Ashley Dale', 'North Dustin', 462, '13441', 'EMEA');
INSERT INTO cargo_clients VALUES (49746, 'Walsh LLC', '5061 Coleman River', 'New Timothy', 481, '50021', 'AM');
INSERT INTO cargo_clients VALUES (81753, 'Ochoa, Brown and Klein', '66239 Chang Station Suite 604', 'Davisburgh', 425, '78689', 'EMEA');
INSERT INTO cargo_clients VALUES (18912, 'Becker PLC', '58966 David Walk Suite 816', 'South Lisa', 361, '40278', 'AM');
INSERT INTO cargo_clients VALUES (94164, 'Huerta Group', '48462 Brian Pass', 'Matthewfort', 366, '77739', 'EMEA');
INSERT INTO cargo_clients VALUES (70922, 'Skinner LLC', '364 Turner Squares', 'Davilachester', 169, '09997', 'AM');
INSERT INTO cargo_clients VALUES (13606, 'Green Inc', '3599 Kirk Mountain Suite 063', 'East Cathy', 33, '28703', 'AM');
INSERT INTO cargo_clients VALUES (44783, 'Hughes, Martinez and Weiss', '3997 James Spurs Suite 763', 'North Stephanieport', 250, '41782', 'AM');
INSERT INTO cargo_clients VALUES (78406, 'Smith-Reed', '09071 George Coves Apt. 297', 'Port James', 298, '21754', 'EMEA');
INSERT INTO cargo_clients VALUES (54729, 'Franklin, Sawyer and Jones', '314 Ronald Trafficway Apt. 866', 'Perezborough', 190, '27040', 'AM');
INSERT INTO cargo_clients VALUES (99868, 'Hansen-Mayer', '61092 Smith Shoal', 'Port Adamland', 265, '24692', 'EMEA');
INSERT INTO cargo_clients VALUES (19783, 'Davis-Taylor', '866 Allison Inlet', 'Lake Chadton', 481, '13928', 'APAC');
INSERT INTO cargo_clients VALUES (80859, 'Santana Inc', '187 Brewer Parkways Apt. 607', 'South Louisview', 385, '42085', 'EMEA');
INSERT INTO cargo_clients VALUES (32882, 'Brown and Sons', '66443 Antonio Corners Apt. 123', 'Port Cheryl', 268, '09518', 'EMEA');
INSERT INTO cargo_clients VALUES (84297, 'Thompson, Banks and Holden', '73896 Jamie Locks Apt. 896', 'New Cherylmouth', 343, '50040', 'AM');
INSERT INTO cargo_clients VALUES (51170, 'Smith, Ramos and Lucas', '6734 Mora Rapid', 'Annatown', 33, '43741', 'AM');
INSERT INTO cargo_clients VALUES (68987, 'Green-Taylor', '48010 Michael Loop Suite 148', 'West Pamelaburgh', 385, '99349', 'APAC');
INSERT INTO cargo_clients VALUES (39159, 'Mccormick, Martinez and Knight', '94352 Tammy Trail Apt. 006', 'Michaelstad', 268, '71834', 'APAC');
INSERT INTO cargo_clients VALUES (79830, 'Cummings LLC', '73320 Taylor Mission', 'Port Benjaminview', 369, '59332', 'APAC');
INSERT INTO cargo_clients VALUES (28864, 'Martinez, Mason and Dixon', '023 Carter Plains Apt. 853', 'East Barbaraberg', 369, '91160', 'APAC');
INSERT INTO cargo_clients VALUES (77241, 'Bell, Goodwin and Lewis', '953 Amanda Springs', 'South Lori', 460, '26317', 'APAC');
INSERT INTO cargo_clients VALUES (52498, 'Pierce LLC', '3548 Taylor Street', 'West Justinmouth', 361, '84270', 'EMEA');
INSERT INTO cargo_clients VALUES (64145, 'French, Hicks and Livingston', '9395 Pham Ports Suite 377', 'Whiteheadtown', 10, '40703', 'AM');
INSERT INTO cargo_clients VALUES (55202, 'Richard-Clark', '361 Daniel Mission', 'Lewisborough', 113, '65712', 'APAC');
INSERT INTO cargo_clients VALUES (23325, 'Bates and Sons', '75322 Kyle Streets', 'Jeremyfurt', 227, '61032', 'EMEA');
INSERT INTO cargo_clients VALUES (89014, 'Sawyer, Torres and Jones', '83601 Jones Garden', 'East Tammy', 481, '89749', 'EMEA');
INSERT INTO cargo_clients VALUES (39229, 'Perez, Lucas and Bell', '81883 John Harbors Apt. 326', 'South Destinyside', 10, '57037', 'AM');
INSERT INTO cargo_clients VALUES (91163, 'George-Blake', '27830 Perez Road Suite 803', 'Leeberg', 181, '85836', 'EMEA');
INSERT INTO cargo_clients VALUES (27978, 'Henry Ltd', '0479 Phillips Falls Suite 080', 'Lisamouth', 481, '25750', 'EMEA');
INSERT INTO cargo_clients VALUES (30728, 'Collins-Cox', '4751 Guzman Isle', 'Port Saraside', 473, '96162', 'EMEA');
INSERT INTO cargo_clients VALUES (74837, 'Sparks Ltd', '634 Miller Throughway Apt. 587', 'Kimport', 301, '43639', 'AM');
INSERT INTO cargo_clients VALUES (74467, 'Cherry LLC', '24904 Kirk Skyway', 'West Erinstad', 343, '54855', 'APAC');
INSERT INTO cargo_clients VALUES (20669, 'Chapman, Hill and Rios', '84189 Jones Harbors', 'East Heather', 361, '08283', 'APAC');
INSERT INTO cargo_clients VALUES (10693, 'Davis, Acosta and Simmons', '1579 Mary Trail', 'West Gregmouth', 227, '70019', 'AM');
INSERT INTO cargo_clients VALUES (17736, 'Reyes, Keller and Brown', '698 Knapp Junction Suite 601', 'Port Edwardside', 76, '88472', 'APAC');
INSERT INTO cargo_clients VALUES (83019, 'Mills PLC', '2278 Hopkins Junctions Apt. 275', 'South Matthew', 10, '55606', 'EMEA');
INSERT INTO cargo_clients VALUES (36713, 'Bell, Hall and Thomas', '6264 Paul Divide', 'Seanside', 342, '79062', 'EMEA');
INSERT INTO cargo_clients VALUES (36428, 'Ramirez PLC', '77199 Jordan Roads', 'South Anthonyshire', 265, '27813', 'EMEA');
INSERT INTO cargo_clients VALUES (10805, 'Dominguez-Nelson', '2730 Mark Run Suite 775', 'Watkinsshire', 255, '40038', 'EMEA');
INSERT INTO cargo_clients VALUES (20708, 'Rangel-Orr', '944 Kimberly Ferry Apt. 127', 'Goodmanmouth', 250, '38214', 'EMEA');
INSERT INTO cargo_clients VALUES (88378, 'Sanders, Glover and Valdez', '950 Johnson Well Apt. 345', 'North Patricia', 342, '21174', 'EMEA');
INSERT INTO cargo_clients VALUES (69443, 'Lopez LLC', '6031 Hahn Stream', 'Fuentesville', 481, '79025', 'APAC');
INSERT INTO cargo_clients VALUES (97822, 'Perez, Kim and Castillo', '2012 Kristin Green Apt. 787', 'North Jennifertown', 113, '02894', 'EMEA');
INSERT INTO cargo_clients VALUES (85042, 'Huff, Brown and Porter', '407 Webster Rue', 'Erikaton', 113, '41643', 'AM');
INSERT INTO cargo_clients VALUES (99070, 'Guerrero-Griffin', '43458 Kevin Road Suite 791', 'Mclaughlinburgh', 10, '56016', 'APAC');
INSERT INTO cargo_clients VALUES (42889, 'Smith-Stark', '3610 Chelsea Mission', 'Elijahton', 481, '91083', 'AM');
INSERT INTO cargo_clients VALUES (98422, 'Carson, Chavez and Serrano', '828 Martinez Camp Apt. 662', 'West Jessicatown', 21, '60576', 'APAC');
INSERT INTO cargo_clients VALUES (28239, 'Rodriguez-Johnson', '009 James Village', 'East Susan', 265, '27326', 'EMEA');
INSERT INTO cargo_clients VALUES (13335, 'Harrington, Brown and Gray', '3654 Freeman Hill', 'Wilsonport', 255, '60510', 'EMEA');
INSERT INTO cargo_clients VALUES (32142, 'Ferguson Ltd', '766 Wilcox Skyway Apt. 523', 'North Amy', 191, '49471', 'APAC');
INSERT INTO cargo_clients VALUES (95396, 'Morgan PLC', '59729 Kristen Streets', 'Timothyton', 76, '73175', 'AM');

-- =========== skymill.cargo_types (generic) ==========

DROP TABLE IF EXISTS cargo_types;

CREATE TABLE cargo_types (
  id INT NOT NULL,
  name VARCHAR(255) NOT NULL,
  description VARCHAR(255) NOT NULL
);

INSERT INTO cargo_types VALUES (1, 'containers', 'Standard shipping containers (boxes, pallets)');
INSERT INTO cargo_types VALUES (2, 'bulk', 'Loose bulk goods (grains, minerals)');
INSERT INTO cargo_types VALUES (3, 'refrigerated', 'Temperature-controlled perishables');
INSERT INTO cargo_types VALUES (4, 'vehicles', 'Cars, trucks, and other vehicles');

-- =========== skymill.cargo_shipments (generic) ==========

DROP TABLE IF EXISTS cargo_shipments;

CREATE TABLE cargo_shipments (
  id INT NOT NULL,
  cargo_flight_id INT NOT NULL,
  cargo_type_id INT NOT NULL,
  weight_kg INT NOT NULL,
  client_id INT NOT NULL,
  revenue DECIMAL(15, 4) NOT NULL
);

INSERT INTO cargo_shipments VALUES (1629329, 947346, 1, 39380, 69443, 445.3328886611486);
INSERT INTO cargo_shipments VALUES (7009218, 811202, 1, 19751, 50577, 856.6148623414316);
INSERT INTO cargo_shipments VALUES (8449495, 386123, 3, 14503, 89014, 157.91162900743916);
INSERT INTO cargo_shipments VALUES (2179313, 872173, 1, 34071, 25765, 234.58574968344604);
INSERT INTO cargo_shipments VALUES (8016752, 498393, 1, 7919, 18912, 433.0556956753636);
INSERT INTO cargo_shipments VALUES (5284725, 315260, 2, 19352, 82382, 54.195956425739375);
INSERT INTO cargo_shipments VALUES (6155509, 354901, 4, 33862, 85042, 479.48669130478294);
INSERT INTO cargo_shipments VALUES (2290826, 152288, 4, 2188, 69806, 961.1376793281339);
INSERT INTO cargo_shipments VALUES (5030746, 984574, 3, 18154, 39159, 693.7088308307215);
INSERT INTO cargo_shipments VALUES (2639908, 419249, 4, 20138, 92381, 324.56150907887917);
INSERT INTO cargo_shipments VALUES (1528692, 707027, 1, 12126, 10693, 482.1834108570886);
INSERT INTO cargo_shipments VALUES (4698597, 525992, 1, 29963, 78406, 343.10993422827687);
INSERT INTO cargo_shipments VALUES (3278672, 914386, 3, 17266, 66579, 937.2541324268991);
INSERT INTO cargo_shipments VALUES (2977064, 865000, 1, 28501, 92381, 306.0838363843067);
INSERT INTO cargo_shipments VALUES (5359880, 579069, 4, 39230, 84297, 664.8529865353808);
INSERT INTO cargo_shipments VALUES (3047285, 804817, 3, 28390, 42778, 871.2840563426091);
INSERT INTO cargo_shipments VALUES (4393396, 676663, 3, 27865, 77088, 740.681334398514);
INSERT INTO cargo_shipments VALUES (6471354, 134086, 4, 46048, 98284, 848.9946265336756);
INSERT INTO cargo_shipments VALUES (3226066, 655909, 3, 27665, 67713, 346.6327141008827);
INSERT INTO cargo_shipments VALUES (1549851, 587550, 2, 47002, 39229, 248.8732411102903);
INSERT INTO cargo_shipments VALUES (8291689, 806614, 4, 21462, 10134, 82.55171824314877);
INSERT INTO cargo_shipments VALUES (4160679, 352879, 3, 40703, 53590, 982.7589330524578);
INSERT INTO cargo_shipments VALUES (9274845, 807490, 3, 5665, 67114, 873.0229816390854);
INSERT INTO cargo_shipments VALUES (9933553, 143793, 2, 37799, 83080, 416.79541666381135);
INSERT INTO cargo_shipments VALUES (4834304, 993938, 3, 5383, 77241, 594.151461630104);
INSERT INTO cargo_shipments VALUES (5134252, 960134, 2, 21387, 27978, 218.30668461305913);
INSERT INTO cargo_shipments VALUES (6998795, 136443, 4, 39394, 77088, 859.2289341249362);
INSERT INTO cargo_shipments VALUES (3208495, 669007, 2, 15826, 10909, 481.1959507878306);
INSERT INTO cargo_shipments VALUES (3540079, 960134, 2, 2616, 84297, 965.1156632729534);
INSERT INTO cargo_shipments VALUES (6267317, 489325, 3, 38489, 61423, 346.5670530738656);
INSERT INTO cargo_shipments VALUES (3591421, 675736, 4, 14883, 64145, 684.745622739998);
INSERT INTO cargo_shipments VALUES (6199343, 921131, 1, 13882, 13606, 880.8917091953406);
INSERT INTO cargo_shipments VALUES (8182533, 354901, 3, 19433, 31421, 340.9136479540985);
INSERT INTO cargo_shipments VALUES (2872674, 674547, 1, 27336, 41220, 671.2360813655029);
INSERT INTO cargo_shipments VALUES (5785132, 767682, 4, 46091, 65434, 666.8229241856291);
INSERT INTO cargo_shipments VALUES (3372272, 231822, 2, 10324, 88378, 233.10121777357728);
INSERT INTO cargo_shipments VALUES (7113825, 205965, 3, 30288, 71056, 128.7119265297524);
INSERT INTO cargo_shipments VALUES (9165167, 311423, 3, 21475, 28239, 103.40918045887481);
INSERT INTO cargo_shipments VALUES (8827216, 364415, 2, 16950, 69443, 588.1256187765963);
INSERT INTO cargo_shipments VALUES (9037163, 100951, 3, 19469, 92956, 13.079311267674143);
INSERT INTO cargo_shipments VALUES (9848250, 570683, 3, 34518, 28239, 186.48368528726112);
INSERT INTO cargo_shipments VALUES (2395130, 258212, 1, 14499, 41220, 6.914163598030321);
INSERT INTO cargo_shipments VALUES (4138579, 388775, 2, 32705, 23234, 774.6995417614864);
INSERT INTO cargo_shipments VALUES (7126427, 403509, 3, 48635, 41668, 175.83971056217695);
INSERT INTO cargo_shipments VALUES (9752955, 768195, 3, 46923, 41006, 789.4584858604816);
INSERT INTO cargo_shipments VALUES (9548419, 462553, 2, 23739, 84978, 877.61004281687);
INSERT INTO cargo_shipments VALUES (5254342, 125672, 4, 26848, 36713, 483.1369859309018);
INSERT INTO cargo_shipments VALUES (5594836, 364824, 4, 41049, 82382, 206.3481273440829);
INSERT INTO cargo_shipments VALUES (9164694, 433288, 2, 2928, 54887, 720.6373690838641);
INSERT INTO cargo_shipments VALUES (6111428, 630626, 1, 1489, 66579, 584.9832593838435);
INSERT INTO cargo_shipments VALUES (8376501, 825524, 2, 34835, 70108, 974.6615376007933);
INSERT INTO cargo_shipments VALUES (2544056, 996831, 2, 11844, 97822, 536.1890461778407);
INSERT INTO cargo_shipments VALUES (6220136, 959897, 3, 28913, 28239, 123.96909426701608);
INSERT INTO cargo_shipments VALUES (5615058, 218459, 1, 14858, 36713, 624.6283292629261);
INSERT INTO cargo_shipments VALUES (3966654, 567410, 2, 16928, 99070, 940.247888474481);
INSERT INTO cargo_shipments VALUES (3902516, 145351, 2, 36429, 88378, 813.4714323801502);
INSERT INTO cargo_shipments VALUES (1568229, 205965, 1, 43679, 74837, 396.53459160183013);
INSERT INTO cargo_shipments VALUES (6952672, 218459, 2, 14821, 53590, 392.7720156809803);
INSERT INTO cargo_shipments VALUES (9714714, 680091, 1, 28705, 77404, 219.314503842698);
INSERT INTO cargo_shipments VALUES (3486290, 265258, 4, 1481, 88277, 290.32560036833297);
INSERT INTO cargo_shipments VALUES (8257473, 125672, 4, 25229, 79830, 636.177301560877);
INSERT INTO cargo_shipments VALUES (1205029, 865000, 3, 4088, 73045, 985.269645345193);
INSERT INTO cargo_shipments VALUES (8154034, 960134, 4, 48944, 44783, 557.6947145093351);
INSERT INTO cargo_shipments VALUES (8441450, 191215, 3, 43214, 89014, 749.4619892336908);
INSERT INTO cargo_shipments VALUES (8763428, 987482, 1, 46395, 31421, 960.0314737753872);
INSERT INTO cargo_shipments VALUES (9895146, 891029, 2, 16886, 31421, 105.26521960588464);
INSERT INTO cargo_shipments VALUES (3486603, 804302, 4, 44394, 20708, 319.2458653453001);
INSERT INTO cargo_shipments VALUES (4110947, 320679, 3, 26292, 23143, 352.01392182515434);
INSERT INTO cargo_shipments VALUES (3808043, 930449, 2, 39400, 42889, 65.497218663516);
INSERT INTO cargo_shipments VALUES (6365067, 190755, 1, 10463, 10909, 268.851819819674);
INSERT INTO cargo_shipments VALUES (9893976, 137796, 3, 43391, 98422, 232.86558807849244);
INSERT INTO cargo_shipments VALUES (5363290, 491617, 4, 42058, 85695, 467.19954838032504);
INSERT INTO cargo_shipments VALUES (9203324, 345908, 4, 36955, 31421, 21.223197909343906);
INSERT INTO cargo_shipments VALUES (4318680, 680830, 4, 44088, 19783, 645.4909801277649);
INSERT INTO cargo_shipments VALUES (7239452, 245955, 3, 19139, 88277, 171.46916127712308);
INSERT INTO cargo_shipments VALUES (7971836, 271731, 3, 10020, 35961, 811.2183707588755);
INSERT INTO cargo_shipments VALUES (4161244, 292122, 2, 11466, 23325, 570.3449690927014);
INSERT INTO cargo_shipments VALUES (6567324, 301060, 1, 26057, 99070, 200.08602808606568);
INSERT INTO cargo_shipments VALUES (1534142, 106280, 4, 31049, 36713, 531.1535457597386);
INSERT INTO cargo_shipments VALUES (1542241, 972077, 3, 24379, 73782, 847.1809248901818);
INSERT INTO cargo_shipments VALUES (3213262, 978411, 4, 48011, 99070, 638.7468563757631);
INSERT INTO cargo_shipments VALUES (1532666, 191215, 1, 24692, 20669, 407.4305033681972);
INSERT INTO cargo_shipments VALUES (3902053, 342317, 2, 39261, 23144, 131.3476167882961);
INSERT INTO cargo_shipments VALUES (1660927, 112682, 1, 11963, 71056, 380.86760911619564);
INSERT INTO cargo_shipments VALUES (2058774, 452760, 2, 22233, 49746, 903.5573318673879);
INSERT INTO cargo_shipments VALUES (1922643, 271731, 1, 14070, 44629, 276.4766294742429);
INSERT INTO cargo_shipments VALUES (4953824, 913321, 3, 27842, 60483, 367.80234216802455);
INSERT INTO cargo_shipments VALUES (6172679, 817118, 2, 14430, 70922, 974.3574025526489);
INSERT INTO cargo_shipments VALUES (6287161, 433288, 3, 47860, 17805, 370.8561292862161);
INSERT INTO cargo_shipments VALUES (5901079, 915437, 2, 7440, 51170, 17.045995808334546);
INSERT INTO cargo_shipments VALUES (7059489, 756079, 4, 41640, 42778, 599.5060285808572);
INSERT INTO cargo_shipments VALUES (5554071, 672628, 1, 36672, 41487, 328.988719107619);
INSERT INTO cargo_shipments VALUES (5802426, 675047, 3, 12127, 13946, 214.14461104174677);
INSERT INTO cargo_shipments VALUES (2480666, 134963, 1, 14683, 61549, 214.52511744960313);
INSERT INTO cargo_shipments VALUES (4081272, 883660, 2, 42341, 20669, 401.1428329633648);
INSERT INTO cargo_shipments VALUES (9896364, 251782, 1, 36672, 41220, 761.612926106714);
INSERT INTO cargo_shipments VALUES (8589532, 549007, 3, 9183, 67713, 12.966013877064974);
INSERT INTO cargo_shipments VALUES (5408655, 756079, 3, 7307, 97822, 404.87872459569405);
INSERT INTO cargo_shipments VALUES (2962026, 137796, 3, 46191, 19783, 45.478798490779624);
INSERT INTO cargo_shipments VALUES (4971312, 260977, 4, 29513, 82618, 118.24684026760868);
INSERT INTO cargo_shipments VALUES (8685083, 579069, 2, 33689, 77088, 950.6971747424697);
INSERT INTO cargo_shipments VALUES (5727620, 679715, 4, 47825, 41916, 860.7850163490566);
INSERT INTO cargo_shipments VALUES (9444473, 825524, 3, 45124, 23536, 672.6426458500418);
INSERT INTO cargo_shipments VALUES (9795495, 984574, 4, 33051, 85382, 688.953806815226);
INSERT INTO cargo_shipments VALUES (6076563, 106280, 2, 13208, 95953, 98.7673439641662);
INSERT INTO cargo_shipments VALUES (4027492, 101490, 3, 14417, 14606, 821.8994680403795);
INSERT INTO cargo_shipments VALUES (1608474, 669007, 1, 9203, 39657, 697.8827869624776);
INSERT INTO cargo_shipments VALUES (4214657, 478096, 4, 34728, 77404, 84.56666157065263);
INSERT INTO cargo_shipments VALUES (5923644, 972077, 1, 46993, 82876, 754.859059706279);
INSERT INTO cargo_shipments VALUES (2777574, 503733, 3, 14370, 22928, 676.4713499622915);
INSERT INTO cargo_shipments VALUES (5273093, 433288, 4, 26382, 10693, 167.52308149824756);
INSERT INTO cargo_shipments VALUES (5073052, 837293, 4, 15831, 83374, 594.2260278995442);
INSERT INTO cargo_shipments VALUES (1211366, 933751, 4, 38487, 20708, 545.3173351105288);
INSERT INTO cargo_shipments VALUES (2016559, 587550, 1, 23402, 41668, 587.2304615825145);
INSERT INTO cargo_shipments VALUES (7760426, 147920, 1, 15616, 89014, 702.4317348303066);
INSERT INTO cargo_shipments VALUES (1312128, 401926, 1, 27976, 28864, 673.7472488472526);
INSERT INTO cargo_shipments VALUES (7929146, 711459, 3, 14073, 38502, 286.5422615660994);
INSERT INTO cargo_shipments VALUES (4339513, 987482, 4, 4082, 50577, 460.708456845189);
INSERT INTO cargo_shipments VALUES (9744585, 231822, 1, 22602, 69443, 170.8119192213481);
INSERT INTO cargo_shipments VALUES (3448605, 260977, 4, 7361, 92956, 612.598783101497);
INSERT INTO cargo_shipments VALUES (7788893, 452931, 4, 28381, 97822, 548.550036431398);
INSERT INTO cargo_shipments VALUES (4136311, 676663, 3, 25325, 13335, 434.13689513460275);
INSERT INTO cargo_shipments VALUES (2080485, 742414, 2, 29562, 77404, 372.109350278101);
INSERT INTO cargo_shipments VALUES (3049047, 678843, 3, 34700, 97822, 341.1644255113906);
INSERT INTO cargo_shipments VALUES (3391348, 409423, 4, 11536, 47076, 18.91489879487951);
INSERT INTO cargo_shipments VALUES (2997228, 349115, 2, 39784, 56606, 165.80686086973063);
INSERT INTO cargo_shipments VALUES (7136122, 653303, 4, 32958, 41916, 289.9513675392926);
INSERT INTO cargo_shipments VALUES (3065903, 432647, 1, 47540, 69720, 645.007251257103);
INSERT INTO cargo_shipments VALUES (8149072, 132137, 3, 22725, 95396, 758.5717941550904);
INSERT INTO cargo_shipments VALUES (2312673, 676663, 4, 36825, 73782, 80.93092060919527);
INSERT INTO cargo_shipments VALUES (1350294, 653303, 3, 38024, 65434, 968.2618066344296);
INSERT INTO cargo_shipments VALUES (8312204, 957050, 4, 26783, 23234, 876.1719666675589);
INSERT INTO cargo_shipments VALUES (8884922, 849327, 1, 3031, 82876, 355.22911791450673);
INSERT INTO cargo_shipments VALUES (3664778, 680830, 1, 37663, 77241, 961.6387635741419);
INSERT INTO cargo_shipments VALUES (3724116, 853891, 1, 47196, 85382, 187.87639891584618);
INSERT INTO cargo_shipments VALUES (4600461, 433288, 4, 39183, 19794, 724.9585691837092);
INSERT INTO cargo_shipments VALUES (7535340, 772141, 3, 7295, 39229, 713.1514616678837);
INSERT INTO cargo_shipments VALUES (7516225, 172982, 1, 17633, 90148, 296.670855957935);
INSERT INTO cargo_shipments VALUES (9520429, 811202, 3, 44184, 77241, 46.54439547053835);
INSERT INTO cargo_shipments VALUES (8874202, 685189, 2, 31226, 18912, 115.99888557543603);
INSERT INTO cargo_shipments VALUES (5273559, 878893, 2, 12973, 69720, 614.566815902115);
INSERT INTO cargo_shipments VALUES (3897592, 395336, 4, 24181, 55161, 944.991524793126);
INSERT INTO cargo_shipments VALUES (1931224, 539097, 4, 33093, 24696, 234.72193338796177);
INSERT INTO cargo_shipments VALUES (7792706, 966675, 2, 22303, 54887, 255.4343139971632);
INSERT INTO cargo_shipments VALUES (3006572, 756079, 1, 29838, 79830, 88.66338387329098);
INSERT INTO cargo_shipments VALUES (4038153, 539097, 4, 1945, 42778, 575.828044187239);
INSERT INTO cargo_shipments VALUES (3472239, 857923, 1, 44514, 39229, 582.9259653462693);
INSERT INTO cargo_shipments VALUES (7107179, 232269, 4, 19598, 10134, 678.3660358065392);
INSERT INTO cargo_shipments VALUES (1522076, 157999, 4, 41836, 65552, 444.5553581631576);
INSERT INTO cargo_shipments VALUES (7972814, 597219, 2, 25568, 88378, 372.7636220517728);
INSERT INTO cargo_shipments VALUES (1650990, 993938, 4, 43296, 33470, 745.6871127314585);
INSERT INTO cargo_shipments VALUES (5558123, 498393, 1, 19555, 74837, 221.7163917849311);
INSERT INTO cargo_shipments VALUES (9921344, 478096, 4, 10141, 85695, 337.04111431564843);
INSERT INTO cargo_shipments VALUES (4149136, 432647, 2, 16834, 12920, 816.0898855478159);
INSERT INTO cargo_shipments VALUES (4346188, 132137, 1, 3980, 76596, 139.33083887296516);
INSERT INTO cargo_shipments VALUES (8098525, 205965, 3, 20051, 63301, 48.095812477581546);
INSERT INTO cargo_shipments VALUES (9700994, 509467, 3, 37207, 92956, 780.122116859692);
INSERT INTO cargo_shipments VALUES (9823342, 494601, 2, 38092, 67713, 858.1056556236845);
INSERT INTO cargo_shipments VALUES (1474238, 817118, 2, 35047, 30728, 216.4378809419879);
INSERT INTO cargo_shipments VALUES (9198068, 997846, 4, 15646, 53590, 330.4925678093227);
INSERT INTO cargo_shipments VALUES (7702198, 364824, 2, 49773, 38036, 973.3555116190298);
INSERT INTO cargo_shipments VALUES (7412608, 111728, 1, 12823, 83019, 758.6802525708003);
INSERT INTO cargo_shipments VALUES (5983731, 797114, 4, 8053, 19783, 239.56126268397915);
INSERT INTO cargo_shipments VALUES (5209200, 622484, 1, 35318, 14606, 268.9974876672223);
INSERT INTO cargo_shipments VALUES (3918717, 190755, 1, 47384, 44783, 644.4520403669452);
INSERT INTO cargo_shipments VALUES (3499188, 452931, 1, 45930, 10693, 280.24449958184874);
INSERT INTO cargo_shipments VALUES (6408449, 635428, 3, 46648, 88739, 689.8660172347907);
INSERT INTO cargo_shipments VALUES (7832984, 960134, 4, 3877, 55202, 866.8285168630981);
INSERT INTO cargo_shipments VALUES (1623518, 191215, 4, 44291, 23325, 353.10621612355055);
INSERT INTO cargo_shipments VALUES (1527163, 670180, 3, 43810, 98422, 125.05251726672117);
INSERT INTO cargo_shipments VALUES (4316901, 191215, 1, 37555, 22048, 609.3283522930989);
INSERT INTO cargo_shipments VALUES (4871846, 978411, 2, 13978, 23234, 385.5695028316611);
INSERT INTO cargo_shipments VALUES (3076306, 368235, 3, 45029, 33470, 508.54182259194334);
INSERT INTO cargo_shipments VALUES (8982371, 839092, 1, 23596, 39159, 497.60228047350364);
INSERT INTO cargo_shipments VALUES (6268748, 967038, 3, 14226, 28239, 334.92387006983836);
INSERT INTO cargo_shipments VALUES (2794867, 845448, 3, 36937, 10805, 758.2799108659505);
INSERT INTO cargo_shipments VALUES (1626419, 223735, 1, 27158, 23144, 299.7991175697041);
INSERT INTO cargo_shipments VALUES (9079387, 265258, 2, 1448, 92381, 308.9730815996363);
INSERT INTO cargo_shipments VALUES (1375992, 587042, 3, 32673, 44629, 46.7122898999327);
INSERT INTO cargo_shipments VALUES (3082816, 831053, 4, 11140, 64145, 787.5594979947134);
INSERT INTO cargo_shipments VALUES (6668371, 647142, 2, 35722, 94164, 116.02566755944854);
INSERT INTO cargo_shipments VALUES (7695056, 991369, 4, 23725, 86624, 39.52146254007349);
INSERT INTO cargo_shipments VALUES (5600427, 357910, 1, 45265, 70108, 313.04276030692466);
INSERT INTO cargo_shipments VALUES (2119902, 913321, 4, 23609, 69720, 438.4959265409172);
INSERT INTO cargo_shipments VALUES (7910000, 478096, 3, 4866, 61423, 331.16678490354855);
INSERT INTO cargo_shipments VALUES (5665569, 817294, 1, 48415, 69443, 603.359435237809);
INSERT INTO cargo_shipments VALUES (5845874, 932592, 1, 31311, 73782, 646.8884110880564);
INSERT INTO cargo_shipments VALUES (3822276, 395336, 3, 44921, 13946, 798.4246963962404);
INSERT INTO cargo_shipments VALUES (8804273, 739431, 3, 7841, 48254, 986.7966063788273);
INSERT INTO cargo_shipments VALUES (5891668, 806922, 4, 28176, 10909, 802.6924309667054);
INSERT INTO cargo_shipments VALUES (6727674, 996831, 2, 32047, 18574, 427.5225052869341);
INSERT INTO cargo_shipments VALUES (8722052, 967038, 4, 46494, 98422, 475.0938932069024);
INSERT INTO cargo_shipments VALUES (4678816, 433288, 1, 49765, 20708, 13.82637917340601);
INSERT INTO cargo_shipments VALUES (3473302, 821200, 3, 25616, 42778, 66.35366236793693);
INSERT INTO cargo_shipments VALUES (7055936, 364824, 4, 42458, 67618, 274.11812815264966);
INSERT INTO cargo_shipments VALUES (5267403, 967038, 1, 27817, 48254, 430.8000117169263);
INSERT INTO cargo_shipments VALUES (4424358, 549007, 3, 14054, 44783, 760.3749506967583);
INSERT INTO cargo_shipments VALUES (7379003, 967671, 2, 37150, 68987, 12.679564816068801);
INSERT INTO cargo_shipments VALUES (3527381, 288557, 2, 13980, 44783, 438.17107903045047);
INSERT INTO cargo_shipments VALUES (7323625, 705514, 1, 25268, 36221, 948.666303010336);
INSERT INTO cargo_shipments VALUES (4374762, 748441, 4, 2328, 41916, 458.6732908408585);
INSERT INTO cargo_shipments VALUES (5272336, 158906, 4, 26459, 80859, 137.64313661037008);
INSERT INTO cargo_shipments VALUES (9694642, 473835, 4, 42401, 32142, 172.32810763439798);
INSERT INTO cargo_shipments VALUES (2879998, 643967, 3, 10445, 84297, 855.8253829728798);
INSERT INTO cargo_shipments VALUES (7437409, 145351, 1, 33524, 91163, 577.036874449908);
INSERT INTO cargo_shipments VALUES (8261844, 932592, 3, 20915, 95953, 251.93612564352895);
INSERT INTO cargo_shipments VALUES (6567400, 143793, 2, 39217, 11971, 847.9290493527723);
INSERT INTO cargo_shipments VALUES (7088979, 357910, 3, 12702, 31421, 650.4460682598813);
INSERT INTO cargo_shipments VALUES (4065746, 933751, 2, 33217, 31421, 18.779164986539087);
INSERT INTO cargo_shipments VALUES (5091858, 886442, 1, 1103, 53156, 527.8307894966688);
INSERT INTO cargo_shipments VALUES (1507597, 645708, 3, 26883, 95953, 981.4858979088567);
INSERT INTO cargo_shipments VALUES (7766662, 849327, 3, 46320, 87996, 665.9964308699308);
INSERT INTO cargo_shipments VALUES (1480343, 685189, 2, 17361, 63301, 28.062201711440025);
INSERT INTO cargo_shipments VALUES (4857022, 238708, 4, 3394, 51170, 584.9535437296094);
INSERT INTO cargo_shipments VALUES (7190727, 739431, 3, 24797, 66579, 476.32389798274664);
INSERT INTO cargo_shipments VALUES (1269005, 513361, 4, 31194, 43359, 706.8965200437527);
INSERT INTO cargo_shipments VALUES (1408316, 832730, 2, 26563, 41006, 199.0861965756511);
INSERT INTO cargo_shipments VALUES (4178393, 913321, 2, 28955, 65434, 553.7278121310608);
INSERT INTO cargo_shipments VALUES (7010189, 265258, 4, 14020, 39657, 766.2305357871459);
INSERT INTO cargo_shipments VALUES (4128504, 364415, 4, 11388, 69163, 79.4465020133459);
INSERT INTO cargo_shipments VALUES (8702467, 125672, 1, 6714, 36713, 486.35820060164605);
INSERT INTO cargo_shipments VALUES (3460248, 207693, 4, 33069, 12920, 270.65114979407076);
INSERT INTO cargo_shipments VALUES (6960489, 265258, 2, 30597, 70922, 962.519849487905);
INSERT INTO cargo_shipments VALUES (7345448, 742414, 1, 20804, 71868, 197.91849359939184);
INSERT INTO cargo_shipments VALUES (4342351, 159467, 2, 5908, 17805, 296.4472666149758);
INSERT INTO cargo_shipments VALUES (8263253, 357910, 4, 33747, 70922, 52.81154167791347);
INSERT INTO cargo_shipments VALUES (7457319, 301060, 3, 1797, 13606, 110.48108430653136);
INSERT INTO cargo_shipments VALUES (4200770, 933751, 1, 27852, 50577, 949.5549788263077);
INSERT INTO cargo_shipments VALUES (2815805, 452760, 4, 39800, 11971, 456.46085348495126);
INSERT INTO cargo_shipments VALUES (3457112, 364824, 1, 48588, 11971, 854.0129560464787);
INSERT INTO cargo_shipments VALUES (8989561, 493006, 4, 48554, 74837, 667.4070334672823);
INSERT INTO cargo_shipments VALUES (3145985, 894771, 1, 35104, 30728, 380.3615751894511);
INSERT INTO cargo_shipments VALUES (1524478, 857923, 1, 31659, 43359, 764.4184392486043);
INSERT INTO cargo_shipments VALUES (7511461, 462067, 4, 43921, 49746, 285.96411097919616);
INSERT INTO cargo_shipments VALUES (5900818, 379476, 4, 44959, 14606, 113.65993883996207);
INSERT INTO cargo_shipments VALUES (3440616, 160902, 3, 43336, 44848, 283.0328051554034);
INSERT INTO cargo_shipments VALUES (6075577, 806922, 1, 49038, 41668, 391.1395306796844);
INSERT INTO cargo_shipments VALUES (3106585, 772284, 3, 18553, 61423, 752.6342003264713);
INSERT INTO cargo_shipments VALUES (9460140, 379476, 4, 31608, 33470, 215.6090876879373);
INSERT INTO cargo_shipments VALUES (4156930, 571324, 4, 35347, 20669, 917.2501237424734);
INSERT INTO cargo_shipments VALUES (1523625, 147920, 1, 18995, 98422, 796.09446999292);
INSERT INTO cargo_shipments VALUES (4907590, 792441, 2, 18399, 19794, 185.7854916084848);
INSERT INTO cargo_shipments VALUES (7779405, 473835, 1, 1185, 91163, 846.8762616136127);
INSERT INTO cargo_shipments VALUES (2760554, 192512, 1, 7374, 23143, 179.74148501520472);
INSERT INTO cargo_shipments VALUES (5879118, 800844, 3, 5825, 82876, 416.98065200660983);
INSERT INTO cargo_shipments VALUES (9069019, 349115, 3, 32796, 85695, 970.6804311403712);
INSERT INTO cargo_shipments VALUES (8140227, 357910, 4, 2283, 67713, 187.4775040757566);
INSERT INTO cargo_shipments VALUES (2928910, 630626, 1, 37452, 77241, 99.80244013124084);
INSERT INTO cargo_shipments VALUES (7119302, 772141, 1, 43276, 95953, 756.4536939068619);
INSERT INTO cargo_shipments VALUES (8779493, 772141, 4, 1155, 49072, 941.3692875542425);
INSERT INTO cargo_shipments VALUES (2287866, 271731, 4, 5117, 83019, 735.6457877308061);
INSERT INTO cargo_shipments VALUES (4380811, 921131, 1, 7368, 31421, 611.8783174859086);
INSERT INTO cargo_shipments VALUES (6040847, 154051, 2, 19970, 20669, 258.01605093695144);
INSERT INTO cargo_shipments VALUES (4062881, 403509, 3, 21711, 61423, 171.984840643419);
INSERT INTO cargo_shipments VALUES (1889301, 837293, 4, 47597, 23536, 607.959890988464);
INSERT INTO cargo_shipments VALUES (7223029, 419249, 1, 25136, 13946, 666.1487374380191);
INSERT INTO cargo_shipments VALUES (3600248, 409423, 2, 24692, 18574, 192.15922346876414);
INSERT INTO cargo_shipments VALUES (2522868, 454131, 1, 7423, 77088, 983.7130248993433);
INSERT INTO cargo_shipments VALUES (5377432, 503052, 2, 32632, 74837, 244.27437072662372);
INSERT INTO cargo_shipments VALUES (7835347, 820670, 2, 37611, 98422, 339.17402330880674);
INSERT INTO cargo_shipments VALUES (6536649, 354901, 2, 47239, 81753, 217.65477800384792);
INSERT INTO cargo_shipments VALUES (3105337, 951896, 3, 43126, 44848, 141.0270070802486);
INSERT INTO cargo_shipments VALUES (2604520, 649129, 3, 21199, 52498, 897.1443030272077);
INSERT INTO cargo_shipments VALUES (4684125, 258212, 3, 19434, 65434, 516.175505444255);
INSERT INTO cargo_shipments VALUES (3855084, 173329, 1, 42278, 44848, 966.9289779468195);
INSERT INTO cargo_shipments VALUES (6869123, 231822, 1, 29501, 12920, 131.2209777931791);
INSERT INTO cargo_shipments VALUES (6566328, 454131, 3, 6387, 97822, 647.9898509868021);
INSERT INTO cargo_shipments VALUES (9602071, 811202, 2, 33890, 13335, 219.42901328000374);
INSERT INTO cargo_shipments VALUES (9546292, 432647, 2, 45146, 32882, 562.7806453424072);
INSERT INTO cargo_shipments VALUES (3481396, 232269, 4, 41262, 84297, 262.7651457988484);
INSERT INTO cargo_shipments VALUES (2033177, 190755, 3, 34181, 50577, 907.1991083447916);
INSERT INTO cargo_shipments VALUES (5044170, 849327, 4, 7439, 55053, 505.20574882189675);
INSERT INTO cargo_shipments VALUES (4771102, 993938, 2, 10851, 23061, 115.56054585304909);
INSERT INTO cargo_shipments VALUES (2741712, 772284, 4, 15914, 99070, 341.1176297275079);
INSERT INTO cargo_shipments VALUES (3350655, 491617, 3, 17460, 82618, 967.7099715343787);
INSERT INTO cargo_shipments VALUES (8504036, 158906, 1, 4756, 64145, 509.0963618550676);
INSERT INTO cargo_shipments VALUES (5052078, 913321, 2, 18841, 20669, 204.22325698612366);
INSERT INTO cargo_shipments VALUES (2937421, 134086, 3, 49474, 83019, 98.52038644912165);
INSERT INTO cargo_shipments VALUES (8207057, 207241, 3, 45665, 44629, 900.4731251183288);
INSERT INTO cargo_shipments VALUES (4275219, 786040, 4, 6339, 54729, 750.8737668353609);
INSERT INTO cargo_shipments VALUES (6171778, 503733, 3, 40434, 76596, 253.44386463108515);
INSERT INTO cargo_shipments VALUES (3392886, 462067, 1, 3670, 89014, 243.94677962837287);
INSERT INTO cargo_shipments VALUES (6686542, 143793, 4, 41895, 77241, 712.0547431783949);
INSERT INTO cargo_shipments VALUES (4857244, 987482, 3, 41516, 83019, 118.8793063007243);
INSERT INTO cargo_shipments VALUES (2346240, 111261, 2, 44879, 89014, 24.648001477144298);
INSERT INTO cargo_shipments VALUES (6974984, 152288, 2, 29567, 10805, 0.2055791527025841);
INSERT INTO cargo_shipments VALUES (1443681, 172982, 3, 9217, 82876, 142.42008736742162);
INSERT INTO cargo_shipments VALUES (8374026, 849327, 3, 2807, 30728, 802.647892451432);
INSERT INTO cargo_shipments VALUES (4650059, 883660, 4, 36485, 88339, 968.9571232669015);
INSERT INTO cargo_shipments VALUES (9018711, 529805, 4, 27671, 70108, 591.8303624727245);
INSERT INTO cargo_shipments VALUES (2199320, 421913, 3, 46157, 95953, 657.9412441813595);
INSERT INTO cargo_shipments VALUES (4715088, 265258, 4, 18180, 64145, 259.9163949888592);
INSERT INTO cargo_shipments VALUES (5361557, 261927, 3, 33087, 23143, 988.1371912698144);
INSERT INTO cargo_shipments VALUES (3294088, 356146, 4, 39388, 83374, 225.01455748661758);
INSERT INTO cargo_shipments VALUES (9069727, 831053, 4, 4134, 67618, 804.09297220453);
INSERT INTO cargo_shipments VALUES (5224813, 395336, 3, 40670, 88277, 754.2715892217385);
INSERT INTO cargo_shipments VALUES (4329116, 951896, 4, 38934, 82618, 293.4379991614177);
INSERT INTO cargo_shipments VALUES (8170485, 354901, 3, 17062, 54729, 238.28460735684575);
INSERT INTO cargo_shipments VALUES (1176824, 676663, 1, 16938, 98422, 174.81682103578245);
INSERT INTO cargo_shipments VALUES (7643003, 707027, 3, 38441, 38036, 720.1161327046145);
INSERT INTO cargo_shipments VALUES (2341878, 145351, 3, 41713, 23536, 490.49585082308147);
INSERT INTO cargo_shipments VALUES (9761332, 726870, 3, 48952, 54887, 46.7279827664937);
INSERT INTO cargo_shipments VALUES (5058151, 711459, 2, 34204, 17805, 324.2717342923556);
INSERT INTO cargo_shipments VALUES (1032941, 140265, 3, 8432, 64145, 604.4092272818181);
INSERT INTO cargo_shipments VALUES (1125444, 137796, 3, 41979, 71056, 889.3812685460438);
INSERT INTO cargo_shipments VALUES (3391395, 954310, 3, 24953, 77088, 801.614567330645);
INSERT INTO cargo_shipments VALUES (5373618, 672628, 4, 8245, 90148, 248.4369755088227);
INSERT INTO cargo_shipments VALUES (2654233, 228536, 3, 7377, 42889, 997.4760130155241);
INSERT INTO cargo_shipments VALUES (6735021, 968678, 3, 49457, 32142, 544.5175827980361);
INSERT INTO cargo_shipments VALUES (6004054, 968358, 3, 21657, 10693, 214.07148063436722);
INSERT INTO cargo_shipments VALUES (7737388, 817118, 3, 8965, 20708, 443.9865389184252);
INSERT INTO cargo_shipments VALUES (8909706, 364824, 4, 8450, 38036, 161.6895436743684);
INSERT INTO cargo_shipments VALUES (4830644, 256186, 3, 20450, 28239, 937.824672337668);
INSERT INTO cargo_shipments VALUES (8645394, 528898, 2, 47394, 65552, 823.0344357374436);
INSERT INTO cargo_shipments VALUES (2695032, 398073, 4, 7115, 85695, 615.8366595739438);
INSERT INTO cargo_shipments VALUES (7420001, 515777, 1, 2985, 38036, 976.8557128564134);
INSERT INTO cargo_shipments VALUES (8230421, 886442, 3, 36099, 41916, 560.4721462481134);
INSERT INTO cargo_shipments VALUES (6734564, 742414, 1, 14286, 87996, 422.50161944631213);
INSERT INTO cargo_shipments VALUES (6227427, 587550, 3, 3805, 18912, 401.0901164150805);
INSERT INTO cargo_shipments VALUES (4658307, 228536, 2, 30815, 71056, 490.719133193695);
INSERT INTO cargo_shipments VALUES (2158136, 337508, 1, 13710, 67618, 929.0812585925034);
INSERT INTO cargo_shipments VALUES (6417270, 191215, 4, 7895, 49072, 201.37160241349406);
INSERT INTO cargo_shipments VALUES (3796861, 800844, 1, 2582, 10693, 305.99470267625037);
INSERT INTO cargo_shipments VALUES (5597179, 807490, 2, 46951, 13606, 866.4610773252816);
INSERT INTO cargo_shipments VALUES (7223170, 648594, 3, 30008, 82982, 722.4921801673279);
INSERT INTO cargo_shipments VALUES (1991651, 849327, 4, 47772, 23143, 627.7791388631132);
INSERT INTO cargo_shipments VALUES (6298258, 515777, 4, 48166, 17805, 474.0953094099891);
INSERT INTO cargo_shipments VALUES (1974481, 804302, 3, 16683, 83374, 616.2032994956705);
INSERT INTO cargo_shipments VALUES (8902394, 742414, 3, 36105, 88739, 652.2790766050247);
INSERT INTO cargo_shipments VALUES (9539794, 934201, 1, 4597, 70922, 990.4867664517387);
INSERT INTO cargo_shipments VALUES (9188004, 179931, 2, 46492, 56926, 489.59404094094117);
INSERT INTO cargo_shipments VALUES (5263919, 655909, 2, 11883, 70108, 564.2473243214006);
INSERT INTO cargo_shipments VALUES (2921499, 454131, 4, 35645, 81753, 106.68079795336449);
INSERT INTO cargo_shipments VALUES (6882469, 680830, 4, 18144, 55053, 926.8999873019878);
INSERT INTO cargo_shipments VALUES (9286493, 947912, 1, 25947, 85382, 12.868887979712751);
INSERT INTO cargo_shipments VALUES (5305843, 137796, 1, 22173, 89014, 768.1555134209116);
INSERT INTO cargo_shipments VALUES (8081397, 804302, 1, 26244, 87996, 136.17323414605931);
INSERT INTO cargo_shipments VALUES (9976471, 137796, 1, 37073, 74467, 967.0444701936697);
INSERT INTO cargo_shipments VALUES (1004252, 680830, 3, 33297, 82618, 88.1538962174514);
INSERT INTO cargo_shipments VALUES (7171638, 990361, 1, 36164, 88339, 72.57067300220254);
INSERT INTO cargo_shipments VALUES (7783797, 655625, 3, 15510, 84297, 591.5664129829271);
INSERT INTO cargo_shipments VALUES (2846446, 452760, 1, 20191, 77404, 581.3905994644933);
INSERT INTO cargo_shipments VALUES (7403355, 251782, 2, 25345, 60483, 742.7192576615785);
INSERT INTO cargo_shipments VALUES (4217105, 597219, 1, 45862, 30329, 811.5258362923668);
INSERT INTO cargo_shipments VALUES (8670116, 515777, 3, 15987, 54729, 872.6124979130076);
INSERT INTO cargo_shipments VALUES (8012941, 655625, 2, 31707, 82618, 32.25671673886155);
INSERT INTO cargo_shipments VALUES (4249379, 288557, 2, 15969, 91163, 864.2718076060356);
INSERT INTO cargo_shipments VALUES (4727136, 968358, 4, 38389, 92956, 70.83744495498401);
INSERT INTO cargo_shipments VALUES (8857893, 603472, 1, 19443, 13335, 586.6740487400746);
INSERT INTO cargo_shipments VALUES (3151586, 473835, 4, 20857, 23325, 241.62055397972992);
INSERT INTO cargo_shipments VALUES (9314012, 696086, 3, 15470, 70108, 664.4460583962601);
INSERT INTO cargo_shipments VALUES (5465057, 320679, 4, 1311, 87996, 3.6593824273343234);
INSERT INTO cargo_shipments VALUES (6587336, 125672, 1, 47077, 49072, 103.7505595458621);
INSERT INTO cargo_shipments VALUES (9046803, 238708, 1, 47078, 44783, 816.730654135899);
INSERT INTO cargo_shipments VALUES (9616028, 333226, 3, 40864, 33470, 731.6009044902697);
INSERT INTO cargo_shipments VALUES (2417952, 454131, 4, 46641, 28864, 444.9275530723602);
INSERT INTO cargo_shipments VALUES (8033798, 769735, 2, 35402, 39229, 331.271578936693);
INSERT INTO cargo_shipments VALUES (8140320, 111728, 3, 31374, 67114, 337.9850917263998);
INSERT INTO cargo_shipments VALUES (8994714, 884289, 2, 26032, 69806, 330.92775601825986);
INSERT INTO cargo_shipments VALUES (1667697, 622484, 1, 35459, 23325, 788.6613962018563);
INSERT INTO cargo_shipments VALUES (3467928, 996831, 1, 36822, 10693, 571.0309165797361);
INSERT INTO cargo_shipments VALUES (6966834, 143793, 2, 28753, 79830, 86.4842141194403);
INSERT INTO cargo_shipments VALUES (7332218, 649129, 3, 8555, 44783, 25.886894687792818);
INSERT INTO cargo_shipments VALUES (4172843, 256186, 4, 48999, 48835, 437.71469214951975);
INSERT INTO cargo_shipments VALUES (8807208, 315260, 4, 11126, 71056, 26.978947412907296);
INSERT INTO cargo_shipments VALUES (5579239, 452760, 1, 8015, 36713, 87.91120706218824);
INSERT INTO cargo_shipments VALUES (5119497, 134963, 1, 39789, 73045, 751.2479474223503);
INSERT INTO cargo_shipments VALUES (2019312, 481087, 2, 19426, 50577, 580.6145944050173);
INSERT INTO cargo_shipments VALUES (9140221, 997846, 1, 1197, 70922, 175.28905053412157);
INSERT INTO cargo_shipments VALUES (5121018, 111728, 2, 16738, 82382, 934.2600102094434);
INSERT INTO cargo_shipments VALUES (6638747, 672628, 4, 25925, 10134, 895.9639117609834);
INSERT INTO cargo_shipments VALUES (2090906, 872173, 1, 27316, 12920, 596.2726579147576);
INSERT INTO cargo_shipments VALUES (3306046, 765634, 1, 47066, 85042, 933.7744450098415);
INSERT INTO cargo_shipments VALUES (7399010, 103424, 1, 37284, 36713, 761.9710901007616);
INSERT INTO cargo_shipments VALUES (3318962, 172982, 4, 27687, 32142, 462.37821631630703);
INSERT INTO cargo_shipments VALUES (7715089, 286136, 2, 10879, 20708, 402.3685078526996);
INSERT INTO cargo_shipments VALUES (5921983, 419249, 3, 27598, 52498, 459.58451655843777);
INSERT INTO cargo_shipments VALUES (5479914, 513808, 4, 30435, 52498, 308.9160304960947);
INSERT INTO cargo_shipments VALUES (2454099, 364824, 2, 42806, 39229, 794.302114554003);
INSERT INTO cargo_shipments VALUES (6970462, 947912, 3, 37291, 47076, 153.62489405782696);
INSERT INTO cargo_shipments VALUES (2828379, 223735, 1, 17541, 18574, 790.7491580746183);
INSERT INTO cargo_shipments VALUES (3003323, 812569, 3, 49093, 23143, 40.125860295844085);
INSERT INTO cargo_shipments VALUES (2584457, 339453, 1, 3135, 48254, 105.30858195491687);
INSERT INTO cargo_shipments VALUES (6808449, 680830, 1, 35962, 27978, 863.9525588980075);
INSERT INTO cargo_shipments VALUES (6844187, 258212, 1, 43710, 65434, 563.3608956306665);
INSERT INTO cargo_shipments VALUES (3636837, 597219, 1, 23148, 53156, 343.7738454339038);
INSERT INTO cargo_shipments VALUES (4776720, 207241, 2, 24502, 41006, 377.1241795687734);
INSERT INTO cargo_shipments VALUES (9032616, 230086, 1, 10217, 10805, 387.2742564991892);
INSERT INTO cargo_shipments VALUES (1495827, 401926, 3, 45724, 24696, 569.5782059746911);
INSERT INTO cargo_shipments VALUES (8294890, 711459, 1, 44279, 91163, 494.12502685563067);
INSERT INTO cargo_shipments VALUES (9590228, 173329, 1, 32451, 20708, 159.03106953937728);
INSERT INTO cargo_shipments VALUES (4469672, 674547, 4, 29825, 39159, 651.386521829985);
INSERT INTO cargo_shipments VALUES (4014997, 643967, 2, 48451, 13946, 576.9434263649948);
INSERT INTO cargo_shipments VALUES (4741917, 968678, 2, 7783, 98284, 612.5350233704214);
INSERT INTO cargo_shipments VALUES (9503195, 388775, 3, 40344, 44783, 618.7310296230133);
INSERT INTO cargo_shipments VALUES (7653376, 622484, 2, 34418, 91163, 757.025885133645);
INSERT INTO cargo_shipments VALUES (8466257, 967671, 2, 43757, 28864, 376.7151580388818);
INSERT INTO cargo_shipments VALUES (8250324, 990361, 1, 20176, 82382, 622.7811259320392);
INSERT INTO cargo_shipments VALUES (3917056, 528898, 2, 31588, 88339, 260.5229354533787);
INSERT INTO cargo_shipments VALUES (9255192, 172982, 4, 5547, 61549, 304.94462226551144);
INSERT INTO cargo_shipments VALUES (9249028, 229599, 3, 35378, 23234, 909.0381521594754);
INSERT INTO cargo_shipments VALUES (9385289, 894771, 1, 6137, 43359, 111.19787163276985);
INSERT INTO cargo_shipments VALUES (9693920, 849327, 2, 30453, 77241, 287.28349008663525);
INSERT INTO cargo_shipments VALUES (9127767, 742414, 3, 11705, 79830, 577.5673738828424);
INSERT INTO cargo_shipments VALUES (1306788, 395336, 1, 30919, 78406, 89.51836017162384);
INSERT INTO cargo_shipments VALUES (2515622, 261927, 2, 22253, 77241, 467.698373502371);
INSERT INTO cargo_shipments VALUES (7110390, 642522, 1, 31405, 42778, 332.9793997713567);
INSERT INTO cargo_shipments VALUES (1982201, 256186, 2, 37274, 39159, 701.9695551799522);
INSERT INTO cargo_shipments VALUES (2924070, 191215, 1, 1687, 88378, 558.4210533921761);
INSERT INTO cargo_shipments VALUES (6623268, 315260, 2, 18371, 10693, 463.32580425528494);
INSERT INTO cargo_shipments VALUES (6626116, 473469, 3, 8591, 60483, 457.4024323948008);
INSERT INTO cargo_shipments VALUES (8279263, 700705, 2, 12538, 13335, 503.56131740777056);
INSERT INTO cargo_shipments VALUES (1349037, 101490, 4, 12595, 23234, 215.4252053776522);
INSERT INTO cargo_shipments VALUES (7727772, 157999, 1, 4344, 38036, 710.3298985498442);
INSERT INTO cargo_shipments VALUES (7038189, 354901, 2, 40998, 52498, 869.6103134703105);
INSERT INTO cargo_shipments VALUES (7968073, 597861, 2, 48148, 83080, 933.7242165936634);
INSERT INTO cargo_shipments VALUES (8473836, 642308, 1, 46590, 44848, 237.14441289173573);
INSERT INTO cargo_shipments VALUES (2741569, 548764, 2, 6401, 23144, 868.7474859274961);
INSERT INTO cargo_shipments VALUES (8943161, 372133, 4, 47351, 85042, 652.4477324653463);
INSERT INTO cargo_shipments VALUES (9620137, 676663, 2, 11163, 52498, 948.310356488333);
INSERT INTO cargo_shipments VALUES (3172133, 986003, 2, 17818, 77241, 396.97664850111767);
INSERT INTO cargo_shipments VALUES (3219077, 452931, 2, 32311, 78406, 1.614201637104351);
INSERT INTO cargo_shipments VALUES (3318627, 342317, 1, 9255, 25765, 569.2913662612132);
INSERT INTO cargo_shipments VALUES (1150204, 229599, 3, 4565, 73782, 762.1967893666966);
INSERT INTO cargo_shipments VALUES (7019751, 179931, 4, 6923, 64145, 766.0408132535307);
INSERT INTO cargo_shipments VALUES (9615592, 320679, 3, 25565, 17736, 676.290230645394);
INSERT INTO cargo_shipments VALUES (5561886, 432647, 2, 31457, 54729, 425.56772275375954);
INSERT INTO cargo_shipments VALUES (1973654, 804302, 4, 16237, 74837, 606.6476793198195);
INSERT INTO cargo_shipments VALUES (2018810, 807490, 4, 8912, 84297, 566.5883268833454);
INSERT INTO cargo_shipments VALUES (4077686, 246811, 2, 40789, 88378, 684.7802992160948);
INSERT INTO cargo_shipments VALUES (3227066, 286136, 1, 47616, 82175, 481.19572388011187);
INSERT INTO cargo_shipments VALUES (4418718, 960134, 4, 4594, 55053, 312.399130391692);
INSERT INTO cargo_shipments VALUES (7843054, 571324, 4, 22234, 48835, 159.67157088430972);
INSERT INTO cargo_shipments VALUES (4504887, 140265, 2, 6180, 22928, 340.05399115036926);
INSERT INTO cargo_shipments VALUES (4516085, 800844, 3, 8251, 18574, 969.9956544553797);
INSERT INTO cargo_shipments VALUES (3816870, 672628, 3, 16571, 18912, 394.08403827107895);
INSERT INTO cargo_shipments VALUES (8141583, 597861, 1, 19634, 55053, 728.6449677308381);
INSERT INTO cargo_shipments VALUES (6179167, 959897, 4, 40829, 24696, 257.76048930047745);
INSERT INTO cargo_shipments VALUES (5406783, 711459, 4, 5239, 18912, 962.4187671931314);
INSERT INTO cargo_shipments VALUES (7220057, 865000, 1, 30502, 13335, 490.0841596204919);
INSERT INTO cargo_shipments VALUES (4502554, 968358, 3, 1957, 48835, 854.8834331450481);
INSERT INTO cargo_shipments VALUES (5122634, 323157, 4, 13588, 42778, 715.6673063595898);
INSERT INTO cargo_shipments VALUES (8507277, 100951, 1, 10916, 49746, 576.7582761831318);
INSERT INTO cargo_shipments VALUES (5816246, 491893, 1, 43958, 56606, 47.591275594189966);
INSERT INTO cargo_shipments VALUES (4202476, 772141, 4, 48803, 30329, 293.7966331851346);
INSERT INTO cargo_shipments VALUES (2172139, 494601, 4, 41491, 67713, 899.1061959248901);
INSERT INTO cargo_shipments VALUES (8132963, 485709, 4, 38536, 36221, 973.8571105022002);
INSERT INTO cargo_shipments VALUES (8642536, 720391, 4, 9750, 14606, 202.5781077074007);
INSERT INTO cargo_shipments VALUES (8883988, 655625, 1, 23179, 56606, 287.4358174102466);
INSERT INTO cargo_shipments VALUES (1339911, 990361, 1, 9238, 81753, 364.39102315509876);
INSERT INTO cargo_shipments VALUES (9600954, 503733, 1, 17393, 13606, 422.62547994629017);
INSERT INTO cargo_shipments VALUES (5191406, 987482, 3, 19424, 23536, 409.39982790173747);
INSERT INTO cargo_shipments VALUES (1998971, 832730, 4, 16164, 31421, 872.8894264500776);
INSERT INTO cargo_shipments VALUES (3289317, 207693, 1, 28699, 63301, 752.1498061142414);
INSERT INTO cargo_shipments VALUES (5252390, 821200, 1, 38805, 83019, 1.3509547013048628);
INSERT INTO cargo_shipments VALUES (6586640, 889598, 4, 24127, 78406, 225.85086441504342);
INSERT INTO cargo_shipments VALUES (1371472, 513808, 3, 20339, 36221, 794.5902597897316);
INSERT INTO cargo_shipments VALUES (8250685, 993938, 1, 27259, 14636, 553.0447687208297);
INSERT INTO cargo_shipments VALUES (2754011, 739431, 4, 23610, 94164, 342.5318028170974);
INSERT INTO cargo_shipments VALUES (8876247, 750060, 4, 31385, 69443, 109.91731444101205);
INSERT INTO cargo_shipments VALUES (8250019, 388775, 4, 38213, 20669, 419.8715852410007);
INSERT INTO cargo_shipments VALUES (1517678, 101490, 1, 13405, 83080, 707.5267557003498);
INSERT INTO cargo_shipments VALUES (2360403, 268053, 4, 26108, 85382, 76.58449730144356);
INSERT INTO cargo_shipments VALUES (9335383, 421913, 1, 46445, 23144, 475.7756321714098);
INSERT INTO cargo_shipments VALUES (5668866, 655909, 1, 45210, 51170, 417.2827216079008);
INSERT INTO cargo_shipments VALUES (7152881, 914386, 3, 27225, 44629, 676.563936504652);
INSERT INTO cargo_shipments VALUES (6050936, 806922, 4, 1053, 20708, 45.61685356689016);
INSERT INTO cargo_shipments VALUES (5242589, 878893, 3, 1693, 82982, 311.46029818743517);
INSERT INTO cargo_shipments VALUES (8709462, 158906, 3, 14636, 92381, 621.9938381341386);
INSERT INTO cargo_shipments VALUES (1522665, 215631, 4, 42256, 69163, 604.7929230812066);
INSERT INTO cargo_shipments VALUES (5219898, 154051, 1, 13914, 92956, 207.14951103711766);
INSERT INTO cargo_shipments VALUES (8909429, 104279, 3, 20967, 13335, 457.0948823358751);
INSERT INTO cargo_shipments VALUES (2463355, 374414, 4, 29423, 86624, 223.8781429476704);
INSERT INTO cargo_shipments VALUES (9895388, 207241, 3, 9319, 67713, 47.201866634721924);
INSERT INTO cargo_shipments VALUES (4555819, 630626, 3, 21892, 38502, 405.43459465865175);
INSERT INTO cargo_shipments VALUES (6724067, 336382, 1, 41624, 49746, 542.3353823191878);
INSERT INTO cargo_shipments VALUES (9305961, 570683, 3, 48154, 30329, 841.7809380405738);
INSERT INTO cargo_shipments VALUES (7017341, 936697, 3, 25454, 39657, 906.6294490274441);
INSERT INTO cargo_shipments VALUES (5547784, 433288, 3, 28895, 65434, 861.111476724589);
INSERT INTO cargo_shipments VALUES (9409153, 690202, 3, 41341, 98284, 852.965543157725);
INSERT INTO cargo_shipments VALUES (3414652, 894771, 1, 37862, 39657, 109.63128721694837);
INSERT INTO cargo_shipments VALUES (1413767, 401926, 1, 21901, 13335, 270.7607693885159);
INSERT INTO cargo_shipments VALUES (7744204, 792441, 2, 2263, 28864, 992.7369703444288);
INSERT INTO cargo_shipments VALUES (6512396, 481087, 3, 8678, 78406, 642.6678066072508);
INSERT INTO cargo_shipments VALUES (3763946, 228536, 1, 43918, 30728, 966.0373110335304);
INSERT INTO cargo_shipments VALUES (1474304, 878893, 4, 48303, 82618, 438.25747457457607);
INSERT INTO cargo_shipments VALUES (2472850, 891029, 1, 12668, 70922, 840.7470861665354);
INSERT INTO cargo_shipments VALUES (3981337, 597861, 1, 1453, 33470, 858.8666442276009);
INSERT INTO cargo_shipments VALUES (3975936, 951896, 2, 9112, 13335, 106.41579201038486);
INSERT INTO cargo_shipments VALUES (5973349, 494601, 1, 32905, 51170, 581.1738687962093);
INSERT INTO cargo_shipments VALUES (9658057, 996831, 4, 1267, 38036, 265.45304424104967);
INSERT INTO cargo_shipments VALUES (4800461, 700705, 4, 43010, 18574, 539.9693262169696);
INSERT INTO cargo_shipments VALUES (4451996, 606521, 4, 31011, 74837, 345.8124620670403);
INSERT INTO cargo_shipments VALUES (4610411, 622484, 3, 46790, 19794, 34.59395691401301);
INSERT INTO cargo_shipments VALUES (7828197, 696086, 3, 7591, 68133, 118.04850825818369);
INSERT INTO cargo_shipments VALUES (9381298, 226503, 1, 25205, 47076, 218.84130614882957);
INSERT INTO cargo_shipments VALUES (9434703, 886442, 2, 37726, 38502, 315.28098803759417);
INSERT INTO cargo_shipments VALUES (8257477, 481087, 1, 8830, 39159, 367.07518733541247);
INSERT INTO cargo_shipments VALUES (7434462, 485709, 4, 46855, 74467, 433.3906873610073);
INSERT INTO cargo_shipments VALUES (3669265, 781733, 4, 46449, 83080, 209.89445671229478);
INSERT INTO cargo_shipments VALUES (6527432, 986003, 2, 6295, 77241, 215.826624194148);
INSERT INTO cargo_shipments VALUES (3961433, 849327, 4, 44089, 92956, 967.7887859549958);
INSERT INTO cargo_shipments VALUES (3333802, 238708, 3, 11724, 89014, 653.6238059475368);
INSERT INTO cargo_shipments VALUES (3567814, 418892, 4, 34719, 84978, 257.71256437792533);
INSERT INTO cargo_shipments VALUES (8246853, 769735, 1, 24410, 77088, 992.4174514261686);
INSERT INTO cargo_shipments VALUES (9333271, 111261, 4, 4768, 92381, 53.2807251186993);
INSERT INTO cargo_shipments VALUES (9291185, 491617, 4, 40005, 84978, 865.0456973420895);
INSERT INTO cargo_shipments VALUES (7464345, 323157, 2, 18039, 27978, 301.4232078579756);
INSERT INTO cargo_shipments VALUES (9904548, 336382, 2, 35465, 56926, 622.3318249747679);
INSERT INTO cargo_shipments VALUES (4903609, 401926, 1, 15354, 77088, 261.1952906410816);
INSERT INTO cargo_shipments VALUES (9567905, 398073, 1, 30638, 14606, 733.0093168541036);
INSERT INTO cargo_shipments VALUES (3385374, 767682, 4, 14671, 80859, 330.9769165346228);
INSERT INTO cargo_shipments VALUES (6962825, 665518, 1, 37592, 12920, 891.3135015893265);
INSERT INTO cargo_shipments VALUES (1655623, 529805, 4, 6175, 23061, 348.2123084382031);
INSERT INTO cargo_shipments VALUES (4456639, 145351, 3, 35007, 44848, 63.0942001971071);
INSERT INTO cargo_shipments VALUES (8565138, 173329, 3, 8511, 49072, 783.5290475501744);
INSERT INTO cargo_shipments VALUES (9929025, 462067, 1, 30377, 80859, 882.100620622207);
INSERT INTO cargo_shipments VALUES (7299551, 465623, 3, 35948, 39159, 960.0566670251666);
INSERT INTO cargo_shipments VALUES (5434888, 473469, 4, 36039, 17736, 39.52464492442864);
INSERT INTO cargo_shipments VALUES (2958164, 192512, 1, 19757, 39229, 631.6572284782114);
INSERT INTO cargo_shipments VALUES (3290568, 970155, 2, 31393, 92956, 491.38557221751057);
INSERT INTO cargo_shipments VALUES (2599376, 245955, 4, 28840, 47076, 66.91447602982747);
INSERT INTO cargo_shipments VALUES (6074192, 685189, 3, 38342, 73045, 923.4879067073812);
INSERT INTO cargo_shipments VALUES (6852287, 493006, 2, 36075, 24696, 442.32575379047626);
INSERT INTO cargo_shipments VALUES (7628775, 597861, 3, 38245, 84978, 960.4577383339853);
INSERT INTO cargo_shipments VALUES (8991740, 152288, 4, 13397, 73045, 650.4651227188531);
INSERT INTO cargo_shipments VALUES (8667125, 567410, 3, 36761, 39657, 159.5657384023633);
INSERT INTO cargo_shipments VALUES (2607300, 756079, 3, 4190, 12920, 739.0794833226774);
INSERT INTO cargo_shipments VALUES (6314199, 936697, 3, 27205, 35961, 159.81976646278417);
INSERT INTO cargo_shipments VALUES (2013040, 727148, 3, 13486, 27978, 509.2436131728465);
INSERT INTO cargo_shipments VALUES (6784182, 996831, 1, 20880, 39159, 884.5733580494741);
INSERT INTO cargo_shipments VALUES (3650018, 639405, 1, 22167, 84978, 192.94195765496514);
INSERT INTO cargo_shipments VALUES (5460573, 462553, 4, 16781, 35961, 351.9811089126996);
INSERT INTO cargo_shipments VALUES (3687637, 336382, 3, 38403, 82382, 614.8005099755785);
INSERT INTO cargo_shipments VALUES (8062269, 432647, 2, 40064, 27978, 704.9553203879201);
INSERT INTO cargo_shipments VALUES (7719148, 432479, 2, 28114, 39657, 456.26252400634905);
INSERT INTO cargo_shipments VALUES (8689095, 817118, 3, 22460, 32142, 112.06076465412218);
INSERT INTO cargo_shipments VALUES (3514391, 987411, 1, 40016, 32142, 730.1066627248318);
INSERT INTO cargo_shipments VALUES (4498543, 158906, 3, 36168, 44783, 715.3656948003528);
INSERT INTO cargo_shipments VALUES (1629788, 134086, 4, 22539, 23234, 343.89100472534517);
INSERT INTO cargo_shipments VALUES (2756714, 655909, 4, 44296, 69443, 806.9706382527389);
INSERT INTO cargo_shipments VALUES (9996938, 159467, 1, 39837, 85042, 80.65434304839314);
INSERT INTO cargo_shipments VALUES (9419009, 597219, 4, 46280, 14636, 705.793929198225);
INSERT INTO cargo_shipments VALUES (3256479, 570683, 2, 11302, 64145, 600.8410633808337);
INSERT INTO cargo_shipments VALUES (8850279, 223735, 4, 44258, 49072, 303.66270228289847);
INSERT INTO cargo_shipments VALUES (2745212, 111728, 2, 36615, 83374, 725.3981129541992);
INSERT INTO cargo_shipments VALUES (7313374, 795993, 3, 27001, 41668, 535.9932375040318);
INSERT INTO cargo_shipments VALUES (4743968, 954310, 1, 8115, 67114, 71.09507265671256);
INSERT INTO cargo_shipments VALUES (2537583, 288557, 1, 16495, 42778, 687.1524097060797);
INSERT INTO cargo_shipments VALUES (2654440, 769735, 3, 6508, 28864, 59.92084311607449);
INSERT INTO cargo_shipments VALUES (1115023, 419249, 3, 48668, 20669, 230.64371090082713);
INSERT INTO cargo_shipments VALUES (1240699, 509467, 1, 20463, 67618, 736.5429782432193);
INSERT INTO cargo_shipments VALUES (2371784, 271731, 1, 15230, 23536, 498.356105932946);
INSERT INTO cargo_shipments VALUES (2101091, 493006, 3, 35330, 23234, 391.45463806912215);
INSERT INTO cargo_shipments VALUES (7358421, 286136, 2, 46181, 18912, 542.197547574689);
INSERT INTO cargo_shipments VALUES (5222087, 364824, 1, 27099, 83080, 560.9836058365479);
INSERT INTO cargo_shipments VALUES (8556770, 781733, 3, 19940, 30728, 378.59003006021874);
INSERT INTO cargo_shipments VALUES (3372460, 525992, 2, 5024, 28239, 678.365838205227);
INSERT INTO cargo_shipments VALUES (2571968, 674547, 4, 17348, 69163, 139.5140807387193);
INSERT INTO cargo_shipments VALUES (5259499, 930449, 3, 26237, 32882, 606.5240247882807);
INSERT INTO cargo_shipments VALUES (8285650, 765634, 4, 33387, 70922, 940.6054382636305);
INSERT INTO cargo_shipments VALUES (5660609, 421913, 2, 48239, 42778, 419.67738308042743);
INSERT INTO cargo_shipments VALUES (9607193, 432479, 2, 9963, 39229, 985.5164620298756);
INSERT INTO cargo_shipments VALUES (3299519, 493006, 3, 6909, 67114, 683.0254182248015);
INSERT INTO cargo_shipments VALUES (5939479, 711459, 4, 30720, 19794, 489.789757242769);
INSERT INTO cargo_shipments VALUES (4471864, 301060, 4, 15922, 77088, 256.68202381863705);
INSERT INTO cargo_shipments VALUES (2683834, 498393, 4, 47325, 24696, 455.06315393471465);
INSERT INTO cargo_shipments VALUES (8270987, 996831, 4, 15886, 41220, 241.8194179666443);
INSERT INTO cargo_shipments VALUES (8769830, 465623, 4, 10618, 82618, 649.9461406360336);
INSERT INTO cargo_shipments VALUES (8702043, 570683, 1, 18462, 74467, 84.09754528537394);
INSERT INTO cargo_shipments VALUES (3753614, 705514, 1, 16187, 83374, 726.4059677079941);
INSERT INTO cargo_shipments VALUES (4903849, 106280, 4, 46514, 28864, 475.6246281994795);
INSERT INTO cargo_shipments VALUES (2985975, 354901, 3, 6499, 41916, 954.1043240860168);
INSERT INTO cargo_shipments VALUES (7846538, 509467, 1, 30951, 36221, 404.5165475926803);
INSERT INTO cargo_shipments VALUES (1131212, 529805, 2, 21163, 54887, 307.92584519288124);
INSERT INTO cargo_shipments VALUES (7430301, 162512, 3, 7657, 39159, 65.43177341346684);
INSERT INTO cargo_shipments VALUES (4349413, 763706, 4, 8094, 71056, 281.80173768608773);
INSERT INTO cargo_shipments VALUES (8621860, 226503, 2, 47479, 35961, 334.55233926532156);
INSERT INTO cargo_shipments VALUES (6848248, 251782, 3, 3516, 82618, 272.75115929145863);
INSERT INTO cargo_shipments VALUES (8653276, 915437, 3, 24084, 36221, 241.84972068647292);
INSERT INTO cargo_shipments VALUES (4945913, 807490, 4, 17437, 49746, 617.0047996907081);
INSERT INTO cargo_shipments VALUES (8385655, 559636, 4, 22006, 81753, 437.9909280558699);
INSERT INTO cargo_shipments VALUES (9681844, 157999, 3, 27135, 69806, 32.41271365866205);
INSERT INTO cargo_shipments VALUES (7266633, 675047, 4, 31929, 41006, 756.2285018977669);
INSERT INTO cargo_shipments VALUES (2626177, 597861, 4, 18681, 27978, 604.2266465684751);
INSERT INTO cargo_shipments VALUES (3454512, 261927, 4, 26614, 82618, 362.5783874135089);
INSERT INTO cargo_shipments VALUES (1460489, 781733, 1, 14237, 19783, 859.751288320364);
INSERT INTO cargo_shipments VALUES (4781682, 493006, 4, 42065, 55161, 106.22604248120105);
INSERT INTO cargo_shipments VALUES (9656623, 630738, 3, 48230, 67114, 325.22153146761315);
INSERT INTO cargo_shipments VALUES (5117553, 630626, 1, 14247, 73782, 572.7704915580588);
INSERT INTO cargo_shipments VALUES (1567191, 795993, 2, 8226, 39159, 816.3587878624071);
INSERT INTO cargo_shipments VALUES (9208249, 772141, 1, 11723, 41220, 364.02846895100714);
INSERT INTO cargo_shipments VALUES (3837562, 137796, 2, 4934, 86624, 352.7871007534991);
INSERT INTO cargo_shipments VALUES (7158252, 643967, 1, 45858, 20708, 667.9802200754006);
INSERT INTO cargo_shipments VALUES (3270054, 374414, 1, 8768, 13606, 757.9428324185103);
INSERT INTO cargo_shipments VALUES (6981726, 675736, 1, 13067, 83080, 12.615961538262166);
INSERT INTO cargo_shipments VALUES (5703489, 401926, 4, 42413, 82982, 174.20963856599124);
INSERT INTO cargo_shipments VALUES (7330880, 742414, 3, 33806, 70108, 526.0370714635899);
INSERT INTO cargo_shipments VALUES (7287567, 528898, 2, 37665, 69163, 7.808921466826879);
INSERT INTO cargo_shipments VALUES (6143540, 878893, 4, 15018, 69443, 693.67202648463);
INSERT INTO cargo_shipments VALUES (1303120, 228536, 4, 31801, 44848, 983.8963051703156);
INSERT INTO cargo_shipments VALUES (8014410, 409423, 2, 4361, 71056, 808.2739525626338);
INSERT INTO cargo_shipments VALUES (9635868, 228536, 4, 1649, 35961, 390.4535498412669);
INSERT INTO cargo_shipments VALUES (6803093, 894771, 1, 27340, 11971, 546.6709516271109);
INSERT INTO cargo_shipments VALUES (2844662, 669007, 1, 14676, 41916, 861.1962969020944);
INSERT INTO cargo_shipments VALUES (9245361, 424609, 4, 22428, 88378, 822.8737131666431);
INSERT INTO cargo_shipments VALUES (3023756, 147920, 3, 25759, 39159, 801.9348286086312);
INSERT INTO cargo_shipments VALUES (6780648, 987411, 2, 28769, 79830, 594.8108235474036);
INSERT INTO cargo_shipments VALUES (2986738, 292122, 4, 9052, 65434, 168.45456076746234);
INSERT INTO cargo_shipments VALUES (7357345, 485709, 3, 35331, 88339, 284.7417249003913);
INSERT INTO cargo_shipments VALUES (6295066, 996831, 2, 31596, 42778, 325.4068584411389);
INSERT INTO cargo_shipments VALUES (7773673, 993938, 2, 37495, 91163, 660.9097324843567);
INSERT INTO cargo_shipments VALUES (1306249, 742414, 1, 47661, 88378, 195.64842522200942);
INSERT INTO cargo_shipments VALUES (9478685, 452931, 2, 35127, 67713, 659.3243309206053);
INSERT INTO cargo_shipments VALUES (3248385, 914386, 1, 48409, 69720, 81.83267013399653);
INSERT INTO cargo_shipments VALUES (5032235, 386123, 1, 43509, 71056, 513.5692759026574);
INSERT INTO cargo_shipments VALUES (2743883, 134086, 1, 1376, 23061, 83.97763824306492);
INSERT INTO cargo_shipments VALUES (5339757, 452931, 2, 15677, 28239, 33.042412231986226);
INSERT INTO cargo_shipments VALUES (4879001, 685583, 3, 22653, 22048, 319.6009736859052);
INSERT INTO cargo_shipments VALUES (6151290, 112590, 4, 45596, 85695, 890.6349051244918);
INSERT INTO cargo_shipments VALUES (9459377, 154051, 2, 15098, 53156, 456.16440165006645);
INSERT INTO cargo_shipments VALUES (3787292, 986003, 2, 4152, 56606, 583.088888066187);
INSERT INTO cargo_shipments VALUES (8537243, 432479, 3, 40607, 98422, 339.65898731291855);
INSERT INTO cargo_shipments VALUES (9690745, 643967, 4, 33852, 30728, 372.7693187923734);
INSERT INTO cargo_shipments VALUES (6740436, 354901, 4, 48918, 76596, 974.4761185619183);
INSERT INTO cargo_shipments VALUES (2262444, 597861, 4, 26038, 52498, 517.9826326269259);
INSERT INTO cargo_shipments VALUES (4418702, 491893, 1, 15996, 69720, 271.8497361285268);
INSERT INTO cargo_shipments VALUES (7608811, 112590, 3, 17885, 10693, 853.4451798249269);
INSERT INTO cargo_shipments VALUES (4315587, 304358, 3, 44371, 67114, 284.3137796740125);
INSERT INTO cargo_shipments VALUES (7603766, 356146, 2, 33777, 53156, 698.7420889287263);
INSERT INTO cargo_shipments VALUES (3394247, 191215, 4, 40558, 30329, 529.3229580815835);
INSERT INTO cargo_shipments VALUES (7342169, 273134, 4, 36956, 97822, 926.953623578458);
INSERT INTO cargo_shipments VALUES (9229975, 342317, 1, 44433, 43359, 167.3098622428978);
INSERT INTO cargo_shipments VALUES (7472642, 379476, 2, 42566, 68133, 406.9341631466655);
INSERT INTO cargo_shipments VALUES (6967728, 685189, 4, 17291, 69720, 516.349845312513);
INSERT INTO cargo_shipments VALUES (8310947, 806922, 3, 28751, 79830, 227.66198190989894);
INSERT INTO cargo_shipments VALUES (1476824, 179931, 1, 44650, 41220, 359.5751096835513);
INSERT INTO cargo_shipments VALUES (4245183, 786040, 4, 32040, 65434, 342.9782320245581);
INSERT INTO cargo_shipments VALUES (8390293, 503052, 1, 8146, 42889, 569.055670442457);
INSERT INTO cargo_shipments VALUES (2591064, 653303, 1, 27676, 92381, 434.7345131931065);
INSERT INTO cargo_shipments VALUES (3471852, 403509, 4, 20228, 67114, 699.1334889850322);
INSERT INTO cargo_shipments VALUES (9118587, 991369, 4, 15807, 36713, 187.87242789831083);
INSERT INTO cargo_shipments VALUES (7952910, 947480, 2, 43379, 87996, 567.930778306854);
INSERT INTO cargo_shipments VALUES (4642381, 489325, 1, 10711, 92956, 624.1366014803234);
INSERT INTO cargo_shipments VALUES (5478066, 571324, 2, 28743, 98284, 872.4772113940209);
INSERT INTO cargo_shipments VALUES (3122667, 966675, 2, 35211, 68133, 66.49147563996472);
INSERT INTO cargo_shipments VALUES (3467813, 930449, 1, 18280, 98284, 56.18701282439953);
INSERT INTO cargo_shipments VALUES (5165617, 173329, 1, 45527, 43359, 347.38487483780165);
INSERT INTO cargo_shipments VALUES (9229885, 603472, 3, 41020, 36428, 965.2742479890929);
INSERT INTO cargo_shipments VALUES (7896938, 485709, 1, 44547, 25765, 291.43661566136745);
INSERT INTO cargo_shipments VALUES (7430062, 748441, 2, 28839, 48835, 535.9284233668585);
INSERT INTO cargo_shipments VALUES (1979455, 111261, 1, 44549, 14636, 194.4600048555366);
INSERT INTO cargo_shipments VALUES (8253599, 689501, 2, 36823, 30329, 762.2086711504295);
INSERT INTO cargo_shipments VALUES (1271531, 132137, 2, 41931, 63301, 545.1979005929488);
INSERT INTO cargo_shipments VALUES (2311196, 696086, 4, 12292, 67618, 970.0921336073015);
INSERT INTO cargo_shipments VALUES (5920458, 493006, 3, 49382, 13335, 544.5996985220708);
INSERT INTO cargo_shipments VALUES (7917604, 806614, 3, 2377, 77241, 596.0021415462447);
INSERT INTO cargo_shipments VALUES (3469193, 478096, 2, 30112, 12920, 532.0839372362791);
INSERT INTO cargo_shipments VALUES (6992367, 368235, 4, 37755, 66579, 402.1461774719076);
INSERT INTO cargo_shipments VALUES (3527723, 238708, 1, 9462, 56606, 726.0541953324382);
INSERT INTO cargo_shipments VALUES (2751640, 914386, 3, 13556, 33470, 586.850932971568);
INSERT INTO cargo_shipments VALUES (6281703, 680091, 2, 18471, 78406, 101.77509787699324);
INSERT INTO cargo_shipments VALUES (8296004, 265258, 1, 13594, 54729, 930.7982697355312);
INSERT INTO cargo_shipments VALUES (9616535, 242676, 4, 8355, 41487, 716.6841026907136);
INSERT INTO cargo_shipments VALUES (8424767, 986003, 4, 26564, 12920, 629.099240420818);
INSERT INTO cargo_shipments VALUES (2812222, 914386, 1, 26568, 77241, 300.43079970713336);
INSERT INTO cargo_shipments VALUES (9165528, 765634, 2, 9706, 65434, 205.16565862876612);
INSERT INTO cargo_shipments VALUES (8304399, 106280, 2, 46060, 99868, 971.3586008460245);
INSERT INTO cargo_shipments VALUES (7915343, 891029, 3, 30406, 52498, 396.9063538437034);
INSERT INTO cargo_shipments VALUES (8031647, 680091, 2, 6969, 41487, 616.8578992327855);
INSERT INTO cargo_shipments VALUES (6889257, 336382, 3, 46812, 20669, 980.1343697943016);
INSERT INTO cargo_shipments VALUES (5378385, 675736, 1, 4219, 69443, 604.4851285150435);
INSERT INTO cargo_shipments VALUES (3884615, 891029, 4, 33506, 41487, 628.2920471064866);
INSERT INTO cargo_shipments VALUES (6561634, 837293, 1, 1998, 10909, 641.2218573020726);
INSERT INTO cargo_shipments VALUES (1822464, 781733, 1, 20111, 12920, 296.1884035975504);
INSERT INTO cargo_shipments VALUES (9168255, 342317, 1, 48286, 19794, 87.98385970276301);
INSERT INTO cargo_shipments VALUES (4954350, 245955, 4, 46991, 89014, 704.7014400641059);
INSERT INTO cargo_shipments VALUES (7127763, 674547, 2, 33904, 82175, 906.0997439802528);
INSERT INTO cargo_shipments VALUES (9445377, 857923, 1, 21081, 70922, 244.873170578762);
INSERT INTO cargo_shipments VALUES (1014032, 364415, 3, 16723, 30329, 838.8349800789689);
INSERT INTO cargo_shipments VALUES (9250789, 795993, 4, 31230, 48254, 39.933241952865075);
INSERT INTO cargo_shipments VALUES (8391276, 352879, 1, 21738, 88739, 631.3222839735834);
INSERT INTO cargo_shipments VALUES (8301186, 820670, 2, 39594, 68987, 389.96405243473896);
INSERT INTO cargo_shipments VALUES (3125833, 642522, 4, 48071, 77241, 683.8072058194462);
INSERT INTO cargo_shipments VALUES (2263151, 134963, 3, 15550, 19794, 603.9099113262226);
INSERT INTO cargo_shipments VALUES (6715030, 465623, 2, 14938, 70922, 138.42461960005858);
INSERT INTO cargo_shipments VALUES (1926318, 157999, 4, 45656, 48835, 848.7044469268382);
INSERT INTO cargo_shipments VALUES (8628467, 478096, 4, 22894, 95396, 629.3838983137499);
INSERT INTO cargo_shipments VALUES (8144626, 424609, 2, 44688, 31421, 548.6092999756191);
INSERT INTO cargo_shipments VALUES (1535460, 286354, 4, 16591, 22048, 27.06579379895313);
INSERT INTO cargo_shipments VALUES (1751254, 160902, 4, 23450, 69163, 142.53216417279447);
INSERT INTO cargo_shipments VALUES (4261002, 286354, 1, 49775, 55053, 26.77047182759673);
INSERT INTO cargo_shipments VALUES (7551906, 959897, 4, 31969, 76596, 176.57478928503144);
INSERT INTO cargo_shipments VALUES (4800986, 872173, 2, 44176, 66579, 621.9645235298688);
INSERT INTO cargo_shipments VALUES (8327067, 172982, 2, 17068, 55202, 464.0029531645281);
INSERT INTO cargo_shipments VALUES (1716002, 134086, 2, 8480, 25765, 887.7255924447927);
INSERT INTO cargo_shipments VALUES (4794648, 236770, 4, 9593, 92381, 480.7954323309429);
INSERT INTO cargo_shipments VALUES (4451079, 954310, 3, 34467, 65552, 946.6292490323625);
INSERT INTO cargo_shipments VALUES (3998056, 154051, 2, 38449, 84978, 538.0748625933071);
INSERT INTO cargo_shipments VALUES (5152250, 320679, 4, 36285, 69720, 203.93455188654187);
INSERT INTO cargo_shipments VALUES (2699914, 136443, 4, 4693, 10805, 910.6209816671131);
INSERT INTO cargo_shipments VALUES (6158953, 191215, 2, 10632, 23325, 682.9932380048555);
INSERT INTO cargo_shipments VALUES (6630133, 748441, 4, 39509, 51170, 567.524867366325);
INSERT INTO cargo_shipments VALUES (9638149, 403509, 4, 27311, 63301, 323.90826211189625);
INSERT INTO cargo_shipments VALUES (3075654, 947912, 1, 22823, 10805, 518.139223372172);
INSERT INTO cargo_shipments VALUES (7578951, 800844, 1, 5431, 53590, 145.375444090044);
INSERT INTO cargo_shipments VALUES (5833420, 675047, 3, 48264, 55161, 19.63726836857349);
INSERT INTO cargo_shipments VALUES (9472588, 106280, 4, 34917, 13335, 459.6833865519585);
INSERT INTO cargo_shipments VALUES (7273859, 894771, 1, 24649, 41487, 657.2682756334427);
INSERT INTO cargo_shipments VALUES (3488058, 134086, 1, 21065, 78406, 370.8384983142988);
INSERT INTO cargo_shipments VALUES (3261826, 481087, 1, 37775, 31421, 308.1886618456341);
INSERT INTO cargo_shipments VALUES (8014866, 331279, 4, 21668, 74837, 140.12578375963457);
INSERT INTO cargo_shipments VALUES (5509645, 364415, 3, 19538, 30329, 28.569331828242728);
INSERT INTO cargo_shipments VALUES (7576259, 337508, 2, 25177, 23143, 376.49090122706076);
INSERT INTO cargo_shipments VALUES (8877625, 865000, 2, 41676, 88277, 148.51487198188462);
INSERT INTO cargo_shipments VALUES (4276607, 111261, 2, 39144, 56606, 923.5294525776862);
INSERT INTO cargo_shipments VALUES (7364846, 386123, 1, 23099, 94164, 297.35821433051757);
INSERT INTO cargo_shipments VALUES (7151907, 647142, 4, 23915, 38036, 121.42832341822529);
INSERT INTO cargo_shipments VALUES (7924260, 529805, 2, 39315, 24696, 532.5321369319201);
INSERT INTO cargo_shipments VALUES (1444440, 356146, 4, 38438, 90148, 510.2543694475075);
INSERT INTO cargo_shipments VALUES (6103943, 817118, 3, 39387, 48835, 13.610551316954433);
INSERT INTO cargo_shipments VALUES (3690773, 737677, 1, 48336, 67713, 692.3016699685734);
INSERT INTO cargo_shipments VALUES (4740811, 157999, 1, 43123, 55161, 588.4021777990692);
INSERT INTO cargo_shipments VALUES (5089761, 627122, 2, 37645, 14636, 987.5386477977519);
INSERT INTO cargo_shipments VALUES (2969095, 606521, 4, 32395, 17736, 862.1419073175579);
INSERT INTO cargo_shipments VALUES (7641995, 323157, 3, 49902, 23144, 193.06958926369654);
INSERT INTO cargo_shipments VALUES (6073390, 792441, 1, 40269, 39229, 208.26601774532205);
INSERT INTO cargo_shipments VALUES (3807137, 207241, 4, 39678, 67713, 918.7908299272691);
INSERT INTO cargo_shipments VALUES (4159321, 401926, 1, 39868, 92381, 367.92060530388204);
INSERT INTO cargo_shipments VALUES (6460063, 872173, 3, 12241, 65434, 583.9217890936714);
INSERT INTO cargo_shipments VALUES (3178511, 339453, 1, 14697, 23143, 175.52349664398548);
INSERT INTO cargo_shipments VALUES (4371573, 268053, 3, 30018, 23234, 623.8856640074177);
INSERT INTO cargo_shipments VALUES (6913177, 157999, 1, 28770, 47076, 560.707707703043);
INSERT INTO cargo_shipments VALUES (9136194, 675736, 2, 6547, 56926, 824.3560141758993);
INSERT INTO cargo_shipments VALUES (9039220, 265258, 3, 10590, 42889, 481.4930217332293);
INSERT INTO cargo_shipments VALUES (6990683, 739431, 3, 40120, 41220, 197.5631720062876);
INSERT INTO cargo_shipments VALUES (4030292, 245955, 1, 49945, 13335, 519.3336502732195);
INSERT INTO cargo_shipments VALUES (9100062, 549007, 1, 41549, 39159, 453.30994522849676);
INSERT INTO cargo_shipments VALUES (8469891, 401926, 3, 8917, 54729, 888.9070550472753);
INSERT INTO cargo_shipments VALUES (2109583, 452931, 2, 42003, 82982, 345.09510136314856);
INSERT INTO cargo_shipments VALUES (1643950, 226503, 1, 41864, 90148, 473.4173183810321);
INSERT INTO cargo_shipments VALUES (5256238, 826280, 4, 20662, 14606, 102.70215996289578);
INSERT INTO cargo_shipments VALUES (9873769, 811202, 2, 8622, 30329, 702.8036878659225);
INSERT INTO cargo_shipments VALUES (7638847, 433288, 2, 21029, 86624, 514.3847085967);
INSERT INTO cargo_shipments VALUES (5449070, 111261, 3, 34179, 82175, 618.0844623503255);
INSERT INTO cargo_shipments VALUES (2297680, 737677, 3, 40561, 97822, 532.1494181446412);
INSERT INTO cargo_shipments VALUES (4461819, 418892, 1, 14123, 74467, 983.704838594072);
INSERT INTO cargo_shipments VALUES (9969432, 781733, 3, 23463, 85382, 96.26984542192373);
INSERT INTO cargo_shipments VALUES (1947523, 345908, 1, 10972, 10909, 605.9948500004721);
INSERT INTO cargo_shipments VALUES (8000096, 503052, 1, 19438, 10805, 515.8018008521692);
INSERT INTO cargo_shipments VALUES (1801692, 286354, 3, 5434, 98422, 73.95711966767426);
INSERT INTO cargo_shipments VALUES (9583782, 489325, 3, 36686, 77241, 358.458695871695);
INSERT INTO cargo_shipments VALUES (8382347, 978411, 2, 44973, 88739, 24.351420346284904);
INSERT INTO cargo_shipments VALUES (2684260, 236770, 1, 8675, 95396, 597.6453757099001);
INSERT INTO cargo_shipments VALUES (1670663, 452760, 4, 23023, 70108, 306.9792694169436);
INSERT INTO cargo_shipments VALUES (9308466, 603472, 4, 46690, 41006, 310.2659343858034);
INSERT INTO cargo_shipments VALUES (3941036, 231822, 3, 21761, 86624, 420.0706550703315);
INSERT INTO cargo_shipments VALUES (4574666, 645708, 3, 23946, 77088, 333.64356928532936);
INSERT INTO cargo_shipments VALUES (6269219, 849327, 1, 20844, 74837, 229.93518172228255);
INSERT INTO cargo_shipments VALUES (6775322, 498393, 1, 4545, 74837, 550.8124913009303);
INSERT INTO cargo_shipments VALUES (1694756, 639405, 1, 7914, 42778, 780.2198372356453);
INSERT INTO cargo_shipments VALUES (5228648, 260977, 4, 29123, 98284, 213.14329743439598);
INSERT INTO cargo_shipments VALUES (2092784, 245955, 4, 11988, 47076, 520.3568106295437);
INSERT INTO cargo_shipments VALUES (2691692, 401926, 4, 11040, 95953, 682.9684705344769);
INSERT INTO cargo_shipments VALUES (7216772, 857923, 2, 48035, 22048, 291.19013319268004);
INSERT INTO cargo_shipments VALUES (6006150, 947912, 1, 10693, 14606, 868.6738376733517);
INSERT INTO cargo_shipments VALUES (8793537, 966675, 1, 2190, 83080, 427.1944252713691);
INSERT INTO cargo_shipments VALUES (7358420, 242676, 1, 6642, 99070, 183.67415800496946);
INSERT INTO cargo_shipments VALUES (8181202, 797114, 2, 6454, 14636, 614.1245159995322);
INSERT INTO cargo_shipments VALUES (6324044, 806922, 4, 36173, 83374, 146.16585074816857);
INSERT INTO cargo_shipments VALUES (8371009, 525992, 1, 6294, 10805, 943.6847627365455);
INSERT INTO cargo_shipments VALUES (9569510, 872173, 2, 21589, 71056, 250.70107910830396);
INSERT INTO cargo_shipments VALUES (8905349, 968678, 1, 5654, 64145, 822.3068288581547);
INSERT INTO cargo_shipments VALUES (6896466, 804817, 3, 42423, 88378, 87.67857921869981);
INSERT INTO cargo_shipments VALUES (4750942, 951896, 1, 29593, 88277, 416.7296342201614);
INSERT INTO cargo_shipments VALUES (1577832, 872173, 1, 36330, 48835, 621.144677862999);
INSERT INTO cargo_shipments VALUES (4728132, 152288, 4, 46437, 30329, 566.0417579504045);
INSERT INTO cargo_shipments VALUES (8724511, 763706, 1, 44234, 87996, 405.2013690213746);
INSERT INTO cargo_shipments VALUES (6301650, 648594, 4, 41433, 23061, 96.40174458987505);
INSERT INTO cargo_shipments VALUES (7584010, 765634, 2, 32158, 27978, 21.080280018407784);
INSERT INTO cargo_shipments VALUES (2254752, 947346, 3, 43767, 10805, 489.5227292758466);
INSERT INTO cargo_shipments VALUES (5755737, 112682, 4, 7580, 22048, 328.38621383215747);
INSERT INTO cargo_shipments VALUES (9494869, 229599, 3, 10362, 44848, 101.71349718141431);
INSERT INTO cargo_shipments VALUES (4092843, 954310, 4, 49216, 22928, 892.5356713178504);
INSERT INTO cargo_shipments VALUES (1943762, 936697, 1, 21494, 23143, 641.2121618343243);
INSERT INTO cargo_shipments VALUES (2157125, 301060, 4, 47610, 66579, 761.6293213069317);
INSERT INTO cargo_shipments VALUES (5270471, 147920, 4, 31589, 30728, 939.9623399891777);
INSERT INTO cargo_shipments VALUES (1021968, 159467, 2, 26300, 77404, 879.9817708337647);
INSERT INTO cargo_shipments VALUES (5447036, 993938, 1, 25314, 23144, 835.7093046256364);
INSERT INTO cargo_shipments VALUES (4120851, 530923, 3, 46877, 18912, 708.9065488426928);
INSERT INTO cargo_shipments VALUES (9030976, 473469, 3, 42503, 32142, 167.33382719131762);
INSERT INTO cargo_shipments VALUES (7983761, 649129, 3, 45573, 82618, 822.8857536912702);
INSERT INTO cargo_shipments VALUES (6427224, 889598, 4, 49432, 25765, 736.334777101756);
INSERT INTO cargo_shipments VALUES (9628579, 947346, 2, 35535, 35961, 964.5403811216521);
INSERT INTO cargo_shipments VALUES (8131304, 418892, 2, 1962, 83080, 818.6104068102048);
INSERT INTO cargo_shipments VALUES (3385415, 630738, 2, 13324, 60483, 806.9980433073482);
INSERT INTO cargo_shipments VALUES (9550330, 690202, 1, 25520, 41487, 205.4410642838268);
INSERT INTO cargo_shipments VALUES (5589903, 419249, 3, 10902, 27978, 659.959926126124);
INSERT INTO cargo_shipments VALUES (5952407, 320679, 4, 42282, 67618, 165.37292655615045);
INSERT INTO cargo_shipments VALUES (7702749, 786040, 1, 21797, 76596, 141.394507960385);
INSERT INTO cargo_shipments VALUES (7089582, 111261, 1, 26249, 95953, 159.06718696722555);
INSERT INTO cargo_shipments VALUES (2967917, 676663, 3, 21927, 67618, 866.4798348882889);
INSERT INTO cargo_shipments VALUES (6907335, 264073, 4, 13689, 98284, 950.2358434024115);
INSERT INTO cargo_shipments VALUES (2477927, 530923, 3, 8552, 90148, 159.7809209661215);
INSERT INTO cargo_shipments VALUES (8487178, 238708, 2, 1527, 71056, 105.87045590498923);
INSERT INTO cargo_shipments VALUES (9117691, 696943, 1, 35375, 67114, 629.9215174467867);
INSERT INTO cargo_shipments VALUES (5686984, 103424, 3, 12325, 82982, 175.47269668925614);
INSERT INTO cargo_shipments VALUES (5193753, 951896, 3, 25468, 43359, 725.588405983671);
INSERT INTO cargo_shipments VALUES (7290061, 433288, 2, 5682, 10134, 27.0849866222308);
INSERT INTO cargo_shipments VALUES (8758536, 659308, 3, 8163, 71056, 368.5271067195992);
INSERT INTO cargo_shipments VALUES (2054789, 812569, 3, 34069, 18912, 284.3280168661562);
INSERT INTO cargo_shipments VALUES (9721416, 878893, 2, 8767, 88378, 666.4934601309823);
INSERT INTO cargo_shipments VALUES (5412154, 465623, 2, 44916, 85695, 229.79169077764715);
INSERT INTO cargo_shipments VALUES (9225933, 401926, 4, 37281, 41916, 328.9591667916987);
INSERT INTO cargo_shipments VALUES (2994109, 265258, 4, 49006, 10805, 698.0919653156798);
INSERT INTO cargo_shipments VALUES (5194445, 134963, 3, 37720, 91163, 538.6072032504595);
INSERT INTO cargo_shipments VALUES (7987831, 710174, 2, 7246, 49072, 59.17856902575935);
INSERT INTO cargo_shipments VALUES (6610470, 311423, 2, 25344, 74467, 483.0344599268828);
INSERT INTO cargo_shipments VALUES (2966234, 485709, 1, 37580, 94164, 682.4833686937548);
INSERT INTO cargo_shipments VALUES (8327365, 528898, 4, 39588, 82382, 857.6052932551969);
INSERT INTO cargo_shipments VALUES (9453943, 311423, 4, 42681, 78406, 333.49089111519805);
INSERT INTO cargo_shipments VALUES (8870241, 364824, 3, 10647, 32142, 618.2136893687416);
INSERT INTO cargo_shipments VALUES (4715540, 205965, 4, 36402, 89014, 876.8177451981803);
INSERT INTO cargo_shipments VALUES (5561169, 230086, 4, 14531, 66579, 37.96295487269508);
INSERT INTO cargo_shipments VALUES (5086241, 832730, 2, 49268, 13946, 952.2696373690806);
INSERT INTO cargo_shipments VALUES (3050987, 702843, 4, 35730, 73782, 502.3703449620669);
INSERT INTO cargo_shipments VALUES (2967887, 349115, 1, 14835, 32882, 562.8217284400619);
INSERT INTO cargo_shipments VALUES (4791349, 825524, 1, 42198, 84978, 657.0735825404715);
INSERT INTO cargo_shipments VALUES (4539355, 680091, 3, 10275, 83374, 290.86328271639474);
INSERT INTO cargo_shipments VALUES (4215248, 570683, 3, 21819, 28239, 696.0335410107203);
INSERT INTO cargo_shipments VALUES (2673272, 932592, 1, 40195, 85695, 429.0140770495847);
INSERT INTO cargo_shipments VALUES (5932766, 162512, 2, 3590, 53156, 73.89542016241579);
INSERT INTO cargo_shipments VALUES (9069060, 987411, 4, 46710, 86624, 377.9202729474179);
INSERT INTO cargo_shipments VALUES (5653460, 689501, 2, 21302, 71056, 115.24160037384657);
INSERT INTO cargo_shipments VALUES (9600179, 301060, 1, 14536, 88739, 257.79140505078436);
INSERT INTO cargo_shipments VALUES (9011016, 260977, 2, 8567, 70108, 661.8177946350663);
INSERT INTO cargo_shipments VALUES (2894480, 597861, 1, 44333, 10134, 810.4717250929439);
INSERT INTO cargo_shipments VALUES (1763534, 509467, 4, 25498, 91163, 237.98836537042234);
INSERT INTO cargo_shipments VALUES (9887035, 959897, 2, 13802, 64145, 787.0464740201852);
INSERT INTO cargo_shipments VALUES (6464126, 528898, 3, 39228, 13606, 241.81214947453645);
INSERT INTO cargo_shipments VALUES (4228363, 349115, 3, 41999, 83080, 143.22102745044984);
INSERT INTO cargo_shipments VALUES (5414703, 549007, 4, 16288, 23061, 440.1202508066311);
INSERT INTO cargo_shipments VALUES (6851563, 772284, 4, 19834, 88277, 411.8689407930262);
INSERT INTO cargo_shipments VALUES (6823005, 401926, 4, 19191, 39229, 495.18120869356176);
INSERT INTO cargo_shipments VALUES (4877225, 256186, 4, 3495, 88339, 22.994280617673724);
INSERT INTO cargo_shipments VALUES (3366172, 462553, 1, 24652, 65552, 549.2228667900118);
INSERT INTO cargo_shipments VALUES (4735708, 265258, 1, 49675, 44848, 712.5529693177887);
INSERT INTO cargo_shipments VALUES (1996220, 630626, 4, 40702, 50577, 635.7429359646869);
INSERT INTO cargo_shipments VALUES (3999067, 473469, 1, 4090, 31421, 200.0750064313681);
INSERT INTO cargo_shipments VALUES (6537364, 111728, 4, 40455, 92381, 283.6143356715305);
INSERT INTO cargo_shipments VALUES (9580243, 570683, 3, 41483, 70108, 123.48233339554649);
INSERT INTO cargo_shipments VALUES (2546731, 930449, 1, 15328, 10134, 389.2710354904031);
INSERT INTO cargo_shipments VALUES (7824306, 190755, 3, 31965, 78406, 931.6428153802816);
INSERT INTO cargo_shipments VALUES (9603023, 821200, 4, 29737, 13946, 355.81384691623);
INSERT INTO cargo_shipments VALUES (4091094, 100951, 1, 46651, 92381, 960.6369258056296);
INSERT INTO cargo_shipments VALUES (9832691, 748441, 3, 26677, 49072, 509.4341772237215);
INSERT INTO cargo_shipments VALUES (6300692, 570683, 2, 27339, 88277, 200.23679301569408);
INSERT INTO cargo_shipments VALUES (2788046, 972077, 4, 24646, 49072, 924.7023931867994);
INSERT INTO cargo_shipments VALUES (4212723, 675736, 3, 40661, 11971, 522.6576964078535);
INSERT INTO cargo_shipments VALUES (2332227, 705514, 4, 48048, 83019, 352.25551875258856);
INSERT INTO cargo_shipments VALUES (5189635, 256186, 3, 37379, 51170, 311.0462027513321);
INSERT INTO cargo_shipments VALUES (9939800, 990361, 1, 49812, 82175, 312.58997963377465);
INSERT INTO cargo_shipments VALUES (1605152, 403509, 4, 11025, 22928, 648.8155883037701);
INSERT INTO cargo_shipments VALUES (6346065, 857923, 3, 11372, 80859, 813.8107889083418);
INSERT INTO cargo_shipments VALUES (6484126, 558006, 1, 33348, 86624, 256.72397758803424);
INSERT INTO cargo_shipments VALUES (5820073, 990361, 3, 46414, 49072, 467.4825417938552);
INSERT INTO cargo_shipments VALUES (2267622, 959897, 2, 2034, 77404, 335.19121177729426);
INSERT INTO cargo_shipments VALUES (4517904, 529805, 3, 32420, 43359, 81.95681594693605);
INSERT INTO cargo_shipments VALUES (9790998, 891029, 1, 16903, 38502, 745.6288154730732);
INSERT INTO cargo_shipments VALUES (7542719, 627122, 1, 17198, 22928, 0.8180514712770037);
INSERT INTO cargo_shipments VALUES (5412445, 676663, 1, 36118, 18912, 114.26493295590434);
INSERT INTO cargo_shipments VALUES (2093397, 630626, 2, 35366, 89014, 612.3907336896164);
INSERT INTO cargo_shipments VALUES (6615546, 921131, 2, 46232, 98284, 607.2140634237256);
INSERT INTO cargo_shipments VALUES (3409120, 849327, 2, 40188, 64145, 383.0558463256969);
INSERT INTO cargo_shipments VALUES (5101555, 323157, 4, 38522, 55161, 282.6515247863301);
INSERT INTO cargo_shipments VALUES (8668623, 315260, 1, 17971, 23536, 396.3539083873933);
INSERT INTO cargo_shipments VALUES (4785410, 737677, 3, 34068, 65434, 759.1951197688223);
INSERT INTO cargo_shipments VALUES (8258860, 485709, 2, 47229, 99070, 864.8139738507302);
INSERT INTO cargo_shipments VALUES (1723527, 251782, 2, 10178, 23143, 232.06661871125254);
INSERT INTO cargo_shipments VALUES (8824136, 768195, 4, 35949, 32142, 108.93668555964442);
INSERT INTO cargo_shipments VALUES (6004790, 991369, 4, 1408, 88339, 804.0607103177688);
INSERT INTO cargo_shipments VALUES (4463501, 670180, 3, 19585, 99070, 892.9840888648583);
INSERT INTO cargo_shipments VALUES (2697172, 915437, 3, 29241, 81753, 211.7862696155778);
INSERT INTO cargo_shipments VALUES (7579963, 571827, 4, 48811, 99070, 193.15470823461166);
INSERT INTO cargo_shipments VALUES (6183017, 679715, 3, 11413, 86624, 327.9233672686402);
INSERT INTO cargo_shipments VALUES (1068293, 806922, 2, 17672, 28239, 737.5976580272662);
INSERT INTO cargo_shipments VALUES (1515219, 190755, 4, 11306, 95953, 418.40718986190393);
INSERT INTO cargo_shipments VALUES (4113625, 811202, 2, 1682, 23325, 639.0910160356713);
INSERT INTO cargo_shipments VALUES (1980218, 690202, 4, 12748, 64145, 842.0057875160113);
INSERT INTO cargo_shipments VALUES (2046573, 509467, 4, 47853, 10134, 830.1607411993301);
INSERT INTO cargo_shipments VALUES (6659023, 539097, 4, 12260, 23143, 296.26816164351743);
INSERT INTO cargo_shipments VALUES (4431064, 675736, 4, 37100, 69720, 505.4994796226997);
INSERT INTO cargo_shipments VALUES (3220921, 696943, 3, 43667, 55202, 191.3370679058982);
INSERT INTO cargo_shipments VALUES (3386619, 357910, 1, 27842, 55053, 162.53625223009072);
INSERT INTO cargo_shipments VALUES (1084350, 242676, 2, 30113, 41668, 398.90300807505486);
INSERT INTO cargo_shipments VALUES (9474963, 996831, 1, 26073, 39229, 553.9855791005929);
INSERT INTO cargo_shipments VALUES (6648672, 104279, 2, 41099, 23325, 21.246118718461826);
INSERT INTO cargo_shipments VALUES (2067768, 951896, 4, 8490, 74837, 838.7523231620052);
INSERT INTO cargo_shipments VALUES (4741129, 702843, 1, 31280, 84978, 549.8673810613909);
INSERT INTO cargo_shipments VALUES (8630041, 587550, 2, 34436, 55053, 205.83920737545657);
INSERT INTO cargo_shipments VALUES (7672078, 914386, 4, 3997, 71056, 498.76149136746403);
INSERT INTO cargo_shipments VALUES (7392525, 742414, 4, 47282, 30728, 107.9043395599516);
INSERT INTO cargo_shipments VALUES (4075026, 143793, 2, 44095, 44783, 48.09514025175432);
INSERT INTO cargo_shipments VALUES (2461640, 223735, 4, 21545, 42778, 677.4556756588661);
INSERT INTO cargo_shipments VALUES (2451077, 645708, 1, 32042, 95396, 272.55552652231154);
INSERT INTO cargo_shipments VALUES (4884685, 432479, 1, 43993, 69443, 210.07809733128568);
INSERT INTO cargo_shipments VALUES (4926287, 246811, 3, 28504, 82382, 391.14375537169354);
INSERT INTO cargo_shipments VALUES (9790436, 271731, 4, 5223, 82175, 883.2108901938296);
INSERT INTO cargo_shipments VALUES (6920539, 125672, 1, 15863, 41668, 282.7127281808499);
INSERT INTO cargo_shipments VALUES (6914094, 696086, 2, 18247, 42778, 768.8046591017716);
INSERT INTO cargo_shipments VALUES (4848721, 954310, 4, 6402, 99868, 400.51220319816105);
INSERT INTO cargo_shipments VALUES (7200869, 519545, 2, 16160, 13606, 79.01246580172905);
INSERT INTO cargo_shipments VALUES (8491867, 727148, 1, 21067, 30728, 157.00864143096183);
INSERT INTO cargo_shipments VALUES (9535248, 825524, 1, 28357, 91163, 806.1785791247232);
INSERT INTO cargo_shipments VALUES (5766308, 930449, 2, 10321, 14606, 551.4600391562809);
INSERT INTO cargo_shipments VALUES (2155417, 258212, 3, 25274, 14636, 402.36360498561453);
INSERT INTO cargo_shipments VALUES (7343079, 622484, 1, 22501, 95396, 724.1185182948615);
INSERT INTO cargo_shipments VALUES (9278638, 231822, 3, 16922, 91163, 126.81981738414349);
INSERT INTO cargo_shipments VALUES (1610817, 432647, 4, 20973, 70922, 974.2114544780131);
INSERT INTO cargo_shipments VALUES (5380053, 837293, 4, 13435, 20669, 56.08380331503226);
INSERT INTO cargo_shipments VALUES (3544840, 331279, 1, 10865, 11971, 21.13167078645062);
INSERT INTO cargo_shipments VALUES (8917275, 452931, 2, 8723, 48254, 964.5769343999963);
INSERT INTO cargo_shipments VALUES (6774306, 792441, 2, 8476, 41668, 218.72325260614778);
INSERT INTO cargo_shipments VALUES (1600890, 642308, 1, 14358, 60483, 346.7895067536363);
INSERT INTO cargo_shipments VALUES (2657101, 630738, 4, 14204, 17736, 614.2828049198906);
INSERT INTO cargo_shipments VALUES (5147058, 678843, 1, 48608, 48835, 207.64056412309662);
INSERT INTO cargo_shipments VALUES (8824898, 424609, 4, 17130, 55161, 169.25582070751145);
INSERT INTO cargo_shipments VALUES (6983801, 826280, 2, 26530, 69806, 565.5709970859501);
INSERT INTO cargo_shipments VALUES (5328896, 190402, 1, 20936, 53156, 99.30263217604707);
INSERT INTO cargo_shipments VALUES (4279349, 742414, 3, 3469, 32142, 880.6761089031952);
INSERT INTO cargo_shipments VALUES (2516321, 231822, 3, 49262, 23061, 621.0917572836872);
INSERT INTO cargo_shipments VALUES (6434232, 750060, 2, 35307, 85695, 84.26441234430393);
INSERT INTO cargo_shipments VALUES (4662387, 676663, 1, 15426, 68987, 296.1347384466734);
INSERT INTO cargo_shipments VALUES (4019110, 226503, 4, 19466, 18912, 899.2859419459733);
INSERT INTO cargo_shipments VALUES (2369005, 567410, 1, 3474, 11971, 481.27018476284434);
INSERT INTO cargo_shipments VALUES (3144849, 750060, 4, 39379, 84978, 348.5066305317689);
INSERT INTO cargo_shipments VALUES (7321501, 647142, 3, 12170, 53590, 36.63774900848116);
INSERT INTO cargo_shipments VALUES (4000278, 993938, 3, 39009, 83080, 259.5814227120069);
INSERT INTO cargo_shipments VALUES (7725713, 226503, 3, 11891, 52498, 223.3692259679748);
INSERT INTO cargo_shipments VALUES (7930690, 786040, 1, 14970, 70922, 690.0908545645775);
INSERT INTO cargo_shipments VALUES (3324272, 515777, 1, 4805, 22048, 184.52996938044487);
INSERT INTO cargo_shipments VALUES (7976804, 696943, 1, 4426, 48254, 437.9401621755841);
INSERT INTO cargo_shipments VALUES (9866760, 768195, 4, 37047, 53156, 360.6451803924808);
INSERT INTO cargo_shipments VALUES (5613428, 675736, 1, 25916, 36221, 587.072070488017);
INSERT INTO cargo_shipments VALUES (4034835, 772141, 1, 36051, 52498, 117.13324323489238);
INSERT INTO cargo_shipments VALUES (3556858, 705514, 2, 36353, 47076, 296.6689583405147);
INSERT INTO cargo_shipments VALUES (8366740, 772284, 3, 42104, 42778, 250.21194700730388);
INSERT INTO cargo_shipments VALUES (5194376, 147920, 4, 37798, 10805, 482.40964495174944);
INSERT INTO cargo_shipments VALUES (7193796, 737677, 4, 49646, 10693, 251.21311689186976);
INSERT INTO cargo_shipments VALUES (7938056, 642522, 2, 49667, 52498, 77.68145833678697);
INSERT INTO cargo_shipments VALUES (6008502, 987411, 1, 5660, 28239, 513.4860462516108);
INSERT INTO cargo_shipments VALUES (4442666, 727148, 3, 17208, 39159, 930.1237006434878);
INSERT INTO cargo_shipments VALUES (8766651, 112682, 1, 23744, 42889, 765.0549851355763);
INSERT INTO cargo_shipments VALUES (4138269, 286354, 1, 23871, 10134, 862.1978399090549);
INSERT INTO cargo_shipments VALUES (6412286, 913321, 2, 41864, 91163, 757.5585195366751);
INSERT INTO cargo_shipments VALUES (7695828, 398073, 2, 28987, 55202, 584.203362145927);
INSERT INTO cargo_shipments VALUES (9450068, 432647, 4, 34148, 49072, 300.24245867997);
INSERT INTO cargo_shipments VALUES (3139296, 134963, 2, 16050, 83374, 972.9986019862455);
INSERT INTO cargo_shipments VALUES (9813064, 672628, 4, 49869, 69443, 793.1552535220812);
INSERT INTO cargo_shipments VALUES (9820588, 655909, 1, 1145, 78406, 149.77989084591238);
INSERT INTO cargo_shipments VALUES (7341998, 403509, 2, 35898, 47076, 893.3663686280069);
INSERT INTO cargo_shipments VALUES (2951317, 991369, 1, 24858, 47076, 504.78578417444555);
INSERT INTO cargo_shipments VALUES (1685764, 143793, 3, 24422, 95396, 977.071062025969);
INSERT INTO cargo_shipments VALUES (6729833, 273134, 3, 1655, 80859, 579.9069642911967);
INSERT INTO cargo_shipments VALUES (7961235, 817118, 2, 24002, 67713, 986.0607651115578);
INSERT INTO cargo_shipments VALUES (4226859, 173329, 1, 29288, 41668, 831.8112765402341);
INSERT INTO cargo_shipments VALUES (7188337, 452760, 2, 28169, 88277, 513.677118285002);
INSERT INTO cargo_shipments VALUES (7224224, 323157, 4, 32834, 39159, 397.28317150230265);
INSERT INTO cargo_shipments VALUES (9221032, 807490, 2, 22174, 42889, 792.6439492538672);
INSERT INTO cargo_shipments VALUES (6447189, 286136, 4, 6064, 36713, 738.1858938130965);
INSERT INTO cargo_shipments VALUES (9146871, 957050, 2, 41504, 10134, 118.54844878358028);
INSERT INTO cargo_shipments VALUES (7148694, 763706, 4, 26631, 41916, 6.210397544636037);
INSERT INTO cargo_shipments VALUES (4921002, 481087, 2, 24386, 28864, 194.03469376983395);
INSERT INTO cargo_shipments VALUES (4126659, 229599, 2, 31982, 63301, 136.56232200949924);
INSERT INTO cargo_shipments VALUES (9336420, 622484, 1, 31874, 25765, 698.5881456681997);
INSERT INTO cargo_shipments VALUES (8338584, 333226, 3, 21088, 41668, 684.2490214281038);
INSERT INTO cargo_shipments VALUES (5404203, 763706, 2, 30909, 10134, 24.182869452080812);
INSERT INTO cargo_shipments VALUES (1263214, 737677, 3, 29392, 20669, 260.70578081729);
INSERT INTO cargo_shipments VALUES (2486812, 832730, 2, 9465, 83374, 861.5507408691165);
INSERT INTO cargo_shipments VALUES (4873097, 934201, 2, 36168, 48254, 302.6081876852633);
INSERT INTO cargo_shipments VALUES (4778425, 172982, 1, 48857, 61423, 728.4054523594041);
INSERT INTO cargo_shipments VALUES (8402977, 489325, 2, 39064, 48254, 914.2534174318728);
INSERT INTO cargo_shipments VALUES (1455992, 934201, 3, 38708, 76596, 1.596586915400211);
INSERT INTO cargo_shipments VALUES (2571880, 968678, 1, 14940, 53590, 786.9333375088138);
INSERT INTO cargo_shipments VALUES (6072670, 394645, 2, 25066, 42889, 368.6375419518486);
INSERT INTO cargo_shipments VALUES (6106740, 493006, 3, 25832, 41220, 623.8112844419542);
INSERT INTO cargo_shipments VALUES (3212050, 138243, 1, 32724, 17736, 452.7460181023186);
INSERT INTO cargo_shipments VALUES (4175723, 104279, 3, 9367, 88277, 66.05591218919815);
INSERT INTO cargo_shipments VALUES (2692634, 374414, 4, 21930, 22048, 706.626478872374);
INSERT INTO cargo_shipments VALUES (7995163, 606521, 4, 46395, 74467, 560.7648916629184);
INSERT INTO cargo_shipments VALUES (7075117, 354901, 3, 28260, 55053, 628.2003614286215);
INSERT INTO cargo_shipments VALUES (3015727, 452931, 3, 40995, 95396, 344.4242957684217);
INSERT INTO cargo_shipments VALUES (2712839, 145351, 4, 7919, 81753, 623.5292093587133);
INSERT INTO cargo_shipments VALUES (2981329, 756079, 4, 11708, 95953, 739.4982651419703);
INSERT INTO cargo_shipments VALUES (9415907, 649129, 4, 9088, 44848, 885.0190700272814);
INSERT INTO cargo_shipments VALUES (2787092, 804817, 1, 19746, 10693, 747.7743994799774);
INSERT INTO cargo_shipments VALUES (7521772, 804302, 4, 19820, 56926, 48.89301808907365);
INSERT INTO cargo_shipments VALUES (6366518, 587042, 4, 5003, 74837, 658.4883223112029);
INSERT INTO cargo_shipments VALUES (4774782, 966675, 3, 33458, 23325, 33.69188975113657);
INSERT INTO cargo_shipments VALUES (9560790, 529805, 2, 36115, 66579, 596.1322630617063);
INSERT INTO cargo_shipments VALUES (1143587, 265258, 4, 16381, 90148, 316.8513072781094);
INSERT INTO cargo_shipments VALUES (4973030, 179931, 3, 28594, 85042, 949.4205349935932);
INSERT INTO cargo_shipments VALUES (7835529, 286354, 3, 45702, 85382, 131.7554764861517);
INSERT INTO cargo_shipments VALUES (1670976, 223735, 2, 6028, 36428, 288.05998342420304);
INSERT INTO cargo_shipments VALUES (1580361, 653303, 3, 21498, 61549, 964.8806061743803);
INSERT INTO cargo_shipments VALUES (6842258, 567410, 4, 10278, 95396, 399.07568346495714);
INSERT INTO cargo_shipments VALUES (5424136, 921131, 2, 14180, 36713, 756.9142046615787);
INSERT INTO cargo_shipments VALUES (4087272, 215631, 1, 46662, 54729, 659.5769240668419);
INSERT INTO cargo_shipments VALUES (5220849, 750060, 3, 7779, 41916, 629.6208107145795);
INSERT INTO cargo_shipments VALUES (1917183, 147920, 2, 31822, 39657, 293.6747933793511);
INSERT INTO cargo_shipments VALUES (1607207, 462067, 3, 27182, 64145, 841.8905108292671);
INSERT INTO cargo_shipments VALUES (7966497, 947912, 1, 45109, 67114, 979.7896470186585);
INSERT INTO cargo_shipments VALUES (2718305, 125672, 3, 15766, 39159, 259.21768234383046);
INSERT INTO cargo_shipments VALUES (4690665, 530923, 1, 35115, 48254, 647.2931907985771);
INSERT INTO cargo_shipments VALUES (2294640, 491617, 1, 30885, 85382, 64.59023198142877);
INSERT INTO cargo_shipments VALUES (1607329, 700705, 4, 44151, 69720, 693.4336322516267);
INSERT INTO cargo_shipments VALUES (3501093, 993938, 2, 13256, 99070, 176.50039768287962);
INSERT INTO cargo_shipments VALUES (5050251, 452931, 1, 28081, 88339, 27.363151763444506);
INSERT INTO cargo_shipments VALUES (6054202, 394645, 2, 15542, 91163, 957.7028215338875);
INSERT INTO cargo_shipments VALUES (9322984, 465623, 3, 37815, 24696, 170.1133300275186);
INSERT INTO cargo_shipments VALUES (6311653, 162512, 1, 42915, 32142, 835.1571831045152);
INSERT INTO cargo_shipments VALUES (9336686, 539097, 4, 44796, 54887, 638.6983791541246);
INSERT INTO cargo_shipments VALUES (4413896, 513808, 4, 21442, 83080, 96.9787048963463);
INSERT INTO cargo_shipments VALUES (4928377, 333226, 2, 2492, 70922, 613.8772297353331);
INSERT INTO cargo_shipments VALUES (4002143, 162512, 4, 15378, 13946, 134.4870330511303);
INSERT INTO cargo_shipments VALUES (7409679, 865000, 4, 6937, 69443, 312.3639159740328);
INSERT INTO cargo_shipments VALUES (8952068, 207241, 1, 49470, 41220, 163.46630005007367);
INSERT INTO cargo_shipments VALUES (2468651, 648594, 3, 24039, 61423, 580.6220581033815);
INSERT INTO cargo_shipments VALUES (1695582, 473469, 2, 20221, 69163, 613.5757289793312);
INSERT INTO cargo_shipments VALUES (2518259, 720391, 2, 37974, 11971, 973.021370768991);
INSERT INTO cargo_shipments VALUES (6168073, 103424, 3, 35826, 38502, 856.6699869905849);
INSERT INTO cargo_shipments VALUES (2927118, 972077, 4, 4751, 12920, 72.68259442169433);
INSERT INTO cargo_shipments VALUES (3087308, 968358, 2, 15997, 18574, 683.5828342612159);
INSERT INTO cargo_shipments VALUES (1860160, 179931, 1, 41378, 64145, 699.0583352547051);
INSERT INTO cargo_shipments VALUES (4434666, 251782, 4, 33674, 69806, 963.1103321455514);
INSERT INTO cargo_shipments VALUES (9685990, 797114, 4, 14002, 48835, 525.7596458086024);
INSERT INTO cargo_shipments VALUES (9744366, 826280, 2, 25620, 61549, 709.7597844114514);
INSERT INTO cargo_shipments VALUES (6825577, 606521, 3, 47061, 85382, 4.222043804205433);
INSERT INTO cargo_shipments VALUES (7585027, 136443, 3, 13496, 47076, 598.5577150934586);
INSERT INTO cargo_shipments VALUES (5045932, 930449, 3, 45292, 24696, 223.19215094804446);
INSERT INTO cargo_shipments VALUES (4114990, 271731, 2, 26230, 92381, 165.0749518636413);
INSERT INTO cargo_shipments VALUES (7079997, 401926, 3, 40408, 55161, 746.5208916850054);
INSERT INTO cargo_shipments VALUES (2967570, 678843, 3, 20032, 66579, 931.8339887891681);
INSERT INTO cargo_shipments VALUES (9428685, 264073, 4, 33926, 51170, 946.2360401294569);
INSERT INTO cargo_shipments VALUES (4885587, 152288, 4, 17582, 92381, 216.71765251138598);
INSERT INTO cargo_shipments VALUES (8443435, 597861, 3, 10232, 69443, 567.8027311366361);
INSERT INTO cargo_shipments VALUES (1068530, 769735, 4, 44713, 88277, 961.2460430471793);
INSERT INTO cargo_shipments VALUES (1956552, 987482, 1, 10844, 82876, 827.0556577650594);
INSERT INTO cargo_shipments VALUES (8168411, 236770, 1, 45441, 74837, 657.4637942712687);
INSERT INTO cargo_shipments VALUES (6566580, 932592, 2, 24279, 39657, 306.1851784866344);
INSERT INTO cargo_shipments VALUES (8821204, 679715, 2, 4683, 35961, 484.0443526932603);
INSERT INTO cargo_shipments VALUES (8211412, 795993, 2, 16702, 35961, 380.885488599677);
INSERT INTO cargo_shipments VALUES (4411876, 675736, 4, 9531, 82876, 636.0994004129939);
INSERT INTO cargo_shipments VALUES (1402588, 268053, 3, 38336, 36221, 831.5719646445227);
INSERT INTO cargo_shipments VALUES (7215206, 970155, 4, 32723, 36221, 138.26950067495602);
INSERT INTO cargo_shipments VALUES (1560380, 655909, 2, 16416, 39657, 851.7485518361397);
INSERT INTO cargo_shipments VALUES (9269887, 763706, 2, 28986, 28239, 239.008608987043);
INSERT INTO cargo_shipments VALUES (2028057, 323157, 3, 33980, 53156, 762.4669444754484);
INSERT INTO cargo_shipments VALUES (6320592, 748441, 4, 12701, 27978, 557.0205089415549);
INSERT INTO cargo_shipments VALUES (8280398, 134086, 3, 35734, 56926, 301.1715496117974);
INSERT INTO cargo_shipments VALUES (6739010, 256186, 2, 34186, 22928, 237.7070001307452);
INSERT INTO cargo_shipments VALUES (7360974, 513361, 2, 31454, 67618, 318.38822578743475);
INSERT INTO cargo_shipments VALUES (3062713, 449316, 3, 24343, 85042, 452.99899673393105);
INSERT INTO cargo_shipments VALUES (4886506, 134086, 2, 11065, 56926, 206.790487564965);
INSERT INTO cargo_shipments VALUES (8700926, 622484, 4, 25086, 47076, 688.0578279753105);
INSERT INTO cargo_shipments VALUES (8648812, 967038, 4, 2236, 41006, 283.62284691113814);
INSERT INTO cargo_shipments VALUES (6647134, 134963, 3, 29778, 95953, 528.0749066736331);
INSERT INTO cargo_shipments VALUES (6040589, 800844, 2, 42929, 82982, 672.0309074832896);
INSERT INTO cargo_shipments VALUES (6726785, 104279, 2, 15839, 20669, 902.1470769042767);
INSERT INTO cargo_shipments VALUES (3853010, 509467, 3, 44981, 99070, 686.0105117040101);
INSERT INTO cargo_shipments VALUES (6559373, 111261, 1, 13861, 41006, 831.4174581575451);
INSERT INTO cargo_shipments VALUES (1808965, 739431, 2, 34232, 50577, 205.35268086723656);
INSERT INTO cargo_shipments VALUES (1449509, 388775, 4, 39824, 48835, 755.5575338113308);
INSERT INTO cargo_shipments VALUES (7175347, 401926, 2, 49097, 53590, 563.7781807861156);
INSERT INTO cargo_shipments VALUES (2435297, 481087, 3, 32446, 83080, 286.70087431616577);
INSERT INTO cargo_shipments VALUES (3953893, 800844, 3, 33878, 41487, 542.2705318054192);
INSERT INTO cargo_shipments VALUES (9364940, 781733, 1, 41989, 49746, 681.159164893503);
INSERT INTO cargo_shipments VALUES (7794386, 230086, 4, 18450, 41006, 34.14472821542647);
INSERT INTO cargo_shipments VALUES (4021281, 786040, 1, 7872, 91163, 221.47076861927894);
INSERT INTO cargo_shipments VALUES (5678899, 954310, 3, 27452, 84978, 124.9161503549976);
INSERT INTO cargo_shipments VALUES (8620542, 679715, 4, 15606, 23143, 114.2553248756728);
INSERT INTO cargo_shipments VALUES (2377753, 473835, 3, 34692, 54729, 943.3957639599203);
INSERT INTO cargo_shipments VALUES (3938213, 707027, 4, 13142, 88739, 225.97970902985332);
INSERT INTO cargo_shipments VALUES (7700209, 364824, 1, 43530, 87996, 592.0648298461504);
INSERT INTO cargo_shipments VALUES (8401941, 837293, 1, 35166, 38036, 216.43620229625938);
INSERT INTO cargo_shipments VALUES (6068027, 236770, 3, 4610, 17736, 72.14221028220047);
INSERT INTO cargo_shipments VALUES (9795411, 229599, 1, 34663, 64145, 858.3912212023222);
INSERT INTO cargo_shipments VALUES (3315334, 491893, 4, 1825, 97822, 925.5098996237971);
INSERT INTO cargo_shipments VALUES (2670288, 705514, 2, 24744, 88378, 857.4399991384478);
INSERT INTO cargo_shipments VALUES (7032173, 797114, 4, 2332, 36428, 837.7527607887013);
INSERT INTO cargo_shipments VALUES (2671425, 138243, 3, 29917, 79830, 591.8464191779377);
INSERT INTO cargo_shipments VALUES (8421699, 970155, 2, 21956, 22928, 399.5437399114855);
INSERT INTO cargo_shipments VALUES (4320071, 273134, 3, 41612, 49746, 394.5619312248002);
INSERT INTO cargo_shipments VALUES (6875480, 192512, 2, 36282, 99868, 657.0438472759506);
INSERT INTO cargo_shipments VALUES (6257081, 768195, 3, 39349, 54729, 793.3546475228386);
INSERT INTO cargo_shipments VALUES (6547651, 143793, 2, 48747, 90148, 169.7317003210902);
INSERT INTO cargo_shipments VALUES (8134285, 245955, 2, 23930, 55202, 537.9650883733551);
INSERT INTO cargo_shipments VALUES (7194926, 134963, 2, 49459, 10134, 643.7006309850987);
INSERT INTO cargo_shipments VALUES (5068159, 933751, 3, 27383, 69443, 364.3089297203299);
INSERT INTO cargo_shipments VALUES (8624078, 503733, 2, 11714, 13606, 178.26929315828443);
INSERT INTO cargo_shipments VALUES (6437450, 288557, 4, 15949, 41668, 969.4211545168957);
INSERT INTO cargo_shipments VALUES (1467419, 947346, 2, 18733, 52498, 983.6224848967267);
INSERT INTO cargo_shipments VALUES (3067638, 915437, 2, 19270, 52498, 901.2802391537996);
INSERT INTO cargo_shipments VALUES (9606317, 645708, 2, 36813, 36428, 413.07438614140136);
INSERT INTO cargo_shipments VALUES (6161465, 525992, 1, 4048, 56606, 630.9547665066196);
INSERT INTO cargo_shipments VALUES (8690992, 525992, 2, 4830, 50577, 677.7519474193446);
INSERT INTO cargo_shipments VALUES (9111127, 364415, 4, 21069, 38502, 944.8750016125896);
INSERT INTO cargo_shipments VALUES (6060960, 246811, 1, 29159, 74467, 676.8547089499813);
INSERT INTO cargo_shipments VALUES (2789718, 587550, 1, 19397, 41006, 495.5408504263307);
INSERT INTO cargo_shipments VALUES (6450554, 485709, 3, 6394, 85042, 975.4694828841492);
INSERT INTO cargo_shipments VALUES (8198338, 394645, 1, 17888, 20669, 660.9926861469605);
INSERT INTO cargo_shipments VALUES (8530746, 286354, 3, 8698, 82175, 525.6027085362161);
INSERT INTO cargo_shipments VALUES (8463185, 676663, 2, 21290, 95953, 636.5689250329201);
INSERT INTO cargo_shipments VALUES (3684020, 242676, 4, 23095, 78406, 125.5623751455599);
INSERT INTO cargo_shipments VALUES (2145252, 320679, 3, 25051, 35961, 834.6367908450934);
INSERT INTO cargo_shipments VALUES (4279564, 273134, 4, 44202, 23061, 717.134417968981);
INSERT INTO cargo_shipments VALUES (7238647, 672628, 4, 1378, 14606, 317.0490253502182);
INSERT INTO cargo_shipments VALUES (3918773, 256186, 3, 3602, 69163, 219.1360275477937);
INSERT INTO cargo_shipments VALUES (4978419, 354901, 4, 16187, 65434, 699.06716004094);
INSERT INTO cargo_shipments VALUES (7943707, 915437, 2, 28964, 88339, 40.54902310870989);
INSERT INTO cargo_shipments VALUES (5409002, 190402, 1, 36650, 30728, 993.4578282330116);
INSERT INTO cargo_shipments VALUES (1815600, 655625, 1, 22229, 23061, 294.30248540266155);
INSERT INTO cargo_shipments VALUES (9759667, 642308, 2, 33991, 99868, 802.419374738205);
INSERT INTO cargo_shipments VALUES (8094242, 530923, 1, 36859, 69443, 12.453479538995005);
INSERT INTO cargo_shipments VALUES (3054121, 675047, 1, 41078, 25765, 0.04344258225430497);
INSERT INTO cargo_shipments VALUES (1293207, 849327, 3, 49279, 49746, 137.94095180037803);
INSERT INTO cargo_shipments VALUES (4146788, 849327, 3, 24109, 88739, 351.4710216212573);
INSERT INTO cargo_shipments VALUES (9719593, 549007, 2, 42342, 52498, 468.6078735172122);
INSERT INTO cargo_shipments VALUES (3705884, 251782, 3, 31324, 55161, 527.8706053697941);
INSERT INTO cargo_shipments VALUES (3504830, 503733, 2, 9582, 41220, 330.38346340629676);
INSERT INTO cargo_shipments VALUES (7740463, 987482, 1, 46912, 19794, 211.31549016742667);
INSERT INTO cargo_shipments VALUES (7637928, 936697, 1, 7277, 30728, 367.1617420589977);
INSERT INTO cargo_shipments VALUES (8475657, 101490, 1, 20373, 68133, 23.61367937494041);
INSERT INTO cargo_shipments VALUES (5381772, 179931, 2, 48767, 63301, 745.3982383575558);
INSERT INTO cargo_shipments VALUES (2049549, 750060, 2, 7430, 41668, 132.32695034713493);
INSERT INTO cargo_shipments VALUES (9676842, 386123, 4, 45739, 77404, 165.91952134967246);
INSERT INTO cargo_shipments VALUES (8983259, 967671, 2, 23196, 65552, 114.50272286036866);
INSERT INTO cargo_shipments VALUES (9669062, 727148, 3, 7170, 71056, 806.1226589995872);
INSERT INTO cargo_shipments VALUES (9024964, 100951, 2, 21006, 98284, 671.8998787456666);
INSERT INTO cargo_shipments VALUES (6700495, 690202, 4, 33600, 12920, 6.6727416376651805);
INSERT INTO cargo_shipments VALUES (2310104, 388775, 4, 40551, 32882, 357.459874410987);
INSERT INTO cargo_shipments VALUES (9540841, 921131, 1, 14131, 69806, 840.0334291275155);
INSERT INTO cargo_shipments VALUES (9138806, 825524, 3, 31415, 51170, 868.0385360515872);
INSERT INTO cargo_shipments VALUES (1737519, 642308, 3, 31406, 69806, 458.03937865646674);
INSERT INTO cargo_shipments VALUES (6160848, 386123, 4, 11735, 32882, 418.944880169556);
INSERT INTO cargo_shipments VALUES (9491205, 993938, 4, 2670, 28864, 782.6888301281621);
INSERT INTO cargo_shipments VALUES (6023308, 839092, 2, 19051, 81753, 644.800850306675);
INSERT INTO cargo_shipments VALUES (3304698, 465623, 1, 1143, 42889, 342.3756960954666);
INSERT INTO cargo_shipments VALUES (3517042, 158906, 2, 2362, 42889, 56.26502971381908);
INSERT INTO cargo_shipments VALUES (1502291, 418892, 1, 44855, 91163, 488.8992212782316);
INSERT INTO cargo_shipments VALUES (7222221, 143793, 4, 7973, 49746, 748.1979930031432);
INSERT INTO cargo_shipments VALUES (2973365, 273134, 4, 21566, 41006, 666.7861202898767);
INSERT INTO cargo_shipments VALUES (5423085, 649129, 4, 44841, 87996, 608.8168449162678);
INSERT INTO cargo_shipments VALUES (8462114, 597861, 2, 2165, 44848, 661.5592947279478);
INSERT INTO cargo_shipments VALUES (2288963, 763706, 1, 38091, 73782, 37.63077582719032);
INSERT INTO cargo_shipments VALUES (9888379, 978411, 4, 2827, 19794, 701.9470720165002);
INSERT INTO cargo_shipments VALUES (4629749, 742414, 3, 35261, 70922, 376.8131257409234);
INSERT INTO cargo_shipments VALUES (6783854, 825524, 3, 10625, 54729, 719.2901842784158);
INSERT INTO cargo_shipments VALUES (2301154, 493006, 4, 38013, 86624, 851.0100472356031);
INSERT INTO cargo_shipments VALUES (8648930, 968678, 1, 12232, 19783, 255.07167309791436);
INSERT INTO cargo_shipments VALUES (3376302, 143793, 2, 16609, 32882, 465.28551630587833);
INSERT INTO cargo_shipments VALUES (1717408, 630626, 2, 14046, 69720, 420.9501622060675);
INSERT INTO cargo_shipments VALUES (7055034, 260977, 3, 14909, 36221, 500.513088449966);
INSERT INTO cargo_shipments VALUES (1702928, 159467, 3, 16529, 84978, 3.5858218347158965);
INSERT INTO cargo_shipments VALUES (9554910, 571324, 4, 28558, 82982, 714.3817106532867);
INSERT INTO cargo_shipments VALUES (7312840, 238708, 4, 27098, 64145, 712.912023602709);
INSERT INTO cargo_shipments VALUES (5316842, 881199, 2, 12400, 39159, 888.1949580909942);
INSERT INTO cargo_shipments VALUES (4492430, 228536, 1, 45350, 68133, 697.3026868609913);
INSERT INTO cargo_shipments VALUES (4611260, 700705, 3, 4042, 38036, 840.964538206887);
INSERT INTO cargo_shipments VALUES (8315496, 800844, 4, 30169, 88378, 102.66017695914232);
INSERT INTO cargo_shipments VALUES (5653105, 737677, 3, 26693, 97822, 807.7627829712401);
INSERT INTO cargo_shipments VALUES (1843611, 772141, 3, 31305, 90148, 130.90319554779782);
INSERT INTO cargo_shipments VALUES (1286090, 374414, 1, 5137, 10693, 141.68997003617832);
INSERT INTO cargo_shipments VALUES (3122449, 857923, 3, 36413, 22048, 63.876311983998015);
INSERT INTO cargo_shipments VALUES (6653993, 891029, 3, 30362, 78406, 627.528164068228);
INSERT INTO cargo_shipments VALUES (1828374, 891029, 4, 32927, 98422, 732.6708373848137);
INSERT INTO cargo_shipments VALUES (8408921, 947346, 1, 33581, 73782, 489.3221623983081);
INSERT INTO cargo_shipments VALUES (8566930, 232269, 2, 10206, 54887, 484.6245802235258);
INSERT INTO cargo_shipments VALUES (6457242, 509467, 3, 46552, 23061, 839.36711715408);
INSERT INTO cargo_shipments VALUES (4186072, 972077, 1, 6440, 48254, 454.12736668096363);
INSERT INTO cargo_shipments VALUES (7372329, 986003, 2, 17752, 82876, 594.0799805558723);
INSERT INTO cargo_shipments VALUES (7968623, 957050, 4, 20292, 50577, 310.7901935127148);
INSERT INTO cargo_shipments VALUES (2987457, 826280, 4, 18575, 53590, 865.2922551180567);
INSERT INTO cargo_shipments VALUES (8409601, 304358, 4, 11853, 56926, 299.2507109297168);
INSERT INTO cargo_shipments VALUES (1111614, 179931, 4, 11330, 13606, 206.1778874421788);
INSERT INTO cargo_shipments VALUES (8387409, 345908, 2, 11060, 88739, 270.4264430545198);
INSERT INTO cargo_shipments VALUES (9671165, 462067, 2, 49004, 49072, 210.5232474909139);
INSERT INTO cargo_shipments VALUES (3570822, 258212, 3, 2895, 56606, 150.5611526789331);
INSERT INTO cargo_shipments VALUES (9300292, 433288, 1, 10039, 74837, 51.68191316938531);
INSERT INTO cargo_shipments VALUES (3599615, 720391, 3, 18219, 41668, 884.9578801587386);
INSERT INTO cargo_shipments VALUES (4795893, 226503, 1, 11586, 88339, 878.9723574074391);
INSERT INTO cargo_shipments VALUES (9101448, 968678, 4, 16871, 38502, 490.36628535365446);
INSERT INTO cargo_shipments VALUES (3276068, 192512, 3, 16652, 86624, 326.1518954079172);
INSERT INTO cargo_shipments VALUES (4837587, 530923, 3, 13202, 82175, 374.1371776831811);
INSERT INTO cargo_shipments VALUES (8780724, 685583, 3, 42055, 47076, 856.1523809769559);
INSERT INTO cargo_shipments VALUES (5519261, 839092, 4, 38923, 41487, 267.1600403578558);
INSERT INTO cargo_shipments VALUES (4820930, 996831, 4, 2590, 17736, 0.38336994200116603);
INSERT INTO cargo_shipments VALUES (4219198, 597861, 2, 1136, 23144, 442.10702662634907);
INSERT INTO cargo_shipments VALUES (7103254, 825524, 3, 43409, 77404, 702.8295483581454);
INSERT INTO cargo_shipments VALUES (6872947, 978411, 1, 41467, 36221, 341.88530314821287);
INSERT INTO cargo_shipments VALUES (1572810, 331279, 3, 5709, 42778, 144.2333931501918);
INSERT INTO cargo_shipments VALUES (8292440, 242676, 2, 37541, 70108, 808.4093720865274);
INSERT INTO cargo_shipments VALUES (6177629, 685583, 1, 36090, 36221, 584.7291961866468);
INSERT INTO cargo_shipments VALUES (1135475, 418892, 4, 20370, 48835, 210.80217054088445);
INSERT INTO cargo_shipments VALUES (5072946, 675736, 1, 45581, 23061, 283.80511885843987);
INSERT INTO cargo_shipments VALUES (6608218, 886442, 4, 23256, 73782, 74.01609567658763);
INSERT INTO cargo_shipments VALUES (6012147, 987482, 2, 25472, 36221, 542.4831785304311);
INSERT INTO cargo_shipments VALUES (7791248, 647142, 3, 46731, 36428, 311.8105942198025);
INSERT INTO cargo_shipments VALUES (9959079, 648594, 4, 10247, 32882, 546.5040098564226);
INSERT INTO cargo_shipments VALUES (4457354, 571827, 2, 31191, 85695, 263.4734645800978);
INSERT INTO cargo_shipments VALUES (1673484, 800844, 4, 4029, 77088, 283.12919496290624);
INSERT INTO cargo_shipments VALUES (5946855, 444171, 2, 32531, 73045, 252.61115533057998);
INSERT INTO cargo_shipments VALUES (5869575, 494601, 3, 9286, 20669, 875.8072752990137);
INSERT INTO cargo_shipments VALUES (9072739, 889598, 3, 15183, 68133, 200.83066526294368);
INSERT INTO cargo_shipments VALUES (6067146, 236770, 2, 42909, 42889, 291.94265844001677);
INSERT INTO cargo_shipments VALUES (4876247, 158906, 3, 25635, 39229, 37.558281043947204);
INSERT INTO cargo_shipments VALUES (8859432, 826280, 2, 25869, 85695, 827.983986234134);
INSERT INTO cargo_shipments VALUES (2747399, 739431, 2, 6497, 55161, 215.06359486607107);
INSERT INTO cargo_shipments VALUES (9960084, 473835, 2, 17119, 99070, 530.0348703677424);
INSERT INTO cargo_shipments VALUES (1485994, 748441, 1, 49839, 39229, 416.12287662950087);
INSERT INTO cargo_shipments VALUES (3865126, 261927, 4, 46386, 23144, 485.62358950526783);
INSERT INTO cargo_shipments VALUES (9516877, 797114, 2, 36114, 41668, 210.06009946897274);
INSERT INTO cargo_shipments VALUES (4014543, 811202, 3, 49389, 73782, 137.26216335688946);
INSERT INTO cargo_shipments VALUES (1295753, 286136, 2, 9702, 98284, 318.6758493656753);
INSERT INTO cargo_shipments VALUES (5505105, 968358, 2, 28288, 38502, 490.22055930137407);
INSERT INTO cargo_shipments VALUES (4953592, 765634, 3, 10794, 47076, 528.8440541437491);
INSERT INTO cargo_shipments VALUES (6543465, 672628, 4, 25808, 19794, 685.5878069552543);
INSERT INTO cargo_shipments VALUES (6830778, 481087, 2, 1880, 33470, 27.091981946225086);
INSERT INTO cargo_shipments VALUES (9224316, 192512, 4, 29037, 49072, 637.7332219858137);
INSERT INTO cargo_shipments VALUES (1724116, 705514, 4, 10983, 71056, 775.100018457811);
INSERT INTO cargo_shipments VALUES (7954688, 368235, 2, 20059, 41220, 722.7317500914224);
INSERT INTO cargo_shipments VALUES (1869828, 886442, 3, 40646, 71056, 129.26966836481847);
INSERT INTO cargo_shipments VALUES (5690565, 817294, 3, 9294, 65434, 482.5329973140763);
INSERT INTO cargo_shipments VALUES (8030380, 331279, 4, 32799, 20708, 618.8098724609466);
INSERT INTO cargo_shipments VALUES (5370627, 567410, 1, 16564, 53590, 887.9494556080646);
INSERT INTO cargo_shipments VALUES (2310325, 930449, 1, 36611, 73782, 923.9430412986197);
INSERT INTO cargo_shipments VALUES (5458306, 268053, 2, 9196, 74837, 72.62840228226786);
INSERT INTO cargo_shipments VALUES (4698860, 271731, 1, 19933, 65552, 182.50982737641343);
INSERT INTO cargo_shipments VALUES (7465530, 179931, 1, 37328, 14636, 270.88864797461264);
INSERT INTO cargo_shipments VALUES (7327158, 104279, 2, 24568, 84297, 555.2488946199334);
INSERT INTO cargo_shipments VALUES (4631699, 292122, 3, 47187, 83080, 279.97442318718294);
INSERT INTO cargo_shipments VALUES (1703321, 251782, 4, 24004, 85695, 208.81808920304746);
INSERT INTO cargo_shipments VALUES (2677202, 398073, 1, 22274, 66579, 20.684673910590035);
INSERT INTO cargo_shipments VALUES (2690953, 494601, 3, 23447, 85042, 484.8202549783791);
INSERT INTO cargo_shipments VALUES (7580970, 806614, 4, 24953, 74837, 717.0029628732451);
INSERT INTO cargo_shipments VALUES (5592153, 993938, 3, 9253, 65434, 782.097046277686);
INSERT INTO cargo_shipments VALUES (8932138, 454131, 4, 9349, 70922, 234.6452779071636);
INSERT INTO cargo_shipments VALUES (9714068, 419249, 2, 34574, 28239, 13.045796833796253);
INSERT INTO cargo_shipments VALUES (2921744, 395336, 4, 42569, 78406, 101.33824023036864);
INSERT INTO cargo_shipments VALUES (7427049, 947346, 3, 26586, 10134, 329.54214912017);
INSERT INTO cargo_shipments VALUES (5101420, 966675, 4, 40743, 22928, 838.9426814386203);
INSERT INTO cargo_shipments VALUES (7645629, 659308, 3, 34048, 32142, 39.51505734459448);
INSERT INTO cargo_shipments VALUES (7057879, 865000, 3, 33866, 88277, 332.57310980316856);
INSERT INTO cargo_shipments VALUES (8181094, 635428, 3, 21977, 56926, 37.13658976399614);
INSERT INTO cargo_shipments VALUES (3442411, 100951, 3, 13450, 49072, 469.7272379441811);
INSERT INTO cargo_shipments VALUES (5257144, 137796, 2, 49634, 41487, 38.79609630785274);
INSERT INTO cargo_shipments VALUES (8794978, 804302, 1, 41963, 87996, 264.10293550690966);
INSERT INTO cargo_shipments VALUES (4622503, 781733, 4, 19927, 39657, 278.01140006969837);
INSERT INTO cargo_shipments VALUES (3778211, 750060, 1, 17511, 13946, 363.7273582992795);
INSERT INTO cargo_shipments VALUES (4550302, 991369, 3, 17918, 53590, 290.32980929675557);
INSERT INTO cargo_shipments VALUES (5690210, 230086, 4, 37776, 13335, 192.1194844557068);
INSERT INTO cargo_shipments VALUES (4961830, 172982, 1, 31000, 88739, 60.12118458795679);
INSERT INTO cargo_shipments VALUES (5035740, 368235, 2, 11863, 67713, 958.5161505661616);
INSERT INTO cargo_shipments VALUES (9834387, 812569, 1, 5525, 30329, 717.1741611461069);
INSERT INTO cargo_shipments VALUES (1577647, 865000, 4, 33870, 83080, 588.3329986456718);
INSERT INTO cargo_shipments VALUES (4084461, 772141, 2, 14050, 84297, 71.79060691185491);
INSERT INTO cargo_shipments VALUES (9879605, 678843, 1, 45081, 56606, 250.1452213042541);
INSERT INTO cargo_shipments VALUES (7396427, 160902, 1, 34627, 41006, 494.93290496149723);
INSERT INTO cargo_shipments VALUES (7493972, 765634, 4, 21387, 10909, 868.9440250583563);
INSERT INTO cargo_shipments VALUES (3129257, 763706, 3, 11505, 85695, 601.09832341801);
INSERT INTO cargo_shipments VALUES (7779462, 990361, 3, 30413, 39657, 552.9795583652392);
INSERT INTO cargo_shipments VALUES (5929605, 251782, 1, 44171, 76596, 789.259527096024);
INSERT INTO cargo_shipments VALUES (2088817, 806614, 2, 11949, 13946, 450.0459601802289);
INSERT INTO cargo_shipments VALUES (2140801, 364415, 1, 3067, 32882, 132.44985420457633);
INSERT INTO cargo_shipments VALUES (2333588, 452760, 2, 13126, 14636, 508.3199691742348);
INSERT INTO cargo_shipments VALUES (3208826, 966675, 4, 12512, 36221, 734.8425047765934);
INSERT INTO cargo_shipments VALUES (9774939, 832730, 1, 27529, 41220, 685.7752856507441);
INSERT INTO cargo_shipments VALUES (7711581, 513808, 4, 46128, 51170, 398.6035790080087);
INSERT INTO cargo_shipments VALUES (6997766, 921131, 1, 28962, 14606, 978.8902462587015);
INSERT INTO cargo_shipments VALUES (3716140, 152288, 1, 21349, 35961, 361.17548796603506);
INSERT INTO cargo_shipments VALUES (8068684, 333226, 4, 49771, 44629, 361.1996104754116);
INSERT INTO cargo_shipments VALUES (3067168, 914386, 2, 13426, 79830, 868.0432607190231);
INSERT INTO cargo_shipments VALUES (3767371, 676663, 3, 45373, 56926, 193.2835405599732);
INSERT INTO cargo_shipments VALUES (1037557, 223735, 1, 14740, 82982, 748.6040093983936);
INSERT INTO cargo_shipments VALUES (7007548, 825524, 2, 37549, 68133, 353.6686281573247);
INSERT INTO cargo_shipments VALUES (4512616, 571827, 3, 33716, 70108, 640.4221951999588);
INSERT INTO cargo_shipments VALUES (4230022, 655625, 3, 2571, 68133, 660.1523516208939);
INSERT INTO cargo_shipments VALUES (9545005, 342317, 2, 30823, 32882, 834.1720209129451);
INSERT INTO cargo_shipments VALUES (2629076, 462553, 2, 47030, 92956, 943.7274847882036);
INSERT INTO cargo_shipments VALUES (2759382, 986003, 4, 17110, 41006, 369.7484998630902);
INSERT INTO cargo_shipments VALUES (3434558, 678843, 3, 23753, 44783, 22.603816782800436);
INSERT INTO cargo_shipments VALUES (5960247, 230086, 3, 47743, 38502, 80.40586379350145);
INSERT INTO cargo_shipments VALUES (4609348, 454131, 1, 14438, 69163, 983.1261813607036);
INSERT INTO cargo_shipments VALUES (8005672, 853891, 3, 39103, 47076, 764.272523702548);
INSERT INTO cargo_shipments VALUES (7891346, 226503, 4, 9039, 64145, 227.17769218316187);
INSERT INTO cargo_shipments VALUES (6961085, 821200, 2, 33908, 67114, 86.74421482290084);
INSERT INTO cargo_shipments VALUES (9504867, 191215, 4, 6518, 55161, 789.5488985645051);
INSERT INTO cargo_shipments VALUES (3098033, 454131, 1, 13003, 77404, 599.4282770969421);
INSERT INTO cargo_shipments VALUES (8164799, 256186, 1, 41968, 91163, 292.63749009602094);
INSERT INTO cargo_shipments VALUES (8575594, 331279, 1, 19267, 23234, 613.9279276557512);
INSERT INTO cargo_shipments VALUES (8597699, 831053, 3, 39096, 25765, 89.85690411549008);
INSERT INTO cargo_shipments VALUES (9784397, 100951, 4, 35827, 69163, 290.30716707243676);
INSERT INTO cargo_shipments VALUES (6550671, 627122, 2, 30943, 84297, 657.38705827417);
INSERT INTO cargo_shipments VALUES (2447913, 997846, 4, 22800, 54729, 966.7828700713181);
INSERT INTO cargo_shipments VALUES (4665375, 968678, 1, 16592, 44629, 10.98593581171514);
INSERT INTO cargo_shipments VALUES (5121496, 769735, 3, 33832, 38502, 300.76325406927253);
INSERT INTO cargo_shipments VALUES (1003820, 826280, 3, 17172, 67713, 777.2958284224111);
INSERT INTO cargo_shipments VALUES (3503796, 245955, 1, 48404, 68133, 216.3103002695872);
INSERT INTO cargo_shipments VALUES (6968998, 968358, 4, 48982, 20669, 883.521635244138);
INSERT INTO cargo_shipments VALUES (9981831, 930449, 3, 13435, 22048, 901.7351752995517);
INSERT INTO cargo_shipments VALUES (9274161, 675047, 4, 16814, 33470, 668.8010908091618);
INSERT INTO cargo_shipments VALUES (1590596, 767682, 4, 17174, 90148, 553.1051336006661);
INSERT INTO cargo_shipments VALUES (8100845, 315260, 4, 21883, 18912, 450.10660613288456);
INSERT INTO cargo_shipments VALUES (4816110, 606521, 1, 7916, 88339, 9.816944279154693);
INSERT INTO cargo_shipments VALUES (3932584, 748441, 3, 20175, 90148, 501.5470433000987);
INSERT INTO cargo_shipments VALUES (9290556, 159467, 3, 34802, 22048, 715.1828977830181);
INSERT INTO cargo_shipments VALUES (2358118, 821200, 1, 32064, 94164, 943.4210781283498);
INSERT INTO cargo_shipments VALUES (4509637, 106280, 4, 33837, 87996, 988.0290342643276);
INSERT INTO cargo_shipments VALUES (4129511, 571324, 2, 16395, 89014, 62.49222278189626);
INSERT INTO cargo_shipments VALUES (2825167, 630738, 3, 34317, 18912, 119.08779028514782);
INSERT INTO cargo_shipments VALUES (3997175, 473835, 4, 44189, 71056, 335.0363530518368);
INSERT INTO cargo_shipments VALUES (2635151, 191215, 3, 17731, 12920, 380.583491943864);
INSERT INTO cargo_shipments VALUES (3645660, 930449, 2, 22790, 31421, 870.8997397533243);
INSERT INTO cargo_shipments VALUES (5309123, 191215, 4, 33427, 13946, 957.398173210658);
INSERT INTO cargo_shipments VALUES (3743635, 357910, 4, 26938, 50577, 965.8753871683334);
INSERT INTO cargo_shipments VALUES (9542560, 669007, 4, 14972, 84297, 233.1751870668607);
INSERT INTO cargo_shipments VALUES (7401141, 337508, 3, 6868, 56606, 710.4192315392335);
INSERT INTO cargo_shipments VALUES (6405794, 226503, 2, 27907, 56606, 5.8842136090466735);
INSERT INTO cargo_shipments VALUES (5455187, 653303, 2, 13038, 23144, 232.24171603777276);
INSERT INTO cargo_shipments VALUES (7449485, 839092, 4, 41563, 19794, 983.1501176150535);
INSERT INTO cargo_shipments VALUES (9086835, 700705, 2, 7322, 13606, 632.8405778193403);
INSERT INTO cargo_shipments VALUES (3187516, 680091, 3, 10457, 70922, 815.5729764719438);
INSERT INTO cargo_shipments VALUES (2524709, 720391, 2, 19694, 94164, 121.60243094676515);
INSERT INTO cargo_shipments VALUES (6683217, 807490, 3, 29192, 31421, 404.54701335862467);
INSERT INTO cargo_shipments VALUES (2611682, 672628, 2, 22230, 36221, 744.3336957466068);
INSERT INTO cargo_shipments VALUES (2527839, 191215, 3, 38905, 82175, 66.40469607768185);
INSERT INTO cargo_shipments VALUES (1516791, 635428, 1, 6464, 83374, 79.55316653379818);
INSERT INTO cargo_shipments VALUES (3247945, 432647, 1, 38532, 36221, 842.814315104368);
INSERT INTO cargo_shipments VALUES (2227870, 849327, 1, 34265, 86624, 991.3928955083559);
INSERT INTO cargo_shipments VALUES (7031347, 100951, 1, 14642, 68987, 932.0414740259587);
INSERT INTO cargo_shipments VALUES (7904517, 820670, 1, 22378, 79830, 638.7413888463587);
INSERT INTO cargo_shipments VALUES (8749433, 865000, 1, 18685, 95396, 282.61210128529666);
INSERT INTO cargo_shipments VALUES (1999624, 987482, 1, 26970, 69720, 175.93171915717798);
INSERT INTO cargo_shipments VALUES (7031112, 806922, 1, 38021, 50577, 151.96980273508166);
INSERT INTO cargo_shipments VALUES (2943021, 700705, 4, 11553, 87996, 878.8025556312439);
INSERT INTO cargo_shipments VALUES (7008371, 655625, 2, 24575, 10909, 589.0601256076833);
INSERT INTO cargo_shipments VALUES (7524755, 368235, 4, 10403, 95953, 169.3038517909805);
INSERT INTO cargo_shipments VALUES (5544526, 339633, 2, 34287, 44783, 537.3103660097931);
INSERT INTO cargo_shipments VALUES (4689160, 160902, 3, 7859, 76596, 65.05014308353674);
INSERT INTO cargo_shipments VALUES (5256762, 288557, 4, 24235, 49746, 637.1947135494801);
INSERT INTO cargo_shipments VALUES (9176783, 228536, 3, 27030, 36221, 752.4900907122765);
INSERT INTO cargo_shipments VALUES (3236131, 311423, 4, 4315, 11971, 87.72372531057083);
INSERT INTO cargo_shipments VALUES (8455037, 886442, 2, 24433, 13335, 164.55275943198956);
INSERT INTO cargo_shipments VALUES (8548689, 525992, 4, 32511, 65552, 325.048245650034);
INSERT INTO cargo_shipments VALUES (7592986, 315260, 2, 12193, 74467, 550.0688623519204);
INSERT INTO cargo_shipments VALUES (9260509, 820670, 3, 37576, 94164, 702.65101297687);
INSERT INTO cargo_shipments VALUES (6625916, 352879, 2, 35818, 79830, 999.2364356580696);
INSERT INTO cargo_shipments VALUES (9647706, 947912, 2, 26138, 28239, 531.8242220715064);
INSERT INTO cargo_shipments VALUES (4664065, 720391, 4, 28779, 68133, 99.23597120991978);
INSERT INTO cargo_shipments VALUES (1734251, 191215, 3, 26606, 41668, 118.25291015545825);
INSERT INTO cargo_shipments VALUES (8824744, 111261, 4, 40859, 92956, 78.13762584649153);
INSERT INTO cargo_shipments VALUES (4173673, 970155, 2, 36438, 14606, 60.570019296473546);
INSERT INTO cargo_shipments VALUES (2063155, 986003, 2, 38790, 85695, 566.8653670399245);
INSERT INTO cargo_shipments VALUES (4213999, 845448, 1, 9015, 17805, 901.6714779808942);
INSERT INTO cargo_shipments VALUES (7349292, 817294, 4, 15907, 32882, 565.5464906438302);
INSERT INTO cargo_shipments VALUES (5452750, 152288, 3, 13676, 28864, 560.4051813469466);
INSERT INTO cargo_shipments VALUES (4095084, 539097, 4, 29919, 61423, 145.43081176285045);
INSERT INTO cargo_shipments VALUES (7899170, 134963, 2, 43223, 47076, 162.39629572967561);
INSERT INTO cargo_shipments VALUES (6092516, 957050, 2, 16357, 73045, 79.80660635520643);
INSERT INTO cargo_shipments VALUES (1987307, 368235, 2, 38266, 39657, 201.85688352408104);
INSERT INTO cargo_shipments VALUES (7534800, 503733, 4, 35239, 77404, 584.6014568570042);
INSERT INTO cargo_shipments VALUES (4960731, 630626, 3, 6245, 19783, 252.4906853933201);
INSERT INTO cargo_shipments VALUES (9698576, 433288, 4, 3066, 95396, 581.6885746563976);
INSERT INTO cargo_shipments VALUES (3512124, 403509, 2, 25812, 49072, 738.8795029947569);
INSERT INTO cargo_shipments VALUES (2191395, 230086, 1, 49226, 49072, 631.9264940525577);
INSERT INTO cargo_shipments VALUES (8713665, 145351, 2, 20908, 13335, 920.5397117533788);
INSERT INTO cargo_shipments VALUES (5807351, 812569, 4, 43776, 73782, 851.5857990044627);
INSERT INTO cargo_shipments VALUES (2430098, 970155, 4, 20323, 65434, 948.4242795713427);
INSERT INTO cargo_shipments VALUES (3599444, 337508, 3, 35071, 13335, 39.879027805990845);
INSERT INTO cargo_shipments VALUES (9955065, 160902, 3, 26725, 23143, 380.94069844854994);
INSERT INTO cargo_shipments VALUES (1534468, 720391, 2, 30433, 77088, 746.1725790692556);
INSERT INTO cargo_shipments VALUES (8485200, 696943, 3, 23053, 14606, 559.8234362572541);
INSERT INTO cargo_shipments VALUES (6707761, 465623, 1, 19007, 10134, 6.71088408200593);
INSERT INTO cargo_shipments VALUES (3171812, 857923, 1, 10621, 68987, 776.1548424752692);
INSERT INTO cargo_shipments VALUES (6384035, 268053, 1, 26813, 61423, 111.94950418846838);
INSERT INTO cargo_shipments VALUES (7197398, 513361, 1, 8540, 48254, 723.3998522522517);
INSERT INTO cargo_shipments VALUES (7434404, 433288, 1, 45605, 30728, 565.290555583324);
INSERT INTO cargo_shipments VALUES (5436855, 345908, 4, 18463, 44848, 610.937243236122);
INSERT INTO cargo_shipments VALUES (5077986, 655625, 3, 36379, 94164, 888.1067159956914);
INSERT INTO cargo_shipments VALUES (3568841, 675736, 2, 30682, 23234, 829.6377524873749);
INSERT INTO cargo_shipments VALUES (1953724, 372133, 2, 48400, 89014, 781.7367070099996);
INSERT INTO cargo_shipments VALUES (3863544, 711459, 3, 22864, 49746, 900.3346263777497);
INSERT INTO cargo_shipments VALUES (6352745, 226503, 2, 21403, 92381, 555.6911956762244);
INSERT INTO cargo_shipments VALUES (9146051, 357910, 4, 41963, 23325, 33.67731999793555);
INSERT INTO cargo_shipments VALUES (3713198, 395336, 1, 12110, 13335, 125.8619859118163);
INSERT INTO cargo_shipments VALUES (1551202, 800844, 4, 27031, 32142, 488.89636577609394);
INSERT INTO cargo_shipments VALUES (1618557, 232269, 4, 36128, 82618, 19.40464579169776);
INSERT INTO cargo_shipments VALUES (8199552, 627122, 4, 10048, 69163, 404.4393355871182);
INSERT INTO cargo_shipments VALUES (9273838, 352879, 1, 32049, 97822, 368.86041248816105);
INSERT INTO cargo_shipments VALUES (7279490, 812569, 3, 3561, 99868, 564.0821210208389);
