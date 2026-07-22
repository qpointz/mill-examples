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

INSERT INTO cities VALUES (392094, 'Delaware', 'New Natashaside', 2345801, 'Otopeni airport', 'SLZ');
INSERT INTO cities VALUES (352716, 'West Virginia', 'Port Leahview', 4877308, 'Campo Grande International airport', 'NGB');
INSERT INTO cities VALUES (343416, 'Rhode Island', 'Port Katherine', 1528584, 'Lambert St Louis International airport', 'VCE');
INSERT INTO cities VALUES (127440, 'Alaska', 'Ramirezhaven', 2352207, 'Gerald R. Ford International airport', 'KJA');
INSERT INTO cities VALUES (452425, 'South Dakota', 'Port Nicole', 20943, 'Kagoshima airport', 'SJU');
INSERT INTO cities VALUES (357981, 'New Jersey', 'Jodiport', 3239026, 'Governador Andre Franco Montoro International Ai', 'LTN');
INSERT INTO cities VALUES (276213, 'Arkansas', 'Hannahhaven', 902753, 'Tocumen International airport', 'REC');
INSERT INTO cities VALUES (495379, 'Indiana', 'New Matthewfurt', 1339395, 'Tarapoto airport', 'SPR');
INSERT INTO cities VALUES (358103, 'Massachusetts', 'Barbarachester', 3137309, 'El Alto International airport', 'SLZ');
INSERT INTO cities VALUES (493067, 'West Virginia', 'South Diana', 1979090, 'Albuquerque International airport', 'CLO');
INSERT INTO cities VALUES (427487, 'Arizona', 'West Erinmouth', 304138, 'Oakland International airport', 'NNG');
INSERT INTO cities VALUES (230474, 'Idaho', 'Shawntown', 4584101, 'Kaliningradskaya Oblast', 'POS');
INSERT INTO cities VALUES (473497, 'Georgia', 'Lake Andrea', 3623926, 'Huhehaote airport', 'CGK');
INSERT INTO cities VALUES (145168, 'Tennessee', 'Sullivanborough', 3469159, 'Keflavik International', 'BOI');

-- =========== skymill.segments (generic) ==========

DROP TABLE IF EXISTS segments;

CREATE TABLE segments (
  id INT NOT NULL,
  origin INT NOT NULL,
  destination INT NOT NULL,
  distance INT NOT NULL
);

INSERT INTO segments VALUES (188513, 230474, 493067, 392);
INSERT INTO segments VALUES (145351, 145168, 427487, 1649);
INSERT INTO segments VALUES (339381, 358103, 427487, 2156);
INSERT INTO segments VALUES (444608, 452425, 473497, 1396);
INSERT INTO segments VALUES (382819, 230474, 352716, 1126);
INSERT INTO segments VALUES (170535, 473497, 343416, 445);
INSERT INTO segments VALUES (340668, 473497, 452425, 831);
INSERT INTO segments VALUES (202420, 357981, 427487, 1369);
INSERT INTO segments VALUES (179541, 357981, 276213, 1786);
INSERT INTO segments VALUES (103317, 145168, 493067, 432);
INSERT INTO segments VALUES (311623, 145168, 145168, 799);
INSERT INTO segments VALUES (100240, 230474, 357981, 1143);
INSERT INTO segments VALUES (387425, 145168, 352716, 267);
INSERT INTO segments VALUES (339995, 276213, 452425, 2128);
INSERT INTO segments VALUES (353594, 473497, 230474, 222);
INSERT INTO segments VALUES (414787, 427487, 357981, 939);
INSERT INTO segments VALUES (150481, 276213, 495379, 1964);
INSERT INTO segments VALUES (330635, 358103, 452425, 1917);
INSERT INTO segments VALUES (343677, 276213, 427487, 1972);
INSERT INTO segments VALUES (130438, 343416, 495379, 1570);
INSERT INTO segments VALUES (110317, 493067, 452425, 986);
INSERT INTO segments VALUES (261127, 343416, 493067, 1689);
INSERT INTO segments VALUES (467467, 427487, 452425, 2307);
INSERT INTO segments VALUES (318809, 493067, 357981, 592);
INSERT INTO segments VALUES (350523, 357981, 145168, 1100);
INSERT INTO segments VALUES (358778, 358103, 352716, 2466);
INSERT INTO segments VALUES (186745, 495379, 145168, 2370);
INSERT INTO segments VALUES (417018, 473497, 358103, 786);
INSERT INTO segments VALUES (183138, 230474, 392094, 2026);
INSERT INTO segments VALUES (432580, 276213, 358103, 1921);
INSERT INTO segments VALUES (423877, 493067, 276213, 2347);
INSERT INTO segments VALUES (324827, 493067, 358103, 1099);
INSERT INTO segments VALUES (236115, 495379, 230474, 884);
INSERT INTO segments VALUES (325644, 276213, 473497, 1545);
INSERT INTO segments VALUES (185831, 276213, 145168, 561);
INSERT INTO segments VALUES (488712, 427487, 145168, 1323);
INSERT INTO segments VALUES (119270, 452425, 127440, 380);
INSERT INTO segments VALUES (484082, 358103, 473497, 723);
INSERT INTO segments VALUES (460513, 452425, 145168, 2131);
INSERT INTO segments VALUES (125554, 230474, 127440, 502);
INSERT INTO segments VALUES (113226, 473497, 352716, 1393);
INSERT INTO segments VALUES (459504, 452425, 473497, 991);
INSERT INTO segments VALUES (404382, 127440, 495379, 2132);
INSERT INTO segments VALUES (488500, 473497, 452425, 437);
INSERT INTO segments VALUES (467308, 392094, 276213, 1084);
INSERT INTO segments VALUES (172266, 127440, 392094, 1785);
INSERT INTO segments VALUES (130419, 495379, 230474, 1888);
INSERT INTO segments VALUES (329595, 145168, 357981, 1752);
INSERT INTO segments VALUES (138431, 343416, 343416, 1641);
INSERT INTO segments VALUES (367379, 276213, 357981, 1445);
INSERT INTO segments VALUES (498609, 343416, 473497, 1350);
INSERT INTO segments VALUES (363085, 352716, 145168, 679);
INSERT INTO segments VALUES (219356, 230474, 473497, 476);
INSERT INTO segments VALUES (430984, 427487, 495379, 1053);
INSERT INTO segments VALUES (365026, 343416, 276213, 760);
INSERT INTO segments VALUES (305468, 357981, 230474, 1263);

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

INSERT INTO aircraft VALUES (65224, 'SKY003', 1, 392);
INSERT INTO aircraft VALUES (37053, 'SKY021', 2, 365);
INSERT INTO aircraft VALUES (19359, 'SKY888', 1, 196);
INSERT INTO aircraft VALUES (96081, 'SKY650', 1, 286);
INSERT INTO aircraft VALUES (30529, 'SKY185', 2, 260);
INSERT INTO aircraft VALUES (79291, 'SKY422', 2, 376);
INSERT INTO aircraft VALUES (44521, 'SKY649', 2, 95);
INSERT INTO aircraft VALUES (49731, 'SKY866', 1, 225);
INSERT INTO aircraft VALUES (46729, 'SKY240', 2, 158);
INSERT INTO aircraft VALUES (24728, 'SKY676', 1, 151);
INSERT INTO aircraft VALUES (96390, 'SKY851', 3, 382);
INSERT INTO aircraft VALUES (69218, 'SKY492', 2, 236);
INSERT INTO aircraft VALUES (11344, 'SKY248', 3, 386);
INSERT INTO aircraft VALUES (64344, 'SKY655', 3, 376);
INSERT INTO aircraft VALUES (49667, 'SKY598', 3, 303);
INSERT INTO aircraft VALUES (48807, 'SKY426', 1, 243);
INSERT INTO aircraft VALUES (78406, 'SKY554', 1, 384);
INSERT INTO aircraft VALUES (95135, 'SKY158', 1, 349);
INSERT INTO aircraft VALUES (47927, 'SKY937', 1, 232);
INSERT INTO aircraft VALUES (92596, 'SKY538', 1, 397);
INSERT INTO aircraft VALUES (80778, 'SKY898', 2, 163);
INSERT INTO aircraft VALUES (86672, 'SKY451', 1, 92);
INSERT INTO aircraft VALUES (66041, 'SKY748', 1, 305);
INSERT INTO aircraft VALUES (68095, 'SKY247', 2, 340);
INSERT INTO aircraft VALUES (59581, 'SKY179', 3, 340);
INSERT INTO aircraft VALUES (60394, 'SKY049', 3, 256);
INSERT INTO aircraft VALUES (71314, 'SKY651', 3, 101);
INSERT INTO aircraft VALUES (20267, 'SKY190', 1, 84);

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

INSERT INTO passenger VALUES (4532834, 'Charles', 'Cortez', 'Unit 0100 Box 5859
DPO AP 09764', 343416, 57, FALSE, 'gold');
INSERT INTO passenger VALUES (5601919, 'Bryan', 'Wells', 'PSC 1806, Box 3063
APO AP 47900', 392094, 29, TRUE, 'silver');
INSERT INTO passenger VALUES (1704206, 'Michael', 'Johnson', '99601 Alison Isle
Lake Briana, HI 73231', 473497, 13, TRUE, 'platinum');
INSERT INTO passenger VALUES (5952622, 'Paula', 'Hudson', '422 Dustin Parkways Apt. 839
Smithburgh, SD 82100', 473497, 38, FALSE, 'platinum');
INSERT INTO passenger VALUES (3484044, 'Aimee', 'Salazar', 'Unit 5223 Box 4026
DPO AA 67203', 392094, 89, TRUE, 'platinum');
INSERT INTO passenger VALUES (2459324, 'John', 'Gamble', '5391 Ramirez Motorway
North Joseph, LA 03672', 495379, 46, TRUE, 'basic');
INSERT INTO passenger VALUES (5313411, 'Michele', 'Hunt', '618 Vincent Rest Suite 876
South Jamiehaven, MS 90463', 427487, 82, TRUE, 'gold');
INSERT INTO passenger VALUES (3834100, 'Diane', 'Meyers', '2981 Austin Bypass Apt. 503
New Bobby, WI 42261', 276213, 51, TRUE, 'gold');
INSERT INTO passenger VALUES (7461285, 'Pamela', 'Davis', '64925 Michael Canyon
North Richard, PA 68615', 357981, 75, FALSE, 'silver');
INSERT INTO passenger VALUES (6669014, 'John', 'Crawford', '120 Scott Skyway Suite 196
Charleshaven, TX 86879', 127440, 70, FALSE, 'gold');
INSERT INTO passenger VALUES (3096618, 'Bailey', 'Randall', '99842 Morgan Ville Suite 804
Davidshire, VA 22790', 495379, 66, TRUE, 'basic');
INSERT INTO passenger VALUES (3187050, 'John', 'Thomas', '109 Randall Plains Apt. 214
West Alejandro, AZ 47235', 427487, 60, TRUE, 'basic');
INSERT INTO passenger VALUES (4863181, 'Tammy', 'Stewart', '569 Adkins Valley Suite 870
Michaelport, LA 49152', 358103, 63, FALSE, 'silver');
INSERT INTO passenger VALUES (9401355, 'Victoria', 'Roberts', '0739 Stevens Common
West Isaac, CT 06076', 352716, 44, TRUE, 'platinum');
INSERT INTO passenger VALUES (3915114, 'Bonnie', 'Fitzgerald', '00351 Kelly Path Apt. 758
South Shawnbury, FL 70553', 473497, 74, FALSE, 'basic');
INSERT INTO passenger VALUES (8722478, 'Aaron', 'Mcintyre', '52035 Alexander Mount
Amyburgh, IA 59834', 276213, 48, TRUE, 'gold');
INSERT INTO passenger VALUES (6267960, 'Sheena', 'Miller', '09727 Robertson Shores Apt. 667
Lewisfort, UT 20312', 452425, 68, TRUE, 'silver');
INSERT INTO passenger VALUES (2620024, 'Amber', 'Armstrong', 'Unit 8425 Box 2552
DPO AE 66821', 352716, 50, FALSE, 'gold');
INSERT INTO passenger VALUES (2768253, 'Nicole', 'Nelson', '873 Robertson River Suite 452
Lake Kathleenville, WI 40995', 352716, 55, TRUE, 'gold');
INSERT INTO passenger VALUES (8647498, 'Jason', 'Harris', '57022 Brooke Shores
North Patriciaside, CA 92114', 452425, 68, FALSE, 'gold');
INSERT INTO passenger VALUES (5761830, 'Zachary', 'Rojas', '971 Hanson Mountain
West Michael, ME 39373', 127440, 69, FALSE, 'basic');
INSERT INTO passenger VALUES (6245295, 'Laurie', 'Peters', 'USS Martin
FPO AA 11925', 145168, 76, TRUE, 'platinum');
INSERT INTO passenger VALUES (4762668, 'Robert', 'Smith', '4248 Brandy Cape Suite 826
Lake Hunter, PW 38258', 473497, 88, TRUE, 'basic');
INSERT INTO passenger VALUES (3312297, 'James', 'Cordova', '739 David Keys
Nicolebury, AR 38068', 357981, 32, FALSE, 'silver');
INSERT INTO passenger VALUES (3536172, 'Gary', 'Carpenter', '126 Jordan Divide
Georgefort, SC 81086', 145168, 25, TRUE, 'silver');
INSERT INTO passenger VALUES (2302197, 'Andrew', 'Lucero', '34660 Stephanie Walk Apt. 995
Masontown, KY 92494', 495379, 53, FALSE, 'gold');
INSERT INTO passenger VALUES (6114226, 'Alicia', 'Gonzalez', '3643 Michael Motorway
Lake Cassandraland, NJ 75259', 452425, 54, TRUE, 'basic');
INSERT INTO passenger VALUES (9729725, 'Lauren', 'Johnson', '08521 Adam Valleys
New Lisafort, AZ 14684', 358103, 66, TRUE, 'gold');
INSERT INTO passenger VALUES (2289394, 'Caroline', 'Elliott', '671 Edwin Drives Apt. 674
South Richardtown, ME 06621', 343416, 79, TRUE, 'silver');
INSERT INTO passenger VALUES (6014442, 'Jonathan', 'Hernandez', '67161 Cole Crescent Suite 453
Kimberlybury, TX 86727', 495379, 39, TRUE, 'basic');
INSERT INTO passenger VALUES (3422980, 'Nicholas', 'Hooper', '614 Garcia Haven
West Victoria, CA 33198', 358103, 27, FALSE, 'platinum');
INSERT INTO passenger VALUES (3787797, 'Lauren', 'Allen', '04822 Valerie Port Suite 976
Greenborough, MA 31811', 358103, 77, TRUE, 'gold');
INSERT INTO passenger VALUES (9924779, 'Aaron', 'Lam', '008 Baker Cape
East Karen, MO 09432', 276213, 38, FALSE, 'platinum');
INSERT INTO passenger VALUES (8105591, 'Katie', 'Sanchez', '0272 Todd Rapid
Port Lindsayland, PW 29318', 358103, 53, TRUE, 'platinum');
INSERT INTO passenger VALUES (1212376, 'Robin', 'Robinson', '05810 Carol Trail Apt. 385
Michaelshire, CT 68859', 343416, 29, TRUE, 'gold');
INSERT INTO passenger VALUES (9459094, 'Anthony', 'Diaz', '470 Richardson Ways Suite 256
Jessicahaven, NC 04572', 358103, 45, FALSE, 'basic');
INSERT INTO passenger VALUES (3160470, 'Michelle', 'Weiss', '8197 Kathy Curve
Thomasmouth, SD 85112', 427487, 54, FALSE, 'silver');
INSERT INTO passenger VALUES (1607727, 'Frank', 'Stone', '86201 Rojas Glens
Levyview, MH 90849', 495379, 70, FALSE, 'platinum');
INSERT INTO passenger VALUES (1962123, 'Nicole', 'Thomas', '91174 Simmons Skyway
Richardland, VA 50015', 357981, 57, FALSE, 'basic');
INSERT INTO passenger VALUES (8002984, 'Jerry', 'Khan', '0560 Hawkins Manor
Franklinburgh, NC 07300', 473497, 16, TRUE, 'basic');
INSERT INTO passenger VALUES (2270255, 'Karina', 'Sanchez', 'Unit 5314 Box 6965
DPO AE 16805', 493067, 18, TRUE, 'platinum');
INSERT INTO passenger VALUES (9656292, 'Christine', 'Reyes', '27080 Martinez Pine
North Ryanfurt, RI 98588', 343416, 28, TRUE, 'platinum');
INSERT INTO passenger VALUES (6589561, 'Erika', 'Bush', '742 Contreras View
East Charles, DE 38148', 495379, 23, FALSE, 'gold');
INSERT INTO passenger VALUES (4657113, 'William', 'Thomas', '182 Nicholas Viaduct
New Austin, FL 97584', 495379, 13, TRUE, 'silver');
INSERT INTO passenger VALUES (1842176, 'Jody', 'Hatfield', '258 Meyer Loaf
Port Scottville, MI 61786', 343416, 45, FALSE, 'silver');
INSERT INTO passenger VALUES (7894571, 'Jennifer', 'Burns', '69201 Miller Via Suite 930
Wagnerfurt, IN 55005', 493067, 54, FALSE, 'silver');
INSERT INTO passenger VALUES (1902792, 'Lori', 'Banks', '569 Elizabeth Trafficway Apt. 153
Lake Melindatown, WY 09471', 230474, 53, FALSE, 'basic');
INSERT INTO passenger VALUES (7224264, 'Bruce', 'Gilbert', '78518 Anderson Square Suite 990
Lake Chelseafurt, CO 09114', 276213, 90, TRUE, 'basic');
INSERT INTO passenger VALUES (8432291, 'Karl', 'Johnson', '36472 Mathis Springs
Port Jessicatown, VT 01410', 352716, 37, TRUE, 'gold');
INSERT INTO passenger VALUES (2366495, 'Joanne', 'Wilson', '53967 Elizabeth Rue
Adammouth, FM 22832', 357981, 30, TRUE, 'gold');
INSERT INTO passenger VALUES (8223359, 'Robert', 'Nelson', '0402 Erika Crossing Apt. 425
Irwinfort, NH 28170', 427487, 46, FALSE, 'platinum');
INSERT INTO passenger VALUES (4921263, 'Sherri', 'Reed', '20825 Smith Pike Suite 724
West Davidstad, NE 35404', 127440, 80, TRUE, 'basic');
INSERT INTO passenger VALUES (2031260, 'Scott', 'Short', '1066 Smith Brooks
Thomaston, UT 46859', 230474, 27, FALSE, 'platinum');
INSERT INTO passenger VALUES (4106520, 'Ronald', 'Cox', '169 Woods Islands
Port Wayneland, NE 23615', 473497, 40, FALSE, 'basic');
INSERT INTO passenger VALUES (4814698, 'Wayne', 'James', 'USNS Allen
FPO AA 57997', 343416, 20, TRUE, 'gold');
INSERT INTO passenger VALUES (5829457, 'Patrick', 'Murray', '723 Stewart Viaduct Apt. 789
Singletonfort, NM 41957', 427487, 59, FALSE, 'gold');
INSERT INTO passenger VALUES (6006229, 'Jodi', 'Bell', '320 Allen Glens
Lake Andrew, MD 29132', 276213, 38, TRUE, 'basic');
INSERT INTO passenger VALUES (8300125, 'Donna', 'Rosario', 'USS Aguilar
FPO AA 62367', 495379, 20, FALSE, 'gold');
INSERT INTO passenger VALUES (1157460, 'Troy', 'Daniels', '2706 Wells Lodge Apt. 283
Port Jessicachester, OH 43679', 495379, 25, TRUE, 'basic');
INSERT INTO passenger VALUES (8563345, 'Melissa', 'Long', '7866 Harrison Lodge
South Jamestown, CO 03683', 493067, 85, TRUE, 'platinum');
INSERT INTO passenger VALUES (6258036, 'David', 'Oliver', '8047 Branch Coves
South Williammouth, FM 39676', 392094, 81, FALSE, 'silver');
INSERT INTO passenger VALUES (4522818, 'Katherine', 'Reynolds', '1178 Michelle Keys
Angelicaview, SD 87760', 495379, 75, FALSE, 'silver');
INSERT INTO passenger VALUES (4193824, 'Terri', 'Weaver', '2902 Oscar Avenue
Brendamouth, VT 38515', 230474, 19, FALSE, 'silver');
INSERT INTO passenger VALUES (5626726, 'Robin', 'Robbins', '967 Robin Prairie
North Lisamouth, KY 80869', 357981, 46, FALSE, 'silver');
INSERT INTO passenger VALUES (5294370, 'Julie', 'Stone', '623 Isabella Field
New Brittany, GU 91546', 493067, 71, FALSE, 'silver');
INSERT INTO passenger VALUES (8857673, 'Jeremy', 'Mann', '27920 Beck Plaza Suite 293
Port Grantside, VA 81588', 343416, 62, FALSE, 'silver');
INSERT INTO passenger VALUES (2248845, 'Lance', 'Moore', '07644 Lopez Groves
Smithton, IN 48105', 230474, 13, TRUE, 'silver');
INSERT INTO passenger VALUES (9263532, 'Antonio', 'Brown', '516 Melissa Spurs
Kimhaven, AZ 27428', 230474, 73, TRUE, 'silver');
INSERT INTO passenger VALUES (3921894, 'Andrew', 'Clements', '7590 Hoffman Plain Suite 435
Nicholashaven, MT 72563', 493067, 54, FALSE, 'silver');
INSERT INTO passenger VALUES (7854522, 'Catherine', 'Smith', '8692 Richards Wells Apt. 319
East Matthewchester, MO 49797', 352716, 24, FALSE, 'silver');
INSERT INTO passenger VALUES (1864198, 'Nicholas', 'Chapman', '82152 Woodard Mountains Suite 361
South Crystal, LA 38127', 495379, 68, TRUE, 'platinum');
INSERT INTO passenger VALUES (9159030, 'Christian', 'Johnson', '5062 Smith Point
Bennettton, ND 34055', 358103, 52, FALSE, 'gold');
INSERT INTO passenger VALUES (6183353, 'Jean', 'Watson', '7110 John Green Apt. 726
Butlermouth, WV 40779', 392094, 73, FALSE, 'gold');
INSERT INTO passenger VALUES (1205461, 'Jason', 'Kelly', '50384 Smith Crest Suite 281
Johnsonchester, MO 20181', 358103, 47, TRUE, 'gold');
INSERT INTO passenger VALUES (5345727, 'Joseph', 'Spencer', '560 Mcbride Rapid Apt. 994
Lake Patrick, WI 21558', 127440, 70, FALSE, 'gold');
INSERT INTO passenger VALUES (6320078, 'Jason', 'George', 'USNS Curtis
FPO AE 58961', 230474, 69, FALSE, 'gold');
INSERT INTO passenger VALUES (6189851, 'Roger', 'Stephens', '8412 Ramsey Greens
New Rebecca, TX 01751', 392094, 72, TRUE, 'silver');
INSERT INTO passenger VALUES (4163430, 'Robyn', 'Sanchez', '747 Gregory Station Apt. 357
Chrisberg, TN 16668', 343416, 28, FALSE, 'silver');
INSERT INTO passenger VALUES (1351139, 'Nicole', 'Barron', '883 Adams Underpass
West Kimberlychester, DE 14438', 343416, 20, TRUE, 'basic');
INSERT INTO passenger VALUES (9992029, 'Devin', 'Marquez', '96373 David Pike Apt. 939
Port Glenn, MH 66742', 392094, 47, TRUE, 'silver');
INSERT INTO passenger VALUES (2105891, 'Micheal', 'Everett', '026 Donald Lane
East Kenneth, OH 47236', 343416, 25, FALSE, 'platinum');
INSERT INTO passenger VALUES (1502860, 'Jay', 'Cole', '5357 Brian Shores
North Emily, IN 21326', 127440, 25, FALSE, 'platinum');
INSERT INTO passenger VALUES (4979903, 'Michael', 'Nicholson', '09874 Donovan Courts
Christianland, MP 44974', 495379, 35, FALSE, 'silver');
INSERT INTO passenger VALUES (4712917, 'Kelly', 'Hays', '8774 Sutton Fields Apt. 410
Jenniferburgh, DE 22326', 127440, 77, TRUE, 'silver');
INSERT INTO passenger VALUES (4391915, 'Jason', 'Ballard', '353 Kylie Estate
Dennishaven, HI 02558', 357981, 32, TRUE, 'gold');
INSERT INTO passenger VALUES (8302761, 'Charles', 'Hicks', '383 Anthony Green
Solisland, AZ 29956', 145168, 75, FALSE, 'platinum');
INSERT INTO passenger VALUES (7246935, 'Daniel', 'Scott', '14747 Brandon Path
Lake Jasmine, IL 45163', 357981, 32, TRUE, 'basic');
INSERT INTO passenger VALUES (1385201, 'Kenneth', 'Gould', '542 Lane Valley
Port Andreastad, SC 58882', 276213, 48, TRUE, 'platinum');
INSERT INTO passenger VALUES (2086209, 'Ebony', 'Colon', '6700 Amber Hollow Suite 296
Landryton, AZ 68738', 392094, 84, TRUE, 'basic');
INSERT INTO passenger VALUES (6374777, 'Timothy', 'Rivers', '82390 Lucero Courts
North Kayla, CA 72496', 427487, 28, TRUE, 'silver');
INSERT INTO passenger VALUES (5986467, 'Jennifer', 'Knight', '8152 Jaime Forge Suite 055
North Jennifer, GU 74121', 352716, 35, TRUE, 'gold');
INSERT INTO passenger VALUES (2773932, 'Christopher', 'Ochoa', '66571 Laura Summit Suite 210
Laurieberg, CO 37780', 427487, 30, TRUE, 'basic');
INSERT INTO passenger VALUES (4949746, 'Sherri', 'Martinez', '27298 Paul Crest
East Natalie, AR 76178', 358103, 61, FALSE, 'gold');
INSERT INTO passenger VALUES (3866217, 'Kim', 'Leach', '4721 James Spring Apt. 127
New Courtneyshire, MD 86019', 352716, 28, TRUE, 'silver');
INSERT INTO passenger VALUES (2859466, 'Kendra', 'Grimes', '8811 Joann Court Apt. 814
East Williamview, AS 59565', 392094, 25, FALSE, 'platinum');
INSERT INTO passenger VALUES (2764720, 'Jessica', 'Pierce', 'Unit 5160 Box 6549
DPO AP 21099', 493067, 15, FALSE, 'silver');
INSERT INTO passenger VALUES (7166148, 'Rachel', 'Solis', '7621 Mary Pine Suite 631
Maryshire, PR 39683', 392094, 45, TRUE, 'silver');
INSERT INTO passenger VALUES (3312491, 'Robin', 'Nelson', 'PSC 1629, Box 5313
APO AP 73849', 452425, 40, TRUE, 'basic');
INSERT INTO passenger VALUES (4107386, 'Lisa', 'Delgado', '7743 William Trail Apt. 804
Alexanderbury, TN 19773', 145168, 42, FALSE, 'basic');
INSERT INTO passenger VALUES (2254657, 'Gregory', 'Frazier', '846 Mary Street
Jamesview, NH 91244', 145168, 65, FALSE, 'platinum');
INSERT INTO passenger VALUES (6482517, 'Shelly', 'Valenzuela', '84804 Rodriguez Forest
Michaelport, PR 25105', 343416, 53, TRUE, 'platinum');
INSERT INTO passenger VALUES (4011118, 'Robert', 'Schaefer', '602 Tonya Glens
Amystad, MP 77224', 493067, 82, TRUE, 'silver');
INSERT INTO passenger VALUES (4388664, 'Jill', 'Ortega', '87645 Perkins Fords
Dawnchester, AL 09232', 452425, 58, TRUE, 'basic');
INSERT INTO passenger VALUES (6428559, 'Brian', 'Bell', '82525 Patricia Mountains Suite 889
East Courtneychester, ND 28203', 358103, 19, TRUE, 'silver');
INSERT INTO passenger VALUES (9715012, 'Maria', 'Coleman', '1231 Phillips Plaza
East Daniel, IL 60687', 357981, 68, FALSE, 'gold');
INSERT INTO passenger VALUES (6689162, 'Terrance', 'Marshall', '074 Martinez Junction Apt. 718
Lake Omarfurt, NJ 16059', 427487, 39, FALSE, 'platinum');
INSERT INTO passenger VALUES (9946765, 'Jill', 'Brown', '224 Garcia Curve
Levytown, MI 01225', 276213, 47, TRUE, 'silver');
INSERT INTO passenger VALUES (3080030, 'Aaron', 'Curtis', '5099 Matthews Inlet
Lake Brittanyburgh, AR 64071', 145168, 39, TRUE, 'silver');
INSERT INTO passenger VALUES (3119119, 'Joseph', 'Heath', '626 Stanton Fall Apt. 755
North Vickieburgh, SC 50830', 357981, 31, FALSE, 'basic');
INSERT INTO passenger VALUES (5350158, 'Christina', 'Powell', '5473 Amber Plains
Smithbury, VI 61821', 473497, 51, FALSE, 'platinum');
INSERT INTO passenger VALUES (2511352, 'Melanie', 'Rowe', '9126 Foley Brooks
South Amy, HI 86694', 352716, 46, TRUE, 'platinum');
INSERT INTO passenger VALUES (2259507, 'Nathan', 'Rivas', '88683 Heidi Knoll
Heatherbury, VI 34519', 230474, 70, FALSE, 'silver');
INSERT INTO passenger VALUES (2360481, 'Stephanie', 'Hernandez', '21669 Michael Roads Apt. 520
Bradyfurt, GU 85649', 473497, 62, FALSE, 'basic');
INSERT INTO passenger VALUES (6115526, 'John', 'Gibson', '93728 Patricia Skyway Suite 413
East Erika, CO 79237', 493067, 57, FALSE, 'basic');
INSERT INTO passenger VALUES (4092265, 'Diana', 'Perry', '8233 Michelle Creek Suite 344
West Aaronhaven, WY 09285', 276213, 63, FALSE, 'gold');
INSERT INTO passenger VALUES (1798863, 'Natalie', 'Waller', '273 Austin Row Suite 339
Rayborough, ND 24749', 357981, 66, TRUE, 'platinum');
INSERT INTO passenger VALUES (1870775, 'Jessica', 'Lowery', '25814 Wallace Falls
South Ronaldberg, RI 30262', 358103, 40, FALSE, 'silver');
INSERT INTO passenger VALUES (1655132, 'Jessica', 'Griffith', '4874 Michael Drive
Gabriellatown, MP 40323', 343416, 76, FALSE, 'platinum');
INSERT INTO passenger VALUES (8587478, 'Kayla', 'Myers', '2778 Marie Cliffs
Leemouth, TX 59196', 473497, 26, TRUE, 'gold');
INSERT INTO passenger VALUES (7908643, 'Nicole', 'Dyer', '5241 Wright Inlet
Rosemouth, CT 49722', 495379, 48, FALSE, 'basic');
INSERT INTO passenger VALUES (3851170, 'Rebecca', 'Sullivan', '063 Manuel Mission Suite 205
Port Sandra, PA 60559', 427487, 49, TRUE, 'platinum');
INSERT INTO passenger VALUES (3907283, 'Samantha', 'Cooper', '147 Cox Groves
Morenoview, GA 91721', 276213, 24, FALSE, 'silver');
INSERT INTO passenger VALUES (3443254, 'Jennifer', 'Rhodes', 'PSC 6766, Box 5733
APO AP 01629', 357981, 36, FALSE, 'silver');
INSERT INTO passenger VALUES (4557560, 'Rita', 'Morse', '5790 Benjamin Plain
West Peterborough, OH 42128', 495379, 13, TRUE, 'gold');
INSERT INTO passenger VALUES (7705522, 'James', 'Ayala', '79358 Paula Tunnel
New Codymouth, AZ 11336', 276213, 35, TRUE, 'silver');
INSERT INTO passenger VALUES (7475677, 'Ann', 'Miller', '85973 Robin Union
East David, GA 82508', 352716, 27, FALSE, 'gold');
INSERT INTO passenger VALUES (8485318, 'Sherry', 'Morales', 'USNV Butler
FPO AE 40693', 352716, 14, FALSE, 'basic');
INSERT INTO passenger VALUES (2720088, 'Michael', 'Anderson', '4491 Matthew Forge
Aaronchester, VI 01932', 230474, 40, TRUE, 'basic');
INSERT INTO passenger VALUES (4506027, 'Barry', 'Young', '07983 Reynolds Pass
Pachecofurt, NY 03380', 392094, 61, FALSE, 'platinum');
INSERT INTO passenger VALUES (1734800, 'Darren', 'Obrien', '91924 Terry Dale
New Heather, TX 56346', 276213, 70, FALSE, 'basic');
INSERT INTO passenger VALUES (6398810, 'Justin', 'Wood', '150 Gerald Via
Stephensonland, DC 68804', 357981, 81, TRUE, 'basic');
INSERT INTO passenger VALUES (9750938, 'Summer', 'Brown', '546 Thompson Crossing Apt. 563
Travisville, WV 86139', 145168, 53, TRUE, 'gold');
INSERT INTO passenger VALUES (2889536, 'Jeremy', 'Flores', '530 Rose Expressway Suite 351
Andersonton, PW 94015', 145168, 32, FALSE, 'basic');
INSERT INTO passenger VALUES (1261444, 'Caitlin', 'Martin', '820 Helen Cove Suite 734
Woodberg, OH 94232', 127440, 81, FALSE, 'platinum');
INSERT INTO passenger VALUES (1092588, 'Kelsey', 'Meadows', '4528 Sara Plain Apt. 420
Saraport, MA 42929', 352716, 73, TRUE, 'platinum');
INSERT INTO passenger VALUES (8143345, 'Roger', 'Bush', '121 Dennis Brooks
Rodriguezview, AZ 49488', 145168, 50, TRUE, 'platinum');
INSERT INTO passenger VALUES (2557574, 'Ashley', 'Smith', '099 Vaughan Garden
Riosfort, WV 10689', 495379, 62, FALSE, 'silver');
INSERT INTO passenger VALUES (4258582, 'Andrea', 'Clark', '699 Zachary Locks Suite 086
Emilyberg, KS 68427', 127440, 70, TRUE, 'silver');
INSERT INTO passenger VALUES (1813456, 'Annette', 'Andrews', '536 Michelle Extension
Port Bettyville, NE 37051', 392094, 61, TRUE, 'platinum');
INSERT INTO passenger VALUES (3520175, 'Keith', 'Rodgers', '598 Karen Fall Suite 231
Port Christinamouth, CA 76530', 392094, 13, TRUE, 'basic');
INSERT INTO passenger VALUES (6945275, 'Judy', 'Owens', '91019 Johnson Lane
Lake Regina, MT 85022', 357981, 70, TRUE, 'silver');
INSERT INTO passenger VALUES (8809355, 'Jessica', 'Arnold', '055 Andrew Plains
North Matthew, AK 88620', 357981, 48, FALSE, 'basic');
INSERT INTO passenger VALUES (3869735, 'Whitney', 'Sims', '06813 Lance Route Suite 417
New Michelleport, RI 58708', 145168, 70, TRUE, 'gold');
INSERT INTO passenger VALUES (2073702, 'Kayla', 'Wilcox', '592 Aaron Squares Apt. 000
Kanestad, MA 86994', 276213, 59, TRUE, 'platinum');
INSERT INTO passenger VALUES (7802779, 'Anthony', 'Taylor', '50562 Mary Pass
North Dianaland, NM 53190', 343416, 89, TRUE, 'basic');
INSERT INTO passenger VALUES (9529225, 'Richard', 'Gilbert', '749 Smith Skyway Suite 608
New Carolyntown, FM 80412', 230474, 62, FALSE, 'gold');
INSERT INTO passenger VALUES (8666395, 'Matthew', 'Gonzalez', '026 Anderson Orchard
East Margaret, LA 96269', 495379, 61, TRUE, 'gold');
INSERT INTO passenger VALUES (7690728, 'Stanley', 'Patton', '89042 Michael Row
New Whitney, OR 86029', 493067, 48, TRUE, 'silver');
INSERT INTO passenger VALUES (6496439, 'Jonathon', 'Gonzalez', '48639 Bell Isle
Robinmouth, KY 94320', 276213, 38, TRUE, 'platinum');
INSERT INTO passenger VALUES (4479365, 'Elizabeth', 'Baker', '5654 Hunter Dam
Robertborough, NJ 97197', 473497, 27, TRUE, 'platinum');
INSERT INTO passenger VALUES (7088291, 'Cynthia', 'Jennings', '3919 Sandoval Course
Lake Susanstad, AS 80795', 452425, 68, TRUE, 'silver');
INSERT INTO passenger VALUES (3579945, 'Robin', 'Harper', '47478 Anthony Ferry
Ashleechester, CA 47381', 427487, 57, FALSE, 'platinum');
INSERT INTO passenger VALUES (4390606, 'John', 'Clark', '31718 Thomas Roads Apt. 169
Escobartown, WI 68078', 495379, 22, TRUE, 'gold');
INSERT INTO passenger VALUES (5216184, 'Thomas', 'George', '0622 Campbell Crest Suite 857
Sandrastad, FM 65732', 358103, 51, FALSE, 'gold');
INSERT INTO passenger VALUES (9649823, 'Patricia', 'Rowe', '4675 David View
Joshuachester, HI 77679', 427487, 74, TRUE, 'platinum');
INSERT INTO passenger VALUES (1472261, 'Nathan', 'Davis', '912 Brown Ford Apt. 854
Stevenchester, PA 83877', 452425, 72, TRUE, 'basic');
INSERT INTO passenger VALUES (9818865, 'Alexa', 'Gallagher', '652 Deborah Plain
South Amandamouth, GU 41403', 276213, 52, TRUE, 'silver');
INSERT INTO passenger VALUES (7043484, 'Ashley', 'Miller', '7034 David Vista
Elizabethmouth, GA 57704', 392094, 47, TRUE, 'basic');
INSERT INTO passenger VALUES (1746376, 'Stacey', 'Jacobs', '531 Thomas Rest Apt. 060
Lake Ashleeport, HI 85630', 276213, 70, FALSE, 'gold');
INSERT INTO passenger VALUES (4681603, 'David', 'Ortega', 'Unit 3948 Box 6504
DPO AE 20915', 493067, 28, FALSE, 'basic');
INSERT INTO passenger VALUES (1849475, 'Amanda', 'Williams', '309 Mark Mountain
Carrollside, VT 26334', 352716, 62, TRUE, 'basic');
INSERT INTO passenger VALUES (4477619, 'Brian', 'Hawkins', '86190 Patricia Falls
West Sue, MS 41690', 427487, 12, TRUE, 'silver');
INSERT INTO passenger VALUES (7255841, 'Ashley', 'Morgan', '9646 Vasquez Hills Suite 661
Copelandfurt, UT 60133', 127440, 85, FALSE, 'silver');
INSERT INTO passenger VALUES (9234874, 'Sara', 'Davis', '35801 Cathy Causeway Suite 087
West Kerri, AR 65168', 427487, 26, TRUE, 'gold');
INSERT INTO passenger VALUES (3421166, 'Jessica', 'Kim', '079 Melissa Mall
Robinsonland, AL 85666', 493067, 33, TRUE, 'silver');
INSERT INTO passenger VALUES (4130780, 'Michael', 'Valentine', '7747 John Divide Suite 640
New Melindaland, ID 65522', 473497, 59, TRUE, 'platinum');
INSERT INTO passenger VALUES (7319987, 'Kayla', 'Foster', '734 Cassandra Cliff
Mooreview, PW 32527', 357981, 60, TRUE, 'gold');
INSERT INTO passenger VALUES (9849862, 'April', 'Curtis', '6556 Strong Walks Suite 971
Port Saratown, NM 60458', 392094, 90, TRUE, 'silver');
INSERT INTO passenger VALUES (5987165, 'Mark', 'Miller', '0238 Lauren Estates
Parkerfort, OR 12445', 357981, 29, FALSE, 'platinum');
INSERT INTO passenger VALUES (8576605, 'Aaron', 'Wright', '6708 Thompson Canyon Suite 171
Olsenview, AR 21089', 357981, 29, FALSE, 'gold');
INSERT INTO passenger VALUES (7623746, 'Charles', 'Clark', '4993 Rogers Ramp Apt. 328
Robertport, VA 61202', 358103, 40, TRUE, 'gold');
INSERT INTO passenger VALUES (8426688, 'Colleen', 'Moore', '227 Davis Mount Apt. 827
Melissastad, WV 25719', 452425, 84, TRUE, 'platinum');
INSERT INTO passenger VALUES (1174943, 'Wyatt', 'Barr', 'Unit 3508 Box 9078
DPO AP 45625', 427487, 32, FALSE, 'silver');
INSERT INTO passenger VALUES (9615190, 'Edwin', 'Carrillo', '2630 Chung Burgs
Garciaville, MH 13873', 358103, 57, TRUE, 'silver');
INSERT INTO passenger VALUES (7633478, 'Lisa', 'Nelson', 'PSC 4336, Box 2475
APO AP 15957', 473497, 55, FALSE, 'basic');
INSERT INTO passenger VALUES (2782519, 'Edward', 'Mcclure', '72720 James Route
Thomasville, HI 32847', 357981, 84, TRUE, 'basic');
INSERT INTO passenger VALUES (1061752, 'Susan', 'Christensen', '11101 Anderson Knoll Apt. 241
New Robertberg, KY 23117', 452425, 88, TRUE, 'basic');
INSERT INTO passenger VALUES (4543958, 'Jerry', 'Frazier', '533 Karen Highway
Reidtown, AL 57053', 357981, 30, FALSE, 'basic');
INSERT INTO passenger VALUES (2711973, 'Tammy', 'Craig', 'PSC 8849, Box 7392
APO AP 19980', 145168, 12, FALSE, 'platinum');
INSERT INTO passenger VALUES (8065018, 'Rebecca', 'Young', '965 Martinez Alley
Lake Stephanie, NH 62003', 493067, 83, TRUE, 'silver');
INSERT INTO passenger VALUES (7953981, 'Michelle', 'Wang', '63102 Amy Rue Suite 490
Saraside, MH 97781', 493067, 83, TRUE, 'silver');
INSERT INTO passenger VALUES (3239943, 'Sharon', 'Sampson', '0489 Moreno Divide Suite 961
Scottfurt, OH 91054', 343416, 31, TRUE, 'basic');
INSERT INTO passenger VALUES (6060689, 'Rachel', 'Joseph', '5501 Villanueva Course
West Ashleymouth, NH 57524', 358103, 78, TRUE, 'silver');
INSERT INTO passenger VALUES (6679073, 'Veronica', 'Pierce', '3253 Delacruz Island Apt. 866
Camerontown, NH 13763', 357981, 64, TRUE, 'silver');
INSERT INTO passenger VALUES (4808931, 'Elizabeth', 'Shelton', '27713 Jones Wells Apt. 645
North Gabriel, AK 03420', 127440, 47, TRUE, 'silver');
INSERT INTO passenger VALUES (1105403, 'Melissa', 'Vincent', '03440 Freeman Lake
Jefferychester, NJ 38472', 276213, 88, FALSE, 'basic');
INSERT INTO passenger VALUES (1791136, 'Shannon', 'Johnson', '6627 Richardson Freeway Suite 000
Lake Thomas, VI 73852', 127440, 75, FALSE, 'basic');
INSERT INTO passenger VALUES (4162982, 'Leah', 'Johnson', '2937 Julia Mountains
New Yvonnehaven, VI 21067', 392094, 85, FALSE, 'basic');
INSERT INTO passenger VALUES (7280935, 'Stacy', 'Torres', '6802 Johnson Shoal
Cookburgh, MO 63550', 127440, 45, TRUE, 'basic');
INSERT INTO passenger VALUES (5340565, 'Michael', 'Moore', 'PSC 3379, Box 0671
APO AA 16491', 276213, 90, FALSE, 'gold');
INSERT INTO passenger VALUES (9556164, 'Larry', 'Santos', '4330 Flores Avenue Suite 485
Francisbury, MH 72990', 276213, 32, TRUE, 'platinum');
INSERT INTO passenger VALUES (2759085, 'Phyllis', 'Jackson', '4586 Dawn Haven
Jackshire, VA 51042', 358103, 36, FALSE, 'gold');
INSERT INTO passenger VALUES (3529196, 'Travis', 'Yang', 'PSC 1113, Box 6799
APO AE 42832', 352716, 17, FALSE, 'platinum');
INSERT INTO passenger VALUES (6223734, 'Shannon', 'Hernandez', '302 Pennington Drive
Theresamouth, HI 69525', 358103, 15, TRUE, 'gold');
INSERT INTO passenger VALUES (2968756, 'Nicholas', 'Oliver', '3513 Adrian Square
Welchfort, CO 71865', 127440, 89, TRUE, 'basic');
INSERT INTO passenger VALUES (3935896, 'Mary', 'Stephens', '25413 Meadows Brook Suite 021
West Brendaberg, VA 56638', 392094, 32, TRUE, 'basic');
INSERT INTO passenger VALUES (2667899, 'Rachel', 'Townsend', 'PSC 7403, Box 7303
APO AA 62181', 392094, 78, TRUE, 'gold');
INSERT INTO passenger VALUES (3953958, 'John', 'Crawford', '2914 Rebecca Overpass Suite 071
North Lorishire, DE 15514', 357981, 12, TRUE, 'silver');
INSERT INTO passenger VALUES (3622420, 'Micheal', 'Page', '2044 Morgan Junctions Suite 686
West Danielleview, AZ 18386', 358103, 18, TRUE, 'basic');
INSERT INTO passenger VALUES (6783294, 'Maria', 'Smith', '753 Christopher Trail Apt. 891
Smithfort, TX 19661', 358103, 64, FALSE, 'platinum');
INSERT INTO passenger VALUES (6263270, 'Bradley', 'Hutchinson', '1189 Porter Oval Apt. 632
Patriciatown, PR 54179', 343416, 48, FALSE, 'silver');
INSERT INTO passenger VALUES (9581977, 'Andrew', 'Morales', '788 Wilson Forks
Lyonsstad, OH 83541', 493067, 28, FALSE, 'basic');
INSERT INTO passenger VALUES (1837321, 'Michael', 'Marshall', '9817 Martinez Dam
Garnerstad, IN 94258', 392094, 14, FALSE, 'gold');
INSERT INTO passenger VALUES (2560265, 'Jeremy', 'Dunn', 'Unit 7134 Box 1234
DPO AE 39357', 473497, 65, TRUE, 'basic');
INSERT INTO passenger VALUES (9811727, 'Amber', 'Randall', 'Unit 1903 Box 2876
DPO AA 83493', 392094, 19, FALSE, 'gold');
INSERT INTO passenger VALUES (6042665, 'Theresa', 'Jones', '73521 Claudia Point
Lauraside, AR 15022', 493067, 84, FALSE, 'platinum');
INSERT INTO passenger VALUES (4575301, 'Robert', 'Williamson', '657 Andrea Junctions Suite 359
Blackbury, AL 58391', 452425, 77, TRUE, 'basic');
INSERT INTO passenger VALUES (8451341, 'James', 'Park', '7924 Gonzalez Way
Christopherside, AL 12382', 493067, 86, TRUE, 'gold');
INSERT INTO passenger VALUES (1844360, 'Kimberly', 'Stanton', '2652 Amber Orchard
West Shirley, PW 32163', 276213, 72, TRUE, 'silver');
INSERT INTO passenger VALUES (5646952, 'Amanda', 'Romero', '883 Kelly Glens Suite 036
Williamside, WI 17772', 358103, 44, FALSE, 'basic');

-- =========== skymill.flight_instances (generic) ==========

DROP TABLE IF EXISTS flight_instances;

CREATE TABLE flight_instances (
  id INT NOT NULL,
  aircraft_id INT NOT NULL,
  segment_id INT NOT NULL,
  departure_date DATE NOT NULL,
  arrival_date DATE NOT NULL
);

INSERT INTO flight_instances VALUES (6732867, 59581, 353594, '2026-03-31', '2026-05-08');
INSERT INTO flight_instances VALUES (4463541, 96081, 110317, '2026-01-21', '2026-05-05');
INSERT INTO flight_instances VALUES (6057991, 96081, 432580, '2026-02-01', '2026-03-06');
INSERT INTO flight_instances VALUES (4544210, 49667, 261127, '2026-03-04', '2026-02-09');
INSERT INTO flight_instances VALUES (9023405, 64344, 404382, '2026-03-20', '2026-02-14');
INSERT INTO flight_instances VALUES (9614378, 37053, 432580, '2026-03-03', '2026-02-18');
INSERT INTO flight_instances VALUES (4080944, 20267, 130419, '2026-03-12', '2026-04-18');
INSERT INTO flight_instances VALUES (1800962, 86672, 460513, '2026-02-13', '2026-04-19');
INSERT INTO flight_instances VALUES (6841871, 68095, 444608, '2026-03-13', '2026-03-28');
INSERT INTO flight_instances VALUES (5566072, 65224, 130419, '2026-04-22', '2026-02-27');
INSERT INTO flight_instances VALUES (2683985, 66041, 305468, '2026-02-02', '2026-02-24');
INSERT INTO flight_instances VALUES (5701348, 30529, 125554, '2026-03-17', '2026-03-17');
INSERT INTO flight_instances VALUES (1480900, 96081, 219356, '2026-01-01', '2026-04-15');
INSERT INTO flight_instances VALUES (4405032, 49731, 365026, '2026-04-24', '2026-02-04');
INSERT INTO flight_instances VALUES (4662015, 20267, 339381, '2026-04-25', '2026-03-22');
INSERT INTO flight_instances VALUES (4417918, 69218, 145351, '2026-03-31', '2026-04-03');
INSERT INTO flight_instances VALUES (5719648, 68095, 113226, '2026-03-26', '2026-04-12');
INSERT INTO flight_instances VALUES (6187861, 44521, 113226, '2026-01-11', '2026-02-20');
INSERT INTO flight_instances VALUES (9927298, 78406, 113226, '2026-03-11', '2026-01-13');
INSERT INTO flight_instances VALUES (2070779, 92596, 305468, '2026-03-05', '2026-03-23');
INSERT INTO flight_instances VALUES (7979074, 68095, 325644, '2026-01-19', '2026-03-28');
INSERT INTO flight_instances VALUES (1338127, 69218, 404382, '2026-04-10', '2026-01-08');
INSERT INTO flight_instances VALUES (6657894, 11344, 417018, '2026-02-06', '2026-05-10');
INSERT INTO flight_instances VALUES (2577671, 44521, 367379, '2026-04-07', '2026-03-19');
INSERT INTO flight_instances VALUES (4064269, 92596, 185831, '2026-02-13', '2026-01-31');
INSERT INTO flight_instances VALUES (2537781, 11344, 110317, '2026-01-23', '2026-03-08');
INSERT INTO flight_instances VALUES (2665930, 95135, 498609, '2026-05-06', '2026-04-03');
INSERT INTO flight_instances VALUES (1908211, 95135, 340668, '2026-01-05', '2026-02-23');
INSERT INTO flight_instances VALUES (3247135, 47927, 318809, '2026-01-24', '2026-04-09');
INSERT INTO flight_instances VALUES (2804613, 96390, 179541, '2026-01-19', '2026-04-14');
INSERT INTO flight_instances VALUES (7846781, 37053, 324827, '2026-02-27', '2026-01-09');
INSERT INTO flight_instances VALUES (8102376, 49667, 261127, '2026-02-28', '2026-03-29');
INSERT INTO flight_instances VALUES (9664318, 30529, 188513, '2026-04-06', '2026-04-30');
INSERT INTO flight_instances VALUES (9057125, 24728, 125554, '2026-02-10', '2026-01-17');
INSERT INTO flight_instances VALUES (2519517, 60394, 444608, '2026-03-12', '2026-01-07');
INSERT INTO flight_instances VALUES (9798827, 80778, 202420, '2026-05-04', '2026-03-03');
INSERT INTO flight_instances VALUES (7839828, 44521, 484082, '2026-03-19', '2026-05-06');
INSERT INTO flight_instances VALUES (8145311, 59581, 340668, '2026-03-11', '2026-01-29');
INSERT INTO flight_instances VALUES (4557762, 59581, 365026, '2026-01-10', '2026-04-18');
INSERT INTO flight_instances VALUES (2175244, 78406, 305468, '2026-03-05', '2026-05-06');
INSERT INTO flight_instances VALUES (9177031, 46729, 340668, '2026-03-20', '2026-04-23');
INSERT INTO flight_instances VALUES (6610424, 20267, 498609, '2026-03-28', '2026-03-31');
INSERT INTO flight_instances VALUES (9839793, 95135, 119270, '2026-05-04', '2026-02-24');
INSERT INTO flight_instances VALUES (6146745, 44521, 100240, '2026-04-10', '2026-05-09');
INSERT INTO flight_instances VALUES (4940628, 79291, 186745, '2026-03-03', '2026-02-09');
INSERT INTO flight_instances VALUES (3993352, 30529, 350523, '2026-04-22', '2026-01-28');
INSERT INTO flight_instances VALUES (5210727, 48807, 343677, '2026-03-19', '2026-03-08');
INSERT INTO flight_instances VALUES (7864800, 69218, 110317, '2026-01-05', '2026-04-07');
INSERT INTO flight_instances VALUES (7922384, 71314, 382819, '2026-03-07', '2026-03-04');
INSERT INTO flight_instances VALUES (2177463, 69218, 459504, '2026-02-20', '2026-03-25');
INSERT INTO flight_instances VALUES (4985078, 95135, 110317, '2026-03-26', '2026-05-07');
INSERT INTO flight_instances VALUES (1724393, 49731, 367379, '2026-04-11', '2026-01-01');
INSERT INTO flight_instances VALUES (5092733, 66041, 261127, '2026-03-05', '2026-04-24');
INSERT INTO flight_instances VALUES (5962059, 80778, 467308, '2026-03-24', '2026-01-19');
INSERT INTO flight_instances VALUES (9045426, 68095, 202420, '2026-02-20', '2026-03-07');
INSERT INTO flight_instances VALUES (6948465, 71314, 423877, '2026-03-31', '2026-02-07');
INSERT INTO flight_instances VALUES (2501189, 30529, 311623, '2026-01-17', '2026-01-14');
INSERT INTO flight_instances VALUES (1106487, 37053, 113226, '2026-02-27', '2026-04-15');
INSERT INTO flight_instances VALUES (5288400, 46729, 150481, '2026-05-10', '2026-03-11');
INSERT INTO flight_instances VALUES (4931370, 64344, 353594, '2026-02-27', '2026-03-02');
INSERT INTO flight_instances VALUES (7616997, 24728, 498609, '2026-03-10', '2026-02-12');
INSERT INTO flight_instances VALUES (1774016, 30529, 170535, '2026-03-13', '2026-03-03');
INSERT INTO flight_instances VALUES (4923882, 65224, 444608, '2026-02-13', '2026-03-28');
INSERT INTO flight_instances VALUES (8503884, 19359, 170535, '2026-04-02', '2026-01-29');
INSERT INTO flight_instances VALUES (5262558, 46729, 467308, '2026-03-15', '2026-01-12');
INSERT INTO flight_instances VALUES (9276785, 47927, 318809, '2026-02-08', '2026-04-21');
INSERT INTO flight_instances VALUES (1419873, 95135, 125554, '2026-04-07', '2026-01-04');
INSERT INTO flight_instances VALUES (3472515, 69218, 311623, '2026-01-09', '2026-03-19');
INSERT INTO flight_instances VALUES (9215231, 86672, 430984, '2026-01-03', '2026-01-30');
INSERT INTO flight_instances VALUES (4581898, 47927, 145351, '2026-04-10', '2026-02-01');
INSERT INTO flight_instances VALUES (7320012, 86672, 488500, '2026-03-15', '2026-01-17');
INSERT INTO flight_instances VALUES (8461888, 48807, 444608, '2026-03-12', '2026-02-12');
INSERT INTO flight_instances VALUES (5598455, 71314, 103317, '2026-03-21', '2026-05-09');
INSERT INTO flight_instances VALUES (4678799, 59581, 150481, '2026-04-15', '2026-02-17');
INSERT INTO flight_instances VALUES (5266389, 47927, 350523, '2026-04-01', '2026-02-16');
INSERT INTO flight_instances VALUES (9464768, 96081, 100240, '2026-03-31', '2026-03-08');
INSERT INTO flight_instances VALUES (4643205, 49731, 459504, '2026-01-15', '2026-04-16');
INSERT INTO flight_instances VALUES (9582773, 37053, 179541, '2026-01-03', '2026-02-24');
INSERT INTO flight_instances VALUES (2307845, 19359, 219356, '2026-03-04', '2026-03-02');
INSERT INTO flight_instances VALUES (4042135, 95135, 459504, '2026-03-26', '2026-04-20');
INSERT INTO flight_instances VALUES (6389458, 20267, 488500, '2026-04-29', '2026-04-13');
INSERT INTO flight_instances VALUES (4593725, 69218, 430984, '2026-04-01', '2026-02-26');
INSERT INTO flight_instances VALUES (9658154, 60394, 404382, '2026-02-10', '2026-04-10');
INSERT INTO flight_instances VALUES (1348371, 78406, 188513, '2026-01-25', '2026-03-24');
INSERT INTO flight_instances VALUES (7810338, 65224, 367379, '2026-01-09', '2026-04-01');
INSERT INTO flight_instances VALUES (3495038, 96390, 460513, '2026-04-06', '2026-04-25');
INSERT INTO flight_instances VALUES (6013334, 60394, 414787, '2026-03-16', '2026-03-17');
INSERT INTO flight_instances VALUES (7790392, 46729, 130438, '2026-01-12', '2026-04-03');
INSERT INTO flight_instances VALUES (5239802, 49731, 130438, '2026-01-11', '2026-04-26');
INSERT INTO flight_instances VALUES (5022096, 78406, 100240, '2026-05-07', '2026-05-03');
INSERT INTO flight_instances VALUES (4815594, 48807, 350523, '2026-04-14', '2026-01-23');
INSERT INTO flight_instances VALUES (4326064, 78406, 459504, '2026-02-08', '2026-04-29');
INSERT INTO flight_instances VALUES (6506327, 48807, 185831, '2026-02-18', '2026-02-13');
INSERT INTO flight_instances VALUES (2679710, 65224, 170535, '2026-01-20', '2026-02-04');
INSERT INTO flight_instances VALUES (5721475, 79291, 110317, '2026-01-17', '2026-04-28');
INSERT INTO flight_instances VALUES (7903500, 49731, 305468, '2026-03-01', '2026-05-04');
INSERT INTO flight_instances VALUES (5967392, 47927, 100240, '2026-02-28', '2026-01-21');
INSERT INTO flight_instances VALUES (7711156, 65224, 404382, '2026-04-13', '2026-02-09');
INSERT INTO flight_instances VALUES (2253299, 64344, 325644, '2026-04-16', '2026-01-18');
INSERT INTO flight_instances VALUES (4236498, 11344, 353594, '2026-01-21', '2026-04-17');
INSERT INTO flight_instances VALUES (7821479, 64344, 353594, '2026-01-06', '2026-04-20');
INSERT INTO flight_instances VALUES (8017605, 95135, 179541, '2026-02-11', '2026-02-27');
INSERT INTO flight_instances VALUES (9289604, 24728, 186745, '2026-01-19', '2026-03-15');
INSERT INTO flight_instances VALUES (4914056, 49731, 363085, '2026-03-19', '2026-01-14');
INSERT INTO flight_instances VALUES (3892467, 46729, 404382, '2026-01-20', '2026-02-13');
INSERT INTO flight_instances VALUES (8352518, 24728, 185831, '2026-01-03', '2026-02-08');
INSERT INTO flight_instances VALUES (2729267, 30529, 186745, '2026-01-19', '2026-05-09');
INSERT INTO flight_instances VALUES (5195112, 92596, 145351, '2026-05-05', '2026-01-11');
INSERT INTO flight_instances VALUES (4721292, 46729, 110317, '2026-02-26', '2026-01-12');
INSERT INTO flight_instances VALUES (6407203, 69218, 325644, '2026-05-05', '2026-05-09');
INSERT INTO flight_instances VALUES (4831912, 48807, 339995, '2026-01-23', '2026-04-02');
INSERT INTO flight_instances VALUES (7369733, 59581, 382819, '2026-05-05', '2026-03-13');
INSERT INTO flight_instances VALUES (3410120, 96390, 113226, '2026-03-03', '2026-05-06');
INSERT INTO flight_instances VALUES (3352197, 69218, 460513, '2026-03-03', '2026-01-20');
INSERT INTO flight_instances VALUES (1884211, 71314, 183138, '2026-03-10', '2026-05-12');
INSERT INTO flight_instances VALUES (8076478, 71314, 387425, '2026-01-30', '2026-03-27');
INSERT INTO flight_instances VALUES (2857093, 11344, 339381, '2026-03-07', '2026-03-13');
INSERT INTO flight_instances VALUES (2836301, 48807, 100240, '2026-05-05', '2026-04-16');
INSERT INTO flight_instances VALUES (1793796, 71314, 339995, '2026-01-22', '2026-01-25');
INSERT INTO flight_instances VALUES (9175387, 11344, 130419, '2026-01-19', '2026-05-02');
INSERT INTO flight_instances VALUES (5169227, 86672, 236115, '2026-03-27', '2026-05-08');
INSERT INTO flight_instances VALUES (4159813, 80778, 367379, '2026-03-29', '2026-01-04');
INSERT INTO flight_instances VALUES (6815575, 49667, 365026, '2026-03-17', '2026-03-05');
INSERT INTO flight_instances VALUES (8487661, 46729, 343677, '2026-01-10', '2026-05-03');
INSERT INTO flight_instances VALUES (4321051, 68095, 110317, '2026-04-17', '2026-01-21');
INSERT INTO flight_instances VALUES (9773147, 71314, 185831, '2026-03-14', '2026-03-23');
INSERT INTO flight_instances VALUES (9619600, 92596, 125554, '2026-01-22', '2026-03-30');
INSERT INTO flight_instances VALUES (8126573, 60394, 343677, '2026-03-25', '2026-02-05');
INSERT INTO flight_instances VALUES (1983921, 11344, 236115, '2026-01-27', '2026-03-26');
INSERT INTO flight_instances VALUES (7647528, 60394, 459504, '2026-05-12', '2026-01-11');
INSERT INTO flight_instances VALUES (7213409, 60394, 467467, '2026-02-19', '2026-04-10');
INSERT INTO flight_instances VALUES (4651353, 19359, 172266, '2026-01-18', '2026-01-11');
INSERT INTO flight_instances VALUES (6828554, 80778, 130438, '2026-05-07', '2026-01-16');
INSERT INTO flight_instances VALUES (9262470, 24728, 339381, '2026-01-06', '2026-03-11');
INSERT INTO flight_instances VALUES (9810917, 49667, 382819, '2026-03-17', '2026-03-01');
INSERT INTO flight_instances VALUES (1986101, 71314, 185831, '2026-01-07', '2026-04-19');
INSERT INTO flight_instances VALUES (1965467, 71314, 261127, '2026-04-03', '2026-04-01');
INSERT INTO flight_instances VALUES (2682013, 46729, 460513, '2026-04-19', '2026-03-02');
INSERT INTO flight_instances VALUES (7761019, 60394, 340668, '2026-05-11', '2026-02-18');
INSERT INTO flight_instances VALUES (5788038, 30529, 382819, '2026-01-16', '2026-01-28');
INSERT INTO flight_instances VALUES (4223990, 20267, 363085, '2026-02-10', '2026-03-15');
INSERT INTO flight_instances VALUES (5690892, 20267, 329595, '2026-01-09', '2026-03-27');
INSERT INTO flight_instances VALUES (3472228, 48807, 467308, '2026-03-29', '2026-05-07');
INSERT INTO flight_instances VALUES (1198790, 37053, 236115, '2026-02-16', '2026-01-17');
INSERT INTO flight_instances VALUES (8850428, 95135, 330635, '2026-02-24', '2026-03-14');
INSERT INTO flight_instances VALUES (8481787, 69218, 100240, '2026-02-21', '2026-04-01');
INSERT INTO flight_instances VALUES (1111646, 71314, 423877, '2026-02-04', '2026-04-15');
INSERT INTO flight_instances VALUES (8640613, 96390, 113226, '2026-04-11', '2026-01-11');
INSERT INTO flight_instances VALUES (3745191, 30529, 103317, '2026-01-06', '2026-01-19');
INSERT INTO flight_instances VALUES (2650238, 71314, 350523, '2026-03-06', '2026-02-19');
INSERT INTO flight_instances VALUES (9972100, 78406, 329595, '2026-04-09', '2026-02-04');
INSERT INTO flight_instances VALUES (3855300, 78406, 318809, '2026-04-23', '2026-04-03');
INSERT INTO flight_instances VALUES (8785975, 59581, 358778, '2026-03-18', '2026-05-10');
INSERT INTO flight_instances VALUES (2675265, 78406, 100240, '2026-01-13', '2026-02-01');
INSERT INTO flight_instances VALUES (7354518, 95135, 459504, '2026-04-01', '2026-05-04');
INSERT INTO flight_instances VALUES (9879425, 11344, 459504, '2026-04-02', '2026-02-20');
INSERT INTO flight_instances VALUES (6631303, 48807, 365026, '2026-03-09', '2026-01-03');
INSERT INTO flight_instances VALUES (8198480, 96081, 145351, '2026-03-19', '2026-04-10');
INSERT INTO flight_instances VALUES (6687508, 79291, 367379, '2026-04-11', '2026-05-07');
INSERT INTO flight_instances VALUES (9225913, 68095, 432580, '2026-02-15', '2026-03-24');
INSERT INTO flight_instances VALUES (8018195, 11344, 343677, '2026-02-08', '2026-04-24');
INSERT INTO flight_instances VALUES (5347206, 47927, 305468, '2026-02-22', '2026-03-13');
INSERT INTO flight_instances VALUES (1107508, 46729, 339381, '2026-04-17', '2026-01-30');
INSERT INTO flight_instances VALUES (8339797, 11344, 367379, '2026-03-03', '2026-04-10');
INSERT INTO flight_instances VALUES (3299236, 95135, 130438, '2026-03-19', '2026-03-23');
INSERT INTO flight_instances VALUES (9932152, 47927, 311623, '2026-01-27', '2026-04-14');
INSERT INTO flight_instances VALUES (5451806, 47927, 353594, '2026-05-04', '2026-03-31');
INSERT INTO flight_instances VALUES (4612944, 78406, 339381, '2026-02-17', '2026-01-26');
INSERT INTO flight_instances VALUES (3230493, 11344, 460513, '2026-04-09', '2026-04-23');
INSERT INTO flight_instances VALUES (8209304, 37053, 382819, '2026-04-14', '2026-01-18');
INSERT INTO flight_instances VALUES (3738528, 80778, 414787, '2026-05-04', '2026-02-28');
INSERT INTO flight_instances VALUES (8400823, 79291, 404382, '2026-04-25', '2026-04-22');
INSERT INTO flight_instances VALUES (6630931, 46729, 459504, '2026-03-05', '2026-03-12');
INSERT INTO flight_instances VALUES (4281450, 92596, 417018, '2026-05-09', '2026-03-12');
INSERT INTO flight_instances VALUES (5525253, 20267, 145351, '2026-01-21', '2026-03-25');
INSERT INTO flight_instances VALUES (1294788, 11344, 367379, '2026-03-03', '2026-01-30');
INSERT INTO flight_instances VALUES (1697248, 20267, 343677, '2026-03-21', '2026-02-07');
INSERT INTO flight_instances VALUES (8705092, 69218, 186745, '2026-01-18', '2026-05-01');
INSERT INTO flight_instances VALUES (6169456, 59581, 130438, '2026-04-12', '2026-04-21');
INSERT INTO flight_instances VALUES (7440330, 96390, 417018, '2026-02-01', '2026-01-09');
INSERT INTO flight_instances VALUES (1377313, 68095, 430984, '2026-01-31', '2026-04-24');
INSERT INTO flight_instances VALUES (3610838, 68095, 186745, '2026-01-28', '2026-02-12');
INSERT INTO flight_instances VALUES (7192991, 60394, 459504, '2026-05-12', '2026-02-12');
INSERT INTO flight_instances VALUES (6588748, 60394, 172266, '2026-04-29', '2026-04-05');
INSERT INTO flight_instances VALUES (5958642, 19359, 484082, '2026-04-27', '2026-02-05');
INSERT INTO flight_instances VALUES (3301631, 95135, 125554, '2026-04-21', '2026-01-13');
INSERT INTO flight_instances VALUES (3618054, 49731, 330635, '2026-04-12', '2026-01-18');
INSERT INTO flight_instances VALUES (8392065, 46729, 330635, '2026-01-06', '2026-01-24');
INSERT INTO flight_instances VALUES (3960115, 49731, 404382, '2026-04-20', '2026-01-28');
INSERT INTO flight_instances VALUES (4478205, 95135, 236115, '2026-02-13', '2026-01-25');
INSERT INTO flight_instances VALUES (8069599, 46729, 186745, '2026-04-11', '2026-04-21');
INSERT INTO flight_instances VALUES (8277373, 78406, 387425, '2026-02-15', '2026-02-22');
INSERT INTO flight_instances VALUES (8966311, 79291, 459504, '2026-01-11', '2026-03-30');
INSERT INTO flight_instances VALUES (4639238, 11344, 183138, '2026-04-10', '2026-03-28');
INSERT INTO flight_instances VALUES (4710715, 92596, 404382, '2026-03-24', '2026-01-14');
INSERT INTO flight_instances VALUES (1302864, 20267, 185831, '2026-05-04', '2026-04-11');
INSERT INTO flight_instances VALUES (1821838, 71314, 185831, '2026-04-23', '2026-03-15');
INSERT INTO flight_instances VALUES (9811654, 46729, 488500, '2026-03-29', '2026-05-09');
INSERT INTO flight_instances VALUES (1817321, 96081, 430984, '2026-02-16', '2026-03-30');
INSERT INTO flight_instances VALUES (1581663, 96081, 130438, '2026-01-14', '2026-04-04');
INSERT INTO flight_instances VALUES (2230690, 59581, 467308, '2026-01-25', '2026-01-04');
INSERT INTO flight_instances VALUES (3583164, 47927, 110317, '2026-04-08', '2026-01-28');
INSERT INTO flight_instances VALUES (8996307, 20267, 363085, '2026-03-31', '2026-03-21');
INSERT INTO flight_instances VALUES (5546729, 96081, 423877, '2026-03-15', '2026-04-29');
INSERT INTO flight_instances VALUES (1074495, 47927, 188513, '2026-02-16', '2026-04-22');
INSERT INTO flight_instances VALUES (2695704, 96390, 145351, '2026-04-25', '2026-01-29');
INSERT INTO flight_instances VALUES (3859791, 96081, 100240, '2026-03-09', '2026-04-03');
INSERT INTO flight_instances VALUES (1818094, 86672, 444608, '2026-03-30', '2026-01-09');
INSERT INTO flight_instances VALUES (8831717, 44521, 358778, '2026-04-28', '2026-02-01');
INSERT INTO flight_instances VALUES (6947241, 96081, 430984, '2026-04-24', '2026-02-06');
INSERT INTO flight_instances VALUES (6363738, 48807, 119270, '2026-01-28', '2026-04-05');
INSERT INTO flight_instances VALUES (2585725, 48807, 444608, '2026-02-02', '2026-05-11');
INSERT INTO flight_instances VALUES (9810821, 19359, 185831, '2026-03-08', '2026-03-26');
INSERT INTO flight_instances VALUES (5951111, 69218, 236115, '2026-02-01', '2026-03-17');
INSERT INTO flight_instances VALUES (1671438, 24728, 340668, '2026-04-02', '2026-04-03');
INSERT INTO flight_instances VALUES (2684823, 19359, 358778, '2026-01-18', '2026-05-08');
INSERT INTO flight_instances VALUES (3281576, 37053, 329595, '2026-04-29', '2026-05-12');
INSERT INTO flight_instances VALUES (4463157, 79291, 183138, '2026-03-15', '2026-04-14');
INSERT INTO flight_instances VALUES (3191504, 69218, 186745, '2026-01-17', '2026-01-10');
INSERT INTO flight_instances VALUES (8547839, 49667, 103317, '2026-04-21', '2026-02-27');
INSERT INTO flight_instances VALUES (3050358, 80778, 358778, '2026-03-04', '2026-03-09');
INSERT INTO flight_instances VALUES (9189921, 44521, 340668, '2026-04-07', '2026-05-03');
INSERT INTO flight_instances VALUES (2795337, 20267, 339995, '2026-05-11', '2026-02-16');
INSERT INTO flight_instances VALUES (6863000, 46729, 460513, '2026-02-11', '2026-01-18');
INSERT INTO flight_instances VALUES (2039165, 96390, 305468, '2026-02-22', '2026-03-24');
INSERT INTO flight_instances VALUES (9610885, 66041, 367379, '2026-05-09', '2026-03-02');
INSERT INTO flight_instances VALUES (3872165, 66041, 305468, '2026-02-12', '2026-03-20');
INSERT INTO flight_instances VALUES (6689899, 95135, 100240, '2026-02-19', '2026-02-17');
INSERT INTO flight_instances VALUES (8691111, 59581, 339995, '2026-03-21', '2026-04-04');
INSERT INTO flight_instances VALUES (4898728, 19359, 261127, '2026-04-06', '2026-03-19');
INSERT INTO flight_instances VALUES (2941766, 96081, 387425, '2026-04-27', '2026-01-14');
INSERT INTO flight_instances VALUES (3654435, 48807, 430984, '2026-03-17', '2026-01-24');
INSERT INTO flight_instances VALUES (9785547, 37053, 498609, '2026-03-03', '2026-03-15');
INSERT INTO flight_instances VALUES (4194446, 20267, 318809, '2026-03-14', '2026-03-22');
INSERT INTO flight_instances VALUES (4466263, 46729, 363085, '2026-01-11', '2026-04-26');
INSERT INTO flight_instances VALUES (2463390, 24728, 365026, '2026-01-07', '2026-01-01');
INSERT INTO flight_instances VALUES (2425569, 24728, 188513, '2026-02-13', '2026-01-12');
INSERT INTO flight_instances VALUES (4610236, 47927, 329595, '2026-02-03', '2026-03-31');
INSERT INTO flight_instances VALUES (1503194, 65224, 363085, '2026-04-03', '2026-04-06');
INSERT INTO flight_instances VALUES (6106275, 20267, 382819, '2026-03-29', '2026-04-26');
INSERT INTO flight_instances VALUES (4435867, 59581, 325644, '2026-03-25', '2026-02-21');
INSERT INTO flight_instances VALUES (4051352, 66041, 311623, '2026-01-04', '2026-05-11');
INSERT INTO flight_instances VALUES (5472312, 64344, 325644, '2026-04-02', '2026-01-11');
INSERT INTO flight_instances VALUES (1340631, 96081, 365026, '2026-03-08', '2026-04-09');
INSERT INTO flight_instances VALUES (5204605, 24728, 188513, '2026-02-07', '2026-01-11');
INSERT INTO flight_instances VALUES (7386278, 69218, 236115, '2026-02-21', '2026-04-04');
INSERT INTO flight_instances VALUES (3796486, 80778, 382819, '2026-04-22', '2026-04-01');
INSERT INTO flight_instances VALUES (8638724, 19359, 170535, '2026-02-24', '2026-01-19');
INSERT INTO flight_instances VALUES (2104699, 20267, 325644, '2026-01-20', '2026-01-08');
INSERT INTO flight_instances VALUES (4282640, 78406, 498609, '2026-03-31', '2026-01-30');
INSERT INTO flight_instances VALUES (2196886, 49667, 188513, '2026-05-11', '2026-03-20');
INSERT INTO flight_instances VALUES (5424014, 64344, 150481, '2026-02-12', '2026-04-19');
INSERT INTO flight_instances VALUES (1576965, 59581, 367379, '2026-02-17', '2026-01-04');
INSERT INTO flight_instances VALUES (5120243, 71314, 367379, '2026-05-07', '2026-01-02');
INSERT INTO flight_instances VALUES (3229371, 59581, 186745, '2026-03-28', '2026-03-04');
INSERT INTO flight_instances VALUES (7235292, 66041, 138431, '2026-01-30', '2026-01-15');
INSERT INTO flight_instances VALUES (3155774, 96081, 467467, '2026-02-25', '2026-01-31');
INSERT INTO flight_instances VALUES (9984783, 79291, 188513, '2026-04-12', '2026-02-24');
INSERT INTO flight_instances VALUES (7880291, 80778, 404382, '2026-04-08', '2026-03-18');
INSERT INTO flight_instances VALUES (5599578, 96390, 414787, '2026-01-10', '2026-02-03');
INSERT INTO flight_instances VALUES (6903320, 96081, 459504, '2026-02-11', '2026-02-06');
INSERT INTO flight_instances VALUES (8631009, 66041, 460513, '2026-01-17', '2026-04-25');
INSERT INTO flight_instances VALUES (2262071, 30529, 324827, '2026-03-21', '2026-01-22');
INSERT INTO flight_instances VALUES (7870543, 59581, 444608, '2026-01-22', '2026-05-03');
INSERT INTO flight_instances VALUES (4136637, 79291, 130438, '2026-03-19', '2026-05-08');
INSERT INTO flight_instances VALUES (9179932, 78406, 103317, '2026-04-21', '2026-01-18');
INSERT INTO flight_instances VALUES (5538355, 49667, 103317, '2026-01-29', '2026-02-19');
INSERT INTO flight_instances VALUES (6668339, 19359, 363085, '2026-01-26', '2026-02-20');
INSERT INTO flight_instances VALUES (4015274, 49667, 261127, '2026-05-03', '2026-05-06');
INSERT INTO flight_instances VALUES (8902889, 66041, 138431, '2026-02-16', '2026-05-04');
INSERT INTO flight_instances VALUES (3285767, 48807, 186745, '2026-02-19', '2026-03-13');
INSERT INTO flight_instances VALUES (2766709, 80778, 186745, '2026-03-30', '2026-02-15');
INSERT INTO flight_instances VALUES (3584655, 96390, 488500, '2026-04-12', '2026-01-07');
INSERT INTO flight_instances VALUES (9362606, 78406, 343677, '2026-04-01', '2026-01-22');
INSERT INTO flight_instances VALUES (2741413, 49731, 179541, '2026-04-08', '2026-03-20');
INSERT INTO flight_instances VALUES (8521717, 68095, 363085, '2026-01-12', '2026-04-05');
INSERT INTO flight_instances VALUES (6272464, 78406, 444608, '2026-02-13', '2026-02-12');
INSERT INTO flight_instances VALUES (7810492, 69218, 350523, '2026-03-17', '2026-01-06');
INSERT INTO flight_instances VALUES (6772805, 48807, 305468, '2026-03-26', '2026-04-14');
INSERT INTO flight_instances VALUES (2770154, 71314, 460513, '2026-01-08', '2026-02-22');
INSERT INTO flight_instances VALUES (4454927, 47927, 367379, '2026-03-11', '2026-05-12');
INSERT INTO flight_instances VALUES (4915592, 37053, 363085, '2026-03-31', '2026-04-30');
INSERT INTO flight_instances VALUES (3297346, 95135, 430984, '2026-01-12', '2026-05-02');
INSERT INTO flight_instances VALUES (9055884, 68095, 432580, '2026-02-28', '2026-01-08');
INSERT INTO flight_instances VALUES (5754570, 47927, 339381, '2026-03-05', '2026-01-16');
INSERT INTO flight_instances VALUES (3850849, 47927, 488500, '2026-04-01', '2026-03-14');
INSERT INTO flight_instances VALUES (4035409, 49731, 467308, '2026-03-06', '2026-03-12');
INSERT INTO flight_instances VALUES (5195633, 86672, 339995, '2026-03-08', '2026-02-05');
INSERT INTO flight_instances VALUES (1214428, 68095, 423877, '2026-05-10', '2026-02-10');
INSERT INTO flight_instances VALUES (5088440, 24728, 261127, '2026-05-02', '2026-02-18');
INSERT INTO flight_instances VALUES (4552200, 95135, 382819, '2026-02-02', '2026-02-11');
INSERT INTO flight_instances VALUES (9596380, 65224, 110317, '2026-05-01', '2026-01-02');
INSERT INTO flight_instances VALUES (4156216, 71314, 340668, '2026-03-13', '2026-03-11');
INSERT INTO flight_instances VALUES (3711840, 19359, 387425, '2026-04-03', '2026-03-06');
INSERT INTO flight_instances VALUES (2495761, 19359, 460513, '2026-01-12', '2026-04-22');
INSERT INTO flight_instances VALUES (1528414, 86672, 417018, '2026-03-12', '2026-04-25');
INSERT INTO flight_instances VALUES (8083407, 49731, 414787, '2026-01-28', '2026-04-14');
INSERT INTO flight_instances VALUES (2129070, 49667, 459504, '2026-03-06', '2026-01-12');
INSERT INTO flight_instances VALUES (6448654, 96081, 236115, '2026-04-15', '2026-01-10');
INSERT INTO flight_instances VALUES (6815578, 65224, 387425, '2026-03-24', '2026-02-06');
INSERT INTO flight_instances VALUES (9015573, 24728, 202420, '2026-04-07', '2026-02-19');
INSERT INTO flight_instances VALUES (7259613, 30529, 318809, '2026-04-15', '2026-03-07');
INSERT INTO flight_instances VALUES (6421577, 64344, 367379, '2026-04-13', '2026-01-19');
INSERT INTO flight_instances VALUES (2270880, 46729, 459504, '2026-03-18', '2026-01-24');
INSERT INTO flight_instances VALUES (5105457, 78406, 467308, '2026-01-19', '2026-03-27');
INSERT INTO flight_instances VALUES (3966372, 46729, 484082, '2026-04-26', '2026-04-04');
INSERT INTO flight_instances VALUES (6527136, 30529, 488500, '2026-04-21', '2026-03-13');
INSERT INTO flight_instances VALUES (2362609, 95135, 145351, '2026-01-17', '2026-01-16');
INSERT INTO flight_instances VALUES (4846946, 68095, 325644, '2026-01-23', '2026-01-30');
INSERT INTO flight_instances VALUES (3999881, 46729, 339381, '2026-05-07', '2026-03-22');
INSERT INTO flight_instances VALUES (4810513, 48807, 172266, '2026-03-21', '2026-04-05');
INSERT INTO flight_instances VALUES (3776798, 44521, 343677, '2026-01-02', '2026-03-26');
INSERT INTO flight_instances VALUES (8648087, 46729, 414787, '2026-01-20', '2026-01-26');
INSERT INTO flight_instances VALUES (9415214, 11344, 330635, '2026-04-26', '2026-03-17');
INSERT INTO flight_instances VALUES (9155088, 47927, 484082, '2026-02-23', '2026-02-25');
INSERT INTO flight_instances VALUES (5594074, 95135, 119270, '2026-04-13', '2026-02-09');
INSERT INTO flight_instances VALUES (4785921, 49667, 498609, '2026-01-19', '2026-02-02');
INSERT INTO flight_instances VALUES (1930467, 80778, 365026, '2026-05-09', '2026-01-27');
INSERT INTO flight_instances VALUES (7478798, 96081, 417018, '2026-05-06', '2026-01-28');
INSERT INTO flight_instances VALUES (7636291, 66041, 103317, '2026-04-04', '2026-02-02');
INSERT INTO flight_instances VALUES (1090550, 24728, 150481, '2026-01-16', '2026-01-27');
INSERT INTO flight_instances VALUES (6351986, 69218, 358778, '2026-05-05', '2026-03-19');
INSERT INTO flight_instances VALUES (8381774, 60394, 325644, '2026-01-19', '2026-01-07');
INSERT INTO flight_instances VALUES (8425414, 96390, 340668, '2026-01-11', '2026-03-16');
INSERT INTO flight_instances VALUES (4319927, 37053, 130419, '2026-04-21', '2026-02-13');
INSERT INTO flight_instances VALUES (6267126, 37053, 179541, '2026-04-25', '2026-05-02');
INSERT INTO flight_instances VALUES (6743903, 19359, 340668, '2026-03-04', '2026-03-14');
INSERT INTO flight_instances VALUES (5361338, 44521, 329595, '2026-03-16', '2026-01-26');
INSERT INTO flight_instances VALUES (5077747, 68095, 186745, '2026-03-21', '2026-02-16');
INSERT INTO flight_instances VALUES (1880363, 69218, 467308, '2026-04-17', '2026-03-31');
INSERT INTO flight_instances VALUES (4801865, 20267, 382819, '2026-01-31', '2026-03-24');
INSERT INTO flight_instances VALUES (2158368, 44521, 119270, '2026-04-16', '2026-04-07');
INSERT INTO flight_instances VALUES (3861154, 60394, 305468, '2026-03-23', '2026-02-04');
INSERT INTO flight_instances VALUES (5206824, 49667, 130438, '2026-03-29', '2026-04-06');
INSERT INTO flight_instances VALUES (7457237, 64344, 340668, '2026-03-15', '2026-02-07');
INSERT INTO flight_instances VALUES (7556350, 37053, 138431, '2026-03-22', '2026-01-15');
INSERT INTO flight_instances VALUES (2709864, 80778, 186745, '2026-03-04', '2026-01-19');
INSERT INTO flight_instances VALUES (5571261, 78406, 414787, '2026-04-09', '2026-01-13');
INSERT INTO flight_instances VALUES (4295324, 65224, 459504, '2026-04-04', '2026-01-08');
INSERT INTO flight_instances VALUES (9547448, 49667, 261127, '2026-01-30', '2026-02-08');
INSERT INTO flight_instances VALUES (6997919, 24728, 145351, '2026-02-23', '2026-02-08');
INSERT INTO flight_instances VALUES (2030959, 96081, 119270, '2026-03-28', '2026-02-09');
INSERT INTO flight_instances VALUES (4616172, 92596, 100240, '2026-04-10', '2026-01-09');
INSERT INTO flight_instances VALUES (2142586, 66041, 305468, '2026-04-11', '2026-01-28');
INSERT INTO flight_instances VALUES (8599704, 11344, 367379, '2026-04-04', '2026-04-13');
INSERT INTO flight_instances VALUES (3385362, 37053, 414787, '2026-04-12', '2026-05-04');
INSERT INTO flight_instances VALUES (3228601, 71314, 339995, '2026-02-17', '2026-01-27');
INSERT INTO flight_instances VALUES (5043465, 19359, 340668, '2026-02-07', '2026-03-28');
INSERT INTO flight_instances VALUES (2200893, 86672, 488500, '2026-04-03', '2026-03-21');
INSERT INTO flight_instances VALUES (8241641, 20267, 488712, '2026-04-16', '2026-01-16');
INSERT INTO flight_instances VALUES (8224455, 86672, 125554, '2026-05-01', '2026-01-26');
INSERT INTO flight_instances VALUES (8328746, 86672, 353594, '2026-01-07', '2026-01-27');
INSERT INTO flight_instances VALUES (6838397, 79291, 353594, '2026-02-16', '2026-02-24');
INSERT INTO flight_instances VALUES (2355466, 96081, 130438, '2026-01-29', '2026-01-21');
INSERT INTO flight_instances VALUES (8884847, 49731, 340668, '2026-04-25', '2026-01-05');
INSERT INTO flight_instances VALUES (1711382, 44521, 325644, '2026-02-19', '2026-01-29');
INSERT INTO flight_instances VALUES (8944024, 96390, 363085, '2026-04-14', '2026-01-13');
INSERT INTO flight_instances VALUES (6248839, 71314, 119270, '2026-02-08', '2026-05-04');
INSERT INTO flight_instances VALUES (6354959, 80778, 325644, '2026-01-21', '2026-02-17');
INSERT INTO flight_instances VALUES (7680422, 47927, 430984, '2026-02-07', '2026-04-12');
INSERT INTO flight_instances VALUES (2145676, 78406, 330635, '2026-01-30', '2026-03-24');
INSERT INTO flight_instances VALUES (2461986, 78406, 459504, '2026-04-23', '2026-01-28');
INSERT INTO flight_instances VALUES (2505147, 20267, 318809, '2026-03-04', '2026-01-01');
INSERT INTO flight_instances VALUES (7613947, 68095, 339995, '2026-03-26', '2026-03-07');
INSERT INTO flight_instances VALUES (8638442, 19359, 417018, '2026-04-06', '2026-04-26');
INSERT INTO flight_instances VALUES (9734614, 96081, 236115, '2026-02-19', '2026-01-12');
INSERT INTO flight_instances VALUES (9008878, 11344, 459504, '2026-05-02', '2026-05-11');
INSERT INTO flight_instances VALUES (8418693, 60394, 186745, '2026-01-02', '2026-05-06');
INSERT INTO flight_instances VALUES (9964612, 20267, 179541, '2026-04-09', '2026-02-05');
INSERT INTO flight_instances VALUES (1603779, 65224, 488500, '2026-02-05', '2026-03-14');
INSERT INTO flight_instances VALUES (1716006, 96081, 432580, '2026-04-25', '2026-04-18');
INSERT INTO flight_instances VALUES (3857036, 19359, 110317, '2026-04-23', '2026-01-12');
INSERT INTO flight_instances VALUES (8260829, 19359, 119270, '2026-04-12', '2026-01-05');
INSERT INTO flight_instances VALUES (9702865, 64344, 110317, '2026-02-24', '2026-02-26');
INSERT INTO flight_instances VALUES (4157390, 19359, 387425, '2026-01-15', '2026-04-15');
INSERT INTO flight_instances VALUES (6953601, 47927, 103317, '2026-03-01', '2026-03-07');
INSERT INTO flight_instances VALUES (8635685, 68095, 387425, '2026-01-25', '2026-01-07');
INSERT INTO flight_instances VALUES (6417041, 59581, 417018, '2026-02-20', '2026-04-28');
INSERT INTO flight_instances VALUES (4702349, 49731, 130438, '2026-02-10', '2026-04-11');
INSERT INTO flight_instances VALUES (1697522, 65224, 100240, '2026-02-09', '2026-04-20');
INSERT INTO flight_instances VALUES (5502985, 80778, 188513, '2026-04-28', '2026-01-13');
INSERT INTO flight_instances VALUES (3158988, 92596, 484082, '2026-05-10', '2026-05-04');
INSERT INTO flight_instances VALUES (7565616, 64344, 170535, '2026-01-09', '2026-03-16');
INSERT INTO flight_instances VALUES (7641044, 47927, 103317, '2026-05-07', '2026-01-30');
INSERT INTO flight_instances VALUES (8016636, 48807, 365026, '2026-02-11', '2026-03-09');
INSERT INTO flight_instances VALUES (1418653, 80778, 387425, '2026-05-09', '2026-01-03');
INSERT INTO flight_instances VALUES (7748786, 66041, 488500, '2026-04-01', '2026-01-10');
INSERT INTO flight_instances VALUES (9846670, 80778, 130419, '2026-01-11', '2026-04-16');
INSERT INTO flight_instances VALUES (5664792, 65224, 324827, '2026-05-12', '2026-02-05');
INSERT INTO flight_instances VALUES (9127407, 79291, 460513, '2026-04-01', '2026-04-25');
INSERT INTO flight_instances VALUES (9619648, 59581, 150481, '2026-02-26', '2026-02-14');
INSERT INTO flight_instances VALUES (9026612, 24728, 318809, '2026-04-04', '2026-01-02');
INSERT INTO flight_instances VALUES (3555472, 19359, 444608, '2026-03-25', '2026-01-16');
INSERT INTO flight_instances VALUES (7726224, 96390, 488712, '2026-01-16', '2026-01-09');
INSERT INTO flight_instances VALUES (5807422, 60394, 318809, '2026-04-04', '2026-02-09');
INSERT INTO flight_instances VALUES (7706183, 60394, 219356, '2026-04-17', '2026-02-12');
INSERT INTO flight_instances VALUES (2192077, 80778, 185831, '2026-03-04', '2026-05-11');
INSERT INTO flight_instances VALUES (1180916, 59581, 444608, '2026-04-12', '2026-02-04');
INSERT INTO flight_instances VALUES (8979833, 78406, 353594, '2026-03-06', '2026-02-27');
INSERT INTO flight_instances VALUES (4996442, 37053, 110317, '2026-02-06', '2026-01-12');
INSERT INTO flight_instances VALUES (1317321, 64344, 387425, '2026-04-22', '2026-03-13');
INSERT INTO flight_instances VALUES (2175211, 80778, 350523, '2026-04-21', '2026-03-23');
INSERT INTO flight_instances VALUES (2445853, 69218, 358778, '2026-04-12', '2026-04-23');
INSERT INTO flight_instances VALUES (4081205, 20267, 444608, '2026-02-22', '2026-01-15');
INSERT INTO flight_instances VALUES (8122834, 30529, 103317, '2026-02-05', '2026-05-07');
INSERT INTO flight_instances VALUES (1314281, 44521, 318809, '2026-04-22', '2026-02-07');
INSERT INTO flight_instances VALUES (9667578, 92596, 382819, '2026-02-06', '2026-01-20');
INSERT INTO flight_instances VALUES (9850867, 20267, 113226, '2026-01-19', '2026-02-13');
INSERT INTO flight_instances VALUES (3673201, 92596, 340668, '2026-01-04', '2026-02-01');
INSERT INTO flight_instances VALUES (8828336, 60394, 170535, '2026-02-13', '2026-01-09');
INSERT INTO flight_instances VALUES (3519345, 64344, 138431, '2026-01-12', '2026-01-31');
INSERT INTO flight_instances VALUES (3483656, 19359, 484082, '2026-01-20', '2026-03-06');
INSERT INTO flight_instances VALUES (8031728, 11344, 103317, '2026-03-14', '2026-03-18');
INSERT INTO flight_instances VALUES (1066889, 49667, 467467, '2026-05-04', '2026-02-15');
INSERT INTO flight_instances VALUES (5465684, 30529, 444608, '2026-04-13', '2026-04-26');
INSERT INTO flight_instances VALUES (1333166, 47927, 324827, '2026-03-08', '2026-04-05');
INSERT INTO flight_instances VALUES (7781431, 49667, 459504, '2026-01-18', '2026-01-11');
INSERT INTO flight_instances VALUES (8445271, 46729, 444608, '2026-01-19', '2026-01-27');
INSERT INTO flight_instances VALUES (7815690, 68095, 305468, '2026-03-18', '2026-02-12');
INSERT INTO flight_instances VALUES (3492047, 86672, 330635, '2026-03-03', '2026-05-11');

-- =========== skymill.cargo_flights (generic) ==========

DROP TABLE IF EXISTS cargo_flights;

CREATE TABLE cargo_flights (
  id INT NOT NULL,
  aircraft_id INT NOT NULL,
  segment_id INT NOT NULL,
  departure_date DATE NOT NULL,
  arrival_date DATE NOT NULL
);

INSERT INTO cargo_flights VALUES (879965, 78406, 484082, '2026-01-18', '2026-05-10');
INSERT INTO cargo_flights VALUES (611675, 79291, 103317, '2026-02-22', '2026-04-18');
INSERT INTO cargo_flights VALUES (326991, 59581, 261127, '2026-04-18', '2026-03-31');
INSERT INTO cargo_flights VALUES (324240, 47927, 185831, '2026-03-30', '2026-03-31');
INSERT INTO cargo_flights VALUES (286287, 19359, 330635, '2026-03-25', '2026-04-19');
INSERT INTO cargo_flights VALUES (847738, 79291, 367379, '2026-04-11', '2026-05-05');
INSERT INTO cargo_flights VALUES (656315, 20267, 339995, '2026-03-31', '2026-02-20');
INSERT INTO cargo_flights VALUES (427461, 92596, 236115, '2026-02-23', '2026-04-15');
INSERT INTO cargo_flights VALUES (935374, 49667, 100240, '2026-04-23', '2026-05-06');
INSERT INTO cargo_flights VALUES (846216, 44521, 488500, '2026-01-22', '2026-01-19');
INSERT INTO cargo_flights VALUES (477642, 69218, 311623, '2026-03-20', '2026-04-22');
INSERT INTO cargo_flights VALUES (163669, 64344, 484082, '2026-01-28', '2026-03-31');
INSERT INTO cargo_flights VALUES (211911, 24728, 488500, '2026-03-31', '2026-02-16');
INSERT INTO cargo_flights VALUES (853835, 78406, 350523, '2026-03-29', '2026-02-19');
INSERT INTO cargo_flights VALUES (570237, 48807, 459504, '2026-01-12', '2026-04-01');
INSERT INTO cargo_flights VALUES (220078, 48807, 325644, '2026-01-04', '2026-01-14');
INSERT INTO cargo_flights VALUES (522660, 30529, 145351, '2026-02-04', '2026-01-02');
INSERT INTO cargo_flights VALUES (572409, 95135, 103317, '2026-01-17', '2026-02-07');
INSERT INTO cargo_flights VALUES (554214, 96081, 103317, '2026-04-17', '2026-03-29');
INSERT INTO cargo_flights VALUES (355466, 66041, 367379, '2026-04-14', '2026-03-29');
INSERT INTO cargo_flights VALUES (610610, 95135, 350523, '2026-02-03', '2026-03-17');
INSERT INTO cargo_flights VALUES (638304, 78406, 367379, '2026-01-05', '2026-02-08');
INSERT INTO cargo_flights VALUES (666705, 59581, 423877, '2026-03-16', '2026-01-08');
INSERT INTO cargo_flights VALUES (194994, 19359, 185831, '2026-04-26', '2026-03-29');
INSERT INTO cargo_flights VALUES (742722, 47927, 417018, '2026-04-26', '2026-02-17');
INSERT INTO cargo_flights VALUES (296256, 60394, 261127, '2026-05-06', '2026-01-20');
INSERT INTO cargo_flights VALUES (410704, 49731, 365026, '2026-01-15', '2026-04-12');
INSERT INTO cargo_flights VALUES (220392, 37053, 202420, '2026-02-03', '2026-05-11');
INSERT INTO cargo_flights VALUES (544507, 48807, 363085, '2026-01-15', '2026-04-29');
INSERT INTO cargo_flights VALUES (791777, 65224, 459504, '2026-03-06', '2026-04-28');
INSERT INTO cargo_flights VALUES (324993, 92596, 130419, '2026-02-10', '2026-04-04');
INSERT INTO cargo_flights VALUES (223387, 86672, 467308, '2026-02-07', '2026-02-02');
INSERT INTO cargo_flights VALUES (615943, 46729, 325644, '2026-01-24', '2026-04-17');
INSERT INTO cargo_flights VALUES (940769, 96390, 305468, '2026-01-31', '2026-04-04');
INSERT INTO cargo_flights VALUES (451719, 71314, 488500, '2026-01-12', '2026-03-10');
INSERT INTO cargo_flights VALUES (182756, 95135, 324827, '2026-02-19', '2026-01-10');
INSERT INTO cargo_flights VALUES (789009, 69218, 350523, '2026-04-14', '2026-04-13');
INSERT INTO cargo_flights VALUES (322182, 80778, 179541, '2026-02-17', '2026-04-27');
INSERT INTO cargo_flights VALUES (321330, 44521, 170535, '2026-01-12', '2026-01-11');
INSERT INTO cargo_flights VALUES (472700, 95135, 488712, '2026-01-03', '2026-03-19');
INSERT INTO cargo_flights VALUES (571117, 46729, 467467, '2026-05-07', '2026-01-08');
INSERT INTO cargo_flights VALUES (939553, 79291, 423877, '2026-04-23', '2026-01-24');
INSERT INTO cargo_flights VALUES (848597, 65224, 329595, '2026-01-15', '2026-02-11');
INSERT INTO cargo_flights VALUES (795074, 44521, 179541, '2026-05-05', '2026-01-19');
INSERT INTO cargo_flights VALUES (266071, 49667, 325644, '2026-01-06', '2026-01-03');
INSERT INTO cargo_flights VALUES (901333, 19359, 404382, '2026-05-06', '2026-04-03');
INSERT INTO cargo_flights VALUES (129469, 86672, 363085, '2026-01-19', '2026-04-08');
INSERT INTO cargo_flights VALUES (234443, 24728, 330635, '2026-03-31', '2026-03-30');
INSERT INTO cargo_flights VALUES (987360, 78406, 305468, '2026-02-03', '2026-03-15');
INSERT INTO cargo_flights VALUES (932640, 11344, 113226, '2026-03-03', '2026-03-20');
INSERT INTO cargo_flights VALUES (423369, 46729, 339995, '2026-03-02', '2026-01-21');
INSERT INTO cargo_flights VALUES (187439, 60394, 444608, '2026-02-18', '2026-02-08');
INSERT INTO cargo_flights VALUES (144968, 71314, 414787, '2026-04-23', '2026-05-02');
INSERT INTO cargo_flights VALUES (660535, 96081, 444608, '2026-01-29', '2026-04-07');
INSERT INTO cargo_flights VALUES (403843, 86672, 179541, '2026-03-21', '2026-04-10');
INSERT INTO cargo_flights VALUES (591436, 96390, 113226, '2026-01-20', '2026-01-26');
INSERT INTO cargo_flights VALUES (800479, 65224, 172266, '2026-03-23', '2026-01-28');
INSERT INTO cargo_flights VALUES (502902, 49667, 125554, '2026-02-11', '2026-01-17');
INSERT INTO cargo_flights VALUES (788510, 49667, 387425, '2026-01-29', '2026-01-03');
INSERT INTO cargo_flights VALUES (990116, 46729, 350523, '2026-04-15', '2026-04-07');
INSERT INTO cargo_flights VALUES (608622, 47927, 343677, '2026-02-05', '2026-02-09');
INSERT INTO cargo_flights VALUES (885478, 66041, 170535, '2026-04-07', '2026-01-23');
INSERT INTO cargo_flights VALUES (560799, 79291, 110317, '2026-03-14', '2026-02-28');
INSERT INTO cargo_flights VALUES (453779, 59581, 467467, '2026-01-21', '2026-01-20');
INSERT INTO cargo_flights VALUES (135776, 24728, 353594, '2026-02-19', '2026-03-02');
INSERT INTO cargo_flights VALUES (872442, 96081, 358778, '2026-04-23', '2026-03-16');
INSERT INTO cargo_flights VALUES (932662, 71314, 367379, '2026-03-20', '2026-04-12');
INSERT INTO cargo_flights VALUES (786100, 80778, 130419, '2026-01-18', '2026-01-13');
INSERT INTO cargo_flights VALUES (682008, 48807, 179541, '2026-02-21', '2026-04-18');
INSERT INTO cargo_flights VALUES (573423, 86672, 382819, '2026-04-27', '2026-01-03');
INSERT INTO cargo_flights VALUES (216184, 49667, 202420, '2026-02-16', '2026-03-12');
INSERT INTO cargo_flights VALUES (583527, 96390, 261127, '2026-01-06', '2026-04-01');
INSERT INTO cargo_flights VALUES (848252, 11344, 110317, '2026-04-23', '2026-02-28');
INSERT INTO cargo_flights VALUES (998398, 80778, 325644, '2026-04-14', '2026-04-28');
INSERT INTO cargo_flights VALUES (282513, 30529, 358778, '2026-05-05', '2026-05-06');
INSERT INTO cargo_flights VALUES (589906, 46729, 219356, '2026-02-20', '2026-04-24');
INSERT INTO cargo_flights VALUES (772379, 79291, 100240, '2026-01-15', '2026-03-30');
INSERT INTO cargo_flights VALUES (771843, 64344, 119270, '2026-01-28', '2026-01-06');
INSERT INTO cargo_flights VALUES (618250, 47927, 236115, '2026-04-18', '2026-03-05');
INSERT INTO cargo_flights VALUES (144902, 69218, 130438, '2026-03-07', '2026-02-25');
INSERT INTO cargo_flights VALUES (890301, 44521, 325644, '2026-01-16', '2026-01-21');
INSERT INTO cargo_flights VALUES (488376, 96390, 432580, '2026-01-29', '2026-03-18');
INSERT INTO cargo_flights VALUES (712697, 37053, 460513, '2026-04-29', '2026-05-06');
INSERT INTO cargo_flights VALUES (195092, 49667, 460513, '2026-03-17', '2026-04-15');
INSERT INTO cargo_flights VALUES (939441, 65224, 330635, '2026-04-28', '2026-03-10');
INSERT INTO cargo_flights VALUES (804478, 30529, 459504, '2026-04-01', '2026-01-07');
INSERT INTO cargo_flights VALUES (808959, 59581, 145351, '2026-01-17', '2026-04-22');
INSERT INTO cargo_flights VALUES (803756, 71314, 459504, '2026-01-26', '2026-02-13');
INSERT INTO cargo_flights VALUES (743409, 79291, 343677, '2026-04-26', '2026-04-30');
INSERT INTO cargo_flights VALUES (416613, 64344, 305468, '2026-03-14', '2026-04-12');
INSERT INTO cargo_flights VALUES (101360, 49731, 339381, '2026-03-02', '2026-02-25');
INSERT INTO cargo_flights VALUES (100381, 71314, 404382, '2026-02-22', '2026-01-26');
INSERT INTO cargo_flights VALUES (820457, 47927, 365026, '2026-03-19', '2026-02-28');
INSERT INTO cargo_flights VALUES (578776, 59581, 367379, '2026-03-04', '2026-05-06');
INSERT INTO cargo_flights VALUES (320198, 47927, 358778, '2026-02-24', '2026-01-11');
INSERT INTO cargo_flights VALUES (183165, 69218, 119270, '2026-04-13', '2026-03-08');
INSERT INTO cargo_flights VALUES (110887, 64344, 186745, '2026-02-06', '2026-03-07');
INSERT INTO cargo_flights VALUES (710699, 37053, 202420, '2026-04-28', '2026-04-19');
INSERT INTO cargo_flights VALUES (865688, 66041, 179541, '2026-04-05', '2026-04-20');
INSERT INTO cargo_flights VALUES (105517, 49731, 236115, '2026-01-28', '2026-02-28');
INSERT INTO cargo_flights VALUES (883158, 96081, 330635, '2026-04-07', '2026-02-26');
INSERT INTO cargo_flights VALUES (239732, 59581, 339381, '2026-03-10', '2026-04-14');
INSERT INTO cargo_flights VALUES (277560, 96081, 183138, '2026-02-28', '2026-01-08');
INSERT INTO cargo_flights VALUES (720328, 59581, 324827, '2026-02-20', '2026-03-12');
INSERT INTO cargo_flights VALUES (262884, 37053, 170535, '2026-03-26', '2026-01-08');
INSERT INTO cargo_flights VALUES (563766, 95135, 353594, '2026-01-13', '2026-03-19');
INSERT INTO cargo_flights VALUES (159819, 68095, 488500, '2026-04-09', '2026-02-15');
INSERT INTO cargo_flights VALUES (961218, 11344, 179541, '2026-03-12', '2026-04-30');
INSERT INTO cargo_flights VALUES (780690, 49667, 261127, '2026-01-05', '2026-01-27');
INSERT INTO cargo_flights VALUES (378301, 11344, 498609, '2026-04-21', '2026-04-27');
INSERT INTO cargo_flights VALUES (748124, 86672, 329595, '2026-01-11', '2026-04-16');
INSERT INTO cargo_flights VALUES (122064, 86672, 318809, '2026-01-11', '2026-02-11');
INSERT INTO cargo_flights VALUES (959561, 20267, 179541, '2026-05-09', '2026-04-22');
INSERT INTO cargo_flights VALUES (831293, 78406, 329595, '2026-03-10', '2026-03-04');
INSERT INTO cargo_flights VALUES (161951, 65224, 423877, '2026-02-25', '2026-01-20');
INSERT INTO cargo_flights VALUES (451449, 95135, 404382, '2026-01-26', '2026-03-26');
INSERT INTO cargo_flights VALUES (127898, 69218, 498609, '2026-03-17', '2026-04-05');
INSERT INTO cargo_flights VALUES (335509, 92596, 103317, '2026-01-03', '2026-02-22');
INSERT INTO cargo_flights VALUES (945155, 19359, 382819, '2026-02-04', '2026-04-30');
INSERT INTO cargo_flights VALUES (876134, 66041, 172266, '2026-02-15', '2026-03-13');
INSERT INTO cargo_flights VALUES (739166, 24728, 367379, '2026-02-22', '2026-04-24');
INSERT INTO cargo_flights VALUES (724818, 30529, 183138, '2026-04-25', '2026-04-18');
INSERT INTO cargo_flights VALUES (649187, 86672, 186745, '2026-05-04', '2026-03-30');
INSERT INTO cargo_flights VALUES (435332, 11344, 460513, '2026-03-22', '2026-02-21');
INSERT INTO cargo_flights VALUES (889070, 49667, 113226, '2026-01-12', '2026-03-22');
INSERT INTO cargo_flights VALUES (750200, 96081, 432580, '2026-01-20', '2026-01-02');
INSERT INTO cargo_flights VALUES (591892, 69218, 110317, '2026-02-15', '2026-05-05');
INSERT INTO cargo_flights VALUES (692193, 65224, 339995, '2026-02-15', '2026-02-21');
INSERT INTO cargo_flights VALUES (329197, 60394, 382819, '2026-05-03', '2026-02-06');
INSERT INTO cargo_flights VALUES (224385, 69218, 423877, '2026-02-10', '2026-04-26');
INSERT INTO cargo_flights VALUES (219359, 49667, 358778, '2026-01-04', '2026-01-13');
INSERT INTO cargo_flights VALUES (413771, 96081, 363085, '2026-01-02', '2026-04-04');
INSERT INTO cargo_flights VALUES (950754, 64344, 179541, '2026-03-04', '2026-01-24');
INSERT INTO cargo_flights VALUES (726062, 86672, 467467, '2026-01-28', '2026-05-11');
INSERT INTO cargo_flights VALUES (918015, 69218, 467308, '2026-03-01', '2026-01-14');
INSERT INTO cargo_flights VALUES (557963, 65224, 498609, '2026-04-23', '2026-04-13');
INSERT INTO cargo_flights VALUES (837339, 30529, 179541, '2026-01-04', '2026-05-07');
INSERT INTO cargo_flights VALUES (467452, 20267, 172266, '2026-01-02', '2026-02-19');
INSERT INTO cargo_flights VALUES (553065, 86672, 350523, '2026-01-13', '2026-02-01');
INSERT INTO cargo_flights VALUES (229244, 59581, 329595, '2026-03-19', '2026-01-19');
INSERT INTO cargo_flights VALUES (872061, 96390, 460513, '2026-02-14', '2026-03-08');
INSERT INTO cargo_flights VALUES (896117, 96390, 329595, '2026-03-16', '2026-01-22');
INSERT INTO cargo_flights VALUES (979069, 86672, 498609, '2026-03-03', '2026-03-08');
INSERT INTO cargo_flights VALUES (972730, 46729, 130438, '2026-02-27', '2026-03-17');
INSERT INTO cargo_flights VALUES (332441, 79291, 150481, '2026-02-10', '2026-01-18');
INSERT INTO cargo_flights VALUES (322701, 68095, 202420, '2026-03-03', '2026-03-16');
INSERT INTO cargo_flights VALUES (884581, 24728, 339381, '2026-03-28', '2026-02-15');
INSERT INTO cargo_flights VALUES (249753, 30529, 363085, '2026-03-07', '2026-03-14');
INSERT INTO cargo_flights VALUES (502118, 49731, 130419, '2026-03-01', '2026-05-08');
INSERT INTO cargo_flights VALUES (124659, 79291, 145351, '2026-04-20', '2026-03-18');
INSERT INTO cargo_flights VALUES (570015, 71314, 467467, '2026-01-27', '2026-02-28');
INSERT INTO cargo_flights VALUES (144326, 79291, 138431, '2026-05-07', '2026-04-17');
INSERT INTO cargo_flights VALUES (678370, 68095, 467467, '2026-01-12', '2026-02-23');
INSERT INTO cargo_flights VALUES (135448, 48807, 365026, '2026-04-03', '2026-05-04');
INSERT INTO cargo_flights VALUES (943177, 96390, 330635, '2026-02-22', '2026-01-25');
INSERT INTO cargo_flights VALUES (936981, 47927, 219356, '2026-02-23', '2026-02-03');
INSERT INTO cargo_flights VALUES (145986, 80778, 219356, '2026-03-01', '2026-04-22');
INSERT INTO cargo_flights VALUES (396380, 66041, 113226, '2026-03-18', '2026-02-19');
INSERT INTO cargo_flights VALUES (151734, 37053, 417018, '2026-04-19', '2026-04-16');
INSERT INTO cargo_flights VALUES (446239, 66041, 484082, '2026-05-01', '2026-03-05');
INSERT INTO cargo_flights VALUES (868301, 64344, 130419, '2026-02-12', '2026-02-02');
INSERT INTO cargo_flights VALUES (817336, 19359, 325644, '2026-02-05', '2026-05-10');
INSERT INTO cargo_flights VALUES (735675, 79291, 324827, '2026-01-09', '2026-01-29');
INSERT INTO cargo_flights VALUES (964011, 30529, 150481, '2026-03-26', '2026-02-13');
INSERT INTO cargo_flights VALUES (536224, 78406, 343677, '2026-04-01', '2026-02-19');
INSERT INTO cargo_flights VALUES (601927, 92596, 202420, '2026-01-14', '2026-01-14');
INSERT INTO cargo_flights VALUES (236563, 96081, 460513, '2026-04-21', '2026-03-04');
INSERT INTO cargo_flights VALUES (349498, 30529, 130419, '2026-04-28', '2026-04-05');
INSERT INTO cargo_flights VALUES (513920, 69218, 423877, '2026-02-28', '2026-03-16');
INSERT INTO cargo_flights VALUES (991874, 71314, 382819, '2026-04-09', '2026-02-23');
INSERT INTO cargo_flights VALUES (553195, 20267, 188513, '2026-02-05', '2026-04-22');
INSERT INTO cargo_flights VALUES (500983, 37053, 311623, '2026-03-16', '2026-01-30');
INSERT INTO cargo_flights VALUES (719676, 60394, 467308, '2026-04-10', '2026-04-04');
INSERT INTO cargo_flights VALUES (637210, 46729, 423877, '2026-04-21', '2026-02-12');
INSERT INTO cargo_flights VALUES (913292, 59581, 467467, '2026-05-09', '2026-01-23');
INSERT INTO cargo_flights VALUES (254551, 44521, 100240, '2026-01-25', '2026-03-18');
INSERT INTO cargo_flights VALUES (870411, 79291, 130419, '2026-03-13', '2026-02-22');
INSERT INTO cargo_flights VALUES (577861, 79291, 350523, '2026-04-06', '2026-04-14');
INSERT INTO cargo_flights VALUES (100782, 80778, 387425, '2026-01-31', '2026-03-25');
INSERT INTO cargo_flights VALUES (409059, 64344, 339995, '2026-03-19', '2026-01-06');
INSERT INTO cargo_flights VALUES (881345, 48807, 130419, '2026-03-25', '2026-02-05');
INSERT INTO cargo_flights VALUES (355080, 49667, 138431, '2026-02-21', '2026-03-01');
INSERT INTO cargo_flights VALUES (135848, 46729, 460513, '2026-02-27', '2026-01-06');
INSERT INTO cargo_flights VALUES (428390, 80778, 103317, '2026-05-01', '2026-01-29');
INSERT INTO cargo_flights VALUES (367045, 49667, 330635, '2026-03-31', '2026-01-23');
INSERT INTO cargo_flights VALUES (797167, 46729, 305468, '2026-03-29', '2026-03-08');
INSERT INTO cargo_flights VALUES (857469, 66041, 387425, '2026-01-12', '2026-02-15');
INSERT INTO cargo_flights VALUES (124026, 79291, 179541, '2026-01-03', '2026-05-09');
INSERT INTO cargo_flights VALUES (389871, 11344, 432580, '2026-02-26', '2026-05-11');
INSERT INTO cargo_flights VALUES (147667, 79291, 236115, '2026-02-26', '2026-01-06');
INSERT INTO cargo_flights VALUES (598941, 96390, 324827, '2026-01-20', '2026-04-02');
INSERT INTO cargo_flights VALUES (827520, 92596, 382819, '2026-02-21', '2026-02-11');
INSERT INTO cargo_flights VALUES (165347, 30529, 130438, '2026-01-17', '2026-02-07');
INSERT INTO cargo_flights VALUES (330409, 37053, 459504, '2026-04-25', '2026-03-19');
INSERT INTO cargo_flights VALUES (715102, 65224, 340668, '2026-04-05', '2026-04-13');
INSERT INTO cargo_flights VALUES (817606, 71314, 363085, '2026-04-05', '2026-01-19');
INSERT INTO cargo_flights VALUES (877301, 92596, 339995, '2026-01-12', '2026-03-20');
INSERT INTO cargo_flights VALUES (647900, 49731, 339995, '2026-01-24', '2026-04-19');
INSERT INTO cargo_flights VALUES (394327, 96390, 172266, '2026-01-06', '2026-04-15');
INSERT INTO cargo_flights VALUES (935528, 69218, 113226, '2026-04-10', '2026-01-06');
INSERT INTO cargo_flights VALUES (499549, 47927, 113226, '2026-02-22', '2026-04-28');
INSERT INTO cargo_flights VALUES (957678, 46729, 367379, '2026-02-18', '2026-01-02');
INSERT INTO cargo_flights VALUES (498027, 49667, 325644, '2026-04-18', '2026-04-18');
INSERT INTO cargo_flights VALUES (733320, 86672, 387425, '2026-04-17', '2026-01-12');
INSERT INTO cargo_flights VALUES (725995, 49731, 423877, '2026-05-10', '2026-04-13');
INSERT INTO cargo_flights VALUES (836637, 47927, 343677, '2026-03-03', '2026-01-22');
INSERT INTO cargo_flights VALUES (401111, 79291, 340668, '2026-04-22', '2026-03-11');
INSERT INTO cargo_flights VALUES (823648, 69218, 432580, '2026-01-18', '2026-01-19');
INSERT INTO cargo_flights VALUES (116245, 44521, 202420, '2026-04-26', '2026-04-18');
INSERT INTO cargo_flights VALUES (930286, 19359, 324827, '2026-04-15', '2026-04-11');
INSERT INTO cargo_flights VALUES (667724, 30529, 305468, '2026-02-20', '2026-02-28');
INSERT INTO cargo_flights VALUES (868475, 79291, 430984, '2026-02-19', '2026-03-26');
INSERT INTO cargo_flights VALUES (621485, 11344, 130438, '2026-01-10', '2026-04-01');
INSERT INTO cargo_flights VALUES (611867, 48807, 100240, '2026-02-20', '2026-05-09');
INSERT INTO cargo_flights VALUES (484111, 95135, 367379, '2026-04-11', '2026-01-21');
INSERT INTO cargo_flights VALUES (907888, 19359, 387425, '2026-03-03', '2026-01-19');
INSERT INTO cargo_flights VALUES (563460, 95135, 358778, '2026-04-19', '2026-04-04');
INSERT INTO cargo_flights VALUES (304022, 60394, 324827, '2026-02-20', '2026-05-07');
INSERT INTO cargo_flights VALUES (749647, 44521, 100240, '2026-02-11', '2026-03-09');
INSERT INTO cargo_flights VALUES (199409, 60394, 340668, '2026-01-10', '2026-02-25');
INSERT INTO cargo_flights VALUES (305724, 69218, 103317, '2026-04-27', '2026-03-09');
INSERT INTO cargo_flights VALUES (735492, 96081, 110317, '2026-04-23', '2026-02-14');
INSERT INTO cargo_flights VALUES (461874, 37053, 219356, '2026-04-05', '2026-01-29');
INSERT INTO cargo_flights VALUES (525747, 49667, 488500, '2026-03-06', '2026-03-11');
INSERT INTO cargo_flights VALUES (182603, 30529, 119270, '2026-01-18', '2026-05-04');
INSERT INTO cargo_flights VALUES (545265, 47927, 110317, '2026-01-08', '2026-04-27');
INSERT INTO cargo_flights VALUES (256080, 96390, 145351, '2026-04-08', '2026-01-03');
INSERT INTO cargo_flights VALUES (199119, 96081, 311623, '2026-04-12', '2026-01-15');
INSERT INTO cargo_flights VALUES (363484, 37053, 467308, '2026-01-06', '2026-01-15');
INSERT INTO cargo_flights VALUES (211993, 44521, 498609, '2026-01-22', '2026-03-20');
INSERT INTO cargo_flights VALUES (419474, 20267, 179541, '2026-02-26', '2026-01-17');
INSERT INTO cargo_flights VALUES (976121, 46729, 430984, '2026-01-09', '2026-03-11');
INSERT INTO cargo_flights VALUES (540015, 69218, 432580, '2026-01-27', '2026-03-29');
INSERT INTO cargo_flights VALUES (621847, 11344, 498609, '2026-01-21', '2026-02-12');
INSERT INTO cargo_flights VALUES (818296, 86672, 138431, '2026-02-15', '2026-01-29');
INSERT INTO cargo_flights VALUES (667852, 86672, 488712, '2026-04-30', '2026-03-31');
INSERT INTO cargo_flights VALUES (610097, 86672, 414787, '2026-01-27', '2026-02-15');
INSERT INTO cargo_flights VALUES (462730, 69218, 236115, '2026-03-28', '2026-03-27');
INSERT INTO cargo_flights VALUES (433728, 60394, 329595, '2026-02-10', '2026-02-25');
INSERT INTO cargo_flights VALUES (288848, 95135, 318809, '2026-01-24', '2026-04-11');
INSERT INTO cargo_flights VALUES (165353, 60394, 325644, '2026-03-03', '2026-02-14');
INSERT INTO cargo_flights VALUES (135537, 11344, 325644, '2026-04-09', '2026-03-11');
INSERT INTO cargo_flights VALUES (342728, 65224, 311623, '2026-01-11', '2026-04-19');
INSERT INTO cargo_flights VALUES (334298, 30529, 339381, '2026-01-11', '2026-04-07');
INSERT INTO cargo_flights VALUES (879851, 96390, 125554, '2026-01-31', '2026-03-04');
INSERT INTO cargo_flights VALUES (360292, 96390, 467308, '2026-03-06', '2026-02-11');
INSERT INTO cargo_flights VALUES (236785, 86672, 444608, '2026-01-29', '2026-01-31');
INSERT INTO cargo_flights VALUES (374626, 20267, 414787, '2026-03-11', '2026-04-04');
INSERT INTO cargo_flights VALUES (998539, 24728, 188513, '2026-03-08', '2026-01-07');
INSERT INTO cargo_flights VALUES (640054, 65224, 219356, '2026-04-23', '2026-03-17');
INSERT INTO cargo_flights VALUES (352275, 37053, 467467, '2026-03-20', '2026-01-31');
INSERT INTO cargo_flights VALUES (799569, 66041, 488712, '2026-01-16', '2026-01-06');
INSERT INTO cargo_flights VALUES (583851, 47927, 103317, '2026-02-24', '2026-04-29');
INSERT INTO cargo_flights VALUES (902758, 68095, 324827, '2026-05-03', '2026-01-17');
INSERT INTO cargo_flights VALUES (495864, 66041, 365026, '2026-04-03', '2026-02-14');
INSERT INTO cargo_flights VALUES (212613, 69218, 417018, '2026-05-05', '2026-02-12');
INSERT INTO cargo_flights VALUES (471617, 30529, 330635, '2026-03-08', '2026-01-27');
INSERT INTO cargo_flights VALUES (427872, 71314, 236115, '2026-02-18', '2026-04-03');
INSERT INTO cargo_flights VALUES (496131, 44521, 329595, '2026-03-10', '2026-05-04');
INSERT INTO cargo_flights VALUES (525218, 24728, 467467, '2026-02-13', '2026-04-11');
INSERT INTO cargo_flights VALUES (228523, 66041, 484082, '2026-04-28', '2026-01-18');
INSERT INTO cargo_flights VALUES (189658, 96081, 330635, '2026-01-07', '2026-03-14');
INSERT INTO cargo_flights VALUES (910787, 78406, 130438, '2026-03-08', '2026-05-03');
INSERT INTO cargo_flights VALUES (956544, 79291, 498609, '2026-03-17', '2026-01-13');
INSERT INTO cargo_flights VALUES (952030, 20267, 103317, '2026-02-24', '2026-04-05');
INSERT INTO cargo_flights VALUES (842523, 48807, 324827, '2026-02-22', '2026-04-22');
INSERT INTO cargo_flights VALUES (466252, 19359, 119270, '2026-04-11', '2026-03-01');
INSERT INTO cargo_flights VALUES (781555, 69218, 365026, '2026-03-08', '2026-05-11');
INSERT INTO cargo_flights VALUES (642054, 69218, 170535, '2026-02-05', '2026-03-16');
INSERT INTO cargo_flights VALUES (919981, 47927, 365026, '2026-02-03', '2026-03-31');
INSERT INTO cargo_flights VALUES (117940, 49667, 119270, '2026-05-09', '2026-03-23');
INSERT INTO cargo_flights VALUES (702067, 48807, 488500, '2026-02-16', '2026-04-25');
INSERT INTO cargo_flights VALUES (736655, 69218, 100240, '2026-03-17', '2026-02-15');
INSERT INTO cargo_flights VALUES (322331, 19359, 363085, '2026-05-10', '2026-01-08');
INSERT INTO cargo_flights VALUES (148747, 78406, 353594, '2026-03-14', '2026-01-29');
INSERT INTO cargo_flights VALUES (207537, 60394, 236115, '2026-01-04', '2026-03-31');
INSERT INTO cargo_flights VALUES (473444, 71314, 460513, '2026-02-20', '2026-03-12');
INSERT INTO cargo_flights VALUES (563653, 24728, 130419, '2026-05-11', '2026-04-01');
INSERT INTO cargo_flights VALUES (283069, 68095, 119270, '2026-04-09', '2026-04-17');
INSERT INTO cargo_flights VALUES (198912, 60394, 417018, '2026-01-24', '2026-04-18');

-- =========== skymill.bookings (generic) ==========

DROP TABLE IF EXISTS bookings;

CREATE TABLE bookings (
  id INT NOT NULL,
  passenger_id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  seat_number VARCHAR(255) NOT NULL
);

INSERT INTO bookings VALUES (3813584, 9234874, 7616997, 'CF1');
INSERT INTO bookings VALUES (2538603, 6783294, 3610838, 'DW5');
INSERT INTO bookings VALUES (4366860, 9750938, 1817321, 'PL1');
INSERT INTO bookings VALUES (1566113, 8300125, 9846670, 'FA1');
INSERT INTO bookings VALUES (8492823, 3443254, 5204605, 'HU5');
INSERT INTO bookings VALUES (3508970, 4712917, 4616172, 'AK0');
INSERT INTO bookings VALUES (1860232, 3520175, 8069599, 'TN8');
INSERT INTO bookings VALUES (9105973, 4949746, 6668339, 'WT0');
INSERT INTO bookings VALUES (7423743, 9529225, 6146745, 'AI1');
INSERT INTO bookings VALUES (5740068, 7280935, 1697522, 'CT0');
INSERT INTO bookings VALUES (6878931, 1092588, 2145676, 'FQ2');
INSERT INTO bookings VALUES (8607262, 1842176, 7726224, 'EW6');
INSERT INTO bookings VALUES (5518001, 6183353, 9155088, 'VU7');
INSERT INTO bookings VALUES (7452321, 4479365, 1111646, 'BT9');
INSERT INTO bookings VALUES (3839176, 3915114, 9798827, 'FH8');
INSERT INTO bookings VALUES (5952569, 2302197, 1965467, 'RA6');
INSERT INTO bookings VALUES (5088380, 8809355, 4593725, 'RZ3');
INSERT INTO bookings VALUES (6980444, 6189851, 9614378, 'UJ2');
INSERT INTO bookings VALUES (1466051, 8647498, 8392065, 'UP8');
INSERT INTO bookings VALUES (1312126, 7280935, 6267126, 'NN0');
INSERT INTO bookings VALUES (8298230, 5216184, 4326064, 'IA3');
INSERT INTO bookings VALUES (8789292, 3312491, 9664318, 'NK2');
INSERT INTO bookings VALUES (3524064, 9615190, 1711382, 'UA5');
INSERT INTO bookings VALUES (9514435, 5986467, 9773147, 'DO6');
INSERT INTO bookings VALUES (4975766, 8809355, 6421577, 'CB4');
INSERT INTO bookings VALUES (3785737, 1502860, 2175244, 'BK1');
INSERT INTO bookings VALUES (4591303, 4808931, 6657894, 'ZK2');
INSERT INTO bookings VALUES (8482309, 4575301, 5195112, 'JR5');
INSERT INTO bookings VALUES (7715582, 9729725, 2795337, 'TP2');
INSERT INTO bookings VALUES (7278268, 5313411, 1214428, 'SR9');
INSERT INTO bookings VALUES (9375895, 9649823, 8339797, 'OA4');
INSERT INTO bookings VALUES (5079029, 5350158, 2200893, 'IX0');
INSERT INTO bookings VALUES (2604337, 6398810, 2665930, 'KK1');
INSERT INTO bookings VALUES (4986810, 2360481, 5538355, 'KE8');
INSERT INTO bookings VALUES (6414127, 7854522, 8828336, 'JI6');
INSERT INTO bookings VALUES (5122225, 2768253, 8076478, 'SU0');
INSERT INTO bookings VALUES (4178505, 3529196, 6106275, 'PQ6');
INSERT INTO bookings VALUES (6868407, 1607727, 7870543, 'PK6');
INSERT INTO bookings VALUES (4814671, 7623746, 7386278, 'IA6');
INSERT INTO bookings VALUES (7471879, 7224264, 7556350, 'JC8');
INSERT INTO bookings VALUES (2984309, 5646952, 9785547, 'WC4');
INSERT INTO bookings VALUES (6283574, 3520175, 1800962, 'HK6');
INSERT INTO bookings VALUES (8259727, 2557574, 6187861, 'WA6');
INSERT INTO bookings VALUES (1985356, 3080030, 1106487, 'OK0');
INSERT INTO bookings VALUES (5864132, 1704206, 5120243, 'AQ6');
INSERT INTO bookings VALUES (6818137, 5987165, 9610885, 'NP6');
INSERT INTO bookings VALUES (9433147, 4712917, 9464768, 'YK1');
INSERT INTO bookings VALUES (5245639, 8857673, 4552200, 'RA1');
INSERT INTO bookings VALUES (9298022, 6258036, 2175211, 'FO3');
INSERT INTO bookings VALUES (1758514, 9715012, 1302864, 'OG5');
INSERT INTO bookings VALUES (2552832, 4522818, 2175211, 'PG2');
INSERT INTO bookings VALUES (7423046, 2768253, 6013334, 'FW8');
INSERT INTO bookings VALUES (7469358, 7224264, 7815690, 'NR3');
INSERT INTO bookings VALUES (2656534, 1704206, 4610236, 'TA5');
INSERT INTO bookings VALUES (2933444, 4011118, 3850849, 'IA6');
INSERT INTO bookings VALUES (1604584, 4390606, 8599704, 'SO9');
INSERT INTO bookings VALUES (6625941, 4681603, 8425414, 'ML4');
INSERT INTO bookings VALUES (5802729, 2560265, 5807422, 'RT4');
INSERT INTO bookings VALUES (4812142, 8143345, 5204605, 'AH4');
INSERT INTO bookings VALUES (2504941, 5340565, 4064269, 'RL6');
INSERT INTO bookings VALUES (7816638, 8666395, 4940628, 'RS5');
INSERT INTO bookings VALUES (9262353, 9992029, 7354518, 'KT2');
INSERT INTO bookings VALUES (2482582, 3851170, 8599704, 'RR4');
INSERT INTO bookings VALUES (8326776, 2720088, 3495038, 'CN4');
INSERT INTO bookings VALUES (2343395, 3869735, 4236498, 'QN3');
INSERT INTO bookings VALUES (2480612, 7802779, 7680422, 'BT9');
INSERT INTO bookings VALUES (9105733, 9729725, 6169456, 'IG7');
INSERT INTO bookings VALUES (7102441, 9715012, 4985078, 'YB3');
INSERT INTO bookings VALUES (1422365, 6014442, 3519345, 'WQ0');
INSERT INTO bookings VALUES (3124783, 8143345, 1880363, 'RZ4');
INSERT INTO bookings VALUES (1781910, 4762668, 5022096, 'KI1');
INSERT INTO bookings VALUES (3896345, 6014442, 3872165, 'QC0');
INSERT INTO bookings VALUES (6741011, 9556164, 9362606, 'IZ6');
INSERT INTO bookings VALUES (1394544, 6014442, 7810492, 'WC2');
INSERT INTO bookings VALUES (1399391, 9818865, 2177463, 'SZ8');
INSERT INTO bookings VALUES (3461037, 2859466, 7369733, 'RB0');
INSERT INTO bookings VALUES (6950083, 4522818, 4931370, 'TC1');
INSERT INTO bookings VALUES (4012380, 3080030, 6506327, 'PE0');
INSERT INTO bookings VALUES (8546236, 5313411, 3993352, 'WS0');
INSERT INTO bookings VALUES (1865709, 6589561, 8691111, 'AV6');
INSERT INTO bookings VALUES (4243827, 7953981, 3584655, 'IJ8');
INSERT INTO bookings VALUES (6725553, 2759085, 3158988, 'DK7');
INSERT INTO bookings VALUES (2265774, 9529225, 9547448, 'ND4');
INSERT INTO bookings VALUES (4902873, 6320078, 4940628, 'QY7');
INSERT INTO bookings VALUES (3032698, 6679073, 7647528, 'MF1');
INSERT INTO bookings VALUES (6110269, 2768253, 4985078, 'BB7');
INSERT INTO bookings VALUES (2434596, 3579945, 4810513, 'US7');
INSERT INTO bookings VALUES (6063775, 1174943, 8069599, 'NI5');
INSERT INTO bookings VALUES (2384555, 9159030, 9225913, 'EY4');
INSERT INTO bookings VALUES (5594347, 3869735, 8521717, 'XP0');
INSERT INTO bookings VALUES (6793519, 3869735, 3285767, 'AI4');
INSERT INTO bookings VALUES (2051336, 1472261, 9619648, 'BF4');
INSERT INTO bookings VALUES (1437818, 3312297, 2463390, 'AE1');
INSERT INTO bookings VALUES (9537887, 4557560, 4035409, 'LK4');
INSERT INTO bookings VALUES (8508389, 2720088, 8831717, 'KA7');
INSERT INTO bookings VALUES (2506193, 1261444, 3281576, 'HC1');
INSERT INTO bookings VALUES (1642167, 6245295, 5424014, 'GV3');
INSERT INTO bookings VALUES (2756983, 1157460, 9177031, 'YL9');
INSERT INTO bookings VALUES (7564404, 2620024, 1107508, 'BM3');
INSERT INTO bookings VALUES (8129790, 2511352, 6363738, 'OT4');
INSERT INTO bookings VALUES (5642304, 1842176, 8083407, 'TV0');
INSERT INTO bookings VALUES (6004366, 1849475, 6448654, 'AU1');
INSERT INTO bookings VALUES (6193269, 4391915, 5566072, 'EK1');
INSERT INTO bookings VALUES (9225770, 2086209, 8979833, 'DT6');
INSERT INTO bookings VALUES (3184624, 8647498, 6630931, 'YZ0');
INSERT INTO bookings VALUES (2447260, 2289394, 1793796, 'GI8');
INSERT INTO bookings VALUES (8199421, 1205461, 9846670, 'LF8');
INSERT INTO bookings VALUES (7192580, 3536172, 8425414, 'CP4');
INSERT INTO bookings VALUES (4533719, 5987165, 4662015, 'ZJ6');
INSERT INTO bookings VALUES (7972093, 9715012, 2679710, 'AI5');
INSERT INTO bookings VALUES (3003858, 5987165, 8122834, 'DZ6');
INSERT INTO bookings VALUES (2567873, 4193824, 4080944, 'JH5');
INSERT INTO bookings VALUES (1616156, 2968756, 1930467, 'UW8');
INSERT INTO bookings VALUES (4738116, 6669014, 8648087, 'GB0');
INSERT INTO bookings VALUES (9545852, 2711973, 1581663, 'EW2');
INSERT INTO bookings VALUES (9745547, 9818865, 1418653, 'HK5');
INSERT INTO bookings VALUES (2032716, 1902792, 2145676, 'JR7');
INSERT INTO bookings VALUES (9623756, 3239943, 8902889, 'YX8');
INSERT INTO bookings VALUES (6472066, 5829457, 8122834, 'AS0');
INSERT INTO bookings VALUES (5642128, 4011118, 1884211, 'WB6');
INSERT INTO bookings VALUES (6871479, 9849862, 8122834, 'SB6');
INSERT INTO bookings VALUES (4058738, 3869735, 7761019, 'ZQ6');
INSERT INTO bookings VALUES (2092268, 9401355, 9811654, 'JG6');
INSERT INTO bookings VALUES (9257102, 1261444, 4581898, 'NR9');
INSERT INTO bookings VALUES (8571124, 1837321, 4295324, 'OK7');
INSERT INTO bookings VALUES (9489654, 4390606, 9734614, 'SO0');
INSERT INTO bookings VALUES (1991329, 9656292, 1348371, 'PM2');
INSERT INTO bookings VALUES (9923865, 3529196, 4544210, 'MN8');
INSERT INTO bookings VALUES (3552454, 9401355, 6947241, 'IV3');
INSERT INTO bookings VALUES (1505339, 6115526, 2501189, 'ER8');
INSERT INTO bookings VALUES (7982131, 3915114, 8018195, 'JQ6');
INSERT INTO bookings VALUES (7659486, 1864198, 3960115, 'IP1');
INSERT INTO bookings VALUES (9147456, 4814698, 1908211, 'MT0');
INSERT INTO bookings VALUES (6616486, 1746376, 4319927, 'IW6');
INSERT INTO bookings VALUES (1267410, 4506027, 1880363, 'KW1');
INSERT INTO bookings VALUES (2167785, 6320078, 3583164, 'QE5');
INSERT INTO bookings VALUES (1679422, 4681603, 9614378, 'YI7');
INSERT INTO bookings VALUES (2322655, 4162982, 8944024, 'AM8');
INSERT INTO bookings VALUES (2225808, 8300125, 7556350, 'IO2');
INSERT INTO bookings VALUES (5135411, 6258036, 6631303, 'WV1');
INSERT INTO bookings VALUES (9916858, 9811727, 3892467, 'OW2');
INSERT INTO bookings VALUES (5869353, 6060689, 6828554, 'FX9');
INSERT INTO bookings VALUES (5252544, 2667899, 3050358, 'PS0');
INSERT INTO bookings VALUES (7745535, 4130780, 5022096, 'SI4');
INSERT INTO bookings VALUES (3527770, 2366495, 1418653, 'AU9');
INSERT INTO bookings VALUES (4590776, 3622420, 3610838, 'OT2');
INSERT INTO bookings VALUES (9750464, 3421166, 9055884, 'MX1');
INSERT INTO bookings VALUES (8406345, 8300125, 1817321, 'TJ5');
INSERT INTO bookings VALUES (9275928, 2289394, 4042135, 'EU5');
INSERT INTO bookings VALUES (9506247, 8563345, 6948465, 'ST3');
INSERT INTO bookings VALUES (7668551, 3096618, 6687508, 'AT4');
INSERT INTO bookings VALUES (6720343, 4107386, 4593725, 'YL9');
INSERT INTO bookings VALUES (4811108, 7475677, 9289604, 'FY8');
INSERT INTO bookings VALUES (6058680, 1472261, 6815575, 'DP8');
INSERT INTO bookings VALUES (4317221, 2560265, 2857093, 'CD6');
INSERT INTO bookings VALUES (4267387, 1157460, 1711382, 'ED4');
INSERT INTO bookings VALUES (7407924, 4921263, 5169227, 'EL8');
INSERT INTO bookings VALUES (1392576, 3529196, 1880363, 'YF4');
INSERT INTO bookings VALUES (2136776, 4814698, 7386278, 'MX4');
INSERT INTO bookings VALUES (2280412, 2773932, 6588748, 'ZY8');
INSERT INTO bookings VALUES (1017928, 3160470, 3859791, 'QQ7');
INSERT INTO bookings VALUES (7719256, 3421166, 8352518, 'VL0');
INSERT INTO bookings VALUES (3987777, 1261444, 9785547, 'GV8');
INSERT INTO bookings VALUES (2475037, 1746376, 1880363, 'HT3');
INSERT INTO bookings VALUES (5033974, 3119119, 7641044, 'TL5');
INSERT INTO bookings VALUES (8365495, 6189851, 5525253, 'SH3');
INSERT INTO bookings VALUES (4869329, 6374777, 9811654, 'WI2');
INSERT INTO bookings VALUES (4192442, 1704206, 9619648, 'UE8');
INSERT INTO bookings VALUES (5717478, 1837321, 2425569, 'ZX7');
INSERT INTO bookings VALUES (3123916, 8143345, 2307845, 'NU8');
INSERT INTO bookings VALUES (3833512, 3579945, 6903320, 'CK3');
INSERT INTO bookings VALUES (8069539, 9234874, 4702349, 'OM8');
INSERT INTO bookings VALUES (8562259, 6223734, 2857093, 'VC8');
INSERT INTO bookings VALUES (2331758, 9818865, 2941766, 'GD6');
INSERT INTO bookings VALUES (8529356, 8809355, 4326064, 'VW7');
INSERT INTO bookings VALUES (9213632, 8722478, 4194446, 'NI1');
INSERT INTO bookings VALUES (8448360, 2889536, 2039165, 'YD9');
INSERT INTO bookings VALUES (4799874, 6267960, 4064269, 'WE3');
INSERT INTO bookings VALUES (1636609, 4193824, 6828554, 'IE7');
INSERT INTO bookings VALUES (5281574, 5313411, 2537781, 'BW7');
INSERT INTO bookings VALUES (2641897, 6006229, 9055884, 'DZ0');
INSERT INTO bookings VALUES (7788809, 6263270, 8122834, 'YZ6');
INSERT INTO bookings VALUES (2527611, 2366495, 4810513, 'HU6');
INSERT INTO bookings VALUES (4263270, 3421166, 3999881, 'ZL4');
INSERT INTO bookings VALUES (9591212, 8002984, 9276785, 'PH2');
INSERT INTO bookings VALUES (7453216, 3869735, 2192077, 'BY4');
INSERT INTO bookings VALUES (3380602, 6679073, 5701348, 'UE4');
INSERT INTO bookings VALUES (4752708, 5986467, 5598455, 'RH7');
INSERT INTO bookings VALUES (9639139, 3312297, 4035409, 'DH5');
INSERT INTO bookings VALUES (5195662, 9729725, 1711382, 'UG5');
INSERT INTO bookings VALUES (2269485, 8857673, 9276785, 'EP3');
INSERT INTO bookings VALUES (7562278, 7633478, 3966372, 'NY9');
INSERT INTO bookings VALUES (5607235, 7166148, 1377313, 'IC0');
INSERT INTO bookings VALUES (4404880, 8223359, 1314281, 'JG3');
INSERT INTO bookings VALUES (6573802, 5294370, 4015274, 'WU6');
INSERT INTO bookings VALUES (4412251, 9556164, 9596380, 'XE1');
INSERT INTO bookings VALUES (4808650, 8426688, 5195112, 'DU6');
INSERT INTO bookings VALUES (4361049, 2968756, 2175244, 'KE2');
INSERT INTO bookings VALUES (7332317, 1798863, 5239802, 'BH6');
INSERT INTO bookings VALUES (1213721, 1655132, 3247135, 'MK8');
INSERT INTO bookings VALUES (6657764, 5829457, 3850849, 'DE2');
INSERT INTO bookings VALUES (3970870, 2859466, 3618054, 'SN4');
INSERT INTO bookings VALUES (3697521, 8302761, 2679710, 'SL3');
INSERT INTO bookings VALUES (5636068, 4388664, 2158368, 'LJ8');
INSERT INTO bookings VALUES (3220268, 1962123, 5206824, 'OS4');
INSERT INTO bookings VALUES (1338413, 1791136, 7613947, 'GK0');
INSERT INTO bookings VALUES (1806142, 3421166, 4156216, 'EB7');
INSERT INTO bookings VALUES (9446427, 7319987, 4785921, 'IT6');
INSERT INTO bookings VALUES (9487328, 4979903, 9850867, 'SL4');
INSERT INTO bookings VALUES (4041420, 6258036, 4295324, 'RU7');
INSERT INTO bookings VALUES (4100138, 6428559, 2501189, 'UM5');
INSERT INTO bookings VALUES (9097992, 7319987, 8850428, 'NN8');
INSERT INTO bookings VALUES (4174003, 4258582, 1697248, 'AT2');
INSERT INTO bookings VALUES (4829779, 9818865, 6267126, 'RV2');
INSERT INTO bookings VALUES (6198504, 9818865, 1821838, 'EK1');
INSERT INTO bookings VALUES (5906593, 2511352, 8328746, 'VV3');
INSERT INTO bookings VALUES (3320085, 8587478, 9189921, 'PK4');
INSERT INTO bookings VALUES (3134990, 3187050, 1214428, 'HD9');
INSERT INTO bookings VALUES (5955343, 1844360, 6248839, 'AS1');
INSERT INTO bookings VALUES (3235811, 3484044, 2196886, 'HN6');
INSERT INTO bookings VALUES (7964011, 2773932, 4157390, 'EA7');
INSERT INTO bookings VALUES (7175327, 1502860, 1377313, 'LU8');
INSERT INTO bookings VALUES (8477443, 3529196, 4552200, 'OA7');
INSERT INTO bookings VALUES (2102840, 6320078, 5210727, 'CK9');
INSERT INTO bookings VALUES (4482487, 3187050, 3584655, 'ZS9');
INSERT INTO bookings VALUES (2809140, 2968756, 7680422, 'PV5');
INSERT INTO bookings VALUES (4438234, 1607727, 8352518, 'GE7');
INSERT INTO bookings VALUES (7067569, 6223734, 2804613, 'VE6');
INSERT INTO bookings VALUES (6426174, 9729725, 4321051, 'RU7');
INSERT INTO bookings VALUES (2482058, 4921263, 3850849, 'HS6');
INSERT INTO bookings VALUES (5152550, 9649823, 1066889, 'VL7');
INSERT INTO bookings VALUES (2596555, 5829457, 6588748, 'ZW2');
INSERT INTO bookings VALUES (8658884, 4921263, 5807422, 'CA7');
INSERT INTO bookings VALUES (5677842, 6679073, 9023405, 'PY8');
INSERT INTO bookings VALUES (2636561, 2289394, 4552200, 'RX7');
INSERT INTO bookings VALUES (7540337, 1174943, 1419873, 'NR2');
INSERT INTO bookings VALUES (2458480, 8426688, 2158368, 'XX3');
INSERT INTO bookings VALUES (5242203, 1902792, 4815594, 'YV9');
INSERT INTO bookings VALUES (9359260, 9263532, 8640613, 'DZ9');
INSERT INTO bookings VALUES (5494314, 2248845, 4721292, 'BW8');
INSERT INTO bookings VALUES (9787814, 2859466, 4035409, 'ZK9');
INSERT INTO bookings VALUES (1979705, 8302761, 4015274, 'NR6');
INSERT INTO bookings VALUES (2036993, 8451341, 8083407, 'HA0');
INSERT INTO bookings VALUES (3001765, 4107386, 8017605, 'FY1');
INSERT INTO bookings VALUES (1127991, 6114226, 1090550, 'TP5');
INSERT INTO bookings VALUES (3400525, 4477619, 6106275, 'HM0');
INSERT INTO bookings VALUES (8914887, 7690728, 4281450, 'SD7');
INSERT INTO bookings VALUES (1279176, 6267960, 8445271, 'GM0');
INSERT INTO bookings VALUES (7531078, 4949746, 1480900, 'ES1');
INSERT INTO bookings VALUES (8637774, 4657113, 9614378, 'CC5');
INSERT INTO bookings VALUES (6980439, 6223734, 5690892, 'UT8');
INSERT INTO bookings VALUES (8992112, 3935896, 4015274, 'SP4');
INSERT INTO bookings VALUES (6226660, 1704206, 8481787, 'IH2');
INSERT INTO bookings VALUES (6068679, 6183353, 6588748, 'NA7');
INSERT INTO bookings VALUES (1264319, 6263270, 8461888, 'JK0');
INSERT INTO bookings VALUES (3986724, 1746376, 1480900, 'JP4');
INSERT INTO bookings VALUES (2573581, 2782519, 2461986, 'DG8');
INSERT INTO bookings VALUES (4016621, 9556164, 9927298, 'RZ2');
INSERT INTO bookings VALUES (7838012, 6060689, 9619648, 'WC7');
INSERT INTO bookings VALUES (4612024, 2259507, 1581663, 'NC0');
INSERT INTO bookings VALUES (8808309, 8426688, 3483656, 'WI8');
INSERT INTO bookings VALUES (2834105, 7088291, 5465684, 'VH4');
INSERT INTO bookings VALUES (9828697, 6223734, 4678799, 'HF5');
INSERT INTO bookings VALUES (6423638, 1261444, 8277373, 'SW8');
INSERT INTO bookings VALUES (6060646, 1174943, 7790392, 'SI2');
INSERT INTO bookings VALUES (1820028, 6223734, 9658154, 'LQ7');
INSERT INTO bookings VALUES (1759848, 3579945, 9023405, 'HM7');
INSERT INTO bookings VALUES (2431123, 9529225, 2675265, 'QZ4');
INSERT INTO bookings VALUES (8791889, 6114226, 3892467, 'YB7');
INSERT INTO bookings VALUES (5639047, 5294370, 4815594, 'VI9');
INSERT INTO bookings VALUES (1822710, 3921894, 1180916, 'ZD7');
INSERT INTO bookings VALUES (3934888, 2073702, 6389458, 'KB2');
INSERT INTO bookings VALUES (6509222, 6267960, 7846781, 'KF5');
INSERT INTO bookings VALUES (7723921, 6374777, 3555472, 'HC0');
INSERT INTO bookings VALUES (2494794, 7953981, 8481787, 'UQ1');
INSERT INTO bookings VALUES (4915697, 1174943, 1198790, 'DL0');
INSERT INTO bookings VALUES (5064980, 9649823, 5472312, 'SV2');
INSERT INTO bookings VALUES (6875390, 2773932, 4035409, 'QS4');
INSERT INTO bookings VALUES (8770406, 4949746, 5424014, 'QH8');
INSERT INTO bookings VALUES (6709450, 7319987, 2175211, 'NS0');
INSERT INTO bookings VALUES (8063325, 2289394, 9734614, 'PZ4');
INSERT INTO bookings VALUES (8726359, 3187050, 3228601, 'OM9');
INSERT INTO bookings VALUES (1226849, 1174943, 4801865, 'ET5');
INSERT INTO bookings VALUES (6579014, 9750938, 9127407, 'NY5');
INSERT INTO bookings VALUES (2136723, 6060689, 3483656, 'GA2');
INSERT INTO bookings VALUES (5413492, 6042665, 7213409, 'RH2');
INSERT INTO bookings VALUES (8143723, 7255841, 9547448, 'TU2');
INSERT INTO bookings VALUES (8058618, 7690728, 3492047, 'LB2');
INSERT INTO bookings VALUES (2593746, 3915114, 9596380, 'UQ1');
INSERT INTO bookings VALUES (3063467, 2557574, 5598455, 'NK9');
INSERT INTO bookings VALUES (6712084, 3080030, 3859791, 'HC4');
INSERT INTO bookings VALUES (9063136, 2360481, 1576965, 'YG8');
INSERT INTO bookings VALUES (8155841, 2259507, 4281450, 'NF6');
INSERT INTO bookings VALUES (9195341, 4258582, 8648087, 'BK9');
INSERT INTO bookings VALUES (3832668, 3622420, 9015573, 'ZL7');
INSERT INTO bookings VALUES (2860595, 8432291, 9175387, 'BH0');
INSERT INTO bookings VALUES (9966045, 5829457, 5788038, 'AA9');
INSERT INTO bookings VALUES (5514789, 8809355, 7192991, 'ZS3');
INSERT INTO bookings VALUES (9715125, 4479365, 4639238, 'KR3');
INSERT INTO bookings VALUES (4332886, 1870775, 8418693, 'OZ2');
INSERT INTO bookings VALUES (3774049, 1864198, 3472515, 'CR1');
INSERT INTO bookings VALUES (7576288, 7088291, 7864800, 'CH9');
INSERT INTO bookings VALUES (6136534, 4863181, 9785547, 'KK0');
INSERT INTO bookings VALUES (1698019, 3484044, 6828554, 'FL0');
INSERT INTO bookings VALUES (7524181, 3622420, 4898728, 'PT7');
INSERT INTO bookings VALUES (6554521, 2105891, 7810492, 'RF9');
INSERT INTO bookings VALUES (7416422, 1205461, 9658154, 'HU1');
INSERT INTO bookings VALUES (1882313, 8300125, 7706183, 'SQ0');
INSERT INTO bookings VALUES (6685413, 4575301, 4931370, 'HR5');
INSERT INTO bookings VALUES (1649969, 2086209, 6772805, 'HO0');
INSERT INTO bookings VALUES (7966119, 1655132, 9964612, 'IO5');
INSERT INTO bookings VALUES (3039514, 9459094, 1480900, 'FT6');
INSERT INTO bookings VALUES (2496448, 9992029, 8785975, 'YJ9');
INSERT INTO bookings VALUES (6765802, 3915114, 9932152, 'DL4');
INSERT INTO bookings VALUES (3336035, 9556164, 6668339, 'FH1');
INSERT INTO bookings VALUES (2183127, 6267960, 2795337, 'XS9');
INSERT INTO bookings VALUES (6147462, 7908643, 7761019, 'OH6');
INSERT INTO bookings VALUES (1368575, 8576605, 7259613, 'YA0');
INSERT INTO bookings VALUES (2321911, 9750938, 8705092, 'TD4');
INSERT INTO bookings VALUES (6617177, 4543958, 6146745, 'HU9');
INSERT INTO bookings VALUES (2223586, 8451341, 2505147, 'AB6');
INSERT INTO bookings VALUES (4795350, 8451341, 9810821, 'JB0');
INSERT INTO bookings VALUES (2022153, 6689162, 4223990, 'ZH0');
INSERT INTO bookings VALUES (5918384, 3579945, 4593725, 'KL3');
INSERT INTO bookings VALUES (7300246, 9649823, 2795337, 'OL6');
INSERT INTO bookings VALUES (7945123, 5340565, 6363738, 'RF5');
INSERT INTO bookings VALUES (3829961, 3312491, 3745191, 'WB0');
INSERT INTO bookings VALUES (3133772, 7088291, 3191504, 'HW6');
INSERT INTO bookings VALUES (5646832, 7088291, 9811654, 'TH6');
INSERT INTO bookings VALUES (8627625, 8587478, 9225913, 'VD1');
INSERT INTO bookings VALUES (9514228, 1261444, 1774016, 'KB4');
INSERT INTO bookings VALUES (5265400, 8485318, 5701348, 'HX1');
INSERT INTO bookings VALUES (1453152, 4949746, 1603779, 'BR5');
INSERT INTO bookings VALUES (9019699, 2302197, 2158368, 'KM1');
INSERT INTO bookings VALUES (1972395, 5313411, 2857093, 'PH9');
INSERT INTO bookings VALUES (4149865, 8432291, 1302864, 'AU0');
INSERT INTO bookings VALUES (3881819, 2073702, 4544210, 'YN4');
INSERT INTO bookings VALUES (8288176, 9715012, 8017605, 'MO1');
INSERT INTO bookings VALUES (1541948, 4808931, 6828554, 'WE1');
INSERT INTO bookings VALUES (6208830, 3312491, 9177031, 'QO8');
INSERT INTO bookings VALUES (8620613, 2889536, 3352197, 'NY2');
INSERT INTO bookings VALUES (1718711, 1704206, 4463157, 'GU8');
INSERT INTO bookings VALUES (8068358, 1842176, 1697522, 'MP4');
INSERT INTO bookings VALUES (8255302, 2782519, 6013334, 'GF4');
INSERT INTO bookings VALUES (9377753, 2366495, 2307845, 'WW3');
INSERT INTO bookings VALUES (5905477, 1174943, 2741413, 'EN1');
INSERT INTO bookings VALUES (9564345, 9750938, 7457237, 'YV5');
INSERT INTO bookings VALUES (3001512, 2360481, 2505147, 'NN3');
INSERT INTO bookings VALUES (6746216, 2859466, 2941766, 'WQ1');
INSERT INTO bookings VALUES (8851975, 7705522, 6187861, 'OU5');
INSERT INTO bookings VALUES (6220837, 1061752, 2795337, 'TE9');
INSERT INTO bookings VALUES (2755374, 1351139, 8445271, 'FS4');
INSERT INTO bookings VALUES (2560426, 8666395, 2142586, 'DW4');
INSERT INTO bookings VALUES (4994757, 6245295, 4295324, 'SI9');
INSERT INTO bookings VALUES (6314430, 5340565, 9839793, 'MT8');
INSERT INTO bookings VALUES (1733131, 4092265, 8381774, 'YU3');
INSERT INTO bookings VALUES (1951563, 3921894, 9972100, 'CF8');
INSERT INTO bookings VALUES (3091748, 7854522, 8145311, 'UX5');
INSERT INTO bookings VALUES (1118301, 6115526, 9972100, 'BE7');
INSERT INTO bookings VALUES (7832228, 7623746, 9667578, 'NL0');
INSERT INTO bookings VALUES (5331016, 8809355, 5361338, 'WF6');
INSERT INTO bookings VALUES (4105012, 4543958, 2709864, 'CW7');
INSERT INTO bookings VALUES (5297566, 5952622, 4159813, 'JA3');
INSERT INTO bookings VALUES (6525465, 4258582, 3050358, 'OD4');
INSERT INTO bookings VALUES (7228926, 9849862, 3158988, 'IN5');
INSERT INTO bookings VALUES (1391851, 7280935, 1074495, 'ST3');
INSERT INTO bookings VALUES (4589645, 4808931, 6272464, 'XW8');
INSERT INTO bookings VALUES (4125974, 2302197, 3960115, 'EQ2');
INSERT INTO bookings VALUES (2371504, 3484044, 9362606, 'LM2');
INSERT INTO bookings VALUES (3272388, 2459324, 6953601, 'CL3');
INSERT INTO bookings VALUES (9454406, 7908643, 7781431, 'MH0');
INSERT INTO bookings VALUES (9600528, 7623746, 4035409, 'SX5');
INSERT INTO bookings VALUES (1728928, 8426688, 9596380, 'PE8');
INSERT INTO bookings VALUES (7358179, 8065018, 2709864, 'RO0');
INSERT INTO bookings VALUES (2325795, 3160470, 6389458, 'UM6');
INSERT INTO bookings VALUES (1545718, 9849862, 5361338, 'NV0');
INSERT INTO bookings VALUES (2625021, 2259507, 8339797, 'HG7');
INSERT INTO bookings VALUES (8205384, 5829457, 6527136, 'AQ4');
INSERT INTO bookings VALUES (8461586, 7043484, 5502985, 'UL4');
INSERT INTO bookings VALUES (1743821, 5601919, 1965467, 'JT8');
INSERT INTO bookings VALUES (2324898, 8857673, 8031728, 'RI5');
INSERT INTO bookings VALUES (9508810, 5761830, 6013334, 'RM5');
INSERT INTO bookings VALUES (1325261, 8223359, 8260829, 'UL6');
INSERT INTO bookings VALUES (4216709, 2759085, 2683985, 'RN5');
INSERT INTO bookings VALUES (1567519, 6014442, 1724393, 'DN0');
INSERT INTO bookings VALUES (5580585, 8302761, 7706183, 'YG2');
INSERT INTO bookings VALUES (6053665, 4681603, 3859791, 'TA2');
INSERT INTO bookings VALUES (6926013, 7319987, 2142586, 'HO2');
INSERT INTO bookings VALUES (1083251, 4921263, 7440330, 'BV1');
INSERT INTO bookings VALUES (8005814, 4092265, 4321051, 'HH3');
INSERT INTO bookings VALUES (4242770, 6223734, 3495038, 'RR4');
INSERT INTO bookings VALUES (3294954, 7319987, 6106275, 'MK9');
INSERT INTO bookings VALUES (4703952, 9946765, 1800962, 'LB5');
INSERT INTO bookings VALUES (8099537, 8105591, 9785547, 'LS0');
INSERT INTO bookings VALUES (6114967, 4391915, 2836301, 'FM9');
INSERT INTO bookings VALUES (1636410, 4092265, 4081205, 'JE8');
INSERT INTO bookings VALUES (6624988, 3312491, 8031728, 'BS8');
INSERT INTO bookings VALUES (8351116, 8809355, 5599578, 'QK4');
INSERT INTO bookings VALUES (8370100, 4863181, 7192991, 'VP7');
INSERT INTO bookings VALUES (3647321, 5829457, 4478205, 'QD7');
INSERT INTO bookings VALUES (5977092, 2254657, 2355466, 'SU9');
INSERT INTO bookings VALUES (1647390, 9529225, 8638442, 'XJ9');
INSERT INTO bookings VALUES (2984102, 6223734, 1671438, 'AW4');
INSERT INTO bookings VALUES (2958434, 1205461, 8503884, 'GH8');
INSERT INTO bookings VALUES (8929507, 5601919, 7565616, 'JN0');
INSERT INTO bookings VALUES (7386996, 8143345, 7711156, 'OS4');
INSERT INTO bookings VALUES (3813060, 8857673, 4785921, 'KX2');
INSERT INTO bookings VALUES (9922118, 1813456, 9155088, 'QO6');
INSERT INTO bookings VALUES (2743671, 2968756, 8461888, 'IM3');
INSERT INTO bookings VALUES (6049634, 6060689, 7711156, 'LV2');
INSERT INTO bookings VALUES (7597698, 8485318, 9262470, 'UO6');
INSERT INTO bookings VALUES (3348939, 1734800, 2030959, 'QU7');
INSERT INTO bookings VALUES (3657295, 2086209, 3050358, 'ZJ6');
INSERT INTO bookings VALUES (4813306, 1472261, 4466263, 'YU7');
INSERT INTO bookings VALUES (4958219, 3187050, 3555472, 'PP6');
INSERT INTO bookings VALUES (3037372, 6115526, 7457237, 'AV1');
INSERT INTO bookings VALUES (2376671, 3187050, 8966311, 'XZ9');
INSERT INTO bookings VALUES (9904895, 6258036, 9984783, 'TD0');
INSERT INTO bookings VALUES (2246514, 6267960, 5022096, 'EO8');
INSERT INTO bookings VALUES (4200469, 6496439, 1724393, 'ZS3');
INSERT INTO bookings VALUES (8126432, 8302761, 1965467, 'QS0');
INSERT INTO bookings VALUES (2858548, 1734800, 6389458, 'TA8');
INSERT INTO bookings VALUES (6475819, 2254657, 9846670, 'LK6');
INSERT INTO bookings VALUES (4121259, 3953958, 1107508, 'OS1');
INSERT INTO bookings VALUES (6568509, 5829457, 3299236, 'QW1');
INSERT INTO bookings VALUES (1522869, 6945275, 5546729, 'WP2');
INSERT INTO bookings VALUES (3254162, 1607727, 5195633, 'KX0');
INSERT INTO bookings VALUES (1753670, 8647498, 1724393, 'SD3');
INSERT INTO bookings VALUES (5464486, 3312491, 9773147, 'JO8');
INSERT INTO bookings VALUES (6656086, 6679073, 2650238, 'XH5');
INSERT INTO bookings VALUES (8655233, 1849475, 5951111, 'SV4');
INSERT INTO bookings VALUES (1266691, 2366495, 8352518, 'ZM4');
INSERT INTO bookings VALUES (8463289, 6114226, 4898728, 'RF8');
INSERT INTO bookings VALUES (4476449, 5626726, 9175387, 'QA8');
INSERT INTO bookings VALUES (8694091, 4657113, 5022096, 'MA3');
INSERT INTO bookings VALUES (2790448, 1798863, 6668339, 'GI0');
INSERT INTO bookings VALUES (8053359, 7690728, 5077747, 'ZE8');
INSERT INTO bookings VALUES (9954460, 3520175, 9057125, 'WS0');
INSERT INTO bookings VALUES (1864909, 3869735, 1908211, 'UI6');
INSERT INTO bookings VALUES (3928892, 7690728, 1111646, 'AR6');
INSERT INTO bookings VALUES (8277185, 2768253, 8016636, 'NM2');
INSERT INTO bookings VALUES (1700122, 1837321, 8083407, 'XQ2');
INSERT INTO bookings VALUES (3491853, 8065018, 1711382, 'LM0');
INSERT INTO bookings VALUES (5394598, 1174943, 8850428, 'YW1');
INSERT INTO bookings VALUES (3374974, 9529225, 5210727, 'GH6');
INSERT INTO bookings VALUES (2987053, 1157460, 7641044, 'JF4');
INSERT INTO bookings VALUES (4700892, 1351139, 7616997, 'PA9');
INSERT INTO bookings VALUES (8971446, 9992029, 6948465, 'CH5');
INSERT INTO bookings VALUES (2045050, 2889536, 9262470, 'BZ9');
INSERT INTO bookings VALUES (5858830, 1205461, 9045426, 'GL2');
INSERT INTO bookings VALUES (2322573, 5294370, 3618054, 'AI5');
INSERT INTO bookings VALUES (3387573, 3622420, 9658154, 'IZ3');
INSERT INTO bookings VALUES (5196613, 3312297, 9964612, 'YL2');
INSERT INTO bookings VALUES (9989630, 6042665, 3610838, 'SZ2');
INSERT INTO bookings VALUES (7902774, 3866217, 4785921, 'UA2');
INSERT INTO bookings VALUES (3145253, 9459094, 8209304, 'QA2');
INSERT INTO bookings VALUES (2729568, 1502860, 6953601, 'MY2');
INSERT INTO bookings VALUES (7209030, 5294370, 5195112, 'PJ0');
INSERT INTO bookings VALUES (6542838, 6679073, 2683985, 'OP4');
INSERT INTO bookings VALUES (2306129, 1864198, 3472515, 'JH7');
INSERT INTO bookings VALUES (8826862, 2248845, 7647528, 'BF5');
INSERT INTO bookings VALUES (8962399, 1174943, 7870543, 'VZ9');
INSERT INTO bookings VALUES (4282247, 2773932, 3492047, 'ZE8');
INSERT INTO bookings VALUES (5446981, 9263532, 4281450, 'EK9');
INSERT INTO bookings VALUES (5446814, 8666395, 8785975, 'LG8');
INSERT INTO bookings VALUES (4826992, 7166148, 4581898, 'XO8');
INSERT INTO bookings VALUES (7690662, 1261444, 4915592, 'BX6');
INSERT INTO bookings VALUES (2055638, 4762668, 5361338, 'IH6');
INSERT INTO bookings VALUES (2644821, 1502860, 3492047, 'GG4');
INSERT INTO bookings VALUES (1888576, 1472261, 6732867, 'DI8');
INSERT INTO bookings VALUES (6827349, 8426688, 4914056, 'PX3');
INSERT INTO bookings VALUES (3959005, 2711973, 8076478, 'IR6');
INSERT INTO bookings VALUES (4392455, 6183353, 6631303, 'GQ3');
INSERT INTO bookings VALUES (3834166, 3187050, 9015573, 'CX6');
INSERT INTO bookings VALUES (8015852, 1864198, 7320012, 'KD5');
INSERT INTO bookings VALUES (2610673, 4949746, 5266389, 'QP2');
INSERT INTO bookings VALUES (1242912, 4657113, 6732867, 'RH8');
INSERT INTO bookings VALUES (2505690, 3869735, 8209304, 'AZ3');
INSERT INTO bookings VALUES (5797415, 9401355, 6841871, 'FQ6');
INSERT INTO bookings VALUES (9747004, 5340565, 7259613, 'GP7');
INSERT INTO bookings VALUES (1539702, 6945275, 8241641, 'KW3');
INSERT INTO bookings VALUES (2377047, 7246935, 2501189, 'RL8');
INSERT INTO bookings VALUES (4042479, 4657113, 7726224, 'YG1');
INSERT INTO bookings VALUES (8336327, 4258582, 3610838, 'PI8');
INSERT INTO bookings VALUES (7850119, 8666395, 4051352, 'GP7');
INSERT INTO bookings VALUES (1532255, 3443254, 3738528, 'XJ8');
INSERT INTO bookings VALUES (4979000, 6223734, 9619648, 'WO0');
INSERT INTO bookings VALUES (1377697, 3907283, 8638724, 'JX3');
INSERT INTO bookings VALUES (4074105, 1261444, 1294788, 'YB3');
INSERT INTO bookings VALUES (7723074, 1655132, 5088440, 'JN8');
INSERT INTO bookings VALUES (7833783, 5294370, 5807422, 'CM1');
INSERT INTO bookings VALUES (2685495, 1351139, 4785921, 'HC4');
INSERT INTO bookings VALUES (1888628, 7246935, 2070779, 'UL6');
INSERT INTO bookings VALUES (8071448, 1174943, 3301631, 'KG4');
INSERT INTO bookings VALUES (9194609, 5646952, 5347206, 'PV3');
INSERT INTO bookings VALUES (1022632, 8223359, 5195633, 'SX6');
INSERT INTO bookings VALUES (8186188, 7854522, 4581898, 'NJ5');
INSERT INTO bookings VALUES (7058192, 8485318, 7369733, 'ET6');
INSERT INTO bookings VALUES (1621893, 9818865, 8224455, 'AX7');
INSERT INTO bookings VALUES (8827504, 1837321, 2675265, 'BZ1');
INSERT INTO bookings VALUES (7717140, 2759085, 4557762, 'PC0');
INSERT INTO bookings VALUES (2773041, 1607727, 2175244, 'KN4');
INSERT INTO bookings VALUES (3463423, 9818865, 6841871, 'AL4');
INSERT INTO bookings VALUES (5341699, 5952622, 1418653, 'WV3');
INSERT INTO bookings VALUES (3007005, 2889536, 4710715, 'CW2');
INSERT INTO bookings VALUES (2402641, 8002984, 3618054, 'SM0');
INSERT INTO bookings VALUES (5418373, 4657113, 5088440, 'AP5');
INSERT INTO bookings VALUES (3290286, 2557574, 4042135, 'BQ5');
INSERT INTO bookings VALUES (6781834, 6374777, 2577671, 'YE6');
INSERT INTO bookings VALUES (7527638, 2366495, 8198480, 'FZ8');
INSERT INTO bookings VALUES (8514189, 8587478, 3960115, 'AV4');
INSERT INTO bookings VALUES (4871446, 8143345, 3158988, 'FY1');
INSERT INTO bookings VALUES (4595969, 1061752, 5424014, 'WE4');
INSERT INTO bookings VALUES (3522286, 5626726, 6013334, 'PK1');
INSERT INTO bookings VALUES (3051786, 6589561, 2196886, 'MQ5');
INSERT INTO bookings VALUES (6918818, 4391915, 6631303, 'AA6');
INSERT INTO bookings VALUES (5941373, 7224264, 4080944, 'AI5');
INSERT INTO bookings VALUES (1877651, 1704206, 9582773, 'OV8');
INSERT INTO bookings VALUES (7180247, 8722478, 1377313, 'NR7');
INSERT INTO bookings VALUES (8126221, 6183353, 5788038, 'JC9');
INSERT INTO bookings VALUES (5754837, 8576605, 7864800, 'YD1');
INSERT INTO bookings VALUES (7222178, 3520175, 9798827, 'HS0');
INSERT INTO bookings VALUES (8872650, 9992029, 4042135, 'IJ6');
INSERT INTO bookings VALUES (3010313, 3422980, 9798827, 'MW6');
INSERT INTO bookings VALUES (2845759, 8666395, 6657894, 'IQ7');
INSERT INTO bookings VALUES (6998551, 8485318, 1214428, 'SK3');
INSERT INTO bookings VALUES (1683213, 1902792, 2200893, 'VK4');
INSERT INTO bookings VALUES (3391775, 8666395, 8126573, 'IT4');
INSERT INTO bookings VALUES (1803440, 4557560, 8209304, 'IT3');
INSERT INTO bookings VALUES (1816132, 2366495, 2650238, 'KX8');
INSERT INTO bookings VALUES (8136369, 5986467, 3247135, 'TA5');
INSERT INTO bookings VALUES (3262088, 7255841, 4223990, 'SL1');
INSERT INTO bookings VALUES (3555456, 3915114, 9798827, 'LX2');
INSERT INTO bookings VALUES (4359587, 6014442, 4923882, 'AT2');
INSERT INTO bookings VALUES (6004841, 4979903, 6743903, 'CR1');
INSERT INTO bookings VALUES (2710513, 2270255, 8418693, 'GK1');
INSERT INTO bookings VALUES (6584837, 1844360, 9811654, 'AK1');
INSERT INTO bookings VALUES (3539550, 2105891, 1294788, 'RS6');
INSERT INTO bookings VALUES (8714783, 2768253, 2577671, 'LJ8');
INSERT INTO bookings VALUES (5730960, 4557560, 1302864, 'UC5');
INSERT INTO bookings VALUES (7045937, 4092265, 5566072, 'UN0');
INSERT INTO bookings VALUES (2777109, 6589561, 2175211, 'KD6');
INSERT INTO bookings VALUES (7767346, 8587478, 8996307, 'FJ7');
INSERT INTO bookings VALUES (4704770, 8002984, 9362606, 'EF1');
INSERT INTO bookings VALUES (6412330, 1157460, 8996307, 'XT9');
INSERT INTO bookings VALUES (1843041, 8666395, 3281576, 'WR2');
INSERT INTO bookings VALUES (5916114, 8065018, 9177031, 'RA8');
INSERT INTO bookings VALUES (3170126, 8105591, 8339797, 'JN2');
INSERT INTO bookings VALUES (8559316, 5626726, 9262470, 'DF3');
INSERT INTO bookings VALUES (4079855, 9811727, 2262071, 'RA9');
INSERT INTO bookings VALUES (7014583, 2366495, 7680422, 'ME2');
INSERT INTO bookings VALUES (7140716, 4921263, 1480900, 'IP3');
INSERT INTO bookings VALUES (1518657, 6245295, 3855300, 'KJ5');
INSERT INTO bookings VALUES (2884513, 6115526, 5195112, 'YU0');
INSERT INTO bookings VALUES (6680947, 7953981, 5807422, 'GE9');
INSERT INTO bookings VALUES (4025461, 2859466, 6828554, 'OQ9');
INSERT INTO bookings VALUES (6103740, 9529225, 1965467, 'QI5');
INSERT INTO bookings VALUES (5827883, 6669014, 7748786, 'XV2');
INSERT INTO bookings VALUES (5454215, 1962123, 1294788, 'SN7');
INSERT INTO bookings VALUES (8455566, 7088291, 5951111, 'IP2');
INSERT INTO bookings VALUES (8432683, 6042665, 1697248, 'PA1');
INSERT INTO bookings VALUES (2697008, 6115526, 1528414, 'AE8');
INSERT INTO bookings VALUES (9295244, 6006229, 2665930, 'GH3');
INSERT INTO bookings VALUES (3884329, 3536172, 8352518, 'OK2');
INSERT INTO bookings VALUES (5780744, 4258582, 1697248, 'CA9');
INSERT INTO bookings VALUES (6209689, 6669014, 4931370, 'XP6');
INSERT INTO bookings VALUES (1027239, 8065018, 6421577, 'XL4');
INSERT INTO bookings VALUES (7731941, 9992029, 1302864, 'RK8');
INSERT INTO bookings VALUES (2547183, 4762668, 9362606, 'FD8');
INSERT INTO bookings VALUES (6357125, 3536172, 4544210, 'KO2');
INSERT INTO bookings VALUES (3069112, 6589561, 7636291, 'EA6');
INSERT INTO bookings VALUES (9439332, 6689162, 7815690, 'GD9');
INSERT INTO bookings VALUES (3801415, 5952622, 9610885, 'QV5');
INSERT INTO bookings VALUES (2972913, 1351139, 5664792, 'XN6');
INSERT INTO bookings VALUES (2139265, 2366495, 7922384, 'CY8');
INSERT INTO bookings VALUES (4797911, 1472261, 8635685, 'ME0');
INSERT INTO bookings VALUES (6793046, 4557560, 4931370, 'EQ5');
INSERT INTO bookings VALUES (7352020, 7043484, 8705092, 'EB8');
INSERT INTO bookings VALUES (7880212, 9556164, 5206824, 'XJ8');
INSERT INTO bookings VALUES (2270104, 4543958, 5266389, 'DQ4');
INSERT INTO bookings VALUES (4477822, 6183353, 1302864, 'HC0');
INSERT INTO bookings VALUES (8027754, 1502860, 3228601, 'QN5');
INSERT INTO bookings VALUES (8187621, 5626726, 8102376, 'GZ1');
INSERT INTO bookings VALUES (4441575, 6679073, 5088440, 'KY9');
INSERT INTO bookings VALUES (5055492, 2768253, 4810513, 'GJ8');
INSERT INTO bookings VALUES (5802980, 1842176, 6815575, 'GL9');
INSERT INTO bookings VALUES (5076023, 2270255, 6631303, 'QZ3');
INSERT INTO bookings VALUES (3001895, 8432291, 6417041, 'GA1');
INSERT INTO bookings VALUES (6805742, 4979903, 9773147, 'YN0');
INSERT INTO bookings VALUES (6381205, 9581977, 2684823, 'LH0');
INSERT INTO bookings VALUES (5214058, 2086209, 8076478, 'JV9');
INSERT INTO bookings VALUES (1769866, 6114226, 1340631, 'YO3');
INSERT INTO bookings VALUES (9471134, 7633478, 2505147, 'XZ8');
INSERT INTO bookings VALUES (4983865, 5601919, 7748786, 'DO6');
INSERT INTO bookings VALUES (1206344, 6183353, 4064269, 'BY5');
INSERT INTO bookings VALUES (1345698, 8223359, 8944024, 'SQ1');
INSERT INTO bookings VALUES (5421921, 6482517, 9262470, 'JO0');
INSERT INTO bookings VALUES (8256472, 4390606, 6815575, 'RI9');
INSERT INTO bookings VALUES (4503134, 1061752, 7821479, 'NF0');
INSERT INTO bookings VALUES (3143908, 9581977, 9846670, 'HP0');
INSERT INTO bookings VALUES (8318665, 9529225, 3872165, 'ZT0');
INSERT INTO bookings VALUES (9404584, 9946765, 5967392, 'LB4');
INSERT INTO bookings VALUES (4314400, 4522818, 4651353, 'YJ6');
INSERT INTO bookings VALUES (9864800, 9849862, 5664792, 'RF9');
INSERT INTO bookings VALUES (8059901, 9946765, 7922384, 'IS9');
INSERT INTO bookings VALUES (9094684, 6428559, 1581663, 'HX4');
INSERT INTO bookings VALUES (8633428, 8143345, 9008878, 'VD3');
INSERT INTO bookings VALUES (2674136, 5345727, 7748786, 'XJ0');
INSERT INTO bookings VALUES (7036410, 1092588, 4985078, 'XN0');
INSERT INTO bookings VALUES (3125478, 4193824, 1817321, 'QW5');
INSERT INTO bookings VALUES (9615843, 9649823, 7870543, 'RC3');
INSERT INTO bookings VALUES (5800352, 8563345, 8339797, 'LM3');
INSERT INTO bookings VALUES (3161330, 9924779, 6828554, 'SN0');
INSERT INTO bookings VALUES (8388649, 2289394, 2129070, 'RZ4');
INSERT INTO bookings VALUES (6392970, 1798863, 2941766, 'OT5');
INSERT INTO bookings VALUES (6779608, 5294370, 9225913, 'HV9');
INSERT INTO bookings VALUES (2405561, 4162982, 1348371, 'NT9');
INSERT INTO bookings VALUES (5086300, 7280935, 3483656, 'ET1');
INSERT INTO bookings VALUES (5595087, 9849862, 1671438, 'MY9');
INSERT INTO bookings VALUES (4782970, 1205461, 8828336, 'XO7');
INSERT INTO bookings VALUES (3804206, 2073702, 1930467, 'JG7');
INSERT INTO bookings VALUES (4209957, 7953981, 5210727, 'LY4');
INSERT INTO bookings VALUES (3767725, 2557574, 4081205, 'TK4');
INSERT INTO bookings VALUES (9847806, 1212376, 2129070, 'RN7');
INSERT INTO bookings VALUES (3706499, 1837321, 8017605, 'RS0');
INSERT INTO bookings VALUES (2931243, 9656292, 2158368, 'ZM2');
INSERT INTO bookings VALUES (7451308, 9811727, 3472228, 'PZ2');
INSERT INTO bookings VALUES (3659418, 9729725, 5754570, 'IX7');
INSERT INTO bookings VALUES (8091048, 9556164, 1377313, 'XL6');
INSERT INTO bookings VALUES (6486204, 9818865, 1800962, 'QZ0');
INSERT INTO bookings VALUES (5728400, 1061752, 8996307, 'NX0');
INSERT INTO bookings VALUES (7577049, 5216184, 1314281, 'XI9');
INSERT INTO bookings VALUES (1491399, 7953981, 9415214, 'FZ6');
INSERT INTO bookings VALUES (9986789, 8722478, 2770154, 'QE6');
INSERT INTO bookings VALUES (9537227, 1502860, 9927298, 'MY1');
INSERT INTO bookings VALUES (1037158, 6374777, 2729267, 'PV2');
INSERT INTO bookings VALUES (7829831, 2259507, 8785975, 'FB4');
INSERT INTO bookings VALUES (2582979, 7854522, 3999881, 'NF6');
INSERT INTO bookings VALUES (5504601, 6006229, 6187861, 'IT6');
INSERT INTO bookings VALUES (8504913, 4657113, 4612944, 'KW2');
INSERT INTO bookings VALUES (8180653, 3907283, 2445853, 'GM4');
INSERT INTO bookings VALUES (3364583, 2968756, 9415214, 'OX7');
INSERT INTO bookings VALUES (1551691, 1734800, 8339797, 'IT9');
INSERT INTO bookings VALUES (1094045, 2968756, 5088440, 'UB7');
INSERT INTO bookings VALUES (8453790, 9656292, 3892467, 'GE4');
INSERT INTO bookings VALUES (9765615, 8432291, 9055884, 'LM5');
INSERT INTO bookings VALUES (9125253, 5350158, 9972100, 'NZ7');
INSERT INTO bookings VALUES (1698357, 9459094, 4702349, 'XA0');
INSERT INTO bookings VALUES (1895908, 2270255, 3796486, 'JT1');
INSERT INTO bookings VALUES (5550280, 2759085, 2262071, 'RT9');
INSERT INTO bookings VALUES (4638313, 2366495, 8018195, 'YG5');
INSERT INTO bookings VALUES (7468805, 6669014, 5472312, 'RC7');
INSERT INTO bookings VALUES (4852391, 9849862, 3301631, 'AH8');
INSERT INTO bookings VALUES (3016691, 3921894, 9464768, 'QJ1');
INSERT INTO bookings VALUES (8226638, 1607727, 8631009, 'AF7');
INSERT INTO bookings VALUES (2338534, 9818865, 4710715, 'KV1');
INSERT INTO bookings VALUES (4135759, 2254657, 5195633, 'KN5');
INSERT INTO bookings VALUES (4733480, 2889536, 5967392, 'DQ7');
INSERT INTO bookings VALUES (2268776, 6115526, 5022096, 'NB0');
INSERT INTO bookings VALUES (2859496, 4808931, 6689899, 'NK2');
INSERT INTO bookings VALUES (9064027, 6189851, 6187861, 'YJ8');
INSERT INTO bookings VALUES (7633697, 2360481, 6057991, 'AO2');
INSERT INTO bookings VALUES (3579476, 2773932, 4064269, 'XJ3');
INSERT INTO bookings VALUES (3265327, 6428559, 8503884, 'TB6');
INSERT INTO bookings VALUES (3721486, 5761830, 4295324, 'XL9');
INSERT INTO bookings VALUES (3938416, 5340565, 2683985, 'CH3');
INSERT INTO bookings VALUES (1290310, 7475677, 8966311, 'XA9');
INSERT INTO bookings VALUES (8624217, 6482517, 2857093, 'TN4');
INSERT INTO bookings VALUES (1824845, 7224264, 7810338, 'AN0');
INSERT INTO bookings VALUES (7757168, 9159030, 5721475, 'TT1');
INSERT INTO bookings VALUES (1590985, 8143345, 2039165, 'OM2');
INSERT INTO bookings VALUES (5765242, 2105891, 7748786, 'TL7');
INSERT INTO bookings VALUES (5849182, 1870775, 1066889, 'DC8');
INSERT INTO bookings VALUES (1611822, 9615190, 2709864, 'LL4');
INSERT INTO bookings VALUES (4686114, 3851170, 8521717, 'GB2');
INSERT INTO bookings VALUES (5689174, 5829457, 6631303, 'PZ7');
INSERT INTO bookings VALUES (2093395, 7633478, 3410120, 'NB9');
INSERT INTO bookings VALUES (7682449, 8485318, 2683985, 'EV6');
INSERT INTO bookings VALUES (5856422, 5350158, 7781431, 'CZ3');
INSERT INTO bookings VALUES (7696769, 8302761, 9276785, 'GY8');
INSERT INTO bookings VALUES (5261555, 6783294, 4136637, 'QF5');
INSERT INTO bookings VALUES (8341590, 4921263, 5077747, 'LY9');
INSERT INTO bookings VALUES (3978883, 5952622, 5502985, 'JT6');
INSERT INTO bookings VALUES (8303543, 7953981, 8277373, 'ZM3');
INSERT INTO bookings VALUES (1537269, 3935896, 3352197, 'QV3');
INSERT INTO bookings VALUES (6593013, 9750938, 5566072, 'XY5');
INSERT INTO bookings VALUES (7256502, 2620024, 9596380, 'AJ0');
INSERT INTO bookings VALUES (7397112, 1205461, 9215231, 'OC0');
INSERT INTO bookings VALUES (5434909, 6014442, 4454927, 'ID6');
INSERT INTO bookings VALUES (1311171, 4193824, 1066889, 'UM9');
INSERT INTO bookings VALUES (4169190, 7475677, 6363738, 'VG9');
INSERT INTO bookings VALUES (1454584, 1734800, 9850867, 'LB4');
INSERT INTO bookings VALUES (6561083, 7475677, 9225913, 'BN5');
INSERT INTO bookings VALUES (5997593, 4162982, 2804613, 'RJ1');
INSERT INTO bookings VALUES (2101139, 2248845, 1724393, 'KG0');
INSERT INTO bookings VALUES (7477831, 8857673, 2683985, 'XQ3');
INSERT INTO bookings VALUES (9612030, 9715012, 8547839, 'SI5');
INSERT INTO bookings VALUES (1650570, 5350158, 8145311, 'AY6');
INSERT INTO bookings VALUES (2065972, 7623746, 7616997, 'BY2');
INSERT INTO bookings VALUES (5784553, 6263270, 3301631, 'HA3');
INSERT INTO bookings VALUES (5529298, 7166148, 3555472, 'LF9');
INSERT INTO bookings VALUES (2333885, 8300125, 9055884, 'IU2');
INSERT INTO bookings VALUES (2029432, 9234874, 7761019, 'SA7');
INSERT INTO bookings VALUES (9849136, 2667899, 4544210, 'FK8');
INSERT INTO bookings VALUES (7121420, 1849475, 4478205, 'BD1');
INSERT INTO bookings VALUES (9565117, 1212376, 2665930, 'RB5');
INSERT INTO bookings VALUES (1627992, 2360481, 9464768, 'JS4');
INSERT INTO bookings VALUES (8648839, 4258582, 6903320, 'XB2');
INSERT INTO bookings VALUES (9873007, 3622420, 7235292, 'LR7');
INSERT INTO bookings VALUES (8305124, 6114226, 4639238, 'ZN1');
INSERT INTO bookings VALUES (9707480, 8065018, 8635685, 'AQ6');
INSERT INTO bookings VALUES (1807897, 2720088, 5088440, 'OI2');
INSERT INTO bookings VALUES (4158518, 2289394, 6272464, 'KO1');
INSERT INTO bookings VALUES (1653115, 9992029, 4915592, 'EC3');
INSERT INTO bookings VALUES (5237361, 2557574, 1817321, 'WM9');
INSERT INTO bookings VALUES (6290398, 1174943, 7790392, 'IP5');
INSERT INTO bookings VALUES (8064394, 3520175, 5077747, 'WX8');
INSERT INTO bookings VALUES (3558939, 2302197, 7761019, 'RQ9');
INSERT INTO bookings VALUES (5800998, 3869735, 8785975, 'AE2');
INSERT INTO bookings VALUES (9643316, 2720088, 8069599, 'EO7');
INSERT INTO bookings VALUES (5584441, 8451341, 4159813, 'OB9');
INSERT INTO bookings VALUES (8748775, 1502860, 4662015, 'TE3');
INSERT INTO bookings VALUES (1144431, 5761830, 3301631, 'IL9');
INSERT INTO bookings VALUES (4858930, 7475677, 6815575, 'NC6');
INSERT INTO bookings VALUES (6954169, 4681603, 6668339, 'PP3');
INSERT INTO bookings VALUES (4803998, 1385201, 1697248, 'KX1');
INSERT INTO bookings VALUES (6494659, 6945275, 1986101, 'YJ9');
INSERT INTO bookings VALUES (6405689, 6258036, 6828554, 'MN4');
INSERT INTO bookings VALUES (4160018, 4388664, 3229371, 'YC6');
INSERT INTO bookings VALUES (6284331, 7043484, 4326064, 'NN8');
INSERT INTO bookings VALUES (6537488, 1849475, 2682013, 'EH6');
INSERT INTO bookings VALUES (8036753, 3834100, 2362609, 'KE3');
INSERT INTO bookings VALUES (5465039, 1902792, 9415214, 'SB1');
INSERT INTO bookings VALUES (6498183, 3536172, 2709864, 'AI2');
INSERT INTO bookings VALUES (1021101, 3422980, 4136637, 'MD1');
INSERT INTO bookings VALUES (3934388, 6006229, 2683985, 'YF7');
INSERT INTO bookings VALUES (8703603, 2259507, 4321051, 'FQ8');
INSERT INTO bookings VALUES (2345417, 4762668, 6267126, 'OB1');
INSERT INTO bookings VALUES (4420341, 8302761, 9798827, 'JY1');
INSERT INTO bookings VALUES (3555735, 2764720, 1965467, 'QL2');
INSERT INTO bookings VALUES (6508500, 6245295, 3158988, 'NK8');
INSERT INTO bookings VALUES (3784160, 4258582, 5022096, 'OV4');
INSERT INTO bookings VALUES (4075688, 5626726, 1793796, 'AV6');
INSERT INTO bookings VALUES (7791280, 8666395, 6997919, 'RR5');
INSERT INTO bookings VALUES (9674077, 3187050, 9932152, 'II8');
INSERT INTO bookings VALUES (9839900, 8065018, 9798827, 'HV2');
INSERT INTO bookings VALUES (8584074, 4390606, 8521717, 'QL8');
INSERT INTO bookings VALUES (1034969, 6482517, 5451806, 'NK3');
INSERT INTO bookings VALUES (4390229, 6006229, 6815578, 'YZ3');
INSERT INTO bookings VALUES (7877696, 6398810, 6272464, 'FU9');
INSERT INTO bookings VALUES (5721709, 4506027, 2177463, 'HT9');
INSERT INTO bookings VALUES (4560463, 1844360, 3472515, 'DD2');
INSERT INTO bookings VALUES (9822582, 8809355, 7706183, 'JF8');
INSERT INTO bookings VALUES (9908680, 9992029, 4463157, 'SQ0');
INSERT INTO bookings VALUES (5976722, 5340565, 5262558, 'EX8');
INSERT INTO bookings VALUES (6900308, 9729725, 6057991, 'ZT8');
INSERT INTO bookings VALUES (3800720, 4506027, 4557762, 'IU9');
INSERT INTO bookings VALUES (6945678, 3622420, 1880363, 'LS7');
INSERT INTO bookings VALUES (3606219, 6223734, 4051352, 'JD9');
INSERT INTO bookings VALUES (5374319, 8647498, 3999881, 'LN8');
INSERT INTO bookings VALUES (7653071, 4979903, 5077747, 'EK2');
INSERT INTO bookings VALUES (2607038, 2366495, 9734614, 'DK1');
INSERT INTO bookings VALUES (3545304, 2073702, 8209304, 'OI4');
INSERT INTO bookings VALUES (2913514, 5313411, 4321051, 'GO3');
INSERT INTO bookings VALUES (8604804, 2459324, 1821838, 'BO6');
INSERT INTO bookings VALUES (9637845, 3787797, 3352197, 'IP4');
INSERT INTO bookings VALUES (9604473, 6006229, 4662015, 'BB5');
INSERT INTO bookings VALUES (5463189, 2073702, 8018195, 'OV4');
INSERT INTO bookings VALUES (6928250, 2859466, 3850849, 'WC0');
INSERT INTO bookings VALUES (4303713, 3935896, 2362609, 'OP0');
INSERT INTO bookings VALUES (7196332, 5216184, 2445853, 'FE8');
INSERT INTO bookings VALUES (9370923, 2759085, 3960115, 'CW9');
INSERT INTO bookings VALUES (7849120, 9992029, 5967392, 'QR6');
INSERT INTO bookings VALUES (1286217, 9529225, 3618054, 'YJ6');
INSERT INTO bookings VALUES (2214598, 8587478, 8400823, 'MH9');
INSERT INTO bookings VALUES (7290449, 8105591, 3583164, 'DN1');
INSERT INTO bookings VALUES (8100359, 2289394, 3230493, 'VT4');
INSERT INTO bookings VALUES (2764361, 4557560, 9839793, 'CV8');
INSERT INTO bookings VALUES (8646125, 7224264, 5967392, 'SW9');
INSERT INTO bookings VALUES (5259589, 2889536, 6057991, 'YC1');
INSERT INTO bookings VALUES (5096730, 2720088, 3230493, 'UY3');
INSERT INTO bookings VALUES (3740499, 1844360, 2200893, 'XJ0');
INSERT INTO bookings VALUES (8023201, 7894571, 4985078, 'WU7');
INSERT INTO bookings VALUES (7389550, 3160470, 4557762, 'JC2');
INSERT INTO bookings VALUES (4983894, 6783294, 7815690, 'TQ8');
INSERT INTO bookings VALUES (3787626, 4107386, 7922384, 'QM5');
INSERT INTO bookings VALUES (3352882, 2511352, 8328746, 'SV4');
INSERT INTO bookings VALUES (2869723, 6428559, 2695704, 'TN5');
INSERT INTO bookings VALUES (6416263, 2105891, 3247135, 'UV1');
INSERT INTO bookings VALUES (3622858, 4979903, 4156216, 'EA8');
INSERT INTO bookings VALUES (8059288, 6374777, 5088440, 'KR2');
INSERT INTO bookings VALUES (8070977, 2302197, 4914056, 'SE8');
INSERT INTO bookings VALUES (7669257, 9811727, 8481787, 'BO8');
INSERT INTO bookings VALUES (6223810, 2366495, 8392065, 'HH7');
INSERT INTO bookings VALUES (3291442, 2764720, 2679710, 'BB3');
INSERT INTO bookings VALUES (9872380, 1212376, 3673201, 'LC1');
INSERT INTO bookings VALUES (8116616, 8223359, 8850428, 'LY6');
INSERT INTO bookings VALUES (9261194, 8002984, 5424014, 'TT3');
INSERT INTO bookings VALUES (7147988, 2782519, 5206824, 'NE4');
INSERT INTO bookings VALUES (7344038, 3834100, 6948465, 'RE4');
INSERT INTO bookings VALUES (2856927, 8576605, 7354518, 'IX9');
INSERT INTO bookings VALUES (9649836, 8563345, 7192991, 'AS2');
INSERT INTO bookings VALUES (3829195, 9581977, 9215231, 'LC3');
INSERT INTO bookings VALUES (6776252, 3096618, 4015274, 'CE8');
INSERT INTO bookings VALUES (6078638, 1864198, 1581663, 'ED9');
INSERT INTO bookings VALUES (9348653, 6320078, 2679710, 'WR3');
INSERT INTO bookings VALUES (7432174, 1746376, 9215231, 'AE1');
INSERT INTO bookings VALUES (9903326, 4130780, 9785547, 'XA2');
INSERT INTO bookings VALUES (1019236, 5987165, 5022096, 'EI3');
INSERT INTO bookings VALUES (1456827, 5761830, 4463541, 'WF7');
INSERT INTO bookings VALUES (1442232, 7854522, 4435867, 'UF5');
INSERT INTO bookings VALUES (6603224, 3866217, 7235292, 'SN3');
INSERT INTO bookings VALUES (6098893, 4106520, 9127407, 'VA9');
INSERT INTO bookings VALUES (2984604, 4388664, 6815578, 'AR2');
INSERT INTO bookings VALUES (6162175, 1105403, 5721475, 'BJ1');
INSERT INTO bookings VALUES (2368217, 4193824, 6248839, 'BS6');
INSERT INTO bookings VALUES (4890783, 2254657, 1418653, 'UU4');
INSERT INTO bookings VALUES (9414525, 3520175, 4136637, 'LD7');
INSERT INTO bookings VALUES (4393806, 4712917, 4281450, 'TG8');
INSERT INTO bookings VALUES (1268392, 8223359, 2501189, 'RT2');
INSERT INTO bookings VALUES (7911290, 2289394, 7821479, 'VA0');
INSERT INTO bookings VALUES (4654149, 3869735, 7457237, 'FN7');
INSERT INTO bookings VALUES (4642095, 7043484, 9658154, 'HX1');
INSERT INTO bookings VALUES (4009809, 8647498, 6106275, 'YS0');
INSERT INTO bookings VALUES (9412639, 3953958, 4552200, 'WG8');
INSERT INTO bookings VALUES (1401149, 3851170, 4610236, 'EZ2');
INSERT INTO bookings VALUES (2102077, 4863181, 5451806, 'PH7');
INSERT INTO bookings VALUES (4787321, 8300125, 5502985, 'SN0');
INSERT INTO bookings VALUES (7552196, 3529196, 8277373, 'FJ4');
INSERT INTO bookings VALUES (2580939, 5294370, 7922384, 'CF9');
INSERT INTO bookings VALUES (4607855, 2968756, 1774016, 'VH5');
INSERT INTO bookings VALUES (1882696, 8002984, 6421577, 'MP2');
INSERT INTO bookings VALUES (6176466, 5952622, 9932152, 'LY0');
INSERT INTO bookings VALUES (9286197, 3834100, 8638724, 'OB1');
INSERT INTO bookings VALUES (9401486, 3421166, 4662015, 'EL3');
INSERT INTO bookings VALUES (2612706, 8302761, 2679710, 'FT5');
INSERT INTO bookings VALUES (6635156, 5626726, 9664318, 'DO9');
INSERT INTO bookings VALUES (5302813, 3160470, 6363738, 'EK6');
INSERT INTO bookings VALUES (4162121, 4575301, 7922384, 'HW3');
INSERT INTO bookings VALUES (1519374, 1791136, 2729267, 'FB3');
INSERT INTO bookings VALUES (3889439, 4979903, 7781431, 'AW6');
INSERT INTO bookings VALUES (6141688, 4479365, 2770154, 'NR3');
INSERT INTO bookings VALUES (7199980, 2366495, 1671438, 'HP0');
INSERT INTO bookings VALUES (5381520, 6669014, 4915592, 'TI7');
INSERT INTO bookings VALUES (3068064, 4808931, 2177463, 'CY4');
INSERT INTO bookings VALUES (7110616, 3915114, 3583164, 'YE9');
INSERT INTO bookings VALUES (7490685, 1105403, 1930467, 'SP1');
INSERT INTO bookings VALUES (9658978, 6006229, 3855300, 'UT8');
INSERT INTO bookings VALUES (2357036, 6223734, 6448654, 'VA1');
INSERT INTO bookings VALUES (5236593, 4532834, 2665930, 'ND8');
INSERT INTO bookings VALUES (6220863, 2459324, 9026612, 'UM5');
INSERT INTO bookings VALUES (4049010, 1351139, 8339797, 'KF5');
INSERT INTO bookings VALUES (9051015, 3520175, 9175387, 'UF7');
INSERT INTO bookings VALUES (9343172, 6114226, 3993352, 'LN5');
INSERT INTO bookings VALUES (7079660, 2773932, 8198480, 'VP5');
INSERT INTO bookings VALUES (6220093, 2073702, 4321051, 'ZJ8');
INSERT INTO bookings VALUES (6888284, 1864198, 1338127, 'BE7');
INSERT INTO bookings VALUES (2366931, 5829457, 8083407, 'PI0');
INSERT INTO bookings VALUES (7583775, 7255841, 7810492, 'TC0');
INSERT INTO bookings VALUES (3157053, 2459324, 1348371, 'NM0');
INSERT INTO bookings VALUES (2378001, 7633478, 9846670, 'MR5');
INSERT INTO bookings VALUES (3518302, 6014442, 5424014, 'XX7');
INSERT INTO bookings VALUES (4767004, 1844360, 4417918, 'JA0');
INSERT INTO bookings VALUES (3101068, 5829457, 3855300, 'DQ1');
INSERT INTO bookings VALUES (9838502, 6114226, 9984783, 'BJ9');
INSERT INTO bookings VALUES (9019977, 6589561, 7979074, 'YX3');
INSERT INTO bookings VALUES (2120593, 8432291, 3850849, 'LT7');
INSERT INTO bookings VALUES (3153950, 2254657, 4223990, 'AS1');
INSERT INTO bookings VALUES (7674944, 8563345, 4940628, 'SF2');
INSERT INTO bookings VALUES (9553581, 1791136, 2192077, 'JL4');
INSERT INTO bookings VALUES (5538952, 6263270, 8648087, 'GW0');
INSERT INTO bookings VALUES (8078744, 3160470, 9596380, 'TV3');
INSERT INTO bookings VALUES (2533423, 2511352, 7726224, 'OM7');
INSERT INTO bookings VALUES (6288723, 9159030, 7641044, 'KJ4');
INSERT INTO bookings VALUES (3949332, 6114226, 1581663, 'JE6');
INSERT INTO bookings VALUES (5695295, 8143345, 8260829, 'VG7');
INSERT INTO bookings VALUES (1447594, 6482517, 4996442, 'UH1');
INSERT INTO bookings VALUES (5446984, 2073702, 8418693, 'TV1');
INSERT INTO bookings VALUES (4160330, 1849475, 2175244, 'UX0');
INSERT INTO bookings VALUES (4364380, 1962123, 8691111, 'KP7');
INSERT INTO bookings VALUES (9311214, 6183353, 5120243, 'UK5');
INSERT INTO bookings VALUES (3907441, 7802779, 2142586, 'CC4');
INSERT INTO bookings VALUES (1471261, 7166148, 7922384, 'KI8');
INSERT INTO bookings VALUES (4653911, 8002984, 6863000, 'RJ9');
INSERT INTO bookings VALUES (8785765, 6006229, 5347206, 'CF0');
INSERT INTO bookings VALUES (4778236, 3529196, 4282640, 'EY6');
INSERT INTO bookings VALUES (5190426, 4808931, 5043465, 'RL3');
INSERT INTO bookings VALUES (8950192, 8857673, 1724393, 'SF9');
INSERT INTO bookings VALUES (4210000, 1870775, 3654435, 'IX1');
INSERT INTO bookings VALUES (6523150, 7908643, 7369733, 'WU7');
INSERT INTO bookings VALUES (3665116, 9459094, 9015573, 'ZX7');
INSERT INTO bookings VALUES (4534543, 5294370, 4915592, 'KQ3');
INSERT INTO bookings VALUES (5482058, 2031260, 3158988, 'UN7');
INSERT INTO bookings VALUES (5748737, 5350158, 2766709, 'YZ8');
INSERT INTO bookings VALUES (9098044, 2254657, 9846670, 'BW0');
INSERT INTO bookings VALUES (2156621, 4808931, 8503884, 'DU3');
INSERT INTO bookings VALUES (9576304, 9529225, 1111646, 'MG0');
INSERT INTO bookings VALUES (2260030, 8563345, 5092733, 'MG3');
INSERT INTO bookings VALUES (1708643, 9656292, 7880291, 'GR9');
INSERT INTO bookings VALUES (5735500, 4863181, 9798827, 'GL6');
INSERT INTO bookings VALUES (6778896, 6669014, 9810917, 'HP9');
INSERT INTO bookings VALUES (6359352, 4522818, 9932152, 'HP2');
INSERT INTO bookings VALUES (8748075, 4921263, 9008878, 'BV6');
INSERT INTO bookings VALUES (1781091, 2711973, 8691111, 'OA4');
INSERT INTO bookings VALUES (2696284, 9729725, 6351986, 'DP2');
INSERT INTO bookings VALUES (3131493, 9459094, 8076478, 'ZV5');
INSERT INTO bookings VALUES (8614109, 1734800, 7636291, 'VT1');
INSERT INTO bookings VALUES (1423251, 3953958, 8260829, 'FF4');
INSERT INTO bookings VALUES (3851746, 4162982, 8198480, 'EV2');
INSERT INTO bookings VALUES (7359602, 8451341, 7810338, 'LW3');
INSERT INTO bookings VALUES (8709703, 2459324, 4923882, 'HL7');
INSERT INTO bookings VALUES (2707636, 1351139, 6689899, 'BE6');
INSERT INTO bookings VALUES (3218493, 6428559, 4612944, 'XZ7');
INSERT INTO bookings VALUES (8563355, 4681603, 1716006, 'GB9');
INSERT INTO bookings VALUES (6870524, 8223359, 2362609, 'XC3');
INSERT INTO bookings VALUES (4649907, 3851170, 2650238, 'NA7');
INSERT INTO bookings VALUES (3698253, 7894571, 8145311, 'YX7');
INSERT INTO bookings VALUES (3418797, 4107386, 7613947, 'NQ5');
INSERT INTO bookings VALUES (8433277, 2254657, 1418653, 'SM1');
INSERT INTO bookings VALUES (8568999, 1105403, 9023405, 'RH0');
INSERT INTO bookings VALUES (8092481, 4388664, 6146745, 'QP8');
INSERT INTO bookings VALUES (8572978, 5345727, 2709864, 'WT2');
INSERT INTO bookings VALUES (7712215, 8809355, 4581898, 'XQ3');
INSERT INTO bookings VALUES (7184407, 4979903, 4940628, 'HD7');
INSERT INTO bookings VALUES (1274935, 9715012, 3855300, 'PW9');
INSERT INTO bookings VALUES (4257364, 2511352, 2795337, 'DT9');
INSERT INTO bookings VALUES (1850997, 4391915, 5092733, 'ER0');
INSERT INTO bookings VALUES (9770224, 4921263, 8016636, 'ZD4');
INSERT INTO bookings VALUES (3397538, 8426688, 3618054, 'PO8');
INSERT INTO bookings VALUES (3752279, 7802779, 7320012, 'JK6');
INSERT INTO bookings VALUES (3623804, 2302197, 3654435, 'WW6');
INSERT INTO bookings VALUES (6006233, 9615190, 4236498, 'VH9');
INSERT INTO bookings VALUES (7190670, 6189851, 9619648, 'RC0');
INSERT INTO bookings VALUES (3322427, 7705522, 8638724, 'ZB6');
INSERT INTO bookings VALUES (5029342, 1061752, 6106275, 'MK5');
INSERT INTO bookings VALUES (5352317, 5294370, 6772805, 'OJ7');
INSERT INTO bookings VALUES (2040025, 6245295, 8017605, 'WZ6');
INSERT INTO bookings VALUES (4984603, 4657113, 7565616, 'JD3');
INSERT INTO bookings VALUES (5338778, 3422980, 9155088, 'YL3');
INSERT INTO bookings VALUES (4551667, 4814698, 2683985, 'RP1');
INSERT INTO bookings VALUES (6628584, 8426688, 9045426, 'YO1');
INSERT INTO bookings VALUES (3081851, 6589561, 9179932, 'QF9');
INSERT INTO bookings VALUES (8473102, 5829457, 9839793, 'AK7');
INSERT INTO bookings VALUES (6155703, 3239943, 8648087, 'VG7');
INSERT INTO bookings VALUES (5660405, 3239943, 8944024, 'QH7');
INSERT INTO bookings VALUES (5423632, 4162982, 1800962, 'EM2');
INSERT INTO bookings VALUES (5870966, 3851170, 2505147, 'FV8');
INSERT INTO bookings VALUES (8739385, 4163430, 2030959, 'SV5');
INSERT INTO bookings VALUES (7596676, 2711973, 8102376, 'RC5');
INSERT INTO bookings VALUES (5695393, 4522818, 5206824, 'AU3');
INSERT INTO bookings VALUES (2203467, 9818865, 7781431, 'UH1');
INSERT INTO bookings VALUES (5223092, 6258036, 5092733, 'HI1');
INSERT INTO bookings VALUES (5318905, 2289394, 3410120, 'SM2');
INSERT INTO bookings VALUES (2618675, 7690728, 2463390, 'BT2');
INSERT INTO bookings VALUES (8325279, 8451341, 3301631, 'BG4');
INSERT INTO bookings VALUES (4258163, 3422980, 6267126, 'OM8');
INSERT INTO bookings VALUES (3914973, 1734800, 6057991, 'YE6');
INSERT INTO bookings VALUES (2121112, 8451341, 3776798, 'DI5');
INSERT INTO bookings VALUES (8893062, 4657113, 2741413, 'WR4');
INSERT INTO bookings VALUES (6154744, 5345727, 3861154, 'AO9');
INSERT INTO bookings VALUES (2796575, 2560265, 6732867, 'MV6');
INSERT INTO bookings VALUES (9706465, 2764720, 5288400, 'XG0');
INSERT INTO bookings VALUES (8569930, 2360481, 4643205, 'NC7');
INSERT INTO bookings VALUES (7808047, 1813456, 4662015, 'YR8');
INSERT INTO bookings VALUES (2275328, 3187050, 6815575, 'JL5');
INSERT INTO bookings VALUES (2338386, 1261444, 9839793, 'RA0');
INSERT INTO bookings VALUES (3605153, 4479365, 9055884, 'CX0');
INSERT INTO bookings VALUES (1959099, 8065018, 7815690, 'QZ7');
INSERT INTO bookings VALUES (7828691, 8302761, 4042135, 'FQ8');
INSERT INTO bookings VALUES (1844571, 1902792, 1817321, 'BA5');
INSERT INTO bookings VALUES (9345931, 8300125, 4463157, 'CG7');
INSERT INTO bookings VALUES (2298782, 5313411, 8884847, 'GU2');
INSERT INTO bookings VALUES (5417313, 9529225, 6948465, 'RT7');
INSERT INTO bookings VALUES (1142683, 2711973, 6815578, 'NY6');
INSERT INTO bookings VALUES (5662018, 2557574, 2495761, 'HB1');
INSERT INTO bookings VALUES (3488558, 9263532, 2770154, 'GF5');
INSERT INTO bookings VALUES (9025425, 8576605, 8224455, 'OT7');
INSERT INTO bookings VALUES (2501524, 3187050, 6828554, 'EC4');
INSERT INTO bookings VALUES (9988962, 6006229, 7726224, 'SZ8');
INSERT INTO bookings VALUES (4534541, 1849475, 4159813, 'BT3');
INSERT INTO bookings VALUES (3541379, 9818865, 6815575, 'IV6');
INSERT INTO bookings VALUES (5919809, 3935896, 2665930, 'DG4');
INSERT INTO bookings VALUES (7784874, 5626726, 6248839, 'BO4');
INSERT INTO bookings VALUES (4713571, 8857673, 2679710, 'DV4');
INSERT INTO bookings VALUES (9438084, 2270255, 1774016, 'KM5');
INSERT INTO bookings VALUES (6426418, 4712917, 6689899, 'IM7');
INSERT INTO bookings VALUES (5823406, 5601919, 4466263, 'HL0');
INSERT INTO bookings VALUES (9810264, 7690728, 6057991, 'XK2');
INSERT INTO bookings VALUES (7023933, 3080030, 4282640, 'QW0');
INSERT INTO bookings VALUES (5708615, 1061752, 8487661, 'VT1');
INSERT INTO bookings VALUES (7965975, 7255841, 3519345, 'AY3');
INSERT INTO bookings VALUES (3053875, 8563345, 5788038, 'ER5');
INSERT INTO bookings VALUES (7002753, 4762668, 8339797, 'WP3');
INSERT INTO bookings VALUES (6687063, 6945275, 8400823, 'IT9');
INSERT INTO bookings VALUES (4945443, 5345727, 2030959, 'WY1');
INSERT INTO bookings VALUES (9813036, 1837321, 7386278, 'SK0');
INSERT INTO bookings VALUES (3042405, 5987165, 8996307, 'XP3');
INSERT INTO bookings VALUES (2586078, 2360481, 8224455, 'LA0');
INSERT INTO bookings VALUES (1175332, 3921894, 5967392, 'TI6');
INSERT INTO bookings VALUES (8542005, 6189851, 1090550, 'FB7');
INSERT INTO bookings VALUES (8101204, 1157460, 4157390, 'QY1');
INSERT INTO bookings VALUES (4653511, 2768253, 4612944, 'SG6');
INSERT INTO bookings VALUES (6241436, 2459324, 1107508, 'WZ5');
INSERT INTO bookings VALUES (8824106, 4657113, 4557762, 'AF8');
INSERT INTO bookings VALUES (5184294, 7246935, 1774016, 'CO2');
INSERT INTO bookings VALUES (8695413, 4163430, 8069599, 'PH5');
INSERT INTO bookings VALUES (2548210, 1844360, 6687508, 'UK1');
INSERT INTO bookings VALUES (5396838, 1842176, 9810917, 'AB2');
INSERT INTO bookings VALUES (1894445, 3239943, 9055884, 'NH1');
INSERT INTO bookings VALUES (4935872, 9924779, 5472312, 'SM9');
INSERT INTO bookings VALUES (4769713, 1902792, 7457237, 'MC4');
INSERT INTO bookings VALUES (4105008, 3096618, 6106275, 'UB4');
INSERT INTO bookings VALUES (9771129, 5313411, 8648087, 'FW9');
INSERT INTO bookings VALUES (3217224, 3834100, 5807422, 'HH7');
INSERT INTO bookings VALUES (6831662, 4532834, 2230690, 'VO8');
INSERT INTO bookings VALUES (2423517, 1385201, 4846946, 'HB4');
INSERT INTO bookings VALUES (3383318, 8647498, 8145311, 'ZT8');
INSERT INTO bookings VALUES (2214398, 3484044, 9811654, 'QL7');
INSERT INTO bookings VALUES (9728435, 9715012, 9464768, 'FN3');
INSERT INTO bookings VALUES (3199966, 2360481, 7478798, 'WC7');
INSERT INTO bookings VALUES (9440257, 2105891, 4923882, 'AZ2');
INSERT INTO bookings VALUES (8861663, 2764720, 6267126, 'QE1');
INSERT INTO bookings VALUES (5743029, 3239943, 4581898, 'NR4');
INSERT INTO bookings VALUES (2588297, 6428559, 1697522, 'TX0');
INSERT INTO bookings VALUES (3988924, 2366495, 4295324, 'EU9');
INSERT INTO bookings VALUES (9308641, 8587478, 8083407, 'ZT5');
INSERT INTO bookings VALUES (2310271, 6183353, 8979833, 'EG7');
INSERT INTO bookings VALUES (5062725, 7953981, 8339797, 'EN7');
INSERT INTO bookings VALUES (1429249, 9924779, 1180916, 'YL7');
INSERT INTO bookings VALUES (7474834, 6014442, 4710715, 'SK4');
INSERT INTO bookings VALUES (7711098, 9750938, 2425569, 'BE9');
INSERT INTO bookings VALUES (8682161, 4921263, 2495761, 'PK9');
INSERT INTO bookings VALUES (7695183, 6014442, 8425414, 'JT8');
INSERT INTO bookings VALUES (1584136, 4106520, 6732867, 'MM3');
INSERT INTO bookings VALUES (9042478, 4107386, 1581663, 'KZ9');
INSERT INTO bookings VALUES (1006873, 4762668, 9614378, 'LM4');
INSERT INTO bookings VALUES (5305192, 3239943, 8828336, 'RR5');
INSERT INTO bookings VALUES (6417534, 8647498, 9619600, 'SR1');
INSERT INTO bookings VALUES (8603703, 8485318, 8503884, 'WJ8');
INSERT INTO bookings VALUES (2988271, 3312297, 9773147, 'VU0');
INSERT INTO bookings VALUES (1687668, 6783294, 8018195, 'NO4');
INSERT INTO bookings VALUES (2540360, 9159030, 9415214, 'RC2');
INSERT INTO bookings VALUES (6422862, 9729725, 2142586, 'ZV6');
INSERT INTO bookings VALUES (9634979, 7246935, 5195112, 'QR5');
INSERT INTO bookings VALUES (1109889, 6320078, 4463157, 'GK7');
INSERT INTO bookings VALUES (8359241, 4575301, 2585725, 'KR2');
INSERT INTO bookings VALUES (8578388, 1837321, 4785921, 'KE6');
INSERT INTO bookings VALUES (3128022, 5216184, 4435867, 'WQ8');
INSERT INTO bookings VALUES (2801866, 7908643, 2675265, 'CO5');
INSERT INTO bookings VALUES (6545024, 4477619, 8198480, 'YI1');

-- =========== skymill.loyalty_earnings (generic) ==========

DROP TABLE IF EXISTS loyalty_earnings;

CREATE TABLE loyalty_earnings (
  id INT NOT NULL,
  booking_id INT NOT NULL,
  passenger_id INT NOT NULL,
  miles_earned INT NOT NULL,
  earning_date DATE NOT NULL
);

INSERT INTO loyalty_earnings VALUES (4642499, 3463423, 3915114, 2171, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8431423, 3063467, 1157460, 4601, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (6307502, 7192580, 5626726, 3109, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (2278174, 2972913, 8065018, 685, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (3535971, 8726359, 6320078, 926, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (3459449, 9864800, 3520175, 2908, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (1678494, 7014583, 2254657, 4023, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (7952931, 9916858, 1849475, 908, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (3012688, 7358179, 3536172, 3244, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (1975723, 1226849, 5646952, 3348, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (7864736, 4638313, 2764720, 4018, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (9778740, 5223092, 8002984, 2322, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (5561399, 1843041, 1844360, 4297, '2026-01-20');
INSERT INTO loyalty_earnings VALUES (6980185, 6110269, 9811727, 4748, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (2534224, 7527638, 9715012, 707, '2026-04-15');
INSERT INTO loyalty_earnings VALUES (2919624, 5550280, 1813456, 1902, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (2623469, 6561083, 3866217, 1111, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (4948795, 2494794, 8451341, 4498, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (9039307, 8100359, 7690728, 1295, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (6771060, 4945443, 4532834, 1552, '2026-04-25');
INSERT INTO loyalty_earnings VALUES (1001906, 2423517, 1502860, 2209, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (9210776, 9649836, 4863181, 4580, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (4642719, 1109889, 6042665, 4311, '2026-03-07');
INSERT INTO loyalty_earnings VALUES (4646849, 6136534, 5987165, 764, '2026-03-31');
INSERT INTO loyalty_earnings VALUES (9111781, 9440257, 2259507, 4102, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (8787334, 5418373, 4557560, 1213, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (1456185, 2984102, 6006229, 818, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (7709503, 5870966, 3834100, 3192, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (6516049, 7358179, 6223734, 2164, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (6830165, 9311214, 3443254, 1874, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (7656375, 3978883, 2773932, 2171, '2026-03-22');
INSERT INTO loyalty_earnings VALUES (5959404, 7596676, 8666395, 1286, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (5193471, 6628584, 6374777, 3350, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (7473701, 9370923, 4949746, 4814, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (7792500, 4041420, 1261444, 2221, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (4091471, 4813306, 7894571, 3578, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (7160664, 6624988, 1092588, 1767, '2026-04-25');
INSERT INTO loyalty_earnings VALUES (9563881, 9634979, 1061752, 3865, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (6275612, 2040025, 2759085, 970, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (2060261, 6617177, 4390606, 3102, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (6832456, 7222178, 3443254, 4855, '2026-05-03');
INSERT INTO loyalty_earnings VALUES (4510366, 4075688, 8666395, 2009, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (4152658, 8726359, 3915114, 4920, '2026-05-02');
INSERT INTO loyalty_earnings VALUES (6617493, 7674944, 8647498, 2205, '2026-04-20');
INSERT INTO loyalty_earnings VALUES (6868415, 8461586, 2620024, 1956, '2026-03-12');
INSERT INTO loyalty_earnings VALUES (9115530, 3518302, 2620024, 4322, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (4491128, 1636410, 3119119, 2419, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (5317530, 7784874, 7953981, 4390, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (1438880, 3400525, 8302761, 1788, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (6079001, 5302813, 5761830, 2231, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (9446215, 7359602, 1798863, 3097, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (7330996, 9747004, 4522818, 3469, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (1685398, 9864800, 6428559, 2698, '2026-03-17');
INSERT INTO loyalty_earnings VALUES (4041180, 7597698, 4575301, 3562, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (4848882, 2988271, 6482517, 4673, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (8166996, 8655233, 2459324, 3560, '2026-04-23');
INSERT INTO loyalty_earnings VALUES (5899290, 8448360, 6496439, 1606, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (7760048, 1109889, 2782519, 4943, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (4540283, 2051336, 3866217, 3281, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (1521903, 6928250, 1261444, 1234, '2026-03-31');
INSERT INTO loyalty_earnings VALUES (8889790, 7633697, 4130780, 2624, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (1353968, 7833783, 8302761, 4762, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (7601167, 4482487, 6258036, 4012, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (3338222, 5236593, 2302197, 4937, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (3249097, 4738116, 7908643, 3070, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (9559388, 8359241, 6267960, 4038, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (9500949, 2618675, 6223734, 3546, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (2162232, 7358179, 7854522, 3087, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (6990739, 4149865, 2782519, 2688, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (4861018, 6709450, 9581977, 2797, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (2096886, 2482582, 1798863, 4443, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (6835391, 5302813, 1174943, 1279, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (1773803, 6176466, 9556164, 2553, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (6349196, 6793519, 8563345, 3282, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (2595275, 2859496, 7224264, 3881, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (1579063, 6878931, 1791136, 3106, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (2228281, 3907441, 7854522, 840, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (7205693, 7045937, 2086209, 1065, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (3643766, 1728928, 9715012, 3609, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (5337298, 4797911, 5340565, 2472, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (8450240, 4803998, 6060689, 4580, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (9580571, 1541948, 4681603, 3634, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (8782962, 5858830, 9263532, 3690, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (9823864, 9822582, 4681603, 1991, '2026-03-04');
INSERT INTO loyalty_earnings VALUES (1137345, 2593746, 6267960, 4856, '2026-03-18');
INSERT INTO loyalty_earnings VALUES (5590322, 4782970, 4479365, 670, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (5041546, 8359241, 2289394, 857, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (8139100, 3987777, 1746376, 1767, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (4295932, 1700122, 4949746, 2525, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (8456479, 5869353, 8576605, 958, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (5341066, 8059901, 7224264, 559, '2026-05-11');
INSERT INTO loyalty_earnings VALUES (5580770, 9440257, 2511352, 3238, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (6631557, 1392576, 3921894, 739, '2026-04-23');
INSERT INTO loyalty_earnings VALUES (2996048, 5076023, 7043484, 4409, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (8107931, 9440257, 9715012, 4087, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (5268900, 7140716, 8302761, 2654, '2026-03-16');
INSERT INTO loyalty_earnings VALUES (3745121, 4797911, 1837321, 3364, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (6201748, 4314400, 7246935, 3469, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (4226849, 6746216, 4681603, 2314, '2026-05-11');
INSERT INTO loyalty_earnings VALUES (8366720, 1864909, 3520175, 4108, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (8503932, 6954169, 2720088, 4403, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (1629062, 9446427, 1205461, 3323, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (8125779, 8256472, 1607727, 3638, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (4271123, 8136369, 1061752, 1344, '2026-04-22');
INSERT INTO loyalty_earnings VALUES (8721753, 3829961, 1351139, 4804, '2026-03-29');
INSERT INTO loyalty_earnings VALUES (5671933, 6103740, 6042665, 2340, '2026-04-23');
INSERT INTO loyalty_earnings VALUES (3451332, 3622858, 3536172, 1024, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (6386856, 1422365, 7224264, 1968, '2026-05-11');
INSERT INTO loyalty_earnings VALUES (7626977, 6220093, 9159030, 2740, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (2478596, 1532255, 1813456, 2107, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (7473582, 7838012, 9811727, 4848, '2026-05-06');
INSERT INTO loyalty_earnings VALUES (5624169, 1267410, 6115526, 4926, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (2999763, 3290286, 4163430, 2975, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (9640008, 8116616, 7690728, 1441, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (4316860, 9988962, 3907283, 3524, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (3524673, 5748737, 6374777, 651, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (3354573, 8914887, 7280935, 4823, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (8215901, 4359587, 7623746, 4530, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (2963084, 6284331, 6689162, 2166, '2026-05-07');
INSERT INTO loyalty_earnings VALUES (7710447, 3387573, 6496439, 4805, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (4798094, 8477443, 1844360, 3588, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (4250377, 3053875, 1092588, 3387, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (8124042, 2306129, 1385201, 3267, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (4224018, 6954169, 2782519, 2755, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (8826602, 1456827, 2105891, 2871, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (4063344, 2214598, 8143345, 4363, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (8587267, 9658978, 1849475, 4239, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (8639895, 7674944, 3866217, 3454, '2026-03-11');
INSERT INTO loyalty_earnings VALUES (1361832, 7453216, 5987165, 3582, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (5358998, 9838502, 7088291, 3314, '2026-03-29');
INSERT INTO loyalty_earnings VALUES (8047155, 5636068, 9924779, 1298, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (4269397, 1642167, 4921263, 3523, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (5054432, 7596676, 7854522, 2598, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (3526599, 2984102, 3312297, 2461, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (2891008, 9345931, 9459094, 4342, '2026-03-04');
INSERT INTO loyalty_earnings VALUES (8937292, 1394544, 6189851, 1848, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (7473982, 5152550, 7246935, 2518, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (2876328, 3124783, 9924779, 4756, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (5756649, 5135411, 6258036, 2885, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (1309347, 9225770, 1502860, 3520, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (7007291, 4799874, 5646952, 2645, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (6482058, 2540360, 5829457, 3880, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (1821073, 2641897, 4543958, 4164, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (8488273, 8571124, 9234874, 1468, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (1255149, 9828697, 9529225, 1059, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (8374575, 2260030, 6183353, 2927, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (1595252, 1865709, 8302761, 2685, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (7244759, 5594347, 4712917, 2850, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (2379566, 1991329, 6398810, 2476, '2026-04-16');
INSERT INTO loyalty_earnings VALUES (2331245, 3418797, 4477619, 3854, '2026-03-14');
INSERT INTO loyalty_earnings VALUES (2082571, 1377697, 5601919, 3669, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (1267416, 4733480, 3421166, 4793, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (5305552, 6241436, 5986467, 4744, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (7424096, 6928250, 1842176, 1554, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (9156434, 5730960, 8576605, 1186, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (1430207, 4700892, 1837321, 695, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (3055406, 9377753, 2248845, 3227, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (5137147, 1505339, 1385201, 4874, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (7173652, 2859496, 3851170, 4441, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (4058863, 3896345, 1472261, 2430, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (5478806, 8637774, 9811727, 3123, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (4523359, 1882313, 2302197, 3195, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (4448975, 6422862, 1061752, 4302, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (7187278, 1642167, 7043484, 505, '2026-05-11');
INSERT INTO loyalty_earnings VALUES (7722595, 6176466, 6374777, 3276, '2026-04-25');
INSERT INTO loyalty_earnings VALUES (1076192, 5245639, 9924779, 2207, '2026-04-30');
INSERT INTO loyalty_earnings VALUES (1246719, 7965975, 4106520, 2884, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (3032330, 1759848, 6589561, 4433, '2026-05-11');
INSERT INTO loyalty_earnings VALUES (4699150, 3665116, 5646952, 2275, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (5089789, 1865709, 4762668, 2150, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (6183970, 7715582, 9159030, 4557, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (3522197, 1094045, 5601919, 1257, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (9228687, 6114967, 8105591, 2466, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (3178689, 5748737, 3443254, 2928, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (7725524, 2051336, 1962123, 1292, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (5367565, 6805742, 7705522, 951, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (5073235, 9225770, 8302761, 1761, '2026-04-30');
INSERT INTO loyalty_earnings VALUES (3645716, 3133772, 4193824, 612, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (5475963, 9828697, 1607727, 2781, '2026-03-29');
INSERT INTO loyalty_earnings VALUES (6953320, 2756983, 9615190, 1093, '2026-03-16');
INSERT INTO loyalty_earnings VALUES (6399012, 3461037, 2859466, 4823, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (4685604, 7838012, 1837321, 2236, '2026-03-24');
INSERT INTO loyalty_earnings VALUES (2944980, 7583775, 5829457, 4790, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (6098554, 5064980, 8302761, 4473, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (6166144, 3851746, 4106520, 1714, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (8327004, 7358179, 9234874, 1669, '2026-05-03');
INSERT INTO loyalty_earnings VALUES (9019143, 4994757, 5626726, 534, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (4959973, 5689174, 8857673, 4141, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (8463249, 5765242, 7705522, 599, '2026-04-05');
INSERT INTO loyalty_earnings VALUES (1927186, 6241436, 1385201, 932, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (1807624, 8005814, 6398810, 3807, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (1299387, 8326776, 6115526, 3982, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (8849414, 9359260, 6258036, 2937, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (1903828, 2322655, 1962123, 3316, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (9688892, 5122225, 3851170, 4029, '2026-04-06');
INSERT INTO loyalty_earnings VALUES (6909010, 1429249, 6042665, 619, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (3149159, 4258163, 3921894, 4275, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (5702162, 4813306, 3935896, 2740, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (5702631, 8562259, 1962123, 2246, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (9235437, 7199980, 1174943, 3823, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (1510438, 8703603, 6783294, 3024, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (6499454, 8325279, 7953981, 1899, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (7128403, 4534543, 8223359, 664, '2026-04-12');
INSERT INTO loyalty_earnings VALUES (2455621, 9094684, 9615190, 4368, '2026-03-12');
INSERT INTO loyalty_earnings VALUES (2414871, 9508810, 4921263, 4880, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (1843396, 8633428, 9924779, 3359, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (5006407, 3003858, 6115526, 3724, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (4808579, 4769713, 8576605, 2127, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (9603056, 5341699, 6223734, 4674, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (8892483, 4477822, 2889536, 4055, '2026-05-08');
INSERT INTO loyalty_earnings VALUES (2990261, 7911290, 9529225, 979, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (9331147, 6765802, 8563345, 3928, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (9434680, 5265400, 9556164, 3514, '2026-04-15');
INSERT INTO loyalty_earnings VALUES (4145193, 8633428, 9159030, 2067, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (8611647, 5417313, 4130780, 3419, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (2185490, 4858930, 3787797, 1034, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (9183537, 8053359, 6496439, 1662, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (3014211, 9225770, 8065018, 1048, '2026-04-30');
INSERT INTO loyalty_earnings VALUES (2868322, 9375895, 1157460, 4854, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (7621251, 9348653, 2248845, 2460, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (9356705, 6053665, 6014442, 3481, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (2358809, 6381205, 4532834, 3270, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (8642648, 8627625, 4388664, 2757, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (5083979, 7192580, 4762668, 2154, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (9028156, 3787626, 4477619, 2461, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (7484756, 5494314, 2667899, 504, '2026-04-11');
INSERT INTO loyalty_earnings VALUES (2362711, 8542005, 1061752, 1395, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (8124938, 5802729, 1157460, 1407, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (7804102, 2547183, 4162982, 4028, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (8355695, 9295244, 2254657, 2400, '2026-04-11');
INSERT INTO loyalty_earnings VALUES (8564575, 2707636, 3536172, 3097, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (7885599, 8388649, 3529196, 1389, '2026-03-14');
INSERT INTO loyalty_earnings VALUES (9637817, 6554521, 4258582, 2430, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (9769464, 6831662, 8143345, 4644, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (7842652, 6568509, 3484044, 3252, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (1106704, 4366860, 2031260, 3973, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (8519466, 2618675, 1798863, 1885, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (6238920, 8504913, 4479365, 4884, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (1574760, 8155841, 2768253, 761, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (8093856, 8559316, 7043484, 3613, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (1263429, 1698357, 6482517, 2031, '2026-04-16');
INSERT INTO loyalty_earnings VALUES (1219258, 4366860, 7255841, 4372, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (9028784, 9591212, 9401355, 1013, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (4230342, 8255302, 3239943, 2726, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (3318612, 4829779, 6115526, 2463, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (4163090, 2729568, 9924779, 2151, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (4116703, 8827504, 2557574, 3061, '2026-04-20');
INSERT INTO loyalty_earnings VALUES (8434116, 9612030, 8002984, 3111, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (6545613, 8092481, 3160470, 841, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (4501101, 3170126, 7319987, 1591, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (1580484, 4169190, 8223359, 1381, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (2974621, 9545852, 9656292, 3908, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (8303675, 3524064, 1902792, 3733, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (2997219, 4713571, 6589561, 1771, '2026-03-18');
INSERT INTO loyalty_earnings VALUES (3431489, 4420341, 9401355, 3724, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (9706722, 5281574, 8485318, 3938, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (8369380, 2275328, 1061752, 3876, '2026-03-22');
INSERT INTO loyalty_earnings VALUES (7553347, 3721486, 8563345, 1451, '2026-03-30');
INSERT INTO loyalty_earnings VALUES (2251392, 5584441, 7854522, 4791, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (3456639, 5055492, 3529196, 1269, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (6057955, 3896345, 7166148, 1301, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (3532409, 1083251, 2270255, 3652, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (7632482, 5265400, 2105891, 1166, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (4902443, 6878931, 8666395, 3869, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (1337593, 9564345, 1105403, 677, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (6777081, 6525465, 3096618, 976, '2026-03-13');
INSERT INTO loyalty_earnings VALUES (6767922, 2275328, 1813456, 4825, '2026-05-06');
INSERT INTO loyalty_earnings VALUES (7864463, 4829779, 3915114, 3708, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (4892330, 8059288, 3579945, 4835, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (6805475, 2051336, 1205461, 4482, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (4981244, 9098044, 7088291, 2897, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (3661602, 3262088, 5601919, 1082, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (5909124, 8791889, 1902792, 1547, '2026-03-29');
INSERT INTO loyalty_earnings VALUES (1157091, 9612030, 6398810, 3741, '2026-04-11');
INSERT INTO loyalty_earnings VALUES (8507155, 3938416, 8647498, 4819, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (8327553, 7982131, 2711973, 4931, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (3018561, 2475037, 8300125, 3673, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (8861480, 5152550, 1842176, 3202, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (7397897, 2458480, 8576605, 2128, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (8606760, 3785737, 7280935, 1132, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (9863075, 5754837, 1864198, 4412, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (8890158, 6709450, 7246935, 3587, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (4034913, 8584074, 4681603, 1346, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (9865093, 3698253, 9649823, 2353, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (1567207, 9446427, 3239943, 4241, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (1194868, 2092268, 3443254, 4646, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (8936982, 2032716, 9556164, 2381, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (7930863, 2801866, 4949746, 1140, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (6081889, 9375895, 9615190, 1871, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (8585484, 8100359, 7461285, 3106, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (6967502, 8568999, 8722478, 927, '2026-03-16');
INSERT INTO loyalty_earnings VALUES (5275217, 8406345, 3787797, 2592, '2026-01-07');
INSERT INTO loyalty_earnings VALUES (9538388, 8929507, 9992029, 1722, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (1655846, 1447594, 4575301, 3354, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (1584587, 6004366, 4092265, 4335, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (9370799, 2560426, 4162982, 1891, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (9967280, 3101068, 1837321, 1120, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (4389259, 7669257, 4390606, 2088, '2026-05-08');
INSERT INTO loyalty_earnings VALUES (1290195, 8325279, 6374777, 3207, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (3365102, 6542838, 7166148, 3724, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (4150534, 2933444, 8576605, 3374, '2026-05-05');
INSERT INTO loyalty_earnings VALUES (9002099, 3527770, 5626726, 3319, '2026-04-16');
INSERT INTO loyalty_earnings VALUES (9133571, 4160330, 7894571, 659, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (9413218, 6593013, 8563345, 1762, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (8386960, 6656086, 6669014, 3064, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (5443539, 6818137, 7690728, 3933, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (2866078, 7110616, 9729725, 2411, '2026-03-17');
INSERT INTO loyalty_earnings VALUES (7906088, 7180247, 1837321, 4216, '2026-04-07');
INSERT INTO loyalty_earnings VALUES (6254136, 8971446, 8426688, 3725, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (7054751, 4174003, 2782519, 1224, '2026-04-22');
INSERT INTO loyalty_earnings VALUES (8550563, 1621893, 4479365, 3393, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (3456914, 5695295, 1174943, 684, '2026-03-22');
INSERT INTO loyalty_earnings VALUES (3008679, 4733480, 6042665, 1474, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (9668552, 9728435, 2459324, 3961, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (2942763, 2972913, 4390606, 4841, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (7291908, 3622858, 6245295, 707, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (5957275, 5646832, 2759085, 717, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (3672498, 5394598, 3119119, 4856, '2026-04-16');
INSERT INTO loyalty_earnings VALUES (3795395, 9286197, 7246935, 3511, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (9770496, 6657764, 2254657, 3233, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (5388078, 6765802, 3869735, 3007, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (9922339, 8027754, 6014442, 3924, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (1421051, 5721709, 9849862, 2678, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (3029626, 8637774, 6183353, 3403, '2026-02-14');
INSERT INTO loyalty_earnings VALUES (6566050, 7659486, 3536172, 1588, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (8721364, 4149865, 5952622, 2682, '2026-03-18');
INSERT INTO loyalty_earnings VALUES (6537669, 8143723, 1962123, 3366, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (4754021, 5754837, 4163430, 3342, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (2153331, 9514228, 2711973, 3412, '2026-03-05');
INSERT INTO loyalty_earnings VALUES (7386529, 3938416, 5216184, 1593, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (1747201, 5740068, 3907283, 1099, '2026-03-21');
INSERT INTO loyalty_earnings VALUES (3506259, 6888284, 6223734, 1198, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (1470183, 7290449, 4979903, 1753, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (6462041, 2260030, 3536172, 1608, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (9098714, 5797415, 7894571, 2275, '2026-03-17');
INSERT INTO loyalty_earnings VALUES (3429362, 4890783, 8485318, 4781, '2026-05-05');
INSERT INTO loyalty_earnings VALUES (2805596, 1611822, 3443254, 3174, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (4459834, 7828691, 5216184, 3279, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (2208573, 4994757, 2782519, 3284, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (6787877, 9414525, 2667899, 4497, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (9568974, 2322573, 8432291, 4060, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (7364791, 8070977, 2782519, 3001, '2026-04-21');
INSERT INTO loyalty_earnings VALUES (9303325, 7397112, 4506027, 634, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (3917947, 9839900, 7461285, 2280, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (2426369, 5550280, 8426688, 2034, '2026-03-11');
INSERT INTO loyalty_earnings VALUES (7523800, 6486204, 4575301, 678, '2026-04-06');
INSERT INTO loyalty_earnings VALUES (1744867, 1708643, 1472261, 1732, '2026-03-22');
INSERT INTO loyalty_earnings VALUES (8913303, 5916114, 7908643, 3368, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (3676701, 5780744, 8563345, 2430, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (7589733, 9414525, 4681603, 3813, '2026-04-12');
INSERT INTO loyalty_earnings VALUES (3805734, 1566113, 4106520, 2656, '2026-04-23');
INSERT INTO loyalty_earnings VALUES (5814367, 7014583, 7246935, 3021, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (7240251, 4994757, 2782519, 4269, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (4856961, 5088380, 6115526, 2332, '2026-04-15');
INSERT INTO loyalty_earnings VALUES (2987024, 2856927, 5313411, 821, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (7024743, 2225808, 2620024, 3101, '2026-03-13');
INSERT INTO loyalty_earnings VALUES (9488755, 1345698, 8065018, 3102, '2026-03-28');
INSERT INTO loyalty_earnings VALUES (4053047, 2377047, 7802779, 2038, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (9276696, 6416263, 4390606, 4754, '2026-05-06');
INSERT INTO loyalty_earnings VALUES (6406536, 2593746, 9556164, 867, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (3088483, 3380602, 4258582, 3684, '2026-01-03');
INSERT INTO loyalty_earnings VALUES (5900398, 8059288, 2254657, 3028, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (3601512, 7596676, 1607727, 3825, '2026-03-24');
INSERT INTO loyalty_earnings VALUES (5626046, 8808309, 3622420, 3708, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (2998517, 2697008, 6374777, 662, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (4514082, 5514789, 1502860, 3200, '2026-05-02');
INSERT INTO loyalty_earnings VALUES (9616697, 6579014, 2773932, 2500, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (6831042, 7757168, 4522818, 1396, '2026-05-04');
INSERT INTO loyalty_earnings VALUES (7530230, 2809140, 4814698, 3359, '2026-02-09');
INSERT INTO loyalty_earnings VALUES (4787928, 3787626, 7705522, 1000, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (6911955, 4393806, 3851170, 4072, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (1283770, 2260030, 6669014, 4874, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (1874249, 6926013, 2289394, 2414, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (8545266, 8569930, 8432291, 3250, '2026-03-07');
INSERT INTO loyalty_earnings VALUES (2471661, 9771129, 6679073, 3149, '2026-05-05');
INSERT INTO loyalty_earnings VALUES (9524269, 9514228, 4258582, 4368, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (7833306, 4986810, 4388664, 2851, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (2432402, 2743671, 2366495, 609, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (3768609, 8748075, 3187050, 1914, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (6041800, 9873007, 4479365, 2673, '2026-03-11');
INSERT INTO loyalty_earnings VALUES (9666655, 3949332, 4162982, 2878, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (1514014, 2764361, 9581977, 2004, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (4616308, 1312126, 8587478, 3213, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (1960227, 9637845, 6482517, 2664, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (3727535, 3320085, 5601919, 4895, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (2373677, 8603703, 9656292, 1020, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (4656768, 1109889, 7894571, 2083, '2026-04-10');
INSERT INTO loyalty_earnings VALUES (3368625, 9257102, 8143345, 515, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (7259299, 4160018, 3869735, 3628, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (6874649, 3364583, 5626726, 736, '2026-04-14');
INSERT INTO loyalty_earnings VALUES (3323154, 6208830, 4477619, 1033, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (6391864, 2333885, 1205461, 3942, '2026-03-11');
INSERT INTO loyalty_earnings VALUES (9994895, 2612706, 4543958, 1383, '2026-01-23');
INSERT INTO loyalty_earnings VALUES (4999338, 5977092, 2560265, 1893, '2026-05-02');
INSERT INTO loyalty_earnings VALUES (8096937, 5381520, 1902792, 1304, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (9133254, 6063775, 9656292, 4101, '2026-01-31');
INSERT INTO loyalty_earnings VALUES (3908857, 7140716, 9849862, 2759, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (8326254, 6725553, 4391915, 3875, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (2647636, 3348939, 4863181, 625, '2026-04-11');
INSERT INTO loyalty_earnings VALUES (7105934, 1653115, 3953958, 1787, '2026-03-12');
INSERT INTO loyalty_earnings VALUES (8943537, 1019236, 9729725, 1018, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (8424203, 5797415, 3579945, 4633, '2026-05-04');
INSERT INTO loyalty_earnings VALUES (7763627, 7416422, 1502860, 4488, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (4512266, 6162175, 6496439, 3219, '2026-03-14');
INSERT INTO loyalty_earnings VALUES (6703909, 6147462, 4681603, 3969, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (5118125, 3623804, 2031260, 4629, '2026-03-07');
INSERT INTO loyalty_earnings VALUES (2826580, 5695295, 3443254, 1946, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (5430047, 7228926, 4712917, 1354, '2026-02-05');
INSERT INTO loyalty_earnings VALUES (2390923, 4752708, 3443254, 578, '2026-03-13');
INSERT INTO loyalty_earnings VALUES (8092248, 6392970, 2711973, 1355, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (1144844, 3262088, 1174943, 2423, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (2779939, 7110616, 8223359, 4179, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (5110261, 9377753, 8563345, 4313, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (1578799, 5916114, 7166148, 3256, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (9125297, 1864909, 7166148, 3989, '2026-05-02');
INSERT INTO loyalty_earnings VALUES (4247733, 4595969, 6223734, 2654, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (8539876, 1391851, 4808931, 2199, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (1920186, 8091048, 8857673, 926, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (6325567, 3907441, 8857673, 3864, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (1052337, 5514789, 4258582, 1779, '2026-04-10');
INSERT INTO loyalty_earnings VALUES (4402426, 6220863, 5345727, 2147, '2026-04-21');
INSERT INTO loyalty_earnings VALUES (2225005, 5748737, 4921263, 4804, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (3981739, 5055492, 7623746, 5000, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (8384102, 5413492, 6006229, 4504, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (3744832, 1423251, 3834100, 1757, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (3445446, 6392970, 7475677, 4064, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (5502013, 3522286, 2768253, 928, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (1354776, 2136723, 5345727, 2048, '2026-04-25');
INSERT INTO loyalty_earnings VALUES (8294699, 3128022, 9401355, 582, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (6897980, 3001512, 2889536, 3433, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (3579519, 8473102, 8105591, 4713, '2026-05-08');
INSERT INTO loyalty_earnings VALUES (3402948, 4829779, 9656292, 547, '2026-03-11');
INSERT INTO loyalty_earnings VALUES (7936511, 2988271, 5829457, 2743, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (1888074, 9600528, 3080030, 4076, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (9504598, 6103740, 9992029, 1011, '2026-02-28');
INSERT INTO loyalty_earnings VALUES (6291158, 4607855, 2289394, 1921, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (5581952, 1708643, 5986467, 4793, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (5432036, 3986724, 1061752, 1452, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (6229900, 1325261, 4011118, 2332, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (1285457, 7877696, 2711973, 3522, '2026-03-08');
INSERT INTO loyalty_earnings VALUES (4329950, 1392576, 9849862, 1156, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (4365833, 8126432, 5340565, 2961, '2026-03-18');
INSERT INTO loyalty_earnings VALUES (3991140, 6656086, 2859466, 4200, '2026-02-08');
INSERT INTO loyalty_earnings VALUES (7356508, 8694091, 6258036, 2508, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (2445883, 3374974, 7461285, 3317, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (6953178, 9787814, 6428559, 1322, '2026-02-12');
INSERT INTO loyalty_earnings VALUES (1853298, 8023201, 7246935, 1858, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (9049844, 9514435, 8223359, 2382, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (6032137, 7397112, 6114226, 2187, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (8421612, 9125253, 6115526, 606, '2026-05-06');
INSERT INTO loyalty_earnings VALUES (6230098, 8824106, 6669014, 4636, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (4056179, 8748075, 8002984, 2110, '2026-02-04');
INSERT INTO loyalty_earnings VALUES (1418957, 3928892, 3096618, 1782, '2026-04-07');
INSERT INTO loyalty_earnings VALUES (5925649, 5646832, 7953981, 2524, '2026-03-20');
INSERT INTO loyalty_earnings VALUES (6146579, 8388649, 6006229, 4601, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (9861046, 2567873, 2889536, 4498, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (1865131, 9286197, 1157460, 4946, '2026-04-20');
INSERT INTO loyalty_earnings VALUES (1803900, 7816638, 1502860, 1971, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (3942037, 4392455, 4557560, 956, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (1442883, 8433277, 4949746, 1020, '2026-04-06');
INSERT INTO loyalty_earnings VALUES (7690823, 2368217, 8143345, 1684, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (4385791, 6136534, 2667899, 4751, '2026-03-05');
INSERT INTO loyalty_earnings VALUES (4599880, 2357036, 8666395, 2415, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (4025702, 3555456, 6374777, 810, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (8764921, 5381520, 4477619, 3873, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (8343457, 3400525, 6258036, 667, '2026-04-21');
INSERT INTO loyalty_earnings VALUES (7541281, 8604804, 8002984, 823, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (4108340, 3265327, 1472261, 3386, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (9842648, 9849136, 5313411, 1124, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (8006984, 4787321, 8485318, 2370, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (6061720, 5636068, 3787797, 2134, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (5608716, 9375895, 6320078, 3852, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (1678595, 6945678, 8451341, 905, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (7872553, 2265774, 1061752, 830, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (2369330, 5421921, 2086209, 2882, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (4548217, 7184407, 4979903, 852, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (1124636, 2280412, 2366495, 3501, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (9395478, 7352020, 7908643, 1436, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (6643302, 1022632, 9946765, 4870, '2026-03-21');
INSERT INTO loyalty_earnings VALUES (2506322, 3832668, 3622420, 869, '2026-03-30');
INSERT INTO loyalty_earnings VALUES (5212402, 2625021, 1798863, 2528, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (1023770, 2280412, 1813456, 544, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (7533134, 1274935, 2560265, 617, '2026-04-29');
INSERT INTO loyalty_earnings VALUES (3617508, 9986789, 2768253, 2621, '2026-04-04');
INSERT INTO loyalty_earnings VALUES (5970404, 3081851, 3851170, 746, '2026-03-13');
INSERT INTO loyalty_earnings VALUES (8890309, 1806142, 6496439, 818, '2026-02-01');
INSERT INTO loyalty_earnings VALUES (5090633, 7784874, 2270255, 2369, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (6712016, 8614109, 4477619, 1382, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (9297691, 7596676, 1502860, 3262, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (6080327, 8155841, 4532834, 3816, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (3557515, 4482487, 7953981, 4797, '2026-04-14');
INSERT INTO loyalty_earnings VALUES (7378234, 7723921, 5761830, 2656, '2026-05-02');
INSERT INTO loyalty_earnings VALUES (2799187, 1442232, 2289394, 4368, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (1962060, 6781834, 8105591, 4175, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (3380174, 4607855, 8587478, 826, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (8694035, 6494659, 3421166, 3098, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (2878279, 2790448, 6374777, 547, '2026-03-30');
INSERT INTO loyalty_earnings VALUES (9084043, 8748075, 2720088, 4704, '2026-03-24');
INSERT INTO loyalty_earnings VALUES (2040434, 6657764, 6374777, 1352, '2026-01-12');
INSERT INTO loyalty_earnings VALUES (5337545, 8155841, 7166148, 1266, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (8646494, 2573581, 2289394, 1725, '2026-02-03');
INSERT INTO loyalty_earnings VALUES (2971317, 8277185, 6245295, 3310, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (2168592, 9989630, 4557560, 2629, '2026-01-17');
INSERT INTO loyalty_earnings VALUES (6686193, 9873007, 4522818, 3968, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (2197159, 8824106, 3579945, 2440, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (4254561, 1142683, 5350158, 3587, '2026-04-30');
INSERT INTO loyalty_earnings VALUES (5944224, 2120593, 4575301, 1324, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (5828961, 9564345, 8563345, 2071, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (9258800, 6359352, 4011118, 1429, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (7815218, 6053665, 9556164, 4916, '2026-05-10');
INSERT INTO loyalty_earnings VALUES (3438870, 7829831, 7319987, 1464, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (8851796, 8914887, 9818865, 950, '2026-02-07');
INSERT INTO loyalty_earnings VALUES (8148993, 3928892, 6320078, 4526, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (7757338, 5802729, 9556164, 640, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (1412536, 8136369, 6006229, 2574, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (2128470, 4192442, 4762668, 1713, '2026-03-26');
INSERT INTO loyalty_earnings VALUES (2845684, 7389550, 4949746, 654, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (5869605, 7416422, 4193824, 4885, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (7792776, 3272388, 7633478, 581, '2026-02-22');
INSERT INTO loyalty_earnings VALUES (3668242, 3659418, 3907283, 2995, '2026-01-21');
INSERT INTO loyalty_earnings VALUES (3423194, 9257102, 4193824, 3858, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (5159683, 8827504, 8300125, 2093, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (8425603, 8929507, 7461285, 4941, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (9478808, 1545718, 4814698, 3886, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (5916605, 6283574, 9529225, 4785, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (6634000, 1518657, 7475677, 892, '2026-03-05');
INSERT INTO loyalty_earnings VALUES (9487330, 7972093, 1157460, 741, '2026-03-12');
INSERT INTO loyalty_earnings VALUES (3775550, 3001512, 3421166, 2249, '2026-02-15');
INSERT INTO loyalty_earnings VALUES (2737077, 6765802, 4949746, 4232, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (8230701, 9094684, 8485318, 1104, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (6190503, 1888576, 6945275, 1220, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (4390944, 6918818, 3520175, 2563, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (7966067, 1687668, 9459094, 900, '2026-04-22');
INSERT INTO loyalty_earnings VALUES (4865239, 2707636, 6042665, 3751, '2026-02-02');
INSERT INTO loyalty_earnings VALUES (8361038, 1708643, 3907283, 3283, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (6430977, 8448360, 3484044, 3475, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (6861455, 2482058, 8300125, 3815, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (3990435, 7767346, 8563345, 4570, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (3518679, 2933444, 7475677, 2427, '2026-02-13');
INSERT INTO loyalty_earnings VALUES (6133790, 1649969, 4390606, 4203, '2026-02-11');
INSERT INTO loyalty_earnings VALUES (7948138, 3125478, 1205461, 1844, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (4513046, 7397112, 9818865, 2675, '2026-01-11');
INSERT INTO loyalty_earnings VALUES (5637635, 3037372, 7319987, 2150, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (2258239, 3037372, 9263532, 802, '2026-03-13');
INSERT INTO loyalty_earnings VALUES (1330287, 4209957, 3622420, 2491, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (4264291, 9343172, 7319987, 1229, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (1418090, 8226638, 1870775, 3710, '2026-03-22');
INSERT INTO loyalty_earnings VALUES (7659143, 7290449, 4762668, 1852, '2026-02-16');
INSERT INTO loyalty_earnings VALUES (8065998, 3555456, 2773932, 523, '2026-04-02');
INSERT INTO loyalty_earnings VALUES (6068532, 7731941, 8809355, 4495, '2026-02-17');
INSERT INTO loyalty_earnings VALUES (6774109, 2136776, 8432291, 2089, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (9256102, 2987053, 4921263, 3847, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (1912155, 1769866, 4762668, 1465, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (6953155, 7816638, 1174943, 1795, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (8295291, 6509222, 4479365, 4725, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (7228932, 8370100, 2968756, 3012, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (5889252, 3522286, 9234874, 3701, '2026-05-05');
INSERT INTO loyalty_earnings VALUES (8294048, 7180247, 3851170, 1182, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (7448708, 9125253, 6496439, 3442, '2026-03-27');
INSERT INTO loyalty_earnings VALUES (6178484, 3539550, 4130780, 610, '2026-03-23');
INSERT INTO loyalty_earnings VALUES (5747344, 5695295, 8647498, 2530, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (8304543, 7540337, 2459324, 4075, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (2213734, 6063775, 1212376, 1199, '2026-02-21');
INSERT INTO loyalty_earnings VALUES (3864048, 3374974, 6245295, 3382, '2026-03-20');
INSERT INTO loyalty_earnings VALUES (2384379, 2040025, 4388664, 1107, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (3267579, 3665116, 7088291, 677, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (5414504, 7180247, 1385201, 1926, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (1419064, 1985356, 3443254, 1530, '2026-04-06');
INSERT INTO loyalty_earnings VALUES (8476924, 3539550, 6114226, 977, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (2962533, 1611822, 4391915, 1761, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (5293709, 1466051, 4011118, 4101, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (4460264, 9750464, 2302197, 3549, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (4658240, 8559316, 2459324, 616, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (5354785, 6656086, 4657113, 1638, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (6576159, 7468805, 6223734, 4604, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (2621993, 9873007, 4479365, 1020, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (6566291, 2685495, 1351139, 1817, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (2794034, 3813060, 6945275, 2164, '2026-04-19');
INSERT INTO loyalty_earnings VALUES (8756880, 9414525, 6042665, 2516, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (9748783, 4257364, 4130780, 1225, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (7571376, 9612030, 2259507, 4988, '2026-03-09');
INSERT INTO loyalty_earnings VALUES (5404345, 3555456, 6189851, 3954, '2026-01-30');
INSERT INTO loyalty_earnings VALUES (5489994, 4074105, 4657113, 2149, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (8435047, 1391851, 1502860, 881, '2026-01-28');
INSERT INTO loyalty_earnings VALUES (5543713, 5029342, 4814698, 2139, '2026-01-04');
INSERT INTO loyalty_earnings VALUES (8516110, 9623756, 3443254, 1307, '2026-04-24');
INSERT INTO loyalty_earnings VALUES (5652987, 7877696, 7690728, 3350, '2026-05-04');
INSERT INTO loyalty_earnings VALUES (4985055, 3157053, 2889536, 1596, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (6686388, 7791280, 4506027, 4121, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (9613099, 5584441, 1205461, 2972, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (2634643, 9375895, 3422980, 2248, '2026-03-01');
INSERT INTO loyalty_earnings VALUES (8606797, 9600528, 5829457, 1533, '2026-01-06');
INSERT INTO loyalty_earnings VALUES (4983231, 8455566, 1746376, 1335, '2026-04-11');
INSERT INTO loyalty_earnings VALUES (8601586, 2612706, 1472261, 2785, '2026-02-26');
INSERT INTO loyalty_earnings VALUES (6221660, 9612030, 6482517, 2624, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (2883837, 4945443, 4949746, 4055, '2026-01-01');
INSERT INTO loyalty_earnings VALUES (1783314, 8477443, 6320078, 595, '2026-04-10');
INSERT INTO loyalty_earnings VALUES (5400980, 1590985, 7908643, 4361, '2026-03-04');
INSERT INTO loyalty_earnings VALUES (3723418, 8136369, 3851170, 3059, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (7011066, 8126432, 9818865, 931, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (8424430, 8739385, 2968756, 4356, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (9317974, 2618675, 1212376, 1132, '2026-04-14');
INSERT INTO loyalty_earnings VALUES (3375155, 9986789, 3312491, 3840, '2026-01-24');
INSERT INTO loyalty_earnings VALUES (1417583, 1312126, 6223734, 1704, '2026-05-04');
INSERT INTO loyalty_earnings VALUES (9953240, 7850119, 1870775, 1865, '2026-02-24');
INSERT INTO loyalty_earnings VALUES (2186113, 5352317, 4863181, 3989, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (8608362, 9213632, 3312297, 1813, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (9642625, 4654149, 2620024, 564, '2026-04-09');
INSERT INTO loyalty_earnings VALUES (6842577, 9966045, 3536172, 2205, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (5645380, 1266691, 6267960, 1009, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (8129618, 2756983, 8647498, 4515, '2026-03-24');
INSERT INTO loyalty_earnings VALUES (6690856, 2447260, 3529196, 1915, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (8849960, 1888576, 3312491, 2358, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (9240795, 3170126, 6060689, 1192, '2026-02-25');
INSERT INTO loyalty_earnings VALUES (1509624, 7576288, 8302761, 2584, '2026-03-05');
INSERT INTO loyalty_earnings VALUES (9534679, 2120593, 8300125, 4154, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (2134821, 5096730, 2511352, 2732, '2026-04-08');
INSERT INTO loyalty_earnings VALUES (4685986, 5236593, 5216184, 3374, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (8067463, 6508500, 7953981, 3734, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (7060196, 3665116, 7461285, 1237, '2026-01-29');
INSERT INTO loyalty_earnings VALUES (1740067, 8126432, 2720088, 1727, '2026-03-21');
INSERT INTO loyalty_earnings VALUES (7389050, 6414127, 9992029, 4120, '2026-03-04');
INSERT INTO loyalty_earnings VALUES (4581946, 5463189, 4258582, 2038, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (9663013, 1567519, 1791136, 2688, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (6027665, 7965975, 5345727, 674, '2026-03-03');
INSERT INTO loyalty_earnings VALUES (3692154, 4752708, 4657113, 2634, '2026-04-26');
INSERT INTO loyalty_earnings VALUES (2148060, 4361049, 6374777, 4013, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (1476586, 2560426, 2773932, 2554, '2026-01-19');
INSERT INTO loyalty_earnings VALUES (3727275, 9433147, 5313411, 2311, '2026-03-19');
INSERT INTO loyalty_earnings VALUES (7811371, 1566113, 3834100, 3008, '2026-03-20');
INSERT INTO loyalty_earnings VALUES (7959473, 8571124, 6042665, 4217, '2026-02-18');
INSERT INTO loyalty_earnings VALUES (3541479, 8255302, 3312491, 4211, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (4149095, 6928250, 9556164, 4210, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (3666161, 9634979, 3579945, 1106, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (6546662, 7432174, 3239943, 2443, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (5744542, 1584136, 2859466, 992, '2026-01-02');
INSERT INTO loyalty_earnings VALUES (1149427, 7712215, 3921894, 1962, '2026-04-03');
INSERT INTO loyalty_earnings VALUES (4201845, 3552454, 7461285, 1983, '2026-05-03');
INSERT INTO loyalty_earnings VALUES (4982510, 6900308, 5761830, 902, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (2515497, 3294954, 9818865, 1298, '2026-03-16');
INSERT INTO loyalty_earnings VALUES (2864846, 1505339, 8432291, 4476, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (8403806, 9412639, 8432291, 1604, '2026-02-27');
INSERT INTO loyalty_earnings VALUES (7569621, 5677842, 8432291, 4005, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (6768844, 6875390, 5294370, 4284, '2026-02-19');
INSERT INTO loyalty_earnings VALUES (6473899, 2501524, 4479365, 1268, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (9957677, 6508500, 5646952, 4864, '2026-05-12');
INSERT INTO loyalty_earnings VALUES (9354687, 4958219, 2031260, 1755, '2026-04-07');
INSERT INTO loyalty_earnings VALUES (1440082, 2055638, 4762668, 4254, '2026-05-08');
INSERT INTO loyalty_earnings VALUES (3917671, 2884513, 1870775, 3486, '2026-01-14');
INSERT INTO loyalty_earnings VALUES (3146795, 1532255, 4390606, 1386, '2026-01-09');
INSERT INTO loyalty_earnings VALUES (1415579, 7669257, 7246935, 1457, '2026-04-17');
INSERT INTO loyalty_earnings VALUES (3402158, 8992112, 9729725, 2618, '2026-01-15');
INSERT INTO loyalty_earnings VALUES (8676431, 8637774, 6496439, 1224, '2026-03-21');
INSERT INTO loyalty_earnings VALUES (8178331, 9591212, 5601919, 1101, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (5438349, 8546236, 1870775, 1403, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (3193331, 3081851, 1842176, 3429, '2026-03-15');
INSERT INTO loyalty_earnings VALUES (1554526, 8058618, 5313411, 2867, '2026-02-20');
INSERT INTO loyalty_earnings VALUES (1317152, 8070977, 6258036, 1994, '2026-04-16');
INSERT INTO loyalty_earnings VALUES (9409868, 2636561, 4575301, 2430, '2026-04-13');
INSERT INTO loyalty_earnings VALUES (8822155, 4025461, 4193824, 2263, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (7593422, 6423638, 9656292, 1832, '2026-01-13');
INSERT INTO loyalty_earnings VALUES (6243636, 9564345, 4479365, 522, '2026-04-04');
INSERT INTO loyalty_earnings VALUES (5698245, 1743821, 2459324, 2553, '2026-03-07');
INSERT INTO loyalty_earnings VALUES (1177978, 5318905, 7894571, 1030, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (9178754, 1274935, 3834100, 2694, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (4875401, 2552832, 1157460, 3815, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (6073524, 4945443, 4130780, 4528, '2026-01-08');
INSERT INTO loyalty_earnings VALUES (1324871, 8546236, 6679073, 884, '2026-01-10');
INSERT INTO loyalty_earnings VALUES (6362077, 2580939, 4921263, 4727, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (5119342, 2405561, 9946765, 2875, '2026-02-23');
INSERT INTO loyalty_earnings VALUES (6161982, 2431123, 3119119, 710, '2026-01-25');
INSERT INTO loyalty_earnings VALUES (4789399, 1627992, 9159030, 4434, '2026-05-09');
INSERT INTO loyalty_earnings VALUES (4204102, 3364583, 1870775, 2690, '2026-03-06');
INSERT INTO loyalty_earnings VALUES (9746495, 7816638, 6689162, 1091, '2026-01-26');
INSERT INTO loyalty_earnings VALUES (7418554, 4149865, 8105591, 4766, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (7412989, 1698357, 9556164, 3650, '2026-01-18');
INSERT INTO loyalty_earnings VALUES (1878014, 2368217, 3422980, 4884, '2026-03-25');
INSERT INTO loyalty_earnings VALUES (5542618, 6928250, 6006229, 1336, '2026-02-06');
INSERT INTO loyalty_earnings VALUES (5952326, 4595969, 9401355, 2423, '2026-01-05');
INSERT INTO loyalty_earnings VALUES (2076961, 2697008, 1351139, 3352, '2026-01-16');
INSERT INTO loyalty_earnings VALUES (2402863, 9545852, 6320078, 4672, '2026-02-10');
INSERT INTO loyalty_earnings VALUES (1231983, 8914887, 2366495, 3628, '2026-03-02');
INSERT INTO loyalty_earnings VALUES (4239514, 1083251, 9811727, 2810, '2026-05-05');
INSERT INTO loyalty_earnings VALUES (6521997, 5802729, 4712917, 1701, '2026-03-21');
INSERT INTO loyalty_earnings VALUES (9329726, 1338413, 8223359, 3948, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (3999438, 3348939, 3239943, 4816, '2026-03-10');
INSERT INTO loyalty_earnings VALUES (5403392, 2345417, 5952622, 3650, '2026-01-22');
INSERT INTO loyalty_earnings VALUES (7982170, 3294954, 7623746, 4582, '2026-04-18');
INSERT INTO loyalty_earnings VALUES (4646998, 6392970, 8426688, 3588, '2026-03-31');
INSERT INTO loyalty_earnings VALUES (9915274, 6765802, 8426688, 4994, '2026-04-01');
INSERT INTO loyalty_earnings VALUES (1222284, 6162175, 8587478, 2302, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (4446076, 8199421, 6589561, 3734, '2026-05-01');
INSERT INTO loyalty_earnings VALUES (8460757, 2032716, 3239943, 1501, '2026-04-28');
INSERT INTO loyalty_earnings VALUES (9444125, 4915697, 5345727, 1719, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (5487992, 1545718, 9615190, 1835, '2026-04-27');
INSERT INTO loyalty_earnings VALUES (7623876, 5302813, 4863181, 1278, '2026-04-21');
INSERT INTO loyalty_earnings VALUES (6109504, 7788809, 9818865, 4231, '2026-01-27');
INSERT INTO loyalty_earnings VALUES (3897668, 7552196, 2968756, 823, '2026-05-06');
INSERT INTO loyalty_earnings VALUES (8874582, 6712084, 5350158, 728, '2026-03-29');
INSERT INTO loyalty_earnings VALUES (6358345, 3145253, 4107386, 1841, '2026-01-06');

-- =========== skymill.delays (generic) ==========

DROP TABLE IF EXISTS delays;

CREATE TABLE delays (
  id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  delay_minutes INT NOT NULL,
  reason VARCHAR(255) NOT NULL
);

INSERT INTO delays VALUES (7755543, 4662015, 34, 'technical');
INSERT INTO delays VALUES (7646231, 2695704, 31, 'other');
INSERT INTO delays VALUES (8666898, 4157390, 173, 'other');
INSERT INTO delays VALUES (4889266, 5088440, 93, 'weather');
INSERT INTO delays VALUES (6660741, 3495038, 77, 'weather');
INSERT INTO delays VALUES (9238775, 6407203, 14, 'technical');
INSERT INTO delays VALUES (5903174, 9362606, 160, 'weather');
INSERT INTO delays VALUES (5619764, 3738528, 171, 'weather');
INSERT INTO delays VALUES (4496819, 7556350, 55, 'technical');
INSERT INTO delays VALUES (6893444, 7790392, 52, 'technical');
INSERT INTO delays VALUES (6676970, 1671438, 141, 'crew');
INSERT INTO delays VALUES (6293869, 2145676, 20, 'other');
INSERT INTO delays VALUES (1381833, 7748786, 173, 'technical');
INSERT INTO delays VALUES (6001915, 1671438, 71, 'crew');
INSERT INTO delays VALUES (7713076, 7565616, 127, 'crew');
INSERT INTO delays VALUES (4676059, 8828336, 8, 'technical');
INSERT INTO delays VALUES (9744907, 5169227, 104, 'technical');
INSERT INTO delays VALUES (1519481, 5967392, 100, 'weather');
INSERT INTO delays VALUES (3480016, 3673201, 101, 'weather');
INSERT INTO delays VALUES (7265262, 1818094, 143, 'technical');
INSERT INTO delays VALUES (1122464, 3495038, 80, 'other');
INSERT INTO delays VALUES (9429898, 3872165, 69, 'weather');
INSERT INTO delays VALUES (6525747, 3247135, 112, 'other');
INSERT INTO delays VALUES (5254969, 1724393, 160, 'crew');
INSERT INTO delays VALUES (7813805, 8996307, 75, 'technical');
INSERT INTO delays VALUES (4433289, 4051352, 74, 'weather');
INSERT INTO delays VALUES (6950141, 8640613, 71, 'crew');
INSERT INTO delays VALUES (9110010, 1603779, 54, 'crew');
INSERT INTO delays VALUES (9895739, 4662015, 66, 'technical');
INSERT INTO delays VALUES (8628976, 7790392, 5, 'weather');
INSERT INTO delays VALUES (4016566, 9225913, 141, 'other');
INSERT INTO delays VALUES (5260411, 1418653, 140, 'weather');
INSERT INTO delays VALUES (2770538, 3352197, 96, 'technical');
INSERT INTO delays VALUES (3956609, 3385362, 81, 'weather');
INSERT INTO delays VALUES (5119309, 2505147, 41, 'weather');
INSERT INTO delays VALUES (2780742, 6953601, 133, 'other');
INSERT INTO delays VALUES (2044750, 6506327, 141, 'weather');
INSERT INTO delays VALUES (6452458, 1090550, 42, 'crew');
INSERT INTO delays VALUES (4749233, 4159813, 75, 'technical');
INSERT INTO delays VALUES (5532498, 8979833, 87, 'weather');
INSERT INTO delays VALUES (9937916, 6772805, 11, 'technical');
INSERT INTO delays VALUES (9392690, 8996307, 78, 'crew');
INSERT INTO delays VALUES (1731406, 7616997, 165, 'technical');
INSERT INTO delays VALUES (7392121, 2175244, 127, 'technical');
INSERT INTO delays VALUES (3852247, 4710715, 136, 'crew');
INSERT INTO delays VALUES (8008767, 4651353, 18, 'other');
INSERT INTO delays VALUES (4605703, 5962059, 83, 'other');
INSERT INTO delays VALUES (9540250, 8638724, 61, 'other');
INSERT INTO delays VALUES (4150221, 5266389, 89, 'other');
INSERT INTO delays VALUES (9488341, 3745191, 78, 'technical');
INSERT INTO delays VALUES (7095557, 1214428, 35, 'technical');
INSERT INTO delays VALUES (2892149, 1986101, 126, 'weather');
INSERT INTO delays VALUES (1352111, 5472312, 62, 'other');
INSERT INTO delays VALUES (9197868, 8328746, 19, 'technical');
INSERT INTO delays VALUES (5743190, 8599704, 108, 'other');
INSERT INTO delays VALUES (3967178, 6448654, 13, 'crew');
INSERT INTO delays VALUES (3457047, 3297346, 109, 'technical');
INSERT INTO delays VALUES (5877132, 5361338, 43, 'weather');
INSERT INTO delays VALUES (4576302, 8831717, 35, 'weather');
INSERT INTO delays VALUES (7342653, 6689899, 6, 'weather');
INSERT INTO delays VALUES (2506012, 6169456, 46, 'weather');
INSERT INTO delays VALUES (9093127, 5092733, 51, 'technical');
INSERT INTO delays VALUES (8304939, 1480900, 113, 'technical');
INSERT INTO delays VALUES (2850924, 8352518, 93, 'weather');
INSERT INTO delays VALUES (6083986, 4593725, 21, 'crew');
INSERT INTO delays VALUES (1153359, 5092733, 90, 'weather');
INSERT INTO delays VALUES (2760507, 3892467, 74, 'weather');
INSERT INTO delays VALUES (2747345, 5266389, 105, 'weather');
INSERT INTO delays VALUES (2093463, 9811654, 19, 'weather');
INSERT INTO delays VALUES (8486283, 4051352, 45, 'technical');
INSERT INTO delays VALUES (2823379, 5690892, 165, 'other');
INSERT INTO delays VALUES (4912273, 7880291, 54, 'weather');
INSERT INTO delays VALUES (5723012, 9289604, 137, 'crew');
INSERT INTO delays VALUES (2117362, 7706183, 35, 'weather');
INSERT INTO delays VALUES (4644188, 3618054, 74, 'technical');
INSERT INTO delays VALUES (5386559, 4846946, 54, 'technical');
INSERT INTO delays VALUES (8403066, 4326064, 138, 'technical');
INSERT INTO delays VALUES (6823527, 1419873, 169, 'other');
INSERT INTO delays VALUES (2175304, 3993352, 19, 'weather');
INSERT INTO delays VALUES (9789295, 1711382, 150, 'weather');
INSERT INTO delays VALUES (2123995, 5701348, 146, 'weather');
INSERT INTO delays VALUES (2885270, 5347206, 56, 'other');
INSERT INTO delays VALUES (5796998, 5195112, 27, 'other');
INSERT INTO delays VALUES (7338659, 8445271, 104, 'other');
INSERT INTO delays VALUES (2568471, 1711382, 18, 'technical');
INSERT INTO delays VALUES (1235540, 5195633, 13, 'technical');
INSERT INTO delays VALUES (2665364, 9667578, 47, 'other');
INSERT INTO delays VALUES (4400263, 4236498, 103, 'other');
INSERT INTO delays VALUES (9157566, 9879425, 38, 'technical');
INSERT INTO delays VALUES (3944467, 9415214, 123, 'technical');
INSERT INTO delays VALUES (5471156, 8392065, 37, 'weather');
INSERT INTO delays VALUES (5358537, 2270880, 27, 'crew');
INSERT INTO delays VALUES (4814072, 8902889, 137, 'weather');
INSERT INTO delays VALUES (8650899, 7192991, 72, 'crew');
INSERT INTO delays VALUES (3561012, 7565616, 86, 'technical');
INSERT INTO delays VALUES (5248609, 5690892, 62, 'other');
INSERT INTO delays VALUES (8252374, 9045426, 57, 'crew');
INSERT INTO delays VALUES (2026172, 9008878, 30, 'crew');
INSERT INTO delays VALUES (2200156, 9810917, 100, 'other');
INSERT INTO delays VALUES (6518385, 1317321, 127, 'crew');
INSERT INTO delays VALUES (9440760, 7810492, 113, 'weather');
INSERT INTO delays VALUES (4426740, 9773147, 150, 'weather');
INSERT INTO delays VALUES (5832094, 2519517, 162, 'crew');
INSERT INTO delays VALUES (1240495, 6106275, 45, 'technical');
INSERT INTO delays VALUES (1564650, 2461986, 56, 'weather');
INSERT INTO delays VALUES (6744367, 5451806, 142, 'crew');
INSERT INTO delays VALUES (4862714, 4996442, 114, 'technical');
INSERT INTO delays VALUES (6526577, 1377313, 161, 'weather');
INSERT INTO delays VALUES (8403860, 8352518, 37, 'technical');
INSERT INTO delays VALUES (2332082, 5721475, 5, 'crew');
INSERT INTO delays VALUES (1521241, 2804613, 74, 'weather');
INSERT INTO delays VALUES (1944356, 9155088, 39, 'other');
INSERT INTO delays VALUES (4355244, 1818094, 137, 'other');
INSERT INTO delays VALUES (5824690, 1986101, 44, 'weather');
INSERT INTO delays VALUES (7400000, 5210727, 96, 'crew');
INSERT INTO delays VALUES (3587822, 7457237, 136, 'crew');
INSERT INTO delays VALUES (9398792, 1603779, 50, 'technical');
INSERT INTO delays VALUES (5542142, 7979074, 37, 'crew');
INSERT INTO delays VALUES (4727545, 4223990, 106, 'technical');
INSERT INTO delays VALUES (3941781, 9262470, 63, 'weather');
INSERT INTO delays VALUES (5155297, 4281450, 6, 'technical');
INSERT INTO delays VALUES (3784899, 1724393, 140, 'crew');
INSERT INTO delays VALUES (9495843, 3050358, 147, 'technical');
INSERT INTO delays VALUES (9054762, 9015573, 17, 'other');
INSERT INTO delays VALUES (4515054, 4785921, 130, 'crew');
INSERT INTO delays VALUES (5286947, 3861154, 79, 'other');
INSERT INTO delays VALUES (5810982, 7821479, 59, 'technical');
INSERT INTO delays VALUES (1291334, 3861154, 157, 'technical');
INSERT INTO delays VALUES (8843274, 8445271, 151, 'crew');
INSERT INTO delays VALUES (2286937, 9667578, 178, 'other');
INSERT INTO delays VALUES (5286384, 5239802, 112, 'technical');
INSERT INTO delays VALUES (6678665, 2684823, 35, 'other');
INSERT INTO delays VALUES (5014008, 8850428, 128, 'crew');
INSERT INTO delays VALUES (3459888, 6743903, 127, 'weather');
INSERT INTO delays VALUES (1191107, 6657894, 58, 'technical');
INSERT INTO delays VALUES (9158118, 7235292, 156, 'crew');
INSERT INTO delays VALUES (9756629, 1986101, 46, 'crew');
INSERT INTO delays VALUES (6700488, 2200893, 80, 'other');
INSERT INTO delays VALUES (8504354, 5262558, 49, 'technical');
INSERT INTO delays VALUES (4957650, 7565616, 54, 'other');
INSERT INTO delays VALUES (3329874, 1724393, 61, 'other');
INSERT INTO delays VALUES (9325029, 5022096, 134, 'other');
INSERT INTO delays VALUES (6311398, 7922384, 93, 'technical');
INSERT INTO delays VALUES (1491686, 8241641, 61, 'crew');
INSERT INTO delays VALUES (1447996, 3050358, 29, 'crew');
INSERT INTO delays VALUES (8109008, 2070779, 164, 'other');
INSERT INTO delays VALUES (1955384, 7761019, 18, 'weather');
INSERT INTO delays VALUES (7105533, 3861154, 96, 'weather');
INSERT INTO delays VALUES (8785817, 8425414, 136, 'weather');
INSERT INTO delays VALUES (3498851, 5788038, 108, 'other');
INSERT INTO delays VALUES (4487448, 3229371, 174, 'other');
INSERT INTO delays VALUES (1651707, 3299236, 46, 'crew');
INSERT INTO delays VALUES (7486424, 4831912, 169, 'weather');
INSERT INTO delays VALUES (6682328, 3247135, 125, 'weather');
INSERT INTO delays VALUES (1950742, 7440330, 38, 'other');
INSERT INTO delays VALUES (9089040, 5262558, 80, 'technical');
INSERT INTO delays VALUES (5114409, 8241641, 124, 'other');
INSERT INTO delays VALUES (3583059, 9839793, 31, 'other');
INSERT INTO delays VALUES (1221843, 6657894, 39, 'technical');
INSERT INTO delays VALUES (2891352, 9614378, 112, 'technical');
INSERT INTO delays VALUES (9368117, 2941766, 27, 'other');
INSERT INTO delays VALUES (5684774, 3410120, 79, 'crew');
INSERT INTO delays VALUES (4611222, 2145676, 33, 'crew');
INSERT INTO delays VALUES (8227656, 5690892, 148, 'weather');
INSERT INTO delays VALUES (9688855, 3892467, 62, 'other');
INSERT INTO delays VALUES (9263092, 9015573, 61, 'weather');
INSERT INTO delays VALUES (7569871, 6354959, 128, 'technical');
INSERT INTO delays VALUES (9629532, 7647528, 143, 'weather');
INSERT INTO delays VALUES (3411379, 5598455, 152, 'weather');
INSERT INTO delays VALUES (6881774, 6013334, 20, 'weather');
INSERT INTO delays VALUES (7140507, 2270880, 155, 'other');
INSERT INTO delays VALUES (3879733, 1480900, 88, 'technical');
INSERT INTO delays VALUES (4553925, 8241641, 155, 'other');
INSERT INTO delays VALUES (1333924, 5077747, 18, 'weather');
INSERT INTO delays VALUES (1854114, 7636291, 87, 'other');
INSERT INTO delays VALUES (9392937, 6354959, 114, 'technical');
INSERT INTO delays VALUES (6119837, 7636291, 89, 'crew');
INSERT INTO delays VALUES (2915720, 2729267, 39, 'technical');
INSERT INTO delays VALUES (5718861, 8425414, 83, 'weather');
INSERT INTO delays VALUES (3716805, 5347206, 11, 'technical');
INSERT INTO delays VALUES (7137336, 6772805, 93, 'weather');
INSERT INTO delays VALUES (9624759, 4985078, 57, 'other');
INSERT INTO delays VALUES (3088517, 6417041, 80, 'technical');
INSERT INTO delays VALUES (5550685, 4612944, 64, 'other');
INSERT INTO delays VALUES (7397206, 9810821, 42, 'other');
INSERT INTO delays VALUES (5778113, 7781431, 42, 'crew');
INSERT INTO delays VALUES (4467632, 4326064, 116, 'technical');
INSERT INTO delays VALUES (9747667, 9362606, 5, 'other');
INSERT INTO delays VALUES (1561533, 5043465, 175, 'crew');
INSERT INTO delays VALUES (7574474, 2709864, 139, 'other');
INSERT INTO delays VALUES (3564535, 2463390, 103, 'weather');
INSERT INTO delays VALUES (5623555, 6187861, 166, 'other');
INSERT INTO delays VALUES (4629017, 1180916, 51, 'other');
INSERT INTO delays VALUES (2913575, 9811654, 16, 'weather');
INSERT INTO delays VALUES (2539490, 8352518, 153, 'weather');
INSERT INTO delays VALUES (8858976, 4721292, 114, 'weather');
INSERT INTO delays VALUES (1536975, 3495038, 89, 'other');
INSERT INTO delays VALUES (6010321, 1986101, 40, 'other');
INSERT INTO delays VALUES (1239569, 2795337, 5, 'crew');
INSERT INTO delays VALUES (8734273, 9179932, 152, 'technical');
INSERT INTO delays VALUES (6370108, 9964612, 144, 'crew');
INSERT INTO delays VALUES (8028654, 6013334, 68, 'other');
INSERT INTO delays VALUES (8138664, 6448654, 102, 'technical');
INSERT INTO delays VALUES (6369024, 7821479, 34, 'other');
INSERT INTO delays VALUES (9862573, 4417918, 30, 'other');
INSERT INTO delays VALUES (5604036, 2836301, 158, 'technical');
INSERT INTO delays VALUES (6734408, 4405032, 107, 'crew');
INSERT INTO delays VALUES (2958796, 1314281, 60, 'weather');
INSERT INTO delays VALUES (9747542, 3229371, 104, 'crew');
INSERT INTO delays VALUES (9855664, 5525253, 72, 'technical');
INSERT INTO delays VALUES (2820151, 5077747, 50, 'weather');
INSERT INTO delays VALUES (8029987, 6389458, 41, 'crew');
INSERT INTO delays VALUES (8517407, 4940628, 156, 'crew');
INSERT INTO delays VALUES (4332245, 6527136, 72, 'weather');
INSERT INTO delays VALUES (8607627, 9464768, 165, 'other');
INSERT INTO delays VALUES (2608830, 1377313, 114, 'technical');
INSERT INTO delays VALUES (7702772, 7616997, 129, 'crew');
INSERT INTO delays VALUES (4448351, 8425414, 102, 'weather');
INSERT INTO delays VALUES (9898254, 9127407, 27, 'technical');
INSERT INTO delays VALUES (4006875, 9008878, 100, 'crew');
INSERT INTO delays VALUES (3646536, 1418653, 94, 'crew');
INSERT INTO delays VALUES (7682460, 8352518, 88, 'other');
INSERT INTO delays VALUES (1158183, 3301631, 168, 'crew');
INSERT INTO delays VALUES (8378604, 1821838, 26, 'weather');
INSERT INTO delays VALUES (6293451, 8126573, 117, 'other');
INSERT INTO delays VALUES (3610740, 8445271, 73, 'technical');
INSERT INTO delays VALUES (6136226, 3610838, 172, 'other');
INSERT INTO delays VALUES (5702769, 4081205, 109, 'other');
INSERT INTO delays VALUES (1542033, 9276785, 41, 'technical');
INSERT INTO delays VALUES (4804615, 1697522, 7, 'weather');
INSERT INTO delays VALUES (8650471, 8017605, 77, 'weather');
INSERT INTO delays VALUES (8252405, 9055884, 81, 'technical');
INSERT INTO delays VALUES (6236334, 3158988, 31, 'crew');
INSERT INTO delays VALUES (8588138, 9362606, 53, 'other');
INSERT INTO delays VALUES (5531769, 7680422, 109, 'crew');
INSERT INTO delays VALUES (3909501, 3850849, 53, 'weather');
INSERT INTO delays VALUES (8134920, 4710715, 163, 'technical');
INSERT INTO delays VALUES (4571311, 3297346, 89, 'technical');
INSERT INTO delays VALUES (3124995, 8461888, 124, 'technical');
INSERT INTO delays VALUES (3281667, 2039165, 15, 'other');
INSERT INTO delays VALUES (4517543, 2253299, 158, 'crew');
INSERT INTO delays VALUES (4313234, 2684823, 139, 'technical');
INSERT INTO delays VALUES (1129105, 2142586, 86, 'weather');
INSERT INTO delays VALUES (5085817, 9667578, 68, 'crew');
INSERT INTO delays VALUES (5507322, 2941766, 136, 'weather');
INSERT INTO delays VALUES (1457757, 7761019, 75, 'other');
INSERT INTO delays VALUES (8776498, 8076478, 13, 'other');
INSERT INTO delays VALUES (5450755, 1348371, 26, 'crew');
INSERT INTO delays VALUES (3940290, 2425569, 147, 'crew');
INSERT INTO delays VALUES (3391503, 4159813, 25, 'weather');
INSERT INTO delays VALUES (4390445, 8461888, 160, 'technical');
INSERT INTO delays VALUES (2518612, 3472515, 98, 'crew');
INSERT INTO delays VALUES (4110138, 8260829, 77, 'weather');
INSERT INTO delays VALUES (7580405, 4643205, 26, 'technical');
INSERT INTO delays VALUES (6310575, 8979833, 166, 'other');
INSERT INTO delays VALUES (5968057, 1107508, 135, 'other');
INSERT INTO delays VALUES (5193721, 5204605, 136, 'crew');
INSERT INTO delays VALUES (8897062, 6948465, 169, 'technical');
INSERT INTO delays VALUES (3033017, 2445853, 60, 'weather');
INSERT INTO delays VALUES (9639558, 9289604, 168, 'crew');
INSERT INTO delays VALUES (2788714, 1965467, 43, 'weather');
INSERT INTO delays VALUES (1154623, 9664318, 122, 'crew');
INSERT INTO delays VALUES (5935246, 2650238, 90, 'technical');
INSERT INTO delays VALUES (3690437, 7846781, 61, 'technical');
INSERT INTO delays VALUES (3431756, 8381774, 116, 'crew');
INSERT INTO delays VALUES (2153437, 3738528, 53, 'crew');
INSERT INTO delays VALUES (1214539, 3993352, 119, 'weather');
INSERT INTO delays VALUES (7272492, 8241641, 141, 'other');
INSERT INTO delays VALUES (6372605, 2505147, 112, 'crew');
INSERT INTO delays VALUES (9530399, 9879425, 35, 'other');
INSERT INTO delays VALUES (3905695, 5195633, 133, 'weather');
INSERT INTO delays VALUES (8571524, 3618054, 70, 'technical');
INSERT INTO delays VALUES (6515723, 8031728, 63, 'weather');
INSERT INTO delays VALUES (3708079, 7457237, 114, 'crew');
INSERT INTO delays VALUES (2591515, 6248839, 147, 'other');
INSERT INTO delays VALUES (9933171, 1317321, 119, 'weather');
INSERT INTO delays VALUES (2267397, 6248839, 60, 'other');
INSERT INTO delays VALUES (7728575, 8445271, 67, 'other');
INSERT INTO delays VALUES (4742718, 8122834, 134, 'other');
INSERT INTO delays VALUES (3088920, 3610838, 16, 'technical');

-- =========== skymill.cancellations (generic) ==========

DROP TABLE IF EXISTS cancellations;

CREATE TABLE cancellations (
  id INT NOT NULL,
  flight_instance_id INT NOT NULL,
  cancellation_reason VARCHAR(255) NOT NULL,
  cancellation_time DATE NOT NULL
);

INSERT INTO cancellations VALUES (7219852, 4662015, 'operational', '2026-02-07');
INSERT INTO cancellations VALUES (6390667, 5571261, 'weather', '2026-04-30');
INSERT INTO cancellations VALUES (8053378, 9289604, 'weather', '2026-04-27');
INSERT INTO cancellations VALUES (1459973, 9189921, 'low_demand', '2026-04-26');
INSERT INTO cancellations VALUES (6682660, 6187861, 'weather', '2026-03-02');
INSERT INTO cancellations VALUES (9682830, 3519345, 'operational', '2026-03-14');
INSERT INTO cancellations VALUES (2066986, 7369733, 'low_demand', '2026-03-30');
INSERT INTO cancellations VALUES (1649069, 7636291, 'technical', '2026-05-04');
INSERT INTO cancellations VALUES (8576163, 7790392, 'weather', '2026-03-05');
INSERT INTO cancellations VALUES (4590102, 2836301, 'low_demand', '2026-04-22');
INSERT INTO cancellations VALUES (3188715, 6407203, 'weather', '2026-01-22');
INSERT INTO cancellations VALUES (9992079, 3299236, 'operational', '2026-02-08');
INSERT INTO cancellations VALUES (3162042, 9798827, 'operational', '2026-03-13');
INSERT INTO cancellations VALUES (7809320, 4295324, 'low_demand', '2026-02-06');
INSERT INTO cancellations VALUES (6646494, 7565616, 'technical', '2026-01-09');
INSERT INTO cancellations VALUES (4396908, 7748786, 'operational', '2026-03-14');
INSERT INTO cancellations VALUES (7002329, 2355466, 'operational', '2026-04-28');
INSERT INTO cancellations VALUES (3705011, 9179932, 'operational', '2026-03-25');
INSERT INTO cancellations VALUES (3601453, 6106275, 'weather', '2026-03-29');
INSERT INTO cancellations VALUES (5968747, 9262470, 'technical', '2026-05-08');
INSERT INTO cancellations VALUES (6260972, 8126573, 'operational', '2026-04-30');
INSERT INTO cancellations VALUES (5475623, 2230690, 'operational', '2026-03-26');
INSERT INTO cancellations VALUES (6262222, 2262071, 'weather', '2026-04-05');
INSERT INTO cancellations VALUES (8822145, 4463157, 'weather', '2026-01-03');
INSERT INTO cancellations VALUES (5545323, 5472312, 'operational', '2026-02-11');
INSERT INTO cancellations VALUES (7103492, 4405032, 'weather', '2026-01-08');
INSERT INTO cancellations VALUES (8275876, 1697248, 'weather', '2026-01-08');
INSERT INTO cancellations VALUES (8239104, 8638442, 'technical', '2026-03-27');
INSERT INTO cancellations VALUES (5466635, 1884211, 'operational', '2026-02-14');
INSERT INTO cancellations VALUES (5794148, 6057991, 'weather', '2026-02-01');
INSERT INTO cancellations VALUES (8424160, 4463157, 'technical', '2026-05-09');
INSERT INTO cancellations VALUES (5152054, 1884211, 'technical', '2026-05-08');
INSERT INTO cancellations VALUES (8484273, 6947241, 'weather', '2026-03-06');
INSERT INTO cancellations VALUES (9427655, 1214428, 'operational', '2026-03-09');
INSERT INTO cancellations VALUES (9222031, 2158368, 'weather', '2026-04-04');
INSERT INTO cancellations VALUES (2720575, 9155088, 'operational', '2026-01-05');
INSERT INTO cancellations VALUES (6191076, 3618054, 'weather', '2026-05-08');
INSERT INTO cancellations VALUES (3730815, 7815690, 'operational', '2026-01-22');
INSERT INTO cancellations VALUES (2479868, 2585725, 'low_demand', '2026-04-14');
INSERT INTO cancellations VALUES (3924956, 5206824, 'operational', '2026-04-10');
INSERT INTO cancellations VALUES (3115153, 1302864, 'technical', '2026-01-15');
INSERT INTO cancellations VALUES (6223202, 9464768, 'operational', '2026-01-19');
INSERT INTO cancellations VALUES (4591843, 4914056, 'weather', '2026-03-02');
INSERT INTO cancellations VALUES (1245352, 5210727, 'operational', '2026-02-20');
INSERT INTO cancellations VALUES (4499733, 7636291, 'operational', '2026-04-06');
INSERT INTO cancellations VALUES (6852369, 4702349, 'weather', '2026-01-25');
INSERT INTO cancellations VALUES (9701687, 4435867, 'low_demand', '2026-05-11');
INSERT INTO cancellations VALUES (6463846, 2145676, 'operational', '2026-01-13');
INSERT INTO cancellations VALUES (5274887, 5424014, 'low_demand', '2026-01-21');
INSERT INTO cancellations VALUES (7231605, 7440330, 'low_demand', '2026-01-28');
INSERT INTO cancellations VALUES (7889212, 2445853, 'operational', '2026-02-26');
INSERT INTO cancellations VALUES (8963184, 5951111, 'low_demand', '2026-03-15');
INSERT INTO cancellations VALUES (3106692, 8944024, 'operational', '2026-03-27');
INSERT INTO cancellations VALUES (3904355, 4815594, 'weather', '2026-02-19');
INSERT INTO cancellations VALUES (9160975, 8328746, 'low_demand', '2026-02-26');
INSERT INTO cancellations VALUES (1032496, 8902889, 'technical', '2026-01-05');
INSERT INTO cancellations VALUES (3301661, 7613947, 'low_demand', '2026-01-22');
INSERT INTO cancellations VALUES (1798674, 5967392, 'weather', '2026-01-14');
INSERT INTO cancellations VALUES (2385588, 9846670, 'technical', '2026-03-15');
INSERT INTO cancellations VALUES (8886674, 9155088, 'technical', '2026-03-22');
INSERT INTO cancellations VALUES (2629501, 8521717, 'low_demand', '2026-03-07');
INSERT INTO cancellations VALUES (2670826, 8445271, 'low_demand', '2026-04-18');
INSERT INTO cancellations VALUES (1359013, 6815575, 'technical', '2026-04-01');
INSERT INTO cancellations VALUES (1859177, 4785921, 'technical', '2026-04-02');
INSERT INTO cancellations VALUES (6171484, 4326064, 'operational', '2026-05-07');
INSERT INTO cancellations VALUES (7744762, 6013334, 'operational', '2026-01-07');
INSERT INTO cancellations VALUES (5342627, 2679710, 'low_demand', '2026-02-09');
INSERT INTO cancellations VALUES (2902270, 3999881, 'weather', '2026-03-09');
INSERT INTO cancellations VALUES (8764210, 8352518, 'technical', '2026-04-20');
INSERT INTO cancellations VALUES (3753095, 2355466, 'low_demand', '2026-02-28');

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

INSERT INTO ticket_prices VALUES (7175327, 781.239860506973, 247.68548678932126, 879.4134300008914, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3383318, 1085.3197430278674, 135.3845675147232, 222.858863799849, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2610673, 602.5695476996481, 206.03064807895473, 269.0020696930817, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1843041, 1197.726364796633, 44.96385257078245, 650.7196990136682, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1590985, 1396.7488649633133, 164.26072007843365, 107.76079211050693, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3463423, 1298.0957007248398, 125.49599331961221, 655.3755846131389, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6709450, 1202.5552273001094, 266.46923588278736, 357.90313482231863, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9986789, 456.49828996164683, 108.87149351182886, 587.730680283079, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4482487, 1200.7636802053455, 74.71568841793133, 141.7152830185202, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5780744, 823.8856068538075, 151.43031481509342, 832.2308081567788, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1708643, 1453.6254168808819, 17.575464629653496, 420.46307669790053, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5190426, 1377.6528405153929, 140.25396624401287, 642.4086922680666, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5823406, 518.9084002866896, 296.5881149472572, 216.96909374138107, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4869329, 758.6347625128836, 48.72317934713723, 764.0057859511079, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7945123, 489.8642624135281, 128.8495674427589, 158.3446639282041, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5417313, 1486.7643408234455, 76.43289421558286, 172.43422748137638, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7190670, 1480.7164215557823, 294.13982651725865, 673.1970202083386, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3220268, 87.98161296542563, 71.4806060695567, 573.045679800988, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1083251, 170.50319480427015, 162.79135898096524, 268.66687571179506, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4303713, 1271.2010822364846, 99.30732910874657, 373.32059922548524, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6049634, 585.7187802211745, 133.6938694149449, 876.6195646499618, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6868407, 396.4283272239711, 205.08713522638357, 447.8637152502669, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3039514, 305.59695148607153, 197.90736841260426, 655.2848249040366, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6284331, 675.395630843723, 61.97705851295353, 816.659236474844, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2972913, 881.7075230150466, 55.15036440312323, 828.7780409137935, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2102077, 1456.427349572201, 23.567551277584467, 220.97224962440077, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3039514, 1001.7802995218559, 131.28943648758678, 926.0127219298854, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2527611, 685.8623473303742, 188.39862659594027, 685.5948799956458, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6423638, 475.4232955074759, 114.71082705798611, 408.6181087040038, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7079660, 671.1587104700657, 96.99832786574633, 906.6927621675337, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4560463, 1486.8662990694104, 130.11797095555025, 309.7183562379754, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5518001, 599.8336891414675, 191.50251998274402, 968.3631465323764, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1843041, 1089.2169867741206, 222.76343445396634, 157.9797758814837, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4441575, 65.69936562458571, 158.38792409684712, 327.5080775184782, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3199966, 1219.8003622215117, 74.24543784537705, 592.4386752635044, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4243827, 745.0315893143063, 136.96697300845284, 673.771981921581, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8658884, 992.2083527170986, 275.42712641243304, 285.69906113553077, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5735500, 1387.5184476388633, 243.67157233473907, 802.2083081462271, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8005814, 411.0263298755843, 292.09866305521786, 514.9795269251806, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6542838, 671.7622447579936, 201.94740184122173, 586.5481599548202, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9094684, 1204.7613573938786, 134.758965717944, 628.3285449006295, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4412251, 693.3621788015589, 175.86261322481306, 784.2028667468976, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1391851, 1490.8429744554871, 289.9665628326767, 218.20142717629332, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2183127, 920.8985280786784, 58.31803482989456, 41.72041752508593, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6746216, 1208.5299379402652, 164.452235691937, 408.2190166990942, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3522286, 406.6266479970918, 67.12899534392966, 296.5784826126813, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6314430, 436.9616499068077, 221.42253525668806, 631.0423936528356, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4858930, 694.7223903114308, 186.98671683035715, 27.15146243936617, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5446984, 894.223487823825, 230.6389866846802, 77.88992098520842, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2685495, 1098.2608008132074, 116.71868385637156, 180.36646282031543, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7965975, 1390.3819105897664, 293.92518781063654, 929.0656832821004, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2755374, 295.1011603097038, 83.1794665880045, 603.0605458564364, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7791280, 463.6655342305073, 136.68519477834693, 697.1284706337353, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2121112, 1221.937678307728, 282.27409198998555, 32.163856794975686, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3091748, 1266.3931449799245, 211.74486954523195, 453.9534220069342, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7723074, 1395.8264020425852, 181.09606273537068, 885.6778118412208, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8455566, 1077.6074499089366, 294.6115107564919, 388.27152310709613, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8359241, 581.8041072527692, 92.678137133324, 585.6999412334579, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3051786, 291.5864380807228, 100.79801761480914, 778.7131087625241, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6193269, 691.3082187152315, 45.26762172875913, 671.6428035498953, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6568509, 1427.2656009925295, 17.680233956027166, 784.2465458062974, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6136534, 881.4096298803481, 255.49538127571327, 924.6342989096582, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8714783, 1113.5970346151566, 127.2110400248828, 722.6548637501336, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3522286, 1220.0791752199013, 277.4183590759897, 521.1610294064294, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6776252, 85.06754142762102, 98.2684646327728, 395.58272153476224, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8607262, 1250.5295138009599, 13.61452474037317, 89.33717781649896, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4654149, 743.7230094670585, 94.33122914680169, 865.7442679454628, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5743029, 1217.9498257465032, 93.15165156645426, 431.08520652133706, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8180653, 426.16238558548315, 155.01824114459123, 849.6200349836956, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7767346, 706.1541967818636, 78.70459161759541, 61.11173734449438, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3508970, 172.54633148810933, 161.1036294299926, 688.13113098396, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5538952, 781.6401179956963, 78.63466826715911, 329.5664849012624, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7784874, 609.8835482884413, 194.96176555617268, 833.5927485020026, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3657295, 1393.050221367887, 213.53101438018814, 969.2184401637694, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9639139, 614.7186412309279, 177.89813474378846, 893.9658678832068, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7719256, 1372.4073970402424, 281.434021985043, 240.33584553534948, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2482058, 101.26749865998671, 231.96813729975568, 86.0622833962359, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2223586, 1239.98269726097, 251.93892064630734, 983.6466007021788, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2378001, 416.7014422185805, 117.94574029339338, 152.66615509728754, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2183127, 1294.903335896309, 178.9866554971178, 720.0558153159357, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8180653, 1479.5781177571107, 299.9667521527386, 980.9327940904924, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8064394, 78.88785979925457, 160.65684904458604, 118.34040525266332, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4986810, 1134.4134225766375, 168.30009073445967, 931.4897658562184, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2203467, 782.5309818122483, 60.4160893783793, 349.8314171540996, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8477443, 1090.283168827606, 21.881698737005095, 572.6430785226732, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1636609, 1367.2668291038258, 297.8224849996374, 997.0993929857377, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9988962, 125.48854705493335, 297.334952366035, 386.60727752385327, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9847806, 201.04518977038492, 86.41300415716859, 978.7516570358492, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9674077, 556.6131744676601, 64.86434836564851, 104.16155486903101, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9506247, 805.7634151305837, 174.25560030993458, 166.9299613868025, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7597698, 259.4090838474559, 142.94031416023026, 846.6925590524569, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9864800, 305.7105572524258, 105.32071004357157, 214.40995916657758, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5135411, 485.90700423729857, 155.9182252802556, 346.77500882627675, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1399391, 158.9288341098308, 170.47074925909916, 310.16665033370305, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6423638, 1335.6426390700012, 116.05730794501106, 0.2548402850477416, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5055492, 1065.1826405879967, 101.60298019334323, 376.9525709900886, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3001895, 1250.8237080429208, 192.1356485270505, 458.6714888748269, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1604584, 1228.8451179097844, 131.82348861643152, 124.88108147395715, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3199966, 758.4818790087701, 158.44004084201626, 917.1100499648974, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4243827, 1059.4374990729962, 288.73683267602627, 209.44722367352077, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1718711, 883.8552477350005, 153.92451012484378, 812.2541797273464, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4257364, 648.9427161833289, 229.40058432465557, 134.1874407641135, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1142683, 1039.1138303122552, 82.2764829654094, 113.55878517103446, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5849182, 72.2956179858816, 272.80956401718186, 969.9906768872746, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6603224, 1270.2262446977193, 61.15268049457638, 659.2558817377794, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3016691, 1424.8782105686996, 219.94310534421217, 844.1281671482899, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4704770, 174.37568525813202, 216.27747085899654, 312.35074460947277, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6573802, 297.07593937633624, 47.30979420448214, 345.9428583766906, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1274935, 285.2043947947097, 278.5388679764201, 192.9919216358138, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1728928, 175.4128792644298, 189.44082428274797, 620.0778335640578, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9849136, 1014.2836928194762, 277.52136850017604, 502.2450845147044, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1311171, 1448.7531333850766, 221.49812393268132, 312.75448742730373, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1312126, 1372.8248173559139, 257.7304078857768, 38.365657260535535, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9674077, 754.6470940029978, 268.176834087653, 619.5884146998717, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3813060, 1490.6497913660576, 112.03591586353683, 418.34028456692704, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6114967, 752.6421215367575, 70.38088238611334, 651.8058368699058, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5514789, 1048.7630088851129, 243.0804625363103, 900.3056845164584, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7982131, 1098.2207814207563, 280.25512973680924, 237.33701545394348, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4359587, 1120.4897499098704, 217.15051211448227, 873.4106224238599, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4795350, 1210.0113831696094, 216.88610096173718, 305.2562244319615, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2834105, 216.0420313995529, 297.61456394600515, 191.69572181587313, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6625941, 184.04666346983126, 23.4809797014005, 551.9815369729922, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8695413, 1469.7015372671674, 171.90160017265583, 889.2785363311025, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5122225, 1177.6182081376737, 112.64336227125614, 240.07275942382066, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5677842, 981.3055070567708, 142.90857328799504, 137.90171402631103, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5646832, 390.8381759017874, 198.27238930696842, 187.4798618809682, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7451308, 1289.3190977226302, 238.8690323152356, 106.91688263021982, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3161330, 535.5380258086834, 164.13919296599002, 445.3187434812689, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5281574, 797.6529198040237, 264.4917471190888, 700.5540490734077, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3218493, 1165.0353086657562, 232.2199975470459, 250.11333326258745, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2494794, 421.45252776673976, 12.67206169110641, 25.102584561707108, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6223810, 454.74933585539793, 94.25916383052942, 891.782565476784, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8143723, 1315.2024422696975, 167.87819181581344, 546.6732950254692, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9370923, 291.89144446643513, 111.40295589042466, 868.1870092317794, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1311171, 1423.0823195578646, 201.66589330637433, 439.3798457110468, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4858930, 978.2538357667888, 180.05807446440025, 316.6888905246591, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1522869, 1404.6071896995536, 33.76374674545821, 313.8246252427952, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7668551, 356.8035082115554, 293.28199914539874, 244.74998536249015, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2280412, 173.22377560183753, 290.6842830659885, 841.0756002101606, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8071448, 1101.1675091321138, 280.5077332256441, 65.02351576062016, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2036993, 972.9749125724783, 45.72335376260364, 517.2071772892732, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2214398, 1344.83276119908, 185.54729513322698, 327.30213189785763, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3740499, 1179.2694412372414, 291.70538806330234, 344.62690652859504, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4983865, 363.6435883858834, 105.69127387671084, 136.88874748404643, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3986724, 538.2747555511482, 122.5625322005207, 560.420927788566, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5695393, 1448.48112960687, 157.2472748113941, 281.7286149589424, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7784874, 480.1118138846659, 196.9972943518298, 937.0031357763796, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3851746, 977.3829349558276, 92.2285605948359, 929.2972401465596, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2377047, 1197.0904206720395, 200.88458631758402, 251.54345943348488, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4869329, 314.929506145307, 100.68597486776922, 828.9240614926287, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3881819, 1084.3080388243534, 261.7202519100331, 956.5052539740839, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3016691, 1315.8275347079157, 122.64555115811231, 672.3075033329828, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5906593, 902.7771561959025, 181.13621544169666, 565.9104162940088, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6098893, 1468.7063174198374, 165.70588625055805, 22.36278243135448, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7723921, 441.53011324569974, 70.93935740181006, 443.56012346402207, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6472066, 1097.2356602829955, 264.2214291103097, 656.0540171947247, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4733480, 1114.297741054458, 280.8256448904488, 269.2638532707785, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8336327, 136.57858518125198, 127.32208597988186, 178.35218738084524, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5413492, 919.9040548058188, 265.7578205565643, 543.7911775635303, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8748075, 1358.599922178043, 100.07641062463306, 487.47710654006414, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5584441, 1042.1624155644133, 219.16058969576514, 379.87410889843375, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1541948, 146.23569366805694, 290.95105482104753, 368.5072125610229, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1539702, 1038.6636636033954, 43.90967975052987, 78.92026479836134, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5823406, 831.2309815380403, 236.1896365865027, 25.760362700283366, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4482487, 1001.4431915464928, 295.7433840456853, 413.4503695532826, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6870524, 1359.996701080782, 297.73558482584184, 43.24603308888708, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2246514, 402.02422228495027, 206.801879870038, 948.8480439870068, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1312126, 854.365372222554, 260.78464257223595, 368.7932575704442, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3813060, 366.1998948612143, 218.2638143599593, 445.5653385116878, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1268392, 274.0709035119164, 35.988977851113276, 145.3617618444527, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6725553, 255.87231093982695, 97.95582113115312, 607.9464051581873, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3659418, 708.2748745554435, 79.241946775086, 74.8061050264599, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9623756, 445.45817603958943, 68.9415457930477, 265.70453067783495, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1616156, 930.146194278277, 258.41414895218134, 360.3404010161686, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8101204, 265.80362557004355, 230.11671373690479, 330.74755481642745, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7531078, 247.18756085726528, 86.81779335203308, 724.3306544327966, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7833783, 939.2238095168901, 127.79746069403932, 653.8529422129365, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5297566, 641.9480427726072, 276.0767671882019, 698.9592570118842, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4412251, 983.2756369021541, 124.23660365987787, 239.33118124859342, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2458480, 595.7100422310132, 59.48092214486705, 539.1290907098307, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4649907, 827.9532335173946, 149.39372338159149, 780.3990977547554, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6283574, 478.349986033719, 152.1096834964729, 492.81222919234125, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7474834, 531.4090657663604, 71.0116048814521, 699.339853660608, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3322427, 1402.5956322531438, 251.26140283149218, 759.5191385496654, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5997593, 1391.4071167203565, 287.3601775287134, 638.234554373461, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6220093, 104.91457450611423, 139.34057047617338, 622.4199855969196, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3217224, 1025.2002610021846, 192.5750048932277, 55.49735202996908, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4404880, 1269.236614293959, 162.14347114891123, 70.97426367512172, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7397112, 1346.5815293486364, 198.5538983900236, 926.6858789794246, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1991329, 716.8794988199928, 158.17133434445535, 684.111935557025, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7719256, 387.27939478223743, 125.95164337203107, 443.8053337598062, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9849136, 978.5829635483915, 252.13526665947805, 990.4554659158704, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3387573, 313.7818111909953, 195.70216992131037, 136.36972491826293, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1653115, 1040.1242355587658, 294.6635836929321, 390.8563727556681, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3051786, 411.8545484429825, 111.84533687933141, 495.383319449278, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4826992, 881.5466216915894, 49.89286744983814, 751.3803684560036, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1781910, 829.8610075207106, 54.481451159920894, 470.2952270453609, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4390229, 686.2281233017097, 173.3874362011842, 118.12632096071063, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9446427, 937.8906765662346, 184.6501632968133, 621.346729571605, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7832228, 745.5668934153107, 186.32097066731114, 578.9233527990441, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9604473, 272.7374222711568, 27.182132363097868, 22.327960783252053, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6868407, 296.06741913912936, 53.77225486551771, 17.108388061403357, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2644821, 956.4662070948549, 35.11163746425379, 350.87873916574364, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1822710, 87.6516956565055, 188.73150652603493, 694.1093579791516, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8092481, 405.01033791944843, 112.50097338111046, 333.45410021387255, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3320085, 1261.561046340233, 296.5959951045169, 814.1804236917451, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1636609, 1487.9935417847066, 42.02395032594035, 397.9867348543268, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4797911, 793.7411454316244, 228.96394893224362, 856.2600197265847, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5417313, 1066.683047397233, 128.14575319895607, 181.1760178864289, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3740499, 1293.7295089526765, 157.198183743592, 974.1281490572486, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8492823, 1106.4579790581984, 263.3835327505019, 782.4643307419514, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2325795, 1293.7392497806682, 94.20934774993638, 733.9513594454421, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5242203, 1000.5367475719664, 269.91844718097195, 189.78949776363075, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4477822, 1343.8588724583299, 221.1250453554878, 380.5000185920835, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7036410, 911.6442215617144, 132.8770498402535, 572.3725399504602, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8770406, 946.0709295635952, 96.87099542566007, 147.25694609851158, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2859496, 402.16298698680816, 170.9001989804095, 178.69170375504297, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4551667, 896.8158126187028, 96.71338436224819, 171.0558292869192, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1753670, 682.5835937405503, 215.11459364769513, 431.4753053808482, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6176466, 177.49384512673802, 72.4608328332509, 183.99895114109677, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7184407, 518.4206692720938, 265.44952428540137, 380.253975555519, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2306129, 140.6628701901186, 274.5635822485031, 712.6621068949055, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8359241, 442.2333015671596, 243.03915412122726, 675.9203052705535, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7838012, 368.3113990543061, 79.84882590597613, 17.78132080163619, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4412251, 1032.1359921557178, 80.5110126902035, 125.16027334700641, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4713571, 329.4385711794015, 62.32348932009288, 639.1621759991331, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3003858, 582.8393695639406, 245.24090974449248, 27.38218652900637, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2032716, 75.94920688394981, 294.40520883426774, 387.0822825523129, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2325795, 206.98989428023307, 123.28327815597918, 377.93329444969316, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8569930, 825.8155335397018, 190.4798109928386, 590.9338764301204, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4738116, 142.32304425280154, 13.97993984177333, 298.10618939562085, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3336035, 837.0352332245541, 233.00521709861388, 3.619595371154083, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8365495, 1444.6900119630043, 296.1898635356544, 72.59455072709497, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2596555, 889.0532701581787, 39.755394622775015, 264.9564572668839, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3125478, 1138.4838056605588, 84.89319743095389, 541.6396520980405, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4713571, 108.26477081819687, 127.65276753570512, 2.4900188765435427, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1142683, 951.6596793806037, 45.44551615512464, 836.6594822016101, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8063325, 497.0692406087298, 223.58547042688588, 916.4327313737989, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7147988, 203.52761064187172, 267.027096173549, 308.80626358666683, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7849120, 633.1813957936965, 238.8786817054594, 629.8694617803511, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5265400, 1284.5884459154208, 234.0321748013883, 355.55557309701345, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5504601, 460.9723907736786, 235.60873452587668, 906.6934826269228, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5214058, 505.6443575358797, 78.8081886679538, 18.93567284995146, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6685413, 1391.417274880341, 200.22304997323792, 845.4678226419264, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5660405, 544.4162885897856, 151.62727701956598, 66.27841551047031, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1442232, 1251.5753635216574, 66.43749598413386, 102.12308773560919, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4752708, 1380.895864934639, 284.9745162277582, 255.7481933439395, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7180247, 1430.8358424212595, 14.08407951432861, 324.72188391959065, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6793046, 508.5143811260402, 45.441485802697024, 32.70683662333784, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1877651, 108.97217149342994, 252.72886934763002, 503.7710147951703, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4332886, 842.0300201036912, 295.0625740078051, 637.7746871817302, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4125974, 134.17564554226544, 130.2203008200139, 626.2599090432971, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9348653, 551.333387577185, 58.84331722110613, 929.5117511127559, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8714783, 220.19859789553476, 36.60016502226078, 768.2351196995362, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8078744, 263.69239135657665, 64.30541117627648, 950.2205730174278, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9257102, 460.8169563221311, 281.58548347741817, 461.90272616348636, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6283574, 865.054047600105, 22.646986213248752, 103.2025533385662, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1456827, 740.4811812578398, 236.16599494195776, 63.3808455126309, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7674944, 893.4793228283231, 88.29880113346435, 358.82490602316466, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9345931, 1228.3822179923561, 85.73397710927804, 769.1842608241823, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4178505, 411.5981540938001, 174.5456254641801, 564.0062932280009, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7209030, 1439.6979390183653, 62.47014541724402, 643.1654074130437, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7432174, 70.43973942982588, 180.39091870922914, 85.86178251269693, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3774049, 453.03707851317927, 111.51223517539435, 186.0019001764056, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5152550, 455.27199270276486, 238.0592026254901, 624.5030870161058, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4812142, 274.98394862532615, 128.8764112880558, 0.7577909088322121, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4649907, 891.9252253986409, 18.49433401729372, 223.6748858907599, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4412251, 881.4075777804187, 172.7113766632726, 606.0365732919634, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6680947, 1410.9122705031155, 204.38224606105655, 278.07482283635096, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6475819, 1494.2035610144467, 66.59997407288293, 781.5126868652485, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4332886, 1095.2037334298157, 205.26351932484746, 774.779299931209, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3851746, 1006.1444272607397, 90.15362868422945, 810.4970131579008, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9194609, 404.7959471734077, 185.4038967708203, 519.4247109258865, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5717478, 651.5071651034797, 236.39495842983985, 103.01752558283373, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3418797, 711.6276028136201, 179.7739633436441, 619.7687697690852, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6176466, 162.91009333080598, 267.86491957494695, 435.2275270653302, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4476449, 283.11366617309477, 203.87108749133614, 703.440482107531, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2604337, 895.1786431420162, 283.4220739493679, 296.6283187178104, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2496448, 184.4299730600754, 75.42079149380409, 716.5878456575638, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5584441, 645.212773759295, 264.8958522890427, 476.46823521166283, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5029342, 671.7213968691143, 71.23209396535117, 799.7685384518552, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7228926, 871.8693942869609, 172.85477443063482, 954.3482349892204, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4361049, 602.2132402630436, 160.5878056606669, 15.514983112769665, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1311171, 246.78684428878333, 151.89959671532569, 884.302842906272, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6741011, 1438.4007940050062, 67.02597932626357, 543.257191932869, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3657295, 912.9932365126002, 157.42036021914836, 583.4798912718114, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4105012, 804.8809047142004, 77.83779185959939, 24.218349332909227, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2357036, 1144.6618490405551, 59.05010436892255, 877.5024479579166, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3813584, 696.8387332212693, 119.83661872214839, 204.2027865952153, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7719256, 424.7342472219956, 41.299854078692746, 183.1628162804132, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8058618, 874.5762655936804, 31.320114380891358, 206.82695660283912, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9025425, 936.6802275144576, 275.41807904688295, 116.26404605406726, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7833783, 794.2147177427729, 45.34039993367952, 553.5316608704711, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5677842, 1091.9506085344647, 198.4319844661177, 868.5048117117772, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3970870, 848.3919212655226, 75.65761807590023, 73.09658274966702, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8448360, 369.02945096128576, 54.90735959661425, 566.4368412639636, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4829779, 1007.299516601892, 169.6982280097757, 107.21271013725465, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5646832, 954.8280869992284, 155.253219620713, 446.18983715982165, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2796575, 1141.895367889769, 262.8441739416195, 691.7095892507642, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8101204, 945.4137424828258, 293.2628635379497, 606.4949908510013, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1888628, 989.3387168939286, 241.8213455405689, 505.57787399062835, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8059288, 308.9721252345032, 17.096933616058074, 301.97609602833165, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1394544, 1031.8164381635827, 50.35925460772014, 365.5430250462567, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3706499, 1133.1272120989881, 185.2447493784522, 112.7612632933872, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3555456, 767.9800885622533, 162.65635865836865, 971.2749739566501, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1636410, 1380.5688019941829, 204.79950525084686, 292.15558569774913, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4811108, 884.9911426953004, 262.1107016190799, 446.8266813402453, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2984102, 1229.5580040568598, 226.91885206602564, 706.8631623774288, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4135759, 358.6271720066271, 52.32700833997134, 891.1739498188043, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2858548, 824.5517930822775, 177.21127032568066, 418.71665490494416, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5800998, 856.2649100882193, 93.26533329463382, 172.59311986163993, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6793046, 476.61521220919167, 129.86341267028064, 544.7184933051307, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9787814, 1060.1639857725613, 206.63193832990422, 176.51815072986753, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1142683, 1311.492624655468, 229.30228041623494, 948.5457233419463, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7719256, 1195.2898107683147, 172.63214775016695, 283.17128516192025, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3928892, 977.466705232368, 291.7107382493354, 389.1116176499998, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6778896, 811.3865081447204, 160.55794947566088, 788.0042527542253, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2707636, 285.47182071811596, 35.54644630742156, 599.0591834820526, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8433277, 610.6915072572705, 67.1436123760613, 536.7340132046513, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3016691, 766.0031770444295, 212.4203047760588, 287.79863555742924, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6870524, 1213.1159418805569, 262.7642734921925, 980.3461402062018, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9923865, 1473.2714830318955, 21.74614233360012, 117.99334981185416, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2368217, 738.7105841838933, 123.57712501842282, 72.10712471002745, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3051786, 1106.0074490110633, 184.0014257876227, 618.8779702851922, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9097992, 881.7208530843932, 46.99149451838992, 658.6441189140282, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2065972, 581.1171372233771, 43.80675452117317, 483.8782362755762, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2265774, 1099.7566287206203, 123.27453670668883, 312.1610748758159, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4404880, 108.12634356720046, 39.25065792982521, 876.4112880899986, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3606219, 1313.7595929072286, 233.95880725040263, 735.7601878976978, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4752708, 1141.6218560689267, 289.33671107812216, 345.1161105044278, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8827504, 1403.89388334194, 174.2156896471142, 345.87863830281674, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4654149, 97.38674917520638, 264.59445816410766, 595.0467797035974, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9553581, 1066.690169617071, 252.44933973885148, 745.5429632679088, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1621893, 1227.6851016599462, 235.53477345976395, 734.4026011326323, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4560463, 174.08374988997446, 253.52575721082758, 884.8536063102595, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2845759, 913.1884258230845, 52.351800254684576, 954.5371140427904, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3558939, 465.0503900839954, 42.26211138400035, 229.26678636307585, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3125478, 739.0464104926448, 186.301732576729, 316.47054031849075, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7067569, 634.7517741800038, 121.20579837821747, 587.133294367743, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3829961, 160.94229683882952, 58.33049624782812, 359.8594738321061, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5259589, 1044.1687905101037, 172.01704995555068, 764.9522994543873, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3320085, 620.3649907645424, 262.9305987911024, 383.5987553602237, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1274935, 428.57125098473153, 99.98031343349452, 810.5631862126074, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6793519, 466.37096112205217, 46.470709406717994, 770.7387646683177, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6508500, 708.3699599649763, 87.82302544616216, 770.3552123518705, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1266691, 1405.6638909856906, 101.89145933562705, 592.6606146499487, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1647390, 307.9367854710436, 291.0038451122387, 774.5917044223075, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4945443, 1269.8614789425424, 11.139283470516798, 877.4355074961047, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3218493, 1447.5004834091956, 156.49275202154186, 654.1235060392136, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9849136, 1498.6030819006835, 125.37561592176296, 764.1855268776644, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5919809, 905.2784955334304, 13.631353845518852, 733.724436114869, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3128022, 395.7552052329452, 180.28939736390447, 765.0668086539256, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2265774, 587.2043203729211, 207.04130669060072, 387.18136390044936, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4826992, 330.5779022148698, 273.9045540828132, 414.78059218759654, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5079029, 848.0815855429129, 232.91394598853245, 529.3818645854011, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5952569, 482.1513740772337, 157.68015344847183, 880.2351034301648, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7196332, 953.5702159207896, 206.1320201836229, 858.8034628337225, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4769713, 1474.0330488125726, 287.6623992335188, 889.401662363446, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3934388, 629.1018717937205, 198.45102344009945, 321.0728587355591, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3037372, 1326.8995164650485, 249.69704726134935, 372.4184991534759, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2958434, 445.5939404731573, 96.98039959847475, 72.8409224393497, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6781834, 92.79866527991622, 71.11956342960568, 121.29369102249632, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6004366, 1133.4842960909893, 152.35257894549233, 569.6378976506589, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2607038, 693.9594005757612, 25.317702033060904, 312.1528746322995, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4533719, 1276.628330031178, 138.0699255947471, 505.83737450497813, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5341699, 251.3686379251065, 188.28706633832644, 816.270753669567, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1437818, 783.601772310341, 128.23641184075115, 89.43063361427717, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1824845, 642.2153794277876, 271.12941386594366, 738.2050712075662, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7527638, 1217.6707075929266, 245.175196311785, 937.1972906205318, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3988924, 601.307984830537, 40.48314083534239, 598.9838891253627, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6818137, 552.5024037634934, 199.21248681281003, 448.1383430246205, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2322573, 1458.6608760241786, 248.205621455065, 124.24136093242511, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3383318, 434.80463915127893, 299.2181120555827, 110.42822311077138, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6584837, 150.60986605501546, 55.951219722842175, 97.37379024652203, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5454215, 1017.5484068799944, 138.9540851142228, 749.9563276502485, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6381205, 537.6817061278225, 181.31786547645567, 353.91181922799285, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8914887, 158.9104489906652, 247.52181846703687, 338.5686737797895, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4476449, 286.98528460649027, 212.15206905075456, 210.93486797398108, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6875390, 387.14285839036467, 185.29390579555525, 127.90002190635185, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8180653, 1135.003150707689, 168.31915280022662, 733.1929698061859, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1437818, 1209.6444589703951, 162.39242249114986, 246.65074584845826, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5695393, 1209.754685207642, 80.11903673000079, 742.8598169374453, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3032698, 493.85417483941615, 248.8654386903858, 368.21511831515994, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1522869, 601.4375772212236, 192.96660199119563, 526.8684144760468, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2573581, 1413.4835925708308, 152.0905516974051, 343.5798017792765, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7723921, 1179.478430425957, 129.49577165749818, 117.75613013504149, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6155703, 217.88898853812077, 56.25415835995507, 275.99666243265466, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8359241, 592.4324886892603, 84.10244140568727, 357.67430245745857, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3767725, 850.6482741573718, 171.7909799396839, 46.0195747440546, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7222178, 1412.0551196412532, 134.81793612668503, 663.9094790129885, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1806142, 1013.6751897641178, 180.70678165326117, 650.7872253439934, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3063467, 952.288745344537, 206.20249441049276, 193.92235924917412, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4216709, 535.8947371686818, 56.49563077437148, 705.5375171590483, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8893062, 765.0426619991118, 202.24143004053244, 605.7308805392579, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6954169, 372.0655772878328, 98.72082996713756, 765.6808163946546, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3784160, 219.09986933071764, 118.24541569623943, 495.8641019270651, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2214398, 1070.8233110182423, 20.821549279775866, 972.9631005374537, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6918818, 1078.7321712562741, 143.98880786620094, 299.81354023552467, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6765802, 1429.0253833971094, 245.2760934105765, 223.67323798273574, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7695183, 155.4884268329672, 91.1951965174561, 210.9894659711251, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3785737, 355.7512549271159, 254.8755071836844, 271.3129904380589, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2298782, 517.4121134929876, 14.091519943569576, 646.3745616660747, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5297566, 233.43671595085067, 170.31724765441243, 157.63718452457954, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2298782, 1091.246964634529, 157.5147447917915, 196.3401001680638, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7002753, 1256.6768166128666, 64.03958232083792, 969.4047864244573, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6141688, 707.4469039918381, 192.513693823773, 629.5319061015856, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9715125, 108.31177428640748, 231.76406830451407, 14.532037278746191, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7423743, 1474.178084865903, 204.68482420745764, 409.6485414180506, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1758514, 1424.3301123616393, 145.1365358117972, 470.75774429614415, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3959005, 1252.994055941946, 180.3392432469235, 144.37728788904835, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9275928, 1126.29113320004, 19.92639288416209, 380.80045643693893, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6078638, 1492.7139986334457, 228.7979526444515, 31.61852703991275, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6926013, 918.215737501916, 114.81733327020834, 566.8158966217298, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6004841, 1159.9106285113774, 39.14778357580915, 663.2746933056266, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7079660, 601.8754808928296, 111.08463647593427, 524.2092306535599, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7079660, 181.7997007860625, 95.45262822066395, 218.74839637782372, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6494659, 624.4180062513856, 189.7884337023576, 966.4514289493809, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2092268, 331.2113105909919, 211.98395203189588, 58.834819209340864, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8739385, 317.52726014705587, 40.93301405241144, 158.4834829977553, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4178505, 496.88669010112625, 159.1790957069107, 35.36885770997211, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3032698, 630.3184322491633, 229.33796595660337, 431.2086919013149, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2984604, 206.49190567137327, 261.8096078339569, 486.46534745252967, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4778236, 1270.7472946696907, 172.13810574893344, 800.4874217179065, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9433147, 121.23959165483245, 136.491160781948, 260.87829345644167, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5374319, 1253.8030187662891, 262.073981731933, 492.0530031406841, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7767346, 509.85463927924, 269.10715033165985, 986.3892708283471, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5660405, 952.1696785647421, 72.02733344606354, 377.56183111799726, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1242912, 1212.460949832968, 117.9580757663082, 658.8363199752552, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9025425, 310.1358937072662, 299.5167385454778, 400.8400471888446, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5482058, 905.5425544910706, 37.183407376737435, 88.9424659781094, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9042478, 419.2588401130363, 210.33521116137962, 472.6890124298817, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1621893, 247.77942467191878, 169.67196554089338, 906.8845587110702, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5331016, 71.25019516119576, 202.16700168632926, 53.592749668728736, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6579014, 273.1797323119671, 61.826998626451385, 813.0458132368616, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8180653, 290.14734843083977, 283.26953515373776, 274.7182874940216, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3970870, 143.10565377829408, 189.31987143939975, 313.4344582401928, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2102840, 124.88078867417968, 124.24391686740483, 808.7446866241396, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2333885, 742.2101569776747, 163.24149447077116, 418.20092429663123, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2506193, 174.14369507974976, 150.03228610364005, 794.9503991271749, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1338413, 109.75417539233925, 269.56674702286153, 851.5686096983472, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7389550, 1446.2927023595178, 67.33659454017548, 844.0308678605863, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2214598, 782.8997911130472, 128.2165907725074, 944.0234881432048, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3659418, 511.2975479517986, 278.7772850895806, 678.587601218982, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4858930, 234.3643992566654, 163.95861268439631, 535.2586353865329, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1959099, 387.3471476135971, 164.09773575084307, 73.83728391776, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9989630, 254.88588790299767, 156.20509048176478, 840.8606534357727, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2494794, 886.2115384285037, 73.28691145785292, 47.23174823681353, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3133772, 748.433437842489, 34.84470161587388, 932.4496049187966, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2504941, 1037.2353451620636, 253.85999704942162, 125.75139548857084, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5976722, 169.57218679216714, 190.82275851267121, 541.4620391654973, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3545304, 456.34432345163725, 288.68349105181466, 484.1130642044367, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5297566, 1239.5788267318378, 212.13934996948652, 521.2984606655731, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1471261, 545.427005495912, 23.791490954818208, 943.3085685535001, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2102077, 1102.9611783251887, 135.53019677509945, 778.480971427643, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4738116, 1037.192660812705, 189.91417210203306, 340.96232121734096, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7452321, 1188.8760846669097, 92.16668882816309, 903.5510230626015, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2533423, 1187.1526002134954, 176.69700249099213, 2.2264037085892863, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9706465, 757.5986869310926, 52.3617958262137, 272.24796132520737, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6060646, 1367.496249876369, 130.1163869907724, 881.9960308232771, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1991329, 284.2230529352039, 220.39245065259448, 233.50233532233077, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2331758, 561.0143900746868, 162.2776750515234, 815.6069347364366, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9537887, 439.3057969921143, 124.08041841900247, 331.8472650826282, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3101068, 913.1812698527034, 249.96317791498973, 262.5153656379051, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2756983, 366.2355770170191, 17.59398491315336, 966.863214978535, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3605153, 369.4135961560041, 63.5724103479135, 235.05253956851203, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9649836, 1116.1422940335256, 194.02885000283413, 670.4289948086575, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3706499, 457.4806372106457, 48.53371112941193, 650.2121168057132, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2270104, 146.90615830404272, 175.4423065981441, 39.10089710718834, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1820028, 1478.6127606708542, 145.96211064211954, 216.4876470918099, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4012380, 1455.463922924849, 61.33019024738221, 312.94527039801545, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6542838, 1098.3516546453175, 33.177960370224866, 204.05849459781257, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2040025, 644.5053971184685, 247.97076660771418, 470.5695348609131, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3294954, 115.76504896557334, 186.01513500262416, 799.4785146255267, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7407924, 981.8884414937023, 54.37490668073894, 621.2525888623013, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4105008, 83.39748542576774, 204.83023002967983, 756.4119250020956, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6781834, 236.76761625611363, 139.9057174416176, 212.67432466248582, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5662018, 585.2333549861984, 79.67267747201768, 883.5183991243174, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8648839, 1102.7636102015313, 179.31590655639823, 78.25822419733319, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5858830, 1363.8115667128532, 277.40123748162847, 373.42204062321196, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7576288, 921.1510342187861, 24.786498928436608, 573.168531107849, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7358179, 441.70715185712334, 150.39234826737544, 606.8826962269035, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3123916, 346.48279587737846, 94.15926639542063, 505.31563625315204, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1454584, 676.9223048956812, 184.7509506534366, 952.3950587423419, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5607235, 262.9174246720421, 60.84392239625406, 369.2588619092503, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6498183, 1004.3844330870512, 190.08244065838383, 200.02193496929766, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2101139, 1099.8235438159854, 187.47241307175213, 966.4773725243168, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6793519, 403.7026657857313, 295.84599035925567, 376.0544922059818, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6114967, 556.064747151298, 205.62668730321073, 70.85563821929574, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7833783, 904.7353850822939, 49.763577292410446, 115.65520306766908, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3881819, 1142.6922471046148, 101.19071543371554, 148.20315661234253, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6625941, 157.2363112050594, 147.01309122662713, 604.3531179114485, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6616486, 1268.0748951303021, 72.86309755901888, 855.9047951723184, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6818137, 603.8903563137746, 273.45279608402177, 911.0727726367656, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5708615, 1397.4832071021235, 205.6766691485683, 264.6800616362854, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1816132, 795.4031092017326, 296.72318885161326, 391.5531860588534, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9706465, 1171.8317917365273, 133.84657794293673, 915.2535911277851, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7432174, 124.5481627532628, 222.40712689934384, 862.6311344444974, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8655233, 937.528293372295, 223.20317838204448, 525.4839656132044, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3387573, 181.56660409078214, 165.0626287388013, 362.4142298453987, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7880212, 753.137374098599, 69.59945190838195, 585.7573784774759, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2029432, 901.5543573656029, 16.511473265132814, 487.3352360302522, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8914887, 978.4238680494838, 148.97920534192414, 178.888214092341, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2494794, 116.88501812799488, 255.51389915205172, 506.7594101720515, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1456827, 1101.5611969001693, 128.42411082940197, 292.0025239563706, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9404584, 852.90111390524, 30.369404526752938, 199.12433726712487, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6417534, 221.01509280528924, 95.04069960037835, 931.8101206128849, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7469358, 1148.9011328834215, 244.66328989012, 792.5201475209591, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7256502, 264.286989044281, 93.72507340240288, 900.4089698777291, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2582979, 945.6348419342364, 151.9608735308917, 893.1793769466801, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5660405, 1270.4206052312957, 113.44736014992489, 164.9960414767564, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2265774, 1366.475408828421, 278.1173098591852, 827.5782293543083, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3752279, 350.1195887720681, 51.58804921390914, 495.55976887492614, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8226638, 836.1888722304567, 72.21993665424739, 315.5615748883128, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1567519, 175.70528382991287, 47.32353836879281, 853.5941600630782, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5338778, 327.6568424125336, 285.7326970618376, 57.10077670829084, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7784874, 1249.080273118046, 12.2266609850458, 545.4800010445662, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4364380, 61.37494878821549, 144.9887580538445, 29.04457291674156, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4169190, 711.9477584932371, 129.80613482664802, 489.73337906348837, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3988924, 200.1551676789936, 33.21468296302582, 47.50412182122332, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5297566, 1344.4870502922888, 268.6441023609681, 733.841293268281, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8578388, 1286.0471121330736, 166.52799313938547, 485.12534028751554, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7228926, 699.1925700340505, 249.1454265513912, 220.7414748717479, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9147456, 527.3579775818553, 182.18700214050105, 609.4923845387767, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1728928, 1210.1822680112243, 257.34887695168175, 458.05171503775443, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1708643, 332.1033481237667, 94.10754444393268, 671.6893288162669, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3218493, 577.4827294822614, 139.37442526264024, 954.4514895286784, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8569930, 268.16181181702257, 251.14753792579563, 998.8386553039303, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8064394, 606.8010919663993, 95.07780604568126, 127.40445104265852, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4852391, 1424.465707677337, 25.849871294895863, 5.728318521619591, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3801415, 1176.0706197076297, 167.16552225524956, 968.4619581076188, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3508970, 123.84682340546493, 147.4509406928956, 201.02200606683095, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3290286, 619.6565438817801, 221.59595316399464, 685.0919845832454, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8748775, 75.2126050139425, 210.55348937967182, 846.6657902298737, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5318905, 1100.753945774083, 292.3655715238596, 129.13618730915476, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3698253, 815.0261090148165, 77.67777613998966, 411.71504198264506, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6980444, 602.5770836442531, 53.912293822582626, 383.86507355090504, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4551667, 400.38493340303955, 194.94885540642878, 924.6447426889199, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6998551, 883.3214610214361, 278.54350095498165, 41.74955865915864, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3579476, 826.0467426594814, 211.60404036928844, 769.3797255042828, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4958219, 1133.1423094319705, 125.3014482735101, 411.67084810167773, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1860232, 284.85778144071145, 17.369101552735167, 342.10961224691493, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6918818, 1123.6307276076823, 146.0782191944985, 178.09995729787954, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4858930, 1469.6922268499309, 29.120029762549365, 145.84109127401078, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8101204, 396.3538340808675, 264.8262511896433, 768.0819656132016, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6509222, 92.73647635726155, 36.8170951099779, 431.0155155742923, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1877651, 666.7961204379277, 246.56738755853056, 295.46777221353926, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1769866, 1293.417283584075, 257.77822805420504, 128.99394452042978, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5870966, 1095.326765584779, 275.7225524783561, 515.9688782355817, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8318665, 605.539534690805, 72.96232221074044, 119.67270382791794, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9872380, 1447.9915201653985, 120.77166208284623, 215.51251890452838, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5538952, 1359.5518035453308, 157.09464172451604, 998.8012150912766, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7596676, 774.9910427216987, 238.45106715397554, 467.4119415237379, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2324898, 1227.8792679707042, 253.55470503898786, 98.19813272186539, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9370923, 1327.9827258760854, 207.35034187397028, 530.0620911216869, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1708643, 1327.5202531825714, 79.88582212088468, 348.7686354119415, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6220837, 407.9976166328546, 187.47895346321124, 331.057458500316, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6523150, 315.5364617311243, 289.05774559519216, 322.05380435306444, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7788809, 402.44490947301796, 93.62189466867365, 579.3387637992196, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6098893, 1359.3296027796166, 65.48260878985155, 842.0512196867381, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3889439, 324.7242671964121, 190.23226234922114, 233.81604143388134, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7669257, 951.5249496448215, 235.99303244877746, 503.92993931279153, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5062725, 694.3746886121288, 93.74792812138385, 546.7125883294668, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3001512, 1076.4187470819984, 232.9210084921094, 222.62771642257218, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5695295, 312.65159158175646, 62.96335848784592, 352.63437473269664, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2324898, 471.37381398273703, 282.51193113438467, 778.6537072947312, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6918818, 464.18516884754155, 194.24060768309047, 405.5078551598145, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3579476, 611.9178003427915, 164.3321741778072, 110.52827652931674, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2368217, 740.6742039889443, 71.49649864302583, 631.3009053672084, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7045937, 782.3494532015951, 285.93977298322056, 195.6397343770997, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6472066, 427.98170846881186, 257.9293780204231, 135.11912518877557, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7014583, 523.2668559778315, 258.9474818109064, 705.1138499272972, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4160018, 506.64924202974123, 64.56166557447554, 655.4539658787959, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8298230, 213.26461061747412, 171.22687384519563, 623.8996827830005, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8023201, 96.35833162948623, 259.45654665407403, 227.5037530827656, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6220863, 914.9307587291789, 266.92761604231015, 991.4263273938544, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8143723, 1383.9445021126744, 167.57206007949597, 436.68832827182933, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7300246, 405.50787497142966, 133.7591709220297, 603.5819143969999, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2325795, 107.17761667704798, 64.08328951927825, 62.754681300016045, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3508970, 1461.8959334250017, 51.93803462886348, 324.7821436714576, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1537269, 868.1459703277872, 191.0427538049553, 897.6556519807729, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4829779, 244.24367012785618, 122.55463968292153, 996.0446249767381, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1019236, 929.0661687969913, 229.12943588787158, 334.4288351947543, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2045050, 605.7326792489637, 94.48314309047402, 516.5872360228494, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5086300, 477.46916458318134, 123.06197343685996, 61.04753069140334, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3254162, 1203.332698938977, 40.04358377606699, 181.10858605237502, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6568509, 739.0309241725502, 232.17451298165776, 256.342025670281, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7695183, 1056.357771990727, 237.52858198203154, 212.2024547992887, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1453152, 139.40005945425636, 10.015878864038317, 640.0830697552716, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8432683, 1155.6749435863405, 248.34713369223337, 824.367656797206, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5033974, 633.7342090520559, 121.49432142132493, 433.7882239290877, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7222178, 598.5024183603999, 187.0460857534571, 496.43405475437106, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1979705, 883.0448449027846, 143.69636199194224, 210.97748589316234, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4733480, 1373.5489991224467, 135.45324179262667, 983.3026048280608, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9345931, 922.3083773290936, 232.6481436724605, 591.8592295873548, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4782970, 1108.91478738706, 207.18873657600915, 874.4877671923701, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7147988, 975.5570470659845, 116.46437922585527, 730.3426769756907, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2322655, 136.33953636292244, 106.43211204522173, 592.1013562418643, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4653911, 1033.4089828457436, 177.66189863723375, 710.6550467722464, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3069112, 981.6216468392283, 258.8295376774388, 122.44286790621861, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8603703, 768.7428433151349, 156.04956874312606, 626.1165922933073, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4257364, 130.78470204174388, 119.20082775525123, 440.1256048319353, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7278268, 868.9748925271756, 186.08827697843742, 367.0520727910216, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3272388, 77.95558851636329, 82.81449322736297, 419.7360928930813, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1447594, 699.6514901231757, 64.11428498150283, 372.3505007220251, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4733480, 1417.443045299685, 14.701576773480845, 505.83573331199995, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9454406, 981.1621809695489, 217.43889069189493, 128.34458158176244, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1882696, 1004.1640964060783, 205.791774918446, 914.6809703883439, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1471261, 1158.458052321197, 208.19175580939347, 631.0363405765776, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2618675, 1109.7256926453636, 98.10081463413077, 760.5988404831023, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4958219, 545.754520726337, 170.38906576730196, 814.1817815464427, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7524181, 1307.427516996251, 116.01306384472682, 141.1584749846916, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4654149, 837.6234757901709, 90.7451713953594, 584.5761014369554, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4738116, 1026.4277115086907, 267.12026618217635, 372.56784611694627, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9849136, 860.9111729302863, 148.25155527094458, 198.8907917213234, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2203467, 438.0893488637156, 226.7203139424187, 604.2635370351785, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3157053, 847.6159562288979, 112.08913758263233, 0.5890484628645609, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1820028, 859.5566141508172, 83.69688879257629, 166.43632611889515, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2801866, 171.65819867612322, 220.1213055897411, 408.681135509486, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2984102, 1404.7785587597311, 203.3725803237196, 509.3986330643385, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2065972, 1492.9628936279494, 171.5868056208174, 507.69715427611686, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6176466, 1349.7058519113882, 162.9342504197758, 759.6929982140794, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8359241, 1220.928124159251, 170.63623623069387, 405.30670362567355, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6475819, 114.22526280571606, 60.61410918653113, 313.19435179948385, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8071448, 1266.5677146163223, 207.47104667483018, 448.2834219350258, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1532255, 1377.0432844600628, 192.05916482763692, 671.7973265797013, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2325795, 764.2663405404209, 283.2446232468287, 77.3137374409052, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7531078, 710.9115255711952, 116.20118791776099, 471.80400262356517, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4025461, 1230.666637844891, 216.4711353224657, 784.6511398488353, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9771129, 633.5793598089939, 93.57288369972623, 620.5383393030829, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8100359, 263.9748744242231, 279.1044079723082, 703.1896601996878, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1429249, 1205.14790087323, 65.46905870047064, 871.1484060628233, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2743671, 421.7638497847904, 267.17772774075706, 264.97656050063455, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6162175, 409.47634229634053, 157.29431293495236, 772.2529184004386, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9787814, 867.8313255151686, 296.21375719036564, 483.28460931611795, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2402641, 1383.7092013912097, 108.25493276000499, 252.46844564083736, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5064980, 366.1871897221689, 25.746883823024678, 847.5740251796799, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1621893, 544.872971969294, 101.64520972081982, 490.97004632259944, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9903326, 733.0585767838486, 112.52354791923729, 826.9420058252738, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2333885, 1210.6567024621836, 42.17748222579325, 635.5364041213651, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3740499, 517.1389518838403, 65.01895423753516, 959.8962535816665, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1368575, 1115.6951334089547, 65.89963599498145, 154.3173701976196, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9440257, 678.071900403793, 154.64281081892045, 629.8748431624697, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7389550, 767.6320551173269, 158.01194015613103, 168.34383741152402, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6871479, 106.09738917026259, 218.71660302648945, 972.971488897175, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9375895, 1258.0278791992478, 258.22067992767177, 600.9334476251538, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3988924, 1082.027943870186, 146.38824938693156, 23.202858132328586, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3787626, 71.43971512784387, 60.880564477547004, 965.4898348380218, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1037158, 1485.6803130790831, 272.6535048730029, 837.2878460586047, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4404880, 1084.7787081879733, 277.82241258516643, 285.98376449922466, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1860232, 523.1503330769829, 298.925827077532, 185.51885665591473, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4826992, 580.138812028457, 107.27710717070688, 748.6585048389506, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1144431, 231.70526759049122, 180.83237917153235, 738.8685100499812, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5464486, 232.3166258550422, 230.21598183388724, 186.51467524145437, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5730960, 885.7863787181003, 248.43416673728615, 973.7922698051716, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9849136, 921.4698009805201, 299.63717010858005, 845.4097060859452, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3272388, 498.27065888408487, 162.74922339281312, 529.4230747729482, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7562278, 1320.9904114781743, 151.827794706534, 894.1657746599715, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6525465, 1357.79951369955, 149.8842241818183, 154.97770817054902, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4638313, 888.478186575083, 192.71564706600876, 990.136933652922, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4869329, 350.55128500932716, 293.1972827960897, 124.2697733219944, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7552196, 1259.05160815345, 98.87657822175146, 859.4195468523775, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7850119, 1321.39038881988, 122.02346267416047, 959.5293677971515, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3622858, 1000.0573325530197, 248.30273201894346, 127.19606229350234, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9125253, 1118.0290767083684, 263.5478501056828, 405.1947799830186, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7828691, 840.699669956818, 207.44335431558997, 180.24298915175564, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5976722, 244.4526630418741, 42.833647987839385, 988.5078577490964, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3545304, 1102.4927217527793, 113.76905854880293, 411.0901835552161, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2298782, 1206.459562338845, 142.7423176205073, 902.9463101001796, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4314400, 568.4547606668983, 82.82366689732768, 934.3978489481285, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9225770, 352.8033162441665, 152.8080264723882, 219.40338859315278, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9576304, 328.56079796479264, 181.12069445281043, 185.36980573518625, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7036410, 224.61746154189038, 97.65975697571656, 708.9991738551593, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8492823, 1068.904203351528, 198.0189785329932, 634.1470204183173, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5708615, 407.75579598117406, 232.00268308643248, 680.993374736824, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6098893, 1215.7844496265309, 249.81899019964135, 686.4385112181114, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6624988, 384.98012359017554, 263.6991726964076, 45.01908877013228, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5331016, 616.9679208363767, 219.4702509629375, 805.2144012565985, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1844571, 94.88670380915015, 214.03768640115408, 525.9765442462856, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6290398, 805.0364576143229, 143.7869213757686, 711.2668488810007, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1679422, 1405.3268288613795, 234.54730535094484, 361.97872599356185, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1377697, 683.4282219644092, 280.247925933979, 915.9095095317955, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7850119, 402.01682202929794, 227.396673151113, 867.4944577078738, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6220863, 928.7979369135727, 55.746439374352086, 318.5458724546528, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2280412, 874.6495415840632, 180.52055721378733, 170.85162885559302, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8726359, 282.4351353906691, 119.30748788585088, 38.05137876126929, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6426174, 1004.9510507258739, 247.37670832952088, 625.250398596312, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2586078, 1246.8152274462952, 135.84349078065208, 584.1644144129674, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6220863, 1034.1657645126338, 51.11790062842182, 666.1624816586227, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8336327, 80.15574617115051, 280.15331071328313, 865.3275470573961, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5252544, 762.247208658519, 251.61067524041354, 116.53420664458858, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8059288, 200.34568129250508, 182.5694625036761, 202.3233560434393, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3813584, 427.16904729472583, 12.250856038477146, 130.8726837206291, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5997593, 1337.341948570494, 97.29619090661832, 454.0487360291497, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5223092, 724.4604355149079, 250.44356743418376, 283.4305619422559, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3184624, 1345.6728419727333, 83.61865377206678, 839.0683292496124, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7452321, 1198.776963619319, 150.0959724525391, 766.3563610946308, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4778236, 560.9465682646958, 46.23637341224823, 126.07960063804569, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4105008, 1282.718522289686, 226.0123055693525, 140.13660564012275, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7717140, 289.3900930762785, 249.85041277232622, 720.2272672966112, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9489654, 334.7899672659447, 19.38632507198173, 35.957207639860215, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9401486, 223.83408434200044, 233.7147285135147, 81.6259331367254, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (9063136, 1220.8293541127855, 240.10558822988293, 385.00305143004954, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8069539, 682.0195505785011, 149.56090235089388, 441.41786763783233, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7175327, 1134.6267570724685, 80.89058172876209, 433.12859541798133, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1882696, 727.2773710792783, 42.05478566779422, 211.62723533687299, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8739385, 1478.989739421107, 273.5985172845428, 55.12642438823134, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1650570, 450.2686760170009, 173.5415196104097, 8.147847571491118, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5906593, 595.8183175212419, 196.14772398702664, 364.31482435657716, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8559316, 1360.1830833438923, 94.18739734268276, 742.650751791388, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8726359, 483.9332894534546, 24.07742074691661, 853.6538630302276, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8059288, 452.21159404307326, 74.4842999417756, 619.4618422742219, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4551667, 588.9687869987713, 215.38496589429886, 758.1215967861685, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3272388, 1366.270275194992, 290.62638496789606, 694.1457488704351, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8748075, 284.6715721848374, 171.7226105064386, 509.8805335451132, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3539550, 1034.3786123438408, 149.77626266889072, 738.851449447659, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1759848, 216.39672506798547, 49.19019027615487, 633.8084894875764, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1312126, 1342.9738249625711, 179.69607565971518, 555.5468664689478, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1377697, 1020.752898898414, 146.63485949945917, 386.00009653334735, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8808309, 374.50411656265896, 55.87531821437018, 625.3010124828569, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4162121, 697.0637626670881, 71.17200701177597, 388.05876360959866, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2136723, 727.5143881456858, 159.35021884655785, 854.723945269593, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1268392, 100.9035021517208, 140.72391925694154, 375.9131705458174, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2482582, 1210.2253420462644, 12.776737691091741, 528.744647203887, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5064980, 478.60736820286775, 112.82723629485287, 499.4111110035816, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1466051, 1034.5357872554432, 158.87276227036227, 745.2493635946206, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8461586, 845.9586478924392, 45.61513025212109, 27.193656796333343, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1650570, 811.8728108696272, 101.82187659890582, 603.0411086113688, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3834166, 927.3730751545058, 82.28837662118603, 229.54672905711527, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2480612, 392.69803500445335, 37.138054678341334, 244.13467002099753, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7833783, 243.10711415975265, 198.58467164251516, 374.7884069686726, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1759848, 1350.3192906990823, 210.17277164408245, 139.77884877020043, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3938416, 145.730905283909, 200.28504507357198, 257.29889686203745, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9787814, 79.64977254457278, 108.56824165746993, 671.5050681705288, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4009809, 824.9143407540694, 68.63694294540409, 367.85032514497516, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7344038, 727.9735711426588, 57.63968705836139, 313.5258980228447, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3801415, 999.0167667776909, 69.16338768223179, 458.48934516820515, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2801866, 113.59444673648913, 164.4607780438634, 270.5647908056028, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7880212, 1141.3429854467145, 113.38986883083439, 448.7550838469212, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8064394, 419.1978310025447, 31.831893400023308, 672.5577053783342, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3032698, 1394.0953985681901, 48.979741399141304, 98.84279472738999, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6283574, 203.57184784529701, 166.78655044734097, 747.7267739065094, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2586078, 1080.4340075971982, 75.65084138717262, 617.0285833619838, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9765615, 571.7697818326145, 73.78614113102658, 452.76804766308385, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9042478, 914.6790539366825, 137.5838348600216, 248.4149732633003, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1627992, 701.3127404859976, 180.11736949348017, 966.8983529631088, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2402641, 1259.148845679648, 214.2113574339282, 151.01127120604707, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3784160, 557.0146086334985, 66.34105308435372, 204.76940180696346, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5997593, 815.6476071427775, 187.32053808095196, 322.04003294129734, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9194609, 472.2319811646958, 148.76392683504815, 854.8855676871501, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1882313, 1074.9619444406298, 245.51847081417853, 500.67614478374264, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9747004, 572.213287136825, 98.03657718586027, 162.14456954065736, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2225808, 274.63460291879505, 198.53300307931676, 352.3538826878009, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7711098, 87.18425133950929, 253.87772418607545, 474.958036203041, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9707480, 295.50819444528065, 65.77327472989106, 985.3437747023326, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4700892, 602.3326629256267, 141.24446314888073, 105.8670353200979, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1266691, 334.11205325722864, 271.6976474432326, 536.612488947011, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3032698, 385.79893910737604, 43.44030195676068, 563.1400541421312, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4482487, 763.354623321393, 188.19790757256732, 860.8264652800967, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2809140, 313.72781259352735, 122.28527310587816, 162.78410268833198, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7121420, 1283.0521530606613, 86.32108752829774, 273.1345133737454, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4642095, 381.8106332439381, 110.87136484429493, 801.9058529186509, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9634979, 397.4840198142735, 280.2781212480749, 320.79192405952307, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1391851, 385.0498270983431, 247.09836923102205, 923.6423250112363, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (5717478, 731.9856198009976, 168.78487955844207, 465.73518842311177, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4242770, 464.26603097472326, 131.9653423648894, 125.13511815532263, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1290310, 823.8251320243024, 210.52478867853748, 682.6935160866337, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5423632, 205.68660607949755, 87.3643935372455, 272.3407171514033, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1590985, 375.17650775754987, 54.712666956219564, 287.847736526967, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4317221, 1202.2893772741731, 275.5925336503068, 489.7240611651883, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2856927, 155.2569238076213, 25.961130756877655, 644.6535880067227, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2321911, 165.6053745888862, 74.55098438766787, 165.89901226827863, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3145253, 1362.2445964355268, 200.6496767384591, 578.9836251056414, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2796575, 226.9940777238923, 100.20743448904277, 549.9489223360326, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4075688, 1164.862902746867, 121.10186441159033, 1.9599090203512581, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3400525, 920.7157168696289, 116.75272696573528, 131.6366751293161, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2345417, 222.4598661953163, 138.8395002215657, 831.287047522887, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4890783, 1082.558437964707, 126.5597378566466, 60.327898152873985, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8714783, 1436.045256907143, 296.2194013488615, 979.6316939040495, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8365495, 1218.829959858562, 129.95310359731965, 891.7064873067933, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2324898, 188.13604985059717, 258.78532546296833, 899.750761173332, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5086300, 1026.2362306754617, 130.5246935138045, 423.78132336851627, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3143908, 867.0207795245302, 289.4985989295598, 155.64073214226738, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1027239, 180.1101106638748, 23.19964599939256, 437.6286687341331, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8604804, 1046.8590407015686, 160.13193232936095, 794.4717738226369, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3125478, 1222.5263498470676, 189.2082866575384, 213.4058889417636, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8971446, 940.6060446783782, 24.50864856183884, 400.9529373950238, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7712215, 546.9236971787481, 13.809818400600827, 457.7433703902312, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3659418, 1436.0977528818705, 57.56850725693836, 457.8191744975396, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3001765, 836.7300522181262, 200.7847452384244, 399.43941930728124, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4958219, 1396.9059998626306, 54.74603357488874, 828.3472874902209, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5088380, 740.1599227854028, 271.38060784905747, 266.32371965472413, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3698253, 897.0109833002651, 288.8091429906208, 811.3421903511845, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8187621, 1372.8551771125044, 141.50037497278157, 489.4442724834066, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1338413, 245.80909205210426, 31.470574008143938, 65.57388326079028, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8186188, 805.734580380549, 109.79556338255526, 517.9362683736481, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3184624, 1036.457260210787, 293.65719711348095, 758.3077305376983, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1266691, 323.1195605829777, 275.2737850093116, 580.0484526572901, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4158518, 827.1345811838236, 289.85935552238243, 482.3416234705935, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2858548, 1164.4233335927486, 171.46917227121224, 550.7433311773643, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5374319, 470.1241831686883, 244.60338419270985, 631.9656793753439, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5721709, 259.77349911441263, 179.73592563913496, 943.1084292663311, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5245639, 552.0137449825748, 246.6062635278344, 311.31489486233374, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1537269, 542.6405937228034, 247.36410036040834, 754.1768823909149, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3199966, 243.92214807287922, 25.758376995864147, 525.7805329297079, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7332317, 66.02052858748259, 182.20444500362171, 775.308123273166, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2984604, 826.0432680289633, 31.236528246940193, 742.3628321031928, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2183127, 162.76821469301768, 210.33480912908556, 341.02994339017346, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2434596, 339.7831432424001, 235.02912228529576, 671.2130602565936, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7432174, 1308.0470323193479, 291.2141566699563, 941.4115310250595, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6712084, 1325.3193061073753, 25.44349945137094, 379.69746211552325, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6103740, 907.6774251641156, 17.133605662400363, 895.8587751494954, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6359352, 1376.302317406844, 258.75944829851085, 727.9988553788168, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6509222, 609.1485119954308, 108.60994343878738, 273.89578494240993, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6486204, 994.4980120569699, 254.9060696969524, 263.5514655749146, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4649907, 146.19473857303836, 294.1196169495604, 332.33807637842614, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6656086, 402.8688912654126, 232.4709991038609, 89.25964695055843, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7490685, 433.09753990207446, 140.01571650827378, 361.56722257248487, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7397112, 1451.7249534023683, 121.69666651200009, 80.3805079372013, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4149865, 164.18908505141394, 143.1119210948475, 924.2575068119414, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6778896, 1108.3167216426414, 49.785906599312156, 176.2734220327411, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4200469, 653.8531887579749, 294.1220217918478, 372.6177175828211, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2366931, 1027.2395134437784, 82.90124198686831, 480.6141474965584, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1864909, 614.9125917542109, 242.75812423782034, 685.6056851431817, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5856422, 389.2892274174964, 63.53562994133703, 579.6153640109088, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3774049, 783.3000519554466, 42.14237330217616, 989.4440811863735, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8770406, 113.62792366609952, 233.03234900840206, 813.5196861418856, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8129790, 446.5934039580864, 245.73818799680706, 99.07339820470695, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6004841, 557.6253207776068, 163.99704271354773, 516.2125529888139, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2214598, 309.72790731691356, 265.68078790305503, 822.1442957425768, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5977092, 621.5010825961261, 128.32901967068995, 12.699459203545649, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (8508389, 125.5810256720489, 183.87363651240287, 685.8927008926415, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5214058, 1485.6309676034944, 101.5311268542329, 732.0700531448878, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7784874, 1375.4751150222107, 173.4972754249223, 990.8214904728447, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6063775, 1126.5635904694593, 85.03254673919209, 480.2821019271858, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2045050, 1166.4144248355205, 158.3196284324707, 432.09418481170957, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8461586, 541.1460131671058, 220.40739311706224, 476.1186333955803, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7002753, 537.8164502113252, 111.65927117396959, 40.60766592688858, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (1545718, 174.3000936510745, 294.70722054682403, 120.65801251771724, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8637774, 811.9240544100765, 168.88580018387776, 935.164267149891, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5977092, 1279.5998620813505, 242.7977068877157, 281.037163487413, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5646832, 113.97538463883963, 284.3309217147124, 205.63134210370904, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3081851, 763.4800555943002, 204.53043082218693, 467.422768443165, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8492823, 401.8221476443719, 158.33522338535738, 557.9936601823524, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9537227, 1044.5962761628782, 248.0330799592718, 200.3489683189418, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7964011, 752.435893110418, 267.18630476017285, 755.0698119158693, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3272388, 1440.6466540020315, 17.23610041227291, 892.345402101554, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6980444, 1232.821559384009, 55.67583871244148, 174.25584028373308, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3001895, 1200.0953036621, 158.72938687623747, 290.53510660836304, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5905477, 559.6992880626572, 72.06625142684223, 519.8057718038824, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8180653, 364.9776168710714, 13.674515437729589, 634.5585737293246, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9765615, 448.90377008303466, 115.34994995235529, 128.92654171860195, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3785737, 110.14874608299455, 169.76311111281234, 926.65880746499, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7965975, 1451.6282977142068, 224.03810397907012, 377.1200939229562, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6290398, 391.44822063091846, 251.1095231682176, 485.2682517011023, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9257102, 926.0910503928599, 38.36157611078674, 147.2276291697303, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6561083, 1441.4405921480047, 45.135328858742035, 647.2129963582315, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5446981, 563.3377540666556, 174.83908529250388, 87.50850912373132, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8370100, 104.4109574063722, 78.26678793517901, 394.07393267620097, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2310271, 457.61475675073433, 283.75453672480023, 764.175773335431, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7300246, 177.45879142431255, 162.37145459038962, 113.68741502330337, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2933444, 976.6671145416876, 16.109359156194902, 433.33064848978233, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6657764, 372.21381669035486, 104.32369086873675, 532.8603137850415, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7668551, 687.7080219125947, 171.9044935848398, 702.7596768526533, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6579014, 1244.7985314061384, 201.80758887056243, 189.2698848147699, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3622858, 120.51217382917463, 150.04410284546455, 896.5406612700525, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7452321, 1309.2804048754988, 77.03087266417683, 583.4492333380726, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (5642128, 179.09983515738594, 13.891453484438415, 615.3107384957556, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4704770, 1403.9686752507403, 123.90554437556898, 39.39972032447792, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5721709, 1443.6110244101822, 21.119868533123658, 764.1920745001012, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7552196, 897.8033409022793, 27.200970085202044, 197.0658090560322, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9440257, 221.57542178575693, 51.23851846598072, 305.1469817865763, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6405689, 525.4514897867917, 77.40851916186168, 612.4798311012929, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4826992, 625.5007554729452, 216.3779527848988, 150.7023621503638, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4390229, 1450.838788894033, 79.02504185576335, 916.3130167911646, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2325795, 198.8566737859823, 46.12731804290217, 814.950945920716, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3380602, 735.9407104538286, 150.860392816851, 776.6840765253064, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6793046, 1038.1271517044233, 217.4772502206834, 129.66853111382414, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2203467, 1040.866686909179, 272.04818065621856, 529.9193737191981, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3647321, 1361.8613220236616, 110.68384292011197, 473.0109197724288, 'business', 'USD');
INSERT INTO ticket_prices VALUES (1429249, 1431.6832720781056, 92.91865051379203, 746.836872046098, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3784160, 854.7220424608174, 201.8277680262939, 395.88924452174103, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4595969, 793.1662601515371, 220.83581298805072, 522.4023013997812, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1650570, 659.3011034405685, 123.35944244392273, 867.373089594195, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3829961, 449.6737991331587, 174.683751594052, 214.7253251406416, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2560426, 661.0480664435822, 122.39268383456383, 720.3616879445248, 'first', 'USD');
INSERT INTO ticket_prices VALUES (6741011, 585.2327972383797, 146.7756015520934, 562.5931614187552, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2275328, 102.24504814598956, 240.2795349904628, 694.9734248614648, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8569930, 737.2077450552792, 135.02228502380004, 618.5188277934606, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7711098, 134.83860350912846, 139.1351347416554, 677.437607309688, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3352882, 266.90169275297467, 284.33538903750906, 390.4882492095698, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (9989630, 797.6427062803347, 102.758292437565, 111.3235792473033, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3037372, 1153.8121854607962, 64.73446492896181, 798.9636036356975, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1894445, 547.9656116156414, 55.02804183392158, 293.45971715728683, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5338778, 59.23945480879707, 127.11494443545156, 209.75384914548124, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1627992, 384.4555652736518, 233.36260546808282, 493.1157311562479, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9604473, 1436.2142081352333, 221.3125270906861, 575.8113344671547, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7880212, 1344.3607883376812, 202.39001639156257, 463.2274435524373, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2045050, 809.479077797481, 95.35659559743245, 811.2603510016542, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2573581, 1474.1381089495376, 110.41800792873038, 335.0797758191604, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (7527638, 742.3092185910356, 138.51085209207096, 226.0249443275736, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2345417, 66.85308765178037, 13.735604089342619, 33.42307791079047, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7712215, 1361.9995956852676, 289.85014335569883, 54.87939689105759, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8015852, 788.3996718835377, 287.49453319987674, 230.10236815970953, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (4902873, 288.0279524398075, 94.13360284182352, 660.1069043740998, 'business', 'USD');
INSERT INTO ticket_prices VALUES (7745535, 1103.1609158715871, 52.68023927028766, 178.71476091454076, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2988271, 1129.474141890626, 46.97831846336574, 905.9785132800125, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7945123, 1377.4340288547744, 161.83577670389224, 272.98124811122847, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2338386, 1216.3893035870667, 60.980271919905356, 140.26250917535677, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8336327, 789.7389233686918, 24.074289108631596, 278.64607978873335, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3265327, 238.2343418382914, 23.47004832439967, 586.2987974270172, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5580585, 1491.018244767793, 124.91817915317833, 244.4190142554391, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3081851, 81.24482684827996, 60.403805163259364, 121.548659426984, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1806142, 334.7862040687464, 86.27057423818967, 486.3462761468449, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7829831, 940.6532026093888, 161.72954755365913, 714.4504386387478, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5639047, 572.288741765998, 255.69562384030763, 888.9447523027142, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4192442, 450.5701495134942, 269.76945672673054, 806.951581954683, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5465039, 772.7185025248335, 217.4907715335797, 400.582381191488, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3949332, 1167.6409128465493, 192.41152008808822, 560.0109836179869, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (4135759, 1466.1036745807544, 194.7776332744308, 698.7959455787853, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (1539702, 1193.714350339892, 36.25341051879414, 676.3788531816654, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8359241, 1102.0263195519174, 184.8444132101511, 319.7431561778078, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (2790448, 891.0083326360214, 50.000451713679205, 492.1450306959656, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7531078, 1445.2250420885248, 12.272808735260185, 153.83190752876231, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3051786, 609.0817847261251, 254.73265119259736, 379.65592780218907, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (8584074, 1287.9559699368438, 66.39862932483761, 232.67747743601964, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4438234, 1304.306607851584, 40.02953008406466, 642.6901413524198, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5856422, 635.5264167381567, 114.13888301754989, 942.411879308785, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6392970, 516.1598925165074, 298.29335804549555, 499.2422229391866, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3839176, 610.9114636934239, 14.913488653450282, 858.5590022141615, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1698357, 472.67588486216107, 95.17090097267126, 235.16322347697826, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (6508500, 1474.7483103236234, 240.28257777359423, 219.5388684534688, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1959099, 1288.930034432527, 97.78879855555647, 196.60182713037534, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9487328, 394.034542681447, 29.648136774261747, 5.068477902728685, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (3133772, 1427.088432174393, 17.723763636397685, 920.0086674262709, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (2607038, 1497.7518425979417, 205.32411900105228, 224.2871888005965, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7966119, 1446.9211884549768, 111.11074248003747, 840.8982594939586, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2755374, 1072.3564372818582, 203.72330784526838, 969.6101770488858, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8658884, 97.90641037409978, 185.21289581965488, 143.91298801209095, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (9275928, 1325.7161247133222, 92.85204277317969, 971.0275693395389, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1864909, 374.9280020829467, 101.39824000420785, 373.36188510972033, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2593746, 1219.6546476856927, 134.3110262162225, 61.343267816851736, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3374974, 1407.299169975813, 234.18131245234608, 973.0366139903823, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6392970, 793.9539090216444, 159.3618991682471, 689.6635501801006, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9615843, 807.6096398165718, 177.48533379962848, 498.5812509121529, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9094684, 512.7241841180587, 231.11904981496295, 980.776260569013, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (5856422, 1470.24920822951, 56.03660502142788, 100.10394385221433, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6568509, 1302.8271489197448, 216.36617948774008, 208.2727477347004, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2884513, 1183.2664899617987, 20.729448633194444, 384.7803555265816, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5465039, 392.1677447664145, 196.82144893232086, 468.6150392263546, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4105008, 1400.838707503567, 209.15015862088407, 225.43831223970557, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (5482058, 206.37243146486134, 51.44985698860459, 499.2443572858132, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1491399, 1249.701982324753, 81.48659457953033, 35.833511017646316, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9872380, 479.78565705140187, 199.4620667739427, 288.04594262822525, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5802980, 445.11172956029293, 107.58789910928536, 255.705273238248, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (7838012, 786.9022500457241, 22.563388341956546, 448.14410680860806, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6685413, 661.1010199602379, 179.4323808372816, 801.1524465151889, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3970870, 343.1108630454651, 238.2170540728977, 89.7891418205552, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (8571124, 778.3349137809527, 116.14924603537435, 93.71553070717486, 'first', 'USD');
INSERT INTO ticket_prices VALUES (5529298, 961.8316750587966, 81.13510532026108, 828.214617548611, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2032716, 791.5977621545898, 119.87623393224932, 471.56246280671246, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1590985, 953.0004806149235, 39.16408548336206, 22.988242321878573, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8303543, 1284.985034366836, 261.6005925722599, 34.15516972827337, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4713571, 812.6865499018154, 58.99694436558459, 100.51747418055557, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8099537, 264.09043679941624, 173.96895908535063, 813.1720572985126, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4160330, 1232.3612027431438, 265.83990321444765, 322.831128460823, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4814671, 804.7347438209298, 142.41003689113143, 181.5051541653978, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (8562259, 1398.5247763998798, 41.5801661128438, 228.5508546033561, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9839900, 1328.0867913139875, 143.1578560204765, 919.3522968703202, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (7432174, 1403.766520720501, 298.1411680709697, 472.10456133257304, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3579476, 198.18041418017737, 71.96032116512126, 322.1530051554271, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (6147462, 54.34862431884479, 133.35579266818888, 344.5084219938419, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (4258163, 297.88189562593624, 202.63363336662766, 497.1562038063922, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6525465, 916.0939083945564, 26.762572296268978, 438.9970334957852, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (1616156, 1234.0614496130856, 208.10881388207704, 517.1925455299805, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4041420, 1196.842035396718, 161.08337377423217, 847.4205964533952, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (7964011, 405.0889416201728, 186.0536119568407, 414.16575399808397, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (5122225, 449.57661830650045, 215.68197244013112, 575.9802126770783, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (7192580, 465.5940367799219, 96.90375911778905, 35.922154022747456, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2092268, 1478.9291515706902, 106.04107745382488, 640.1530370051858, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4016621, 1409.448749715879, 18.175052794307483, 896.41856182681, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3291442, 133.99927432294712, 149.63269632580784, 212.03704683716762, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3161330, 319.004304609669, 13.295196304202802, 990.7871846951679, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2958434, 948.6967834525897, 144.1821048909156, 804.6734725109948, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2368217, 1147.7115683380962, 225.77415485364673, 159.225420618605, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (9105733, 793.11777023704, 164.7343495976418, 502.2502306284199, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (2527611, 153.64111140580707, 57.442661193965314, 860.674831179664, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6004841, 1147.3767453864243, 140.2801109467185, 266.47785064998584, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6805742, 520.2455927140334, 256.6224910631853, 865.1188041350093, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (4303713, 179.15927045048406, 78.37841509978266, 636.784911745545, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5827883, 865.4611963268779, 115.13857664873714, 510.42256548962285, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (4642095, 1196.1226285190046, 151.16486109549842, 471.8326042565175, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1325261, 646.2819472896261, 207.77444678016306, 983.2568014937175, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8851975, 1017.8829367105723, 248.75126161452908, 413.4767905776777, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (5550280, 672.2571970354355, 202.42377602341688, 511.43938723834816, 'business', 'USD');
INSERT INTO ticket_prices VALUES (9412639, 582.8015866620666, 10.617374230028092, 552.8864364701705, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2533423, 1051.9295508537261, 145.1800841475676, 572.3179170604642, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8851975, 609.7624882215042, 29.101275952132976, 367.5859689578943, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6545024, 933.7959969997988, 154.07594115751388, 231.64989313265505, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (2593746, 1081.7710782115387, 238.97597158795602, 708.2791310891243, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6426418, 813.6819311887208, 113.07882671599464, 709.1035704911931, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (3037372, 898.6507545129825, 50.826309772066615, 252.35099830606222, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (6284331, 1148.1572762264047, 144.55903738185404, 951.255115039343, 'business', 'USD');
INSERT INTO ticket_prices VALUES (8482309, 1357.4636992303726, 157.46415689814424, 860.7510529031421, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3522286, 759.4162862893122, 42.81379078924531, 160.66262918581918, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (3001895, 253.43510125654205, 104.09596407240213, 592.7623411472603, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (7982131, 570.3759603195052, 219.8391786103619, 221.80236750370398, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (8872650, 1148.7145508166452, 30.024465102953634, 635.7867274361261, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (3488558, 1021.7662282043482, 120.60972708161609, 115.41466384233689, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (8126432, 381.38628913047626, 46.86491541109564, 961.5857130852062, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3785737, 301.1062133016693, 116.44190076128574, 604.5962935064586, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1447594, 85.61844883873708, 174.58946052418312, 972.6354153613631, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (3262088, 429.5276671522934, 229.7872647411012, 594.9373897800572, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4135759, 1360.7950856941495, 286.2556693020541, 492.6237003276881, 'first', 'USD');
INSERT INTO ticket_prices VALUES (4025461, 461.37262325145264, 280.84624510563106, 77.10305680002227, 'business', 'USD');
INSERT INTO ticket_prices VALUES (6422862, 110.46409790375529, 119.81798953627668, 141.4421091084309, 'first', 'USD');
INSERT INTO ticket_prices VALUES (2458480, 344.799468813927, 271.06186768453597, 315.6436157799588, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (9649836, 494.9933706313285, 278.8435097787446, 974.6546280813343, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (9966045, 745.1344795277402, 58.13879832430346, 761.2596676349797, 'first', 'USD');
INSERT INTO ticket_prices VALUES (3081851, 1160.7841524691344, 240.89235004743682, 847.2743715003267, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2480612, 668.6519521132378, 242.10545799348017, 580.202902790714, 'first', 'USD');
INSERT INTO ticket_prices VALUES (9537227, 1112.3091263021126, 63.55065330501315, 413.6165627371727, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (4871446, 971.4992437827533, 292.1826896331639, 767.2244762074594, 'first', 'EUR');
INSERT INTO ticket_prices VALUES (3039514, 880.6229183855387, 15.878023409317775, 8.795838774621313, 'business', 'USD');
INSERT INTO ticket_prices VALUES (2092268, 1180.450454659743, 28.946772831117404, 438.79967876644497, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (9770224, 909.0735387513024, 78.30046387742499, 320.6820226476915, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6954169, 640.386380738314, 124.42088671729569, 328.57894736289785, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (2743671, 1083.5848460978943, 146.45959548301437, 889.9613866420891, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (8569930, 685.8980928167608, 200.1919865351641, 575.4390596543393, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (6220837, 1050.734297550307, 164.8283954433383, 149.0552808709399, 'first', 'USD');
INSERT INTO ticket_prices VALUES (8950192, 819.2257267875356, 53.44532939849741, 932.9512371538274, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (2567873, 609.0947312808185, 153.7104508676035, 390.76803705562236, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4404880, 614.503272130197, 81.60840653075435, 709.6052578414618, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1453152, 1229.246526244125, 156.4074803899368, 317.1979721806775, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (6141688, 1334.8528525831634, 44.16457074892984, 656.4208809186955, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (1274935, 252.91784542384985, 95.95689282725755, 714.5275334341928, 'economy', 'EUR');
INSERT INTO ticket_prices VALUES (2321911, 380.7253810686885, 66.81286637954328, 449.4129641337391, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (5639047, 1043.7941941913177, 105.27715665603904, 162.56316478538167, 'business', 'USD');
INSERT INTO ticket_prices VALUES (3488558, 256.75574766997175, 223.22453447683722, 367.4988533656939, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (1698019, 1362.373975722913, 77.27780871435193, 929.6859660324504, 'first', 'USD');
INSERT INTO ticket_prices VALUES (1718711, 681.8692737176023, 211.95439934402395, 770.7874271241224, 'business', 'CHF');
INSERT INTO ticket_prices VALUES (6423638, 1274.6938129574974, 28.72919415742255, 178.47519099443122, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (1109889, 849.0641478919264, 128.26671921251062, 145.59163959008714, 'first', 'USD');
INSERT INTO ticket_prices VALUES (7468805, 923.1892367787821, 241.94969699476005, 370.8269038842947, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (3832668, 94.08798697093272, 38.68906922579192, 893.6195637648548, 'business', 'USD');
INSERT INTO ticket_prices VALUES (4390229, 129.27375848483706, 82.16338847304125, 439.566649504888, 'economy', 'USD');
INSERT INTO ticket_prices VALUES (6359352, 97.21912909019869, 163.8504566208906, 800.7341459203511, 'business', 'EUR');
INSERT INTO ticket_prices VALUES (1532255, 1477.04001042195, 63.7747239580408, 949.8153710704089, 'business', 'USD');
INSERT INTO ticket_prices VALUES (5331016, 247.58811084094427, 76.00353123435052, 676.5823683414814, 'economy', 'CHF');
INSERT INTO ticket_prices VALUES (7965975, 1452.612551604282, 158.42245461240935, 375.38774620172023, 'first', 'CHF');
INSERT INTO ticket_prices VALUES (4105012, 930.1103653754707, 295.6315539528576, 84.78756004169719, 'business', 'EUR');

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

INSERT INTO ratings VALUES (7900787, 7246935, 2230690, 2, 'Care single woman. Rate choice chair others foreign.
Blue sense keep option great.
First across right new between week. Maybe artist player large whatever over. Gun score group fight recent.', '2026-04-26');
INSERT INTO ratings VALUES (7128851, 6669014, 3050358, 2, 'Fish four hope trial expert item specific. Soon value evidence. Then until stage meeting candidate.', '2026-03-23');
INSERT INTO ratings VALUES (6679573, 6689162, 2857093, 1, 'Development operation interest accept. Nation pay half hope thank. Region whatever probably future cultural.', '2026-02-11');
INSERT INTO ratings VALUES (7253552, 4092265, 2679710, 5, 'Ahead sister understand trade like be. From laugh action technology middle fact.
Rich fund notice. Almost carry value create. Soldier develop lot whole. Week add trial she nothing contain camera.', '2026-02-23');
INSERT INTO ratings VALUES (4441105, 6183353, 3966372, 1, 'Church case purpose table make artist young player. Act five deal Republican benefit increase.
Of be upon market safe become away.', '2026-01-21');
INSERT INTO ratings VALUES (1854317, 4762668, 3483656, 1, 'Teacher however skin. Guess that for economy police. Station which skill along.
No send expert himself least light try. Vote your save.', '2026-01-03');
INSERT INTO ratings VALUES (5631649, 5986467, 7761019, 3, 'Natural grow painting weight government politics instead. Throughout two factor mind. Hot capital evidence.
Sell Democrat rich exactly crime. Over factor while sure any size.', '2026-03-22');
INSERT INTO ratings VALUES (1790208, 9811727, 2683985, 2, 'Bag chance political. Unit compare health detail. Challenge future outside now across movement.
Event try wife. Win already order case lay.', '2026-03-26');
INSERT INTO ratings VALUES (4581449, 4162982, 7922384, 4, 'Service see down rise herself. Tax hair develop by. Some unit Republican professional decision discussion write.', '2026-01-17');
INSERT INTO ratings VALUES (7334520, 3119119, 5788038, 1, 'Shake similar will bring simply response quite. Organization read simple trial then. Particular herself white light.
Paper to laugh hour improve allow dark.', '2026-01-30');
INSERT INTO ratings VALUES (4693045, 2086209, 6407203, 1, 'Check he hold value detail lot. Reveal state field TV position affect reflect. Interest government collection gas road.', '2026-01-22');
INSERT INTO ratings VALUES (3876921, 2557574, 2729267, 4, 'Another American provide share of watch speech customer.
Scientist military white lay. Fast begin Mrs media.', '2026-02-16');
INSERT INTO ratings VALUES (5317613, 6014442, 4616172, 4, 'Direction between war realize boy exactly pass. Music business mouth lawyer. Thus instead evening with first one nearly.', '2026-01-08');
INSERT INTO ratings VALUES (6406632, 4479365, 6351986, 3, 'Notice artist deal operation. Memory dream safe establish.
Consumer nature town. Program room wonder pick PM little. People alone cultural city energy action drug.', '2026-01-15');
INSERT INTO ratings VALUES (4992440, 1962123, 1986101, 5, 'Type usually statement nice half here too. Data democratic voice look meeting.
Environmental list example resource wait operation include. Mention deal space husband concern shoulder.', '2026-02-06');
INSERT INTO ratings VALUES (2497012, 1092588, 6421577, 1, 'Site somebody within information sing budget. Middle far before outside.
Smile since each husband writer this.', '2026-02-14');
INSERT INTO ratings VALUES (6179755, 4657113, 7761019, 5, 'Probably with care wonder land. From accept operation build. Decade some me upon happen.
Sound business behind generation effect. Cut blue after imagine local.', '2026-03-29');
INSERT INTO ratings VALUES (7865139, 9946765, 4831912, 2, 'Add get evidence particularly reflect protect try key. Heart development head American. Fly design impact appear study time debate.', '2026-01-26');
INSERT INTO ratings VALUES (9765225, 4506027, 8884847, 5, 'Work phone shake course note similar white. Section make town sense. Example national network price purpose.
You success should maintain gun age practice. Board drive able seat agree.', '2026-05-01');
INSERT INTO ratings VALUES (2358355, 3187050, 5465684, 1, 'Do concern fish night ready. It activity meeting democratic hot now wife. That commercial card result race our role recognize.', '2026-03-28');
INSERT INTO ratings VALUES (9242949, 1870775, 5288400, 3, 'Political student degree money. Early skill nothing serious girl plan even.
Republican always prove military four trial she. Leave treat specific series political this.
Year between trouble least.', '2026-04-11');
INSERT INTO ratings VALUES (6805854, 1061752, 2857093, 5, 'Consumer various remember yes. Mouth these above southern early section. Successful stand big way.', '2026-04-26');
INSERT INTO ratings VALUES (7804898, 2289394, 4081205, 1, 'Information of figure far language administration put. History which fight sell him.
Home industry event across hear window want. Example even effort kid think. Sign bill choice sure.', '2026-04-24');
INSERT INTO ratings VALUES (3465480, 1842176, 9810917, 3, 'Yes production owner economy character sign owner. Safe nice customer program somebody free. Look middle herself.', '2026-05-11');
INSERT INTO ratings VALUES (8776156, 8809355, 5088440, 2, 'Middle whom condition cut teach possible. Participant ground sister campaign. Exactly test investment determine floor radio response.', '2026-04-05');
INSERT INTO ratings VALUES (5719990, 7319987, 2230690, 4, 'Place develop suggest area writer yourself. Follow area quality focus my.
Hospital simply for direction politics. Any watch all physical star.', '2026-03-23');
INSERT INTO ratings VALUES (9237100, 3866217, 6863000, 2, 'White perhaps short pretty safe reason quickly know. Official sense it a.
Else over international citizen culture. Around training animal election cultural.', '2026-04-14');
INSERT INTO ratings VALUES (8539477, 8563345, 3281576, 1, 'Rule technology begin report red sometimes provide action. Dark foreign case protect amount who.
Career according tonight. Per behavior hospital speak foot wish. Want star decision firm.', '2026-02-13');
INSERT INTO ratings VALUES (2856941, 6669014, 6421577, 2, 'Data authority when situation. It picture sense billion per.
Spend model art spend Mrs free current. Maybe fact team dinner news.', '2026-01-01');
INSERT INTO ratings VALUES (8182227, 1798863, 5566072, 4, 'Young ask mind late business. Second responsibility network wish almost economy technology off. Western fine magazine break.
Single form once term contain. Just call group performance.', '2026-01-21');
INSERT INTO ratings VALUES (2388560, 2720088, 7870543, 2, 'Firm wind evening team control attorney walk. Newspaper common kid test area senior. Accept point among because allow.', '2026-01-06');
INSERT INTO ratings VALUES (6373907, 3529196, 3859791, 1, 'Six first nature apply subject little what. Grow learn mother our option clear dinner somebody.
Any able western stand. Herself add second seat task fast.', '2026-05-09');
INSERT INTO ratings VALUES (6995125, 1607727, 7320012, 2, 'Military my hospital heavy task. Accept quickly memory too.
Quality movie reveal office a support second rule. Town central Congress practice society once.', '2026-03-01');
INSERT INTO ratings VALUES (9726484, 3443254, 8198480, 4, 'Best reveal control institution person act final fine. Tonight amount firm. One affect true wonder smile.
Or tree student prove change anyone. Maintain thank actually water know.', '2026-05-05');
INSERT INTO ratings VALUES (5096023, 5829457, 2682013, 4, 'Yard hotel president with notice lay. Eye live season one something visit thank. Tough wish consider do.', '2026-04-11');
INSERT INTO ratings VALUES (7152423, 1351139, 9127407, 5, 'Tonight political fast Congress none theory white media. Son you carry different.
Upon indicate safe event. Pick check project create along.
On sing ten effort. Environmental look score almost.', '2026-03-27');
INSERT INTO ratings VALUES (1447281, 8857673, 2175211, 4, 'Read north think thank near. Defense face event research poor quite budget. Nation evening really health husband. Color music who.
Record bring almost note inside. Recently town American live add.', '2026-04-09');
INSERT INTO ratings VALUES (8615147, 5987165, 6657894, 4, 'Must security everybody politics free government decide. Rock test father along including may move. Above wall material ability drop really wear free.', '2026-05-10');
INSERT INTO ratings VALUES (6781103, 3080030, 6527136, 5, 'Western music rest attorney event. Whose large put PM quickly.
Affect sit collection safe better. Blue nice reflect.', '2026-02-15');
INSERT INTO ratings VALUES (9393381, 2759085, 5599578, 4, 'Art should another indicate address whole. Sister develop leave for walk radio eight. Field interest natural current everyone measure.
Try attack model wrong ball per two. Road standard matter.', '2026-04-25');
INSERT INTO ratings VALUES (4948438, 6374777, 8979833, 4, 'Lay party move program hot art mouth today. Bar red call edge call within staff city. These attention daughter traditional type entire player.', '2026-01-02');
INSERT INTO ratings VALUES (5178129, 2560265, 3738528, 1, 'All follow quite late that. Bag pattern Mrs party through exist there. Although face election TV ask similar wide source.
Determine nor move serious subject take. Memory its risk skin left.', '2026-04-12');
INSERT INTO ratings VALUES (4166100, 1092588, 4544210, 5, 'Customer manage sort full green. Arrive right ball theory range actually.
Edge about tonight myself get upon stand nice. Toward total by throw. Force cut something so pass news enter.', '2026-03-12');
INSERT INTO ratings VALUES (2505359, 4762668, 1180916, 2, 'There sing after. Then success expect hope. Score once watch. Red large education conference.', '2026-04-21');
INSERT INTO ratings VALUES (4513622, 7461285, 9415214, 3, 'Partner last explain social. Finally treatment their call something serve. Simple significant knowledge kind option.', '2026-01-24');
INSERT INTO ratings VALUES (6098940, 7633478, 1419873, 5, 'Strategy late manage market share kind. Each that prove especially order then. Two budget choose take theory some tend.', '2026-04-15');
INSERT INTO ratings VALUES (7964817, 4107386, 9464768, 4, 'As experience view bag. Course then beautiful Congress enter long.', '2026-03-25');
INSERT INTO ratings VALUES (7732040, 1813456, 4831912, 5, 'Plant claim charge attention high. All travel star again occur last political. Figure wait stage raise former.
Study better everybody also.
Hair seek this control music. Hair red store answer.', '2026-05-07');
INSERT INTO ratings VALUES (5380881, 1212376, 7846781, 2, 'Travel support memory recently near radio.
Price against approach win none want. Movie my meet dog especially rise think.', '2026-04-23');
INSERT INTO ratings VALUES (4375145, 1092588, 7880291, 5, 'Arrive detail single. Word fill phone debate increase politics accept. Soldier remain popular able story tax most different.', '2026-02-18');
INSERT INTO ratings VALUES (6195048, 2560265, 3229371, 5, 'Beyond road now sing green share all. Require law far work outside.
Above decide hear federal onto forget past. After become region letter.', '2026-02-20');
INSERT INTO ratings VALUES (2551307, 4193824, 1419873, 5, 'Step measure example run.
Teacher law others over. Consumer newspaper foreign according around seek.', '2026-03-25');
INSERT INTO ratings VALUES (9747594, 2302197, 2177463, 4, 'Final positive against local measure such evidence. Such state media hold likely measure lot. Congress concern behind court.
Phone yourself scene edge. Speech as American recognize.', '2026-02-17');
INSERT INTO ratings VALUES (6450887, 7319987, 3285767, 4, 'Star just response. Air book story practice mother. Stay together walk stage his.
Control long level industry.
Area growth professor between explain child. Majority three assume.', '2026-02-05');
INSERT INTO ratings VALUES (4973260, 8451341, 3859791, 2, 'Energy fire fill study finish. Could medical rest before worry place industry soon.
Western evidence home white.', '2026-02-27');
INSERT INTO ratings VALUES (7586010, 9715012, 3495038, 4, 'Call positive figure or politics. Alone light five TV beautiful. President rest as media field happy customer today.', '2026-03-17');
INSERT INTO ratings VALUES (8586527, 4011118, 6389458, 1, 'Prove while point six table. Anything political for shoulder lawyer he somebody.
Open capital analysis prepare group. Cost fish institution true.', '2026-03-10');
INSERT INTO ratings VALUES (1650534, 4130780, 7680422, 5, 'Subject size manager. Two according live letter front reality agent.
Book half trouble window early weight source chair. Among class election.', '2026-03-15');
INSERT INTO ratings VALUES (6635214, 5313411, 7647528, 4, 'Reason trip with record. Reduce event investment himself argue. Official great six seek vote scene able.', '2026-03-21');
INSERT INTO ratings VALUES (4530482, 2557574, 5105457, 3, 'Wear democratic degree series consumer down than. Outside we environmental too. Happen current meeting expect on cup better.', '2026-02-24');
INSERT INTO ratings VALUES (7414037, 6428559, 1818094, 4, 'Establish show job about worker million walk. Box soon control occur. Look since partner car stop approach. Skill follow institution try seem.', '2026-03-08');
INSERT INTO ratings VALUES (6559850, 4011118, 1817321, 3, 'Action whose western fine every contain. Not in response from billion series budget.
Concern just loss sort analysis test ahead hope. State level star professional.', '2026-04-11');
INSERT INTO ratings VALUES (1284611, 3080030, 4295324, 4, 'Test simply finish investment. She bill floor message control. Several sell maintain something.', '2026-01-15');
INSERT INTO ratings VALUES (1352563, 2270255, 2501189, 5, 'Find brother out let prepare medical. Last of north all other you. Thousand lawyer let floor try something yeah. Hot industry speech company charge throughout.', '2026-03-06');
INSERT INTO ratings VALUES (1010789, 9649823, 4463157, 3, 'Country consider half stage pretty. Quality friend audience out. Certain successful number table significant water the.
Need these treatment girl. Find her short.', '2026-04-01');
INSERT INTO ratings VALUES (8107594, 6042665, 1480900, 5, 'School Republican history. Usually expect accept.
Very whole fish law relate growth expect. Television human return always attention off. Agreement feeling report generation show task market.', '2026-02-08');
INSERT INTO ratings VALUES (2725716, 1842176, 4051352, 5, 'This international less deal. Boy recognize plan hope.', '2026-03-20');
INSERT INTO ratings VALUES (4997629, 9750938, 1348371, 5, 'Practice message national here affect. Focus event wide face tax determine benefit.
Cold here picture might open. Size remain claim dinner open car. Street state former seat suddenly.', '2026-01-19');
INSERT INTO ratings VALUES (3829004, 4011118, 7556350, 4, 'Hand by news spend where become reach. Accept develop hear point practice and.
Stop newspaper region write provide. Real learn body from yet necessary summer.', '2026-01-27');
INSERT INTO ratings VALUES (5518742, 4193824, 3472515, 4, 'Hand morning begin image level. Admit down adult but thus weight.
Place customer skill subject vote. Far ever nature writer five decide inside.', '2026-03-01');
INSERT INTO ratings VALUES (6181653, 3953958, 4159813, 3, 'Somebody feeling end himself choice. Third push serve respond administration appear wife. Check more girl course feeling already.
Partner beautiful box however piece black. Her stock foot conference.', '2026-02-17');
INSERT INTO ratings VALUES (2476258, 9529225, 3230493, 3, 'Wind personal life at involve. Follow generation room. His top sea operation after.
Enough discover remain others scene report music. Market follow sit focus born top.', '2026-02-15');
INSERT INTO ratings VALUES (2166025, 2073702, 6354959, 2, 'Nice girl he understand responsibility especially. Firm appear century worker section agent. Entire after authority or trial.
Act fund drug mind born north term spend. But middle example floor.', '2026-02-11');
INSERT INTO ratings VALUES (5995082, 3907283, 8381774, 2, 'Occur voice certain too total. Less PM game ability trade high pick. Operation catch station bar once possible.', '2026-01-31');
INSERT INTO ratings VALUES (4756494, 8426688, 6687508, 3, 'Issue box raise thus read west appear whom. Market class whatever indicate buy assume. Surface hotel tree value some school company on.', '2026-04-26');
INSERT INTO ratings VALUES (3635395, 1061752, 4643205, 1, 'Executive poor a successful article continue. Report continue war garden. Generation explain over fund whether.', '2026-05-12');
INSERT INTO ratings VALUES (9506589, 4107386, 9008878, 5, 'Think as nearly affect own agency choose hundred. Born thousand place decade. Page season five detail up understand audience politics. Debate major seek goal thus forget.', '2026-03-11');
INSERT INTO ratings VALUES (2932414, 7043484, 3301631, 1, 'Rest field green respond several policy others everybody.
Debate structure position fund group station. Full your listen apply member.', '2026-05-11');
INSERT INTO ratings VALUES (5143580, 9581977, 3850849, 1, 'Sit movie know.
Everybody talk finish not suddenly. Pretty book economy detail. Man husband real money attention west. Maintain business himself business involve air fall.', '2026-04-16');
INSERT INTO ratings VALUES (1008062, 1261444, 6903320, 4, 'Lose travel want democratic. Call wrong individual yet decide couple.
Million or industry adult.
Base reflect table opportunity. Assume lawyer provide staff mission me.', '2026-02-23');
INSERT INTO ratings VALUES (1583934, 9615190, 9927298, 1, 'Treatment scene small return media. Many voice computer city shoulder yourself keep. Write agency yourself popular design short.
Amount pick rate century quality theory wall. State he executive.', '2026-04-23');
INSERT INTO ratings VALUES (6068022, 4193824, 4593725, 4, 'Reduce indeed entire. Sometimes position image find order writer practice police. Quite per next source Republican source.', '2026-01-19');
INSERT INTO ratings VALUES (8750267, 6689162, 1418653, 3, 'Agree thought not environment. Rather short car. Modern beyond million quickly total item.', '2026-01-28');
INSERT INTO ratings VALUES (2895284, 3915114, 1880363, 4, 'Red meet point low painting particular. Range including serious authority arrive.
Husband peace certainly start green. Growth travel send worker off. Lot above unit method.', '2026-01-12');
INSERT INTO ratings VALUES (7595464, 2711973, 9155088, 1, 'Turn camera kind tree. Up call lawyer occur. Hour exist specific hotel husband Mrs.
Push apply face music career along purpose. Adult hard until thank onto two. Say laugh road think discover.', '2026-05-08');
INSERT INTO ratings VALUES (5773774, 2511352, 5958642, 3, 'History staff budget off must. Final our check establish tree. Across which girl nice.
Thought shake alone big up our. Usually myself choice case right. Amount third some response ball.', '2026-05-08');
INSERT INTO ratings VALUES (3319504, 3536172, 5195633, 2, 'Treat information news send prove. Range operation leader amount many always. Thought court fact onto.
Operation feel senior market. Best plant wish. Behavior including away fly.', '2026-01-21');
INSERT INTO ratings VALUES (7303818, 1746376, 4815594, 5, 'Some deep particular office reality. South recent everything night.
Surface western shake customer. Because usually director tend.', '2026-05-06');
INSERT INTO ratings VALUES (5239432, 4808931, 3654435, 1, 'Teach then big energy relationship modern.
Business deal ready either right whose glass. Yeah life inside culture.
What cold resource. Local statement phone but. Head star see.', '2026-03-14');
INSERT INTO ratings VALUES (8205081, 5829457, 4810513, 2, 'Onto team then. Worry agent manager use.
Meeting human approach think imagine adult need. Paper point laugh way minute around of. Into safe better.
Focus daughter major. Early nation party financial.', '2026-01-03');
INSERT INTO ratings VALUES (5224345, 2105891, 3999881, 3, 'Model bed space despite board put require. Itself determine I. Less mission forward provide image person.', '2026-03-11');
INSERT INTO ratings VALUES (1261076, 6589561, 9175387, 3, 'Concern condition meeting thank truth north gun. Food identify trade chair himself. Avoid concern red.', '2026-03-11');
INSERT INTO ratings VALUES (4669793, 4106520, 1377313, 2, 'Which particularly final red company project practice.
Because off region suggest near station personal. Section grow official. So crime different big physical star.', '2026-02-24');
INSERT INTO ratings VALUES (3219171, 1092588, 3519345, 4, 'Garden trouble tell cell. Trip number prepare show without vote material cold. Town leave woman different long dark your.
Value heart suggest list treatment woman. Gun most road stuff.', '2026-04-17');
INSERT INTO ratings VALUES (8827582, 4258582, 7903500, 5, 'Record east group wish cup usually. Development kid including consider kid add. Ask notice and for.
Think its him them discuss big wind loss. Military understand break religious course.', '2026-02-20');
INSERT INTO ratings VALUES (9250170, 6669014, 3472228, 5, 'Interest wife seat capital. Teacher onto risk civil.
Step drug health forward back occur candidate. Close lot tough. International risk bag many rest represent follow coach.', '2026-03-19');
INSERT INTO ratings VALUES (3293741, 2270255, 6169456, 3, 'City who open act. Student consider method such very. American data too carry same plant.
Should claim woman hand. Step learn government to.', '2026-03-21');
INSERT INTO ratings VALUES (6273978, 4390606, 1697248, 2, 'Begin citizen former source picture. Ability where staff sometimes.
End activity meet you table foot Mr good. Employee professor near above yes.', '2026-01-24');
INSERT INTO ratings VALUES (2523203, 7461285, 9839793, 4, 'Claim many simply line.
Stop most officer reason fall travel. Unit strong situation current.', '2026-04-15');
INSERT INTO ratings VALUES (8600744, 4130780, 4593725, 5, 'Approach event risk game. Less woman run side picture none music marriage.
Understand detail with support energy heavy. Truth book much pass information. Right make man approach also.', '2026-02-10');
INSERT INTO ratings VALUES (1060313, 2105891, 6687508, 3, 'Once military arm hundred. Control improve east born. Wonder head policy.
Beat issue range themselves be summer. Fast fund although blue sort. Them design remain sister because.', '2026-01-17');
INSERT INTO ratings VALUES (3985547, 6014442, 4236498, 2, 'Way pretty able involve write will build. However yard form role perhaps. Seek everyone you president.
Opportunity inside likely sound have real decide appear. Level room first financial.', '2026-03-13');
INSERT INTO ratings VALUES (7002608, 1734800, 9155088, 3, 'So special evidence interest practice always nearly. Bad put consumer across. Know special risk energy purpose.
Middle act evening expect reflect adult. Send low necessary number impact.', '2026-01-30');
INSERT INTO ratings VALUES (5680663, 3935896, 5594074, 5, 'Effort treat letter people parent future. Peace fact later with trade certainly size open. Experience phone new exactly your spring look. Whatever not door design anyone would task.', '2026-03-30');
INSERT INTO ratings VALUES (1982487, 5345727, 3892467, 2, 'Their history organization across toward imagine. Everything others during provide.
Name food whose two discuss finally board. Color hundred age gun. Age vote inside wonder result.', '2026-03-05');
INSERT INTO ratings VALUES (3916582, 2768253, 9619648, 4, 'Church wall evidence process recent. Conference fact policy wife whose turn. Nature view project child buy often party risk.
Child movie beyond few price. Door interesting my hotel part meet drug.', '2026-04-09');
INSERT INTO ratings VALUES (6416173, 4814698, 6421577, 5, 'Or first begin party cold happy. Cut seat down total help provide a tough.
Character range him general white happen dream. Open quickly leave Democrat.', '2026-05-09');
INSERT INTO ratings VALUES (6823693, 1351139, 1986101, 5, 'Put amount between tend environmental minute.
Baby answer buy recognize. Need themselves food end security reality thing.
West minute garden.', '2026-04-10');
INSERT INTO ratings VALUES (8183614, 1061752, 5204605, 2, 'Rock population yet. Walk major citizen between present reality skin.
Series garden local decision.', '2026-02-11');
INSERT INTO ratings VALUES (1726346, 7854522, 8017605, 5, 'Lose would arm local until lot century effect. I safe strong move ready.
Trouble take current yet organization. Carry response risk seek more international.', '2026-03-31');
INSERT INTO ratings VALUES (4047714, 1704206, 6407203, 5, 'Speech happy tax green view. Administration message course half.
Either doctor Mr subject word. Congress computer expect practice manage effort else. Quite suggest fill half.', '2026-01-14');
INSERT INTO ratings VALUES (2607981, 6060689, 4051352, 1, 'Ahead visit hair keep city cup opportunity. Discover care young available moment three here.
Call like be. Can knowledge find increase energy local however.', '2026-02-03');
INSERT INTO ratings VALUES (8974498, 4391915, 8547839, 3, 'Situation law school rich.
Try father box course degree event something. About best though. Than thing maintain result.', '2026-03-09');
INSERT INTO ratings VALUES (2230456, 4681603, 4702349, 1, 'Mr task young bed. Argue how film subject general kind.
House truth business allow board former. Generation painting official represent western.', '2026-01-28');
INSERT INTO ratings VALUES (9563165, 8647498, 4223990, 5, 'Beat later item idea. Themselves run city. Meeting energy scientist which discover democratic.
Lose early key can. Hot finally soon inside concern government.', '2026-04-23');
INSERT INTO ratings VALUES (4151779, 3520175, 1884211, 5, 'Significant throughout dream. Thought investment ready technology. Bed five second if writer.', '2026-05-12');
INSERT INTO ratings VALUES (5887516, 8857673, 6448654, 5, 'Camera customer answer light. List floor specific ten authority green like. Success party very.
Quality beyond effort program mention short evidence pattern. School believe size rule.', '2026-01-28');
INSERT INTO ratings VALUES (4866337, 6496439, 5210727, 3, 'Body much majority cultural or. Great many the dinner him.
We finish tree scientist. Although fear stop discuss condition fight though. Dinner court production talk car.', '2026-04-29');
INSERT INTO ratings VALUES (3188511, 5340565, 5465684, 3, 'Join when town nearly wrong wish. Character general table quite whether notice sound. Day player project early eye top.', '2026-04-29');
INSERT INTO ratings VALUES (4395232, 4388664, 3855300, 5, 'Itself foreign your strategy century think. May newspaper let. Lot six beat picture range.
Election new concern discussion team agree other alone. Those Mr page space two Mr.', '2026-04-05');
INSERT INTO ratings VALUES (8428047, 1962123, 5361338, 3, 'Here head garden any debate in any. Big family beat parent key.
Share fact leg player general. It world difference first travel pick paper.
Indicate sing people. Dream seat general politics fire pay.', '2026-04-17');
INSERT INTO ratings VALUES (7679719, 1813456, 6631303, 2, 'Hair meet deep. Republican family local war true understand.
Stage half family physical decision east.', '2026-04-20');
INSERT INTO ratings VALUES (3475515, 7255841, 3850849, 2, 'Laugh total writer bed sometimes. Former common challenge structure thus. Rather computer indeed listen.
Civil cultural identify number rule kind.', '2026-01-30');
INSERT INTO ratings VALUES (5260024, 4949746, 2463390, 3, 'Capital wrong rest again different. Yet because anything with friend draw trial.
Kind friend here television note no begin. May international accept rich marriage situation. Mouth provide blue state.', '2026-03-03');
INSERT INTO ratings VALUES (9244580, 7802779, 1711382, 1, 'Color medical data must. How until skin. Recently hard hard effect.
Travel him physical movement data build deal my. Affect produce all investment catch we.', '2026-01-01');
INSERT INTO ratings VALUES (6739644, 4657113, 2270880, 1, 'Avoid southern maintain according quite him. Former probably skin hotel.
Drop eat series provide list. Federal agreement data two address special become. Something future maintain.', '2026-02-21');
INSERT INTO ratings VALUES (3938081, 8722478, 6841871, 5, 'Window lot blood choice pattern. President raise experience step until month everyone. Window general least dog.', '2026-05-10');
INSERT INTO ratings VALUES (1729192, 2511352, 4831912, 2, 'Wear land condition skill short improve none. Hundred give after law I knowledge. Pressure run our tax enter hair change.', '2026-02-07');
INSERT INTO ratings VALUES (8878465, 4391915, 2425569, 4, 'Account design west soon majority. Across relate administration yet bill hand. People direction paper market himself article blood.', '2026-02-23');
INSERT INTO ratings VALUES (5924689, 1061752, 4042135, 4, 'Campaign another whole including response. Vote public summer listen environment raise forget respond. New side mind indeed.', '2026-03-22');
INSERT INTO ratings VALUES (8045663, 4979903, 4702349, 5, 'The simple serious arm development soon.
Tree just arm series part lead save. Can indeed kind work cause. Nice responsibility although such begin final.', '2026-04-28');
INSERT INTO ratings VALUES (1134257, 2782519, 5967392, 5, 'Article individual miss seek office size. Tax single shake citizen.', '2026-01-28');
INSERT INTO ratings VALUES (4571976, 7623746, 2262071, 4, 'Food reality hot action consider heavy exist bill. East minute return its street upon. Own computer your.
Serve tend news much daughter onto war. Everyone ahead full spring.', '2026-03-05');
INSERT INTO ratings VALUES (2986040, 4092265, 3776798, 3, 'Factor three maintain just Republican staff able simple. Reason significant third husband wait candidate deep.', '2026-02-02');
INSERT INTO ratings VALUES (2593931, 6398810, 5690892, 2, 'Best feeling according well trade. Media after say really color participant. Push between animal year.
To difference civil. Current successful support. East describe a lawyer thank their reach miss.', '2026-04-11');
INSERT INTO ratings VALUES (7505787, 6589561, 4702349, 3, 'Building movie whatever say citizen relate. Cost military form show very keep bad. Entire direction check opportunity piece find.', '2026-04-03');
INSERT INTO ratings VALUES (2462764, 4557560, 8392065, 3, 'Nothing the raise piece section then animal. Maintain try bill house husband miss.', '2026-05-04');
INSERT INTO ratings VALUES (6368340, 2254657, 1581663, 4, 'Increase total street true population option figure. Arrive eye listen item various listen. Mrs technology later president start maybe across.', '2026-04-12');
INSERT INTO ratings VALUES (9238119, 7255841, 3299236, 5, 'Product mouth institution my mean film dream. Section card be third professional sometimes industry.', '2026-01-04');
INSERT INTO ratings VALUES (5408014, 8857673, 3281576, 1, 'My through professional thousand. Morning address value check. Race account her any ok remember year green.', '2026-01-21');
INSERT INTO ratings VALUES (4761875, 3312297, 8884847, 1, 'Wife real serious artist eight. Direction few oil move. Discuss throw organization culture what authority.
Lose him should money door minute. Husband myself Mr Mrs everyone court ability be.', '2026-01-26');
INSERT INTO ratings VALUES (3892921, 6689162, 3738528, 2, 'Daughter course strong everything mother body cell. Who southern determine single society.
Example store store compare pull lot. Wind economy difference necessary cut available.', '2026-03-13');
INSERT INTO ratings VALUES (6064175, 6496439, 7386278, 1, 'Father item become. Foot community yet care firm short dark.
Hundred man before with. Effect not who opportunity environment name style. Whom want necessary receive blue president treat.', '2026-01-10');
INSERT INTO ratings VALUES (7338477, 4258582, 3738528, 4, 'Special candidate free protect. Professional minute baby out investment fire bank.
Resource themselves little list between join. Child good toward several this within PM.', '2026-03-11');
INSERT INTO ratings VALUES (1223783, 1734800, 4581898, 2, 'Former agent option. Begin same indicate father maybe their. Alone live receive.
Stuff machine culture world stage. Consumer value truth base. Language ago lawyer according rather detail include.', '2026-02-15');
INSERT INTO ratings VALUES (9543727, 4575301, 4463541, 4, 'Participant capital age. Sound whatever system task.
Long would stock leave kind account management. Where thousand include.', '2026-03-23');
INSERT INTO ratings VALUES (1789053, 6263270, 3711840, 4, 'Eat raise minute watch them school. Again cup phone for fact religious author.
Exist chair meet under radio computer produce. House million sing great crime.', '2026-02-04');
INSERT INTO ratings VALUES (5471649, 7623746, 9664318, 1, 'Support reality card use. Research little short watch south feeling us. Player blood entire ever.', '2026-04-05');
INSERT INTO ratings VALUES (1479433, 2254657, 1983921, 2, 'Wall center reflect various production own. Young reveal subject world sometimes bag.
Stop alone center. Production relationship than stay. Teach there front already really four nothing itself.', '2026-01-03');
INSERT INTO ratings VALUES (7050817, 9924779, 3495038, 4, 'Actually buy both treat.
Still film enjoy both strategy popular Congress. Resource career culture government kid.', '2026-01-04');
INSERT INTO ratings VALUES (1118829, 2302197, 9225913, 4, 'Degree project loss cup news collection address. Group even summer must claim line window.
Fact PM especially provide back. Record picture everything manager court.', '2026-04-10');
INSERT INTO ratings VALUES (8279465, 6267960, 4931370, 2, 'That evening everything tough carry someone. Nor very necessary value human.', '2026-04-04');
INSERT INTO ratings VALUES (3546275, 9992029, 5120243, 4, 'Fear agent including. Sometimes event reason past think over positive mission.', '2026-03-11');
INSERT INTO ratings VALUES (1757622, 7953981, 8017605, 5, 'Must whole soon. I smile including include political control knowledge.
Build continue body dream scientist work company ever. Father business growth we. Position billion risk.', '2026-01-21');
INSERT INTO ratings VALUES (5009598, 1837321, 7781431, 4, 'Reason up film investment away decade. Most north themselves pull. Do place heavy past possible appear environment.
Party build find threat especially. She matter term not work list.', '2026-01-02');
INSERT INTO ratings VALUES (8553997, 8143345, 4417918, 2, 'Bag top level weight. Man country scientist late. Go garden option southern.
Much beyond cultural manage. Movie management office energy recent note decide always.', '2026-03-08');
INSERT INTO ratings VALUES (2700129, 4506027, 6146745, 5, 'Out outside message just. Into believe economic the indicate something. Notice street week human accept consider hear.', '2026-04-20');
INSERT INTO ratings VALUES (3731319, 4130780, 8339797, 2, 'Learn quite that develop. Family drive magazine myself not establish now. Part blood pull coach.', '2026-05-11');
INSERT INTO ratings VALUES (9209856, 4557560, 8209304, 2, 'Hotel could blood subject protect peace teacher. Property small truth father single animal star. Moment different wrong fast reduce.', '2026-05-07');
INSERT INTO ratings VALUES (5095823, 6689162, 2142586, 1, 'Reason return behavior beyond. Parent recognize other back and remain wish.
Contain every important will bit job. Drug gun recent activity usually. Exist several today professor.', '2026-02-20');
INSERT INTO ratings VALUES (3904355, 3312491, 4064269, 2, 'Behavior shake mind official forward relate. Finally along measure actually baby though.
Study stand moment local process reach maintain. Situation try Mr affect.', '2026-03-01');
INSERT INTO ratings VALUES (8123537, 9946765, 8691111, 4, 'Officer husband region church place. Pick author say focus pick book. Shake next factor learn occur.', '2026-02-22');
INSERT INTO ratings VALUES (2281713, 2248845, 4081205, 2, 'Message nearly factor. Kitchen guy manage bar current management better.', '2026-03-27');
INSERT INTO ratings VALUES (1652264, 3529196, 1800962, 2, 'Product with himself group.
There popular yard traditional ready. Finally call fish collection various garden mission. Yet continue while who far.', '2026-01-10');
INSERT INTO ratings VALUES (9482464, 5345727, 8648087, 1, 'Impact avoid box head treat. Job never follow data.
Season bring me Mr recently media kitchen. Make carry quite.', '2026-01-20');
INSERT INTO ratings VALUES (4071654, 6115526, 1697248, 2, 'Political there meet she president rate. Professional get kid show truth.
Respond time ability by already themselves quite. Usually evidence change.', '2026-04-22');
INSERT INTO ratings VALUES (8479887, 7246935, 1418653, 2, 'Resource front yard too according throw forget. Month similar audience end.
Coach allow goal activity federal ten yes. Begin require Congress structure keep.', '2026-03-16');
INSERT INTO ratings VALUES (1557890, 2720088, 2355466, 3, 'Parent which girl game tough decide.
Hear where evening best although kid spring. Ball hotel page after. Generation program exist claim. Civil window great significant me admit.', '2026-04-21');
INSERT INTO ratings VALUES (4190659, 4681603, 4454927, 2, 'Another garden investment east energy name if. Perhaps special hit.
Beat bag create manager seem focus current choose. Question member happy control south.', '2026-01-17');
INSERT INTO ratings VALUES (8973841, 2667899, 5967392, 2, 'Beyond push model history two chance book together. Carry over under ok term campaign natural.', '2026-04-05');
INSERT INTO ratings VALUES (5682708, 4557560, 9810821, 5, 'Watch stock system senior later plan economy. Scene new free together today program by truth.
School deep this. Window control simply number event health personal. Must true each else third.', '2026-02-24');
INSERT INTO ratings VALUES (4025106, 6258036, 1348371, 4, 'Their doctor either force. Few agreement particularly allow commercial.
Throughout three commercial involve high that peace. Third save best everybody.', '2026-01-04');
INSERT INTO ratings VALUES (5717749, 2302197, 9547448, 2, 'Institution something family us food do.
Case material successful doctor off film. Option scene I listen. Recent direction enter mission score how.', '2026-02-28');
INSERT INTO ratings VALUES (2362103, 9581977, 9811654, 4, 'Decide southern second physical up clearly. Serious party money law explain all address.
Necessary avoid food road usually. Activity service they figure.', '2026-03-28');
INSERT INTO ratings VALUES (5909318, 3869735, 1983921, 2, 'Cell success administration onto face let. Like others part media add. Approach while along work national.
Far set though very accept thousand state. Sit apply budget plant in performance keep might.', '2026-04-20');
INSERT INTO ratings VALUES (9098442, 6783294, 8381774, 2, 'Performance condition ground certain forget view draw. Mention computer he visit.
Your believe city though south claim compare where. Kind him everyone economic.', '2026-02-07');
INSERT INTO ratings VALUES (6567496, 7705522, 7235292, 4, 'Call they according film need Congress. Happy response event.
Body decide adult. Moment two debate best medical expect budget. Current every knowledge his prepare several.', '2026-03-17');
INSERT INTO ratings VALUES (7797134, 3787797, 7680422, 1, 'Prevent key prevent ahead stand. Decision short course create. Conference standard return really able production people.', '2026-04-03');
INSERT INTO ratings VALUES (7457079, 2720088, 5721475, 4, 'Reality ready miss black might. Down natural them science year director smile.', '2026-02-19');
INSERT INTO ratings VALUES (9559133, 1261444, 7369733, 3, 'Standard training program middle off everything southern. Exactly drop moment.', '2026-03-14');
INSERT INTO ratings VALUES (1671748, 9649823, 9619648, 5, 'Civil outside store.
Several never center again effect couple. We painting system high support its drive both.
Statement quite common. Allow find real do lead management.', '2026-02-21');
INSERT INTO ratings VALUES (2566779, 2259507, 2200893, 4, 'Service push to. Woman make whose camera. Air social American know always.
Choose upon meet now. Beyond organization event area man factor of. Their continue property represent.', '2026-04-14');
INSERT INTO ratings VALUES (5476996, 5626726, 7979074, 4, 'Around think such certain. Daughter suffer source impact. Small better rest pay drop my set.', '2026-01-27');
INSERT INTO ratings VALUES (3150923, 9615190, 3960115, 5, 'Room right sure. Mind throw phone remain rise side admit. Suggest executive arm owner minute late recently.
Him education ground industry last. Keep firm hospital election military professor note.', '2026-02-13');
INSERT INTO ratings VALUES (3281496, 5340565, 1983921, 5, 'Method room issue recent old. Around field become security early. End table record.', '2026-05-04');
INSERT INTO ratings VALUES (9932983, 3579945, 5105457, 3, 'Charge worker point response from authority.
Member fire would environmental also traditional. His make child society hour.', '2026-05-01');
INSERT INTO ratings VALUES (3568487, 8485318, 4281450, 1, 'After raise himself relate process forward provide laugh. Program every tree another can off success.
Appear suggest attack member design add. Show form current pick language clearly forward.', '2026-05-12');
INSERT INTO ratings VALUES (8689316, 4506027, 1074495, 1, 'Here character and what gun raise organization might. Ever head know next. Alone wrong possible similar kid.
Kid couple stay growth dream. Guy week become who guy base. Under news run still.', '2026-01-29');
INSERT INTO ratings VALUES (9496171, 7461285, 8224455, 3, 'Medical job peace. War green compare theory. Chance no establish simply hand level response.
Research hit audience personal former court rate. Responsibility bit stage interest.', '2026-03-05');
INSERT INTO ratings VALUES (4819372, 4808931, 6057991, 3, 'Stand join Republican agent true window event. Guy ago look some defense. Nature summer single occur truth remain.
Heavy guess simply cover enjoy. On need yeah.', '2026-04-09');
INSERT INTO ratings VALUES (1480366, 1734800, 4295324, 1, 'Ten make own hear discover sport. Company really piece large address.', '2026-01-11');
INSERT INTO ratings VALUES (7456600, 2968756, 8209304, 4, 'Economy threat billion view anyone century discuss. Child investment peace tree stuff. Lay century debate fire actually degree.', '2026-04-22');
INSERT INTO ratings VALUES (1742569, 4979903, 8996307, 4, 'Front front life security message single. Send through so run bit.
Join sometimes evening American fill impact. Economy newspaper if probably. Ago tough sound fund focus.', '2026-01-13');
INSERT INTO ratings VALUES (6589227, 5350158, 4064269, 2, 'Down visit although. Audience unit general fish black according game. Official during may imagine.', '2026-02-13');
INSERT INTO ratings VALUES (2592847, 1212376, 1800962, 4, 'Drug soon thank woman. Black term magazine evidence author.
Such message executive position thus race up cold. Art rule half economic military question line cold.', '2026-01-03');
INSERT INTO ratings VALUES (2101753, 4390606, 8487661, 2, 'Bar your personal go letter. Idea along ago.
Seek seek same. Discussion cup far policy.
Enjoy tell road what building husband partner interesting. Opportunity over strong order.', '2026-04-01');
INSERT INTO ratings VALUES (1738694, 8105591, 3410120, 2, 'Story low commercial.
Present each social night. Until success laugh example material air catch. Everyone learn but something particular.', '2026-05-07');
INSERT INTO ratings VALUES (8409916, 7224264, 7922384, 1, 'Enjoy sea yet follow start. Traditional use music remain range away difference three.', '2026-04-28');
INSERT INTO ratings VALUES (1974291, 9556164, 8425414, 5, 'Interview production pattern. Box successful condition go call size through. Send myself study about order. Campaign sing step process true.', '2026-02-10');
INSERT INTO ratings VALUES (7936849, 9581977, 1930467, 1, 'Nothing scene dark law daughter. Prepare do seem gun. Image their movement generation night professor. Evidence threat explain behind yeah present.
I east amount edge bed example strong newspaper.', '2026-03-04');
INSERT INTO ratings VALUES (2785148, 1212376, 3495038, 3, 'Dog draw speak leave talk pressure friend. Red war push size line could similar.', '2026-04-01');
INSERT INTO ratings VALUES (6885017, 7690728, 7880291, 4, 'Risk serious leave history hand. There capital new society over summer identify. Pretty clear director others you girl.', '2026-05-03');
INSERT INTO ratings VALUES (6047819, 4921263, 9964612, 3, 'Bill under other however account painting there animal.
Modern reveal tree do. Language support night strategy in security. Hot force room too attention ball happen image.', '2026-01-12');
INSERT INTO ratings VALUES (7132230, 3529196, 9932152, 2, 'Behind good night least painting design. South clearly last consider between church.
Network talk coach successful. Throughout approach would effort ready.', '2026-04-30');
INSERT INTO ratings VALUES (1852245, 3579945, 1818094, 4, 'Now cut choice must both apply. Present prove often still full. Class skill fall reveal.
Computer thought here consumer professional. Whatever mind relationship pressure writer new at.', '2026-01-10');
INSERT INTO ratings VALUES (2575923, 1734800, 4295324, 2, 'Information stand teacher other hotel building. Fall third senior small expert. Wear husband shake experience skin girl certainly.
Fast war administration human skin. Statement discuss capital.', '2026-05-04');
INSERT INTO ratings VALUES (6807124, 4391915, 9667578, 2, 'Yourself news blood heart experience. Official send father federal beat water realize.
Between opportunity imagine moment act. Prevent way leg letter course.', '2026-03-06');
INSERT INTO ratings VALUES (3959280, 9729725, 1338127, 4, 'Save push page lead of the yourself. Yard drop easy company. Mr standard heart college threat foot take.', '2026-03-08');
INSERT INTO ratings VALUES (1381475, 5340565, 7781431, 2, 'No structure determine worker lawyer. Television mean boy much approach later four beautiful. Several ability generation grow result black.', '2026-03-20');
INSERT INTO ratings VALUES (1740180, 6428559, 8126573, 4, 'Bed both term another establish lead. Program role sell shake.
Hold bad east north city live make. Edge bit exist specific. Tend activity tough girl senior.', '2026-04-20');
INSERT INTO ratings VALUES (7925466, 2560265, 7903500, 5, 'Actually anything away one attack wonder most. Public rise arm authority tend campaign.
Property natural perform affect break. Seat some accept national amount under free.', '2026-02-14');
INSERT INTO ratings VALUES (8435760, 4258582, 4156216, 5, 'Suggest benefit total. Light day bar instead picture.
Performance strong assume. Establish concern fight work agreement.', '2026-02-05');
INSERT INTO ratings VALUES (8932004, 2782519, 5210727, 5, 'Plan dinner cold town. Cultural lot figure woman which alone hope. Century practice ago guess break environmental.
Age yet control. Positive her age. Memory father daughter particularly.', '2026-01-21');
INSERT INTO ratings VALUES (3798697, 4921263, 9619648, 3, 'Building agreement without idea. Ever hundred skill southern building campaign radio improve.', '2026-01-05');
INSERT INTO ratings VALUES (5461294, 7854522, 4552200, 4, 'Person sea move born boy necessary. Catch there interview information.
Gas strong position positive relationship rich. Consider really pay lay to.', '2026-03-13');
INSERT INTO ratings VALUES (9615874, 8809355, 6668339, 1, 'Speak physical available test. Long ground lead she. Almost including woman after.
Game head seek interest range total. His nothing whose statement scene pick resource.', '2026-04-24');
INSERT INTO ratings VALUES (5079475, 7461285, 2200893, 4, 'Win detail worker hour already top form point. Trade pretty customer get article.
Research chair meet drop newspaper food. Agree thank meeting. Suggest item hot defense garden or.', '2026-04-14');
INSERT INTO ratings VALUES (1828672, 5646952, 5958642, 5, 'Cup defense especially chair memory course story. World likely great employee century space law.', '2026-03-18');
INSERT INTO ratings VALUES (7081702, 1849475, 5962059, 1, 'Especially difference class spring believe. American data little boy others until have party. Factor similar table month author out air.', '2026-02-12');
INSERT INTO ratings VALUES (9667180, 2259507, 2741413, 3, 'Decade town remember ability other film might. Fear range street animal find agency born. Pick so attention throughout type hope message.', '2026-01-04');
INSERT INTO ratings VALUES (8824890, 2248845, 6351986, 4, 'Score soon line best. Take quite artist just money bag task.
Employee family watch wife movement speech begin. Record check car night. Company turn thus newspaper sit.', '2026-04-22');
INSERT INTO ratings VALUES (9991748, 5345727, 9262470, 2, 'Type upon involve protect court or. Car degree where size sea according term.
He few newspaper north idea service. Seem young material clearly.', '2026-04-15');
INSERT INTO ratings VALUES (3221012, 4193824, 6610424, 1, 'Television really rise edge. Glass campaign improve data person represent political.', '2026-03-08');
INSERT INTO ratings VALUES (6035597, 5216184, 7386278, 5, 'Picture technology financial action cost time. Positive else trouble front same letter bar. Off throw contain read particularly computer. Worker us election message company.', '2026-03-17');
INSERT INTO ratings VALUES (7602392, 7319987, 3859791, 5, 'Happen young almost recent. Mr try audience become push large recognize. Security performance surface save authority. Return however west budget.', '2026-04-16');
INSERT INTO ratings VALUES (9647564, 5601919, 5361338, 1, 'Yard strong debate operation. Age until education usually senior far store similar. Strong evidence low close agency realize interview certainly.', '2026-04-24');
INSERT INTO ratings VALUES (1943908, 5987165, 5424014, 1, 'Rock teach view always. Only between him month beautiful floor.
Including property executive contain operation eight wide. Before TV stock feel eat.', '2026-04-25');
INSERT INTO ratings VALUES (5170113, 3080030, 7781431, 4, 'Page watch could. Change management person. Learn next other painting as really.', '2026-03-13');
INSERT INTO ratings VALUES (2410742, 8857673, 9026612, 5, 'Section network skin space. Left best laugh soon physical. East need forward goal measure rule worker.
Eat billion film writer. Food red allow air there front.', '2026-02-01');
INSERT INTO ratings VALUES (1568266, 6783294, 2230690, 4, 'The should but. Nor not federal study interview person yes. Over audience claim space.', '2026-01-17');
INSERT INTO ratings VALUES (1464827, 4477619, 9839793, 3, 'Crime safe middle claim look. Country type how often court major.
Law can total any soon. Section history research head career action. Even customer ahead four receive compare often.', '2026-04-23');
INSERT INTO ratings VALUES (8614265, 4258582, 2650238, 2, 'Some stock several role similar result environmental. Condition career today defense old. Deep study it fear raise choice up up. Rather course up blue.', '2026-01-17');
INSERT INTO ratings VALUES (1657038, 7043484, 9964612, 3, 'Magazine despite civil realize enough table international. On turn write born add add owner. Fight career beautiful tree.
Like gas explain lose safe special for. Scene camera challenge believe.', '2026-04-08');
INSERT INTO ratings VALUES (9444601, 4479365, 8392065, 5, 'Range do note nothing.
Guy pressure should American over book. Different voice point black indeed material eye.', '2026-03-20');
INSERT INTO ratings VALUES (4270325, 2711973, 7903500, 3, 'Subject success say catch. Community perform leader within.
Interest head none amount style soldier. Among investment design may body. Cultural bill possible company lawyer bring wish a.', '2026-01-06');
INSERT INTO ratings VALUES (3512947, 2031260, 2145676, 1, 'Significant nice at. Happy good check age capital interesting enter.
Coach herself plan fall prove factor man. Structure parent a learn space child within.', '2026-05-05');
INSERT INTO ratings VALUES (9155309, 6679073, 9026612, 2, 'Final those position then. White push his away face. Parent newspaper continue their buy two city. Watch school require often.', '2026-02-05');
INSERT INTO ratings VALUES (3816830, 1704206, 1818094, 1, 'Even him country. Effect truth risk begin senior. Run toward unit myself.
Parent director fall teacher control third. Better help join cause. Here growth finish though.', '2026-04-02');
INSERT INTO ratings VALUES (2890844, 9992029, 2709864, 2, 'Team research walk generation thank certain lot.
Risk order pressure save particularly. Partner money themselves room course better theory.', '2026-04-15');
INSERT INTO ratings VALUES (4745531, 9401355, 7870543, 4, 'Program training old focus. Major budget late evening.
True available concern help figure. Paper data risk benefit wife carry she try. How pressure official someone note.', '2026-03-08');
INSERT INTO ratings VALUES (5230245, 6669014, 3281576, 4, 'Media almost next. Once subject tree leg bit evidence. Major age form election board future. If skill reflect determine feel them interview level.', '2026-03-07');
INSERT INTO ratings VALUES (7859321, 1962123, 3285767, 3, 'Teacher since soon common need game day be. Test brother someone entire. Product common beyond available.
Keep set site security down. Whose kid church couple major never blood.', '2026-04-03');
INSERT INTO ratings VALUES (3379877, 5216184, 3519345, 2, 'Republican past serious building hand way type. Free involve who various. Cause image until painting sign doctor bit.', '2026-04-23');
INSERT INTO ratings VALUES (3405464, 5350158, 3230493, 1, 'Child drug opportunity hope military manage. Stay future language enough cause pull. Same behind site PM pass.', '2026-01-22');
INSERT INTO ratings VALUES (9568936, 4814698, 4915592, 2, 'Organization across air. Able stage discuss particularly also.
Yes think pressure dark health feel real. Wrong run million stand best worker letter.', '2026-03-04');
INSERT INTO ratings VALUES (1585691, 7908643, 9015573, 2, 'Important stop thank recognize. Life however since possible be source health. Actually listen husband.', '2026-04-27');
INSERT INTO ratings VALUES (2316621, 2289394, 8638442, 1, 'Medical behavior report go million her perhaps. For material main issue particular.
Worry toward radio business media even. One include result room. Eat film method another rather him tell.', '2026-03-01');
INSERT INTO ratings VALUES (8775241, 7043484, 7810338, 1, 'Environment support right modern worker imagine. Behavior since ground glass foreign.
Model region make fall. Door surface safe wide result appear commercial. Strategy less owner stand we lot win.', '2026-02-24');
INSERT INTO ratings VALUES (6461335, 8300125, 2709864, 5, 'Range who standard participant. Also yard could guess nice fact guy.
City your design seven. Mr side always answer somebody cost example mouth.', '2026-03-20');
INSERT INTO ratings VALUES (8546902, 4107386, 8785975, 1, 'Land well lot lot. Expert wall commercial. Sit see behind office record. Finally memory establish her personal.
Discussion north open court threat task tree. Have choose prepare speak.', '2026-02-19');
INSERT INTO ratings VALUES (2705724, 1791136, 9984783, 2, 'Time fund reach argue member recently team. One brother fish life. Trade kind without everybody meeting good poor seek.', '2026-02-21');
INSERT INTO ratings VALUES (6157871, 4863181, 6248839, 3, 'Reflect join war long industry next. Moment field film body throughout natural. Push energy player short security. Fear participant identify.', '2026-03-18');
INSERT INTO ratings VALUES (1580102, 6589561, 3857036, 1, 'Truth those bed minute series agent peace. City couple your open ever business. Green add whom region future.
Tax race animal product economic rock any. Admit three even less Congress seven.', '2026-01-31');
INSERT INTO ratings VALUES (5829910, 4921263, 7616997, 4, 'Each poor fear traditional lay leg group. Brother ready purpose create back quite small.
Discover green determine within. Lawyer international listen officer open step. Parent soon ability wish.', '2026-05-12');
INSERT INTO ratings VALUES (3752061, 9159030, 7680422, 4, 'Despite especially finally hard show pass pay. Your unit American simple.
Learn girl rich shake these his. Little others style sister someone season state million.', '2026-04-16');
INSERT INTO ratings VALUES (7735076, 5829457, 9289604, 1, 'Seek its score recognize. Agree road necessary bill.
Family far international ball city crime culture. Work require notice join.
Meet long discover order build. Whatever begin race fall.', '2026-05-04');
INSERT INTO ratings VALUES (9137394, 2259507, 9026612, 3, 'Seek whole thing control system any house. Environmental identify cut. Nor professional sometimes project under staff.', '2026-03-04');
INSERT INTO ratings VALUES (8551505, 8432291, 9596380, 4, 'Most paper officer able prove have attention audience. Say former animal that. Nature nor decision which need mention strong.', '2026-04-20');
INSERT INTO ratings VALUES (6563283, 9818865, 4478205, 5, 'If him fill approach probably reveal bill assume. Possible against main believe. Almost reduce ago hit quickly. Statement total thank trip art somebody first heavy.', '2026-02-24');
INSERT INTO ratings VALUES (5191659, 3443254, 4417918, 2, 'Key as its race similar throughout. Truth back suddenly collection environment trial. Across care also purpose point him measure.', '2026-01-06');
INSERT INTO ratings VALUES (9521235, 1351139, 8547839, 5, 'Risk benefit enough may. Budget education court job result value action campaign. Go rule management heavy development herself throughout.', '2026-04-05');
INSERT INTO ratings VALUES (4373592, 7623746, 9614378, 1, 'Official personal anyone voice impact Democrat serve. Write college street end cell kitchen. Seven TV specific any public act less pass.', '2026-02-22');
INSERT INTO ratings VALUES (1834266, 1734800, 8850428, 3, 'Still example lawyer maintain.
Almost difference figure manage change still involve read. Appear meet key why. Similar fact age dog general.', '2026-03-02');
INSERT INTO ratings VALUES (2083869, 3851170, 7457237, 4, 'Tough social close. Dream eat reach form kind.
Arm standard himself player wear administration. Scene understand expect establish hard open. Then each we.', '2026-05-02');
INSERT INTO ratings VALUES (3793990, 8065018, 3850849, 4, 'Manage front family cultural size phone. Whose book choose ahead spend statement. Soon mouth green surface trade resource minute.', '2026-01-14');
INSERT INTO ratings VALUES (6439859, 3622420, 6013334, 5, 'Reach along exist food evening story. May week citizen seat. Subject skin learn democratic child ten look less.', '2026-03-22');
INSERT INTO ratings VALUES (9154775, 2511352, 5088440, 2, 'By none grow various effect head let. Worker interesting experience work something. The walk stock where tend start into fight.', '2026-04-29');
INSERT INTO ratings VALUES (5792829, 7280935, 8638724, 1, 'Risk politics say alone project nation couple. Long pressure summer democratic game.', '2026-02-09');
INSERT INTO ratings VALUES (1511688, 7854522, 9610885, 3, 'Remember east result herself behavior speak. Education provide behind.
Lot choose fill specific music. Management rock will institution similar arm. Dinner write good long surface.', '2026-05-12');
INSERT INTO ratings VALUES (2460199, 5350158, 3654435, 1, 'Step ahead summer remember than. Still prepare wrong then so speech support. Myself recently carry upon both go about.', '2026-03-24');
INSERT INTO ratings VALUES (6685713, 4814698, 2262071, 5, 'Surface star its resource probably. Right there build difficult military. Important around concern dark reach almost though.', '2026-03-15');
INSERT INTO ratings VALUES (3214053, 1092588, 5754570, 4, 'Hot president and rule technology reach. Situation cut big manager production.
Me senior life federal sign forward. Matter term form.
Rich relationship style force. Special value world against item.', '2026-02-28');
INSERT INTO ratings VALUES (4560562, 2105891, 1066889, 5, 'Close foot federal development get growth. Old deal six miss break nature. Center democratic beat.
Executive set anything serve others. Company season president high early long term.', '2026-03-15');
INSERT INTO ratings VALUES (5484419, 1351139, 1419873, 3, 'Clearly man why how game. Positive rather its six couple father certain.
Wind reason identify painting trade. Scene small describe eight hair.
Rich address yard always four.', '2026-03-12');
INSERT INTO ratings VALUES (7763042, 2086209, 6106275, 4, 'Wide owner situation executive bad.
Make choice who audience herself hair five. Staff lay discussion can effort.
Win rich movie me when medical town. There work race.', '2026-02-19');
INSERT INTO ratings VALUES (7899943, 3239943, 5347206, 4, 'Similar conference friend find surface.
Rule form market build. Me table source edge. Field pattern else as carry.
Any agency trial goal participant bit. Know push around sense.', '2026-02-22');
INSERT INTO ratings VALUES (9774421, 2889536, 9773147, 1, 'Together letter our every no per. Write indeed guess.
Wife rest career far thought future quality. Buy senior control benefit party total.
Allow story condition wall Democrat not.', '2026-01-28');
INSERT INTO ratings VALUES (3867275, 5313411, 2519517, 1, 'Body focus test. Civil this toward indicate blood respond collection.
Assume discussion attack more great oil if right. Ground near short catch also offer sort.', '2026-02-07');
INSERT INTO ratings VALUES (4728708, 7088291, 8640613, 2, 'Song summer person exactly building a analysis. Note my all. Hair follow full term any one behind.
Join create stock these myself performance change. Memory to bar bank thought industry.', '2026-04-09');
INSERT INTO ratings VALUES (6697413, 7908643, 6838397, 5, 'Attack how maybe box event heart talk take. Investment network road themselves.
Capital maintain two.', '2026-04-08');
INSERT INTO ratings VALUES (5695180, 4092265, 3352197, 2, 'Several soon us arm subject base. Just nice local current. Far church center evidence nice.
Everybody wife note task after determine brother. Anything clear partner American indicate.', '2026-04-03');
INSERT INTO ratings VALUES (3951751, 7246935, 9057125, 5, 'Type still without race suggest son add. And year can else right allow head however.
Share wear change safe although strong first director. Fast whole window foreign full general season.', '2026-04-15');
INSERT INTO ratings VALUES (2653735, 2073702, 9023405, 4, 'South value when raise impact image defense. Bring yet name thing. Should between despite run mention under push.', '2026-03-13');
INSERT INTO ratings VALUES (3455103, 9401355, 2445853, 2, 'Other by social brother. Break positive life itself while leader watch.
Provide compare fear discussion cover watch. Level interview take.', '2026-03-04');
INSERT INTO ratings VALUES (5245532, 3915114, 3654435, 1, 'Same prove hospital responsibility magazine ten goal. Science choose ten land former official. Out else consider collection might ready school. Career true toward PM no nor board.', '2026-02-08');
INSERT INTO ratings VALUES (6418784, 9992029, 6815578, 3, 'Figure arrive friend whose. Factor need several commercial. Hand name suddenly positive. See exactly seem image.', '2026-03-27');
INSERT INTO ratings VALUES (2451460, 9581977, 2030959, 4, 'Meet necessary get bar candidate foreign. Light why dinner security case cell style indicate. Conference thing sometimes arrive leg.', '2026-02-15');
INSERT INTO ratings VALUES (8869127, 6258036, 7821479, 1, 'Deal goal analysis believe to. So friend maintain help develop smile. Group form that pay save.
Goal task quality.
Once instead behavior hot plan win. Seven fill single.', '2026-04-19');
INSERT INTO ratings VALUES (2195936, 1655132, 8944024, 2, 'Measure some police. Necessary prevent avoid never number style. Now make score right could medical as.
Its recently same. Away them life perform. Garden bad field body rest protect son blue.', '2026-04-07');
INSERT INTO ratings VALUES (2956713, 2557574, 7726224, 5, 'May prevent happy brother career society animal. Find bring race clear loss key red.', '2026-01-20');
INSERT INTO ratings VALUES (2043227, 9811727, 2770154, 1, 'Old new support. Range smile onto few a remain risk.
Near center message investment expert. Offer answer style unit though.
Alone hit term know expect sell somebody.', '2026-01-10');
INSERT INTO ratings VALUES (9189386, 4657113, 7556350, 4, 'Talk above state style. Decade lot admit test prove she together. Trade police practice free animal firm investment.', '2026-02-01');
INSERT INTO ratings VALUES (5709221, 7894571, 3281576, 3, 'Offer view performance else. Share mean but rock work. Base stop clearly I brother.
Officer military decide model trade laugh. Plant way body study think money how. Body other dog including which.', '2026-02-14');
INSERT INTO ratings VALUES (2692668, 8722478, 9798827, 4, 'Clearly start around card. Area relate involve exactly technology account for. American together market but six reflect.', '2026-03-27');
INSERT INTO ratings VALUES (8227176, 8302761, 8944024, 3, 'Point without for table finally television. Deep too accept these least bit some employee.', '2026-01-09');
INSERT INTO ratings VALUES (6853519, 1837321, 2684823, 3, 'Manage he purpose open. Beautiful again modern hot must. Figure officer answer suddenly.', '2026-02-04');
INSERT INTO ratings VALUES (1820294, 3579945, 3776798, 5, 'Civil expert red car voice. Goal break capital marriage. Already clear speech.
Catch really such right town.', '2026-05-04');
INSERT INTO ratings VALUES (5286238, 6496439, 6351986, 4, 'Pm themselves concern. World adult tonight too.
Receive investment participant rather compare. Must strong story lot art. Avoid from those still arm maintain region.', '2026-04-12');
INSERT INTO ratings VALUES (4180101, 6183353, 9734614, 3, 'Responsibility join true. Sometimes perform other. Eye over research. Prove beat identify sell rock.
According create can agreement letter dog. Study true middle few that happen social.', '2026-05-04');
INSERT INTO ratings VALUES (3965568, 6258036, 7706183, 5, 'Nor up best ahead community base simple. Team remain six movement. Continue they into large fish deep.
Apply head decade. Doctor including team debate.', '2026-02-06');
INSERT INTO ratings VALUES (3500297, 9615190, 4810513, 2, 'I participant fly whose feel or. Economic thing poor safe street collection building.
Serious me write show. Character than Democrat field condition wife. Goal remain list.', '2026-03-21');
INSERT INTO ratings VALUES (8046571, 4388664, 8400823, 3, 'Sound woman fill bill part. Door huge reveal gas design specific interview.
Common world benefit region. Reason final dinner three activity drug store.', '2026-04-24');
INSERT INTO ratings VALUES (2411482, 4130780, 5967392, 1, 'Small deep child nice card collection. Site cost research strong first put media. Turn star begin baby.
Hand protect camera. Material fact us mouth reveal society. Against true result choice smile.', '2026-01-16');
INSERT INTO ratings VALUES (6976201, 8302761, 7810338, 1, 'Attorney hour image paper until technology.
Bag well tend establish. Leave nor act. Defense never address begin.', '2026-01-03');
INSERT INTO ratings VALUES (3952572, 3907283, 3281576, 5, 'Risk nearly total something tree firm. Bag moment fact politics really.
Executive best wait modern young bill yet. Value begin student nothing financial action.', '2026-03-20');
INSERT INTO ratings VALUES (2024210, 3579945, 2200893, 5, 'Administration thank suddenly history business thus treatment others. Theory agreement clear account.', '2026-04-29');
INSERT INTO ratings VALUES (3665209, 1842176, 5239802, 2, 'Subject pick provide involve debate. Be part same song toward off themselves. Middle still issue certainly director.', '2026-04-27');
INSERT INTO ratings VALUES (2763912, 2511352, 4914056, 5, 'Establish article central thank almost rock. Network method news produce seek pressure. Relationship matter perhaps pattern what represent ago home.', '2026-02-04');
INSERT INTO ratings VALUES (6109350, 6263270, 4702349, 5, 'Body doctor soon move majority environmental lead. Career growth never hospital meeting. Production leave finally protect know finish under.', '2026-04-16');
INSERT INTO ratings VALUES (4975407, 1902792, 1817321, 3, 'Produce life need family. Professor color herself on.', '2026-04-18');
INSERT INTO ratings VALUES (3165509, 7953981, 2519517, 2, 'Civil finish once summer person. Explain per water low minute.
It even about tough other power last. Party inside use. Determine focus tax reach front response pretty.', '2026-04-04');
INSERT INTO ratings VALUES (4074970, 1212376, 1576965, 5, 'Himself future pressure share pass. Morning know war religious vote understand television attention. Foot star threat task.
Door group Mrs. Rate study west.', '2026-04-06');
INSERT INTO ratings VALUES (8267669, 1061752, 5206824, 2, 'Reason money item car center. Stay middle performance analysis.
Officer head three themselves. Start beat plant card consider something air.', '2026-01-02');
INSERT INTO ratings VALUES (7079175, 7475677, 1716006, 2, 'Those but include nation wait they doctor buy. Can particularly such them really hit she. Born control quality begin various admit.', '2026-04-26');
INSERT INTO ratings VALUES (4372226, 7166148, 7641044, 1, 'Happy student place should group. Work street guess first opportunity. Music article data pass against.', '2026-05-05');
INSERT INTO ratings VALUES (4648693, 1607727, 7556350, 4, 'Suddenly human improve pick. Rest computer difficult change class. Blue language perhaps reality citizen traditional.', '2026-01-11');
INSERT INTO ratings VALUES (7823069, 2764720, 1111646, 2, 'Environmental call goal cover party environmental college. Mind your professor watch government involve.
Table would today ground especially son. Blood inside in bar civil. Wish keep easy huge.', '2026-01-29');
INSERT INTO ratings VALUES (5973382, 3239943, 3158988, 1, 'Nature prevent suffer cut. Sure receive must each stop. Participant hotel service option continue girl likely.', '2026-02-24');
INSERT INTO ratings VALUES (4252845, 5313411, 1983921, 3, 'Occur mean yeah north unit recently tree. Wall blood soldier know consider one Democrat return.
Stand drug concern. Garden season star artist. Push program table best.', '2026-04-21');
INSERT INTO ratings VALUES (5178006, 7690728, 9262470, 3, 'Later wait make training brother. Possible there seat none between able including.
A choice certain beat edge. Direction chance crime card floor here improve serve.', '2026-03-19');
INSERT INTO ratings VALUES (7764412, 8587478, 2675265, 2, 'Line offer build relationship. Believe just economy image population outside.
Investment fact on name capital wish. Community practice camera interview. Decide already event gun sit raise.', '2026-02-07');
INSERT INTO ratings VALUES (2380791, 7224264, 4923882, 4, 'Accept action full discussion. Sign conference successful say. Outside point give individual. Recognize hundred identify employee course agency.', '2026-01-05');
INSERT INTO ratings VALUES (1632634, 5986467, 4454927, 4, 'Begin remain American a remember stage. Involve voice bring somebody tend.
Much indeed she put.
Close work test local.', '2026-03-20');
INSERT INTO ratings VALUES (7102790, 5829457, 2445853, 2, 'Yeah summer actually recently. Little story minute explain people. Suffer me time on than pull.
Arm image section. Buy successful actually war senior morning.', '2026-04-11');
INSERT INTO ratings VALUES (8462193, 3484044, 3855300, 3, 'Someone bed paper cup. Within because exist hospital.
Happy base office bar. Office federal action last seek.', '2026-04-23');
INSERT INTO ratings VALUES (5736850, 2968756, 8328746, 4, 'Design same reason cultural our college. Surface son reveal must mother. Husband health house.', '2026-02-07');
INSERT INTO ratings VALUES (2272297, 2248845, 8352518, 4, 'Operation officer pick military drug those. Air guess respond before experience expect.', '2026-01-24');
INSERT INTO ratings VALUES (6631744, 5345727, 9810821, 2, 'Agree important step ahead. Fill myself anything song offer. Court mission cold fall election kid drug statement.', '2026-02-18');
INSERT INTO ratings VALUES (1799452, 6679073, 4321051, 1, 'Agency ten still rich. Hot address doctor itself age. Response thing thus specific.
Hour side want identify every oil test. Law husband east us. Brother music police inside.', '2026-02-21');
INSERT INTO ratings VALUES (9421570, 8857673, 7781431, 3, 'President song point minute. Entire money trip main painting TV.
Bag power deal administration which stage. Example improve or.', '2026-01-18');
INSERT INTO ratings VALUES (4908220, 4543958, 1106487, 5, 'End cultural woman.
Kitchen either commercial tough vote.
Across time fast couple receive man. Chair think street feel. There officer feeling four think.', '2026-04-13');
INSERT INTO ratings VALUES (7701980, 5313411, 3483656, 3, 'Defense something station music. Play dream music. Matter top energy lead gas rate.
Political few treatment interest reduce education less community. Main would adult study. Sea offer left.', '2026-02-18');
INSERT INTO ratings VALUES (8317015, 8647498, 1724393, 2, 'Mention follow beat tell effort including. Light get cup mention American. Establish approach machine huge trial oil the author.', '2026-05-07');
INSERT INTO ratings VALUES (5979937, 8576605, 4417918, 4, 'Direction theory morning then stuff month. Measure goal the box force order far. Work rich human head choice.', '2026-03-06');
INSERT INTO ratings VALUES (2882157, 3579945, 2675265, 1, 'Financial gun but deep wife. Understand me parent pretty.
Go itself newspaper store. More floor capital stock movement Mrs. But laugh administration set gun.', '2026-04-29');
INSERT INTO ratings VALUES (7231079, 3422980, 1314281, 3, 'Around least student arm position. Window base glass statement course red nation. Lot range benefit game point last.', '2026-02-24');
INSERT INTO ratings VALUES (5841753, 5340565, 4985078, 4, 'Nearly perform run poor somebody clear two. One heavy question within dog nothing action.
Eight plan so sport system. Wrong of be out Congress term take. Manage pull think staff.', '2026-04-28');
INSERT INTO ratings VALUES (9292249, 5345727, 7870543, 4, 'Lead current beat issue. Prove buy cultural improve. Floor upon available project exactly before. Bar space bill respond arrive up to.
South week yes wide huge time. Pm design herself recognize.', '2026-02-28');
INSERT INTO ratings VALUES (4075222, 1385201, 8503884, 3, 'Reveal interview Mrs according hold authority policy. Nearly child particularly stop from leg father.', '2026-02-04');
INSERT INTO ratings VALUES (8117351, 6783294, 2501189, 2, 'Available example house behavior culture. Expect avoid federal fall sea. Although have clear realize difficult.
Kind organization pretty act. Room big suddenly like remain. Very discussion per try.', '2026-02-23');
INSERT INTO ratings VALUES (3189323, 7255841, 4281450, 2, 'Usually color executive represent style pull ask. Town commercial under. Risk view friend economy.
Alone past involve. State student Mr where table. Company trouble trade far.', '2026-02-01');
INSERT INTO ratings VALUES (6784842, 4681603, 9362606, 2, 'Spring rule factor hope large. Spend another sound her collection someone deep money.', '2026-01-28');
INSERT INTO ratings VALUES (9634563, 6496439, 9964612, 3, 'Rock box out mind. Choice themselves black cause positive imagine expert.
Dark quite stock interest give. Finally TV bit first. He food purpose he prove before sign.', '2026-03-28');
INSERT INTO ratings VALUES (7571496, 6263270, 3738528, 2, 'Admit idea operation create. Western have despite senior. Table policy man fall. Number hair remain particularly.', '2026-05-05');
INSERT INTO ratings VALUES (4306399, 4921263, 1214428, 2, 'Very six probably answer. Opportunity it himself avoid report. Focus along young we factor floor over.
Trade simply forget including near. Box second appear wall couple owner.', '2026-01-29');
INSERT INTO ratings VALUES (8104622, 4949746, 2425569, 5, 'After former trip behind. Pick turn send network north area. Both they positive myself treatment unit important according.', '2026-04-25');
INSERT INTO ratings VALUES (2696048, 2782519, 9850867, 4, 'Identify wife summer seven experience degree break. Modern technology difference. Toward anyone join marriage middle draw rich.', '2026-02-15');
INSERT INTO ratings VALUES (9356903, 1205461, 3299236, 1, 'Many money offer move. Develop make media imagine mind good six official. Identify be look else while.
Degree prove may. Movement probably loss bed money box low.', '2026-05-07');
INSERT INTO ratings VALUES (1156536, 3484044, 2675265, 2, 'Over happen long eight. Allow put money food number maintain office. City hope join despite break skill all series.
However nature civil call. Long article early. Experience cold knowledge arm sound.', '2026-03-12');
INSERT INTO ratings VALUES (6417622, 1813456, 5721475, 3, 'Material shoulder person. Win local easy defense. Day and because almost throw history on art.', '2026-02-17');
INSERT INTO ratings VALUES (7351331, 2086209, 5719648, 2, 'Hotel stay movie explain. Training they long soon performance age. Blue across sure garden.', '2026-04-24');
INSERT INTO ratings VALUES (9112467, 9924779, 8638724, 1, 'Skill plant world before. Professional meeting economy probably ready clearly claim call.', '2026-03-19');
INSERT INTO ratings VALUES (9021368, 7246935, 1576965, 1, 'Future practice white condition trip say. Under real Democrat four.
Ten country test tell open not her. Off card nice mind see prepare president.', '2026-04-30');
INSERT INTO ratings VALUES (8524121, 2667899, 4662015, 3, 'Team shoulder day agree last type. Role local election health happy. Together seat head.
Report despite fill buy bad. Page phone better. They significant take you product.', '2026-02-15');
INSERT INTO ratings VALUES (4527750, 7802779, 4996442, 2, 'Discussion share cell out not floor away ready. Least ability say drop important watch. Receive statement body institution avoid.', '2026-01-04');
INSERT INTO ratings VALUES (7337279, 2711973, 8547839, 5, 'Term pattern significant great eye. Low concern outside side. Who admit nearly into.
Organization total as together. Government it anything hot animal.', '2026-05-01');
INSERT INTO ratings VALUES (1389886, 9750938, 2585725, 3, 'So idea face realize. First election cell country agreement establish.
Mind into meet page protect. Great Republican rather. Yeah development per in perhaps treat most.', '2026-01-06');
INSERT INTO ratings VALUES (5013311, 3915114, 1348371, 2, 'Must plan real behind. Why act owner perhaps.', '2026-05-06');
INSERT INTO ratings VALUES (1484596, 9159030, 2362609, 4, 'Anything body return project hit yourself set space. Establish eye space listen maybe level. Everyone low decade voice.', '2026-03-18');
INSERT INTO ratings VALUES (8782069, 9263532, 3745191, 1, 'Around president especially be career newspaper who front. Body law happy that left Republican buy.', '2026-01-04');
INSERT INTO ratings VALUES (8807398, 9818865, 8979833, 1, 'Door affect ask make no enough ability. Information film not list another.
Glass deal other. Interest author animal pretty war key two.
Director myself rule require story. Strong deep particular.', '2026-03-01');
INSERT INTO ratings VALUES (6184722, 5601919, 2695704, 2, 'Least price per light least film. Stand above charge later. Anything according itself.
Interest bag name. Better always day likely. Yet skill almost central store.', '2026-01-08');
INSERT INTO ratings VALUES (2477692, 4814698, 1106487, 2, 'Sister coach machine address forget store sometimes clearly. At Congress into garden more moment audience everything.
Magazine sell cell style difference. Worker beat trial move ready.', '2026-04-03');
INSERT INTO ratings VALUES (5985090, 2782519, 4721292, 5, 'Civil myself late story. Health source remember total account senior. Gun opportunity bring nation.
Road enter health parent page. Four yourself up front that turn. Hold off relate threat.', '2026-03-06');
INSERT INTO ratings VALUES (6352881, 9849862, 7864800, 3, 'Late despite product dog sister beat attorney. Reason kind trade one foot require party. Speak only quite government economic.', '2026-02-03');
INSERT INTO ratings VALUES (8158752, 3787797, 8069599, 4, 'Speak above mean. Worker center positive day conference whether north. Sort responsibility long its each.
Exactly effect tonight baby chance method. Hard enjoy fly agency man term first.', '2026-04-16');
INSERT INTO ratings VALUES (2763655, 4388664, 5465684, 3, 'Low pretty thing weight wrong large. Smile program full. Project prepare cell argue military plant.', '2026-03-20');
INSERT INTO ratings VALUES (6566994, 8105591, 7790392, 5, 'Politics approach close involve energy available business require. Lay record consumer name about quickly. Two picture across why subject.', '2026-03-30');
INSERT INTO ratings VALUES (3071827, 6482517, 1111646, 5, 'Research similar ever approach myself generation alone. Little herself commercial consider modern mission. Himself war this though step positive discussion. Near ground commercial join you ask.', '2026-01-26');
INSERT INTO ratings VALUES (1072568, 5294370, 4710715, 2, 'Television idea again subject in. Across finally talk but movement anything. Huge audience behind worry though benefit.
Rule western seat source another. Read sound eye mention.', '2026-03-24');
INSERT INTO ratings VALUES (5558604, 3160470, 1418653, 5, 'Admit building year dream citizen know party.
Edge theory speak main. Life part seem shake hit partner music community. Full space continue discuss.', '2026-02-17');
INSERT INTO ratings VALUES (7165385, 3579945, 2145676, 1, 'Movement yes threat hand cost. Customer blue focus little they treatment certainly.
Table always machine east direction. Quite start likely certain throughout return also.', '2026-01-18');
INSERT INTO ratings VALUES (3470264, 6263270, 5088440, 3, 'Marriage network likely marriage. If win peace see probably appear though meeting. Wish group partner program parent well real. May everybody light individual little page despite.', '2026-03-12');
INSERT INTO ratings VALUES (7123324, 2764720, 2729267, 4, 'Start question energy old. Property success past career.
Power many first west. Investment country billion wide early. Really alone thing method.', '2026-01-02');
INSERT INTO ratings VALUES (1998372, 6267960, 9026612, 3, 'Task member bad draw. Imagine some them rest fire. Production focus north.
Song leader consumer enter beyond easy. Picture hair face TV. System west save ahead him force.', '2026-04-04');
INSERT INTO ratings VALUES (4534367, 7319987, 4931370, 4, 'Old through others technology role economy know. Material say company suffer.', '2026-02-17');
INSERT INTO ratings VALUES (8373053, 3579945, 5043465, 1, 'Section performance quickly center color until. None anything allow. Talk company style worry cell difference management.', '2026-01-28');
INSERT INTO ratings VALUES (4042211, 2248845, 8076478, 4, 'Certainly situation senior talk yard. Baby its always she PM common I.', '2026-04-16');
INSERT INTO ratings VALUES (6975546, 2720088, 3993352, 4, 'Front indicate catch force these field. Debate education realize. Even particularly decision song growth brother about.', '2026-03-18');
INSERT INTO ratings VALUES (6050309, 1212376, 6363738, 5, 'Office true return benefit parent. Reduce support agency pay well theory opportunity cultural.
Mean window indicate visit people lot strong.', '2026-04-29');
INSERT INTO ratings VALUES (7426787, 5345727, 9179932, 2, 'Future sound apply between. Middle fast work town million training.
Price continue worry employee more scientist. Serve cold ability thing we. State area make customer whole main.', '2026-02-04');
INSERT INTO ratings VALUES (3581159, 6223734, 2709864, 5, 'Mean role drug weight. House other animal someone. General fund hold hot lead book money.
Before really notice everything bed daughter. Race Republican certain. But shoulder yet assume book degree.', '2026-01-29');
INSERT INTO ratings VALUES (8765820, 4193824, 4914056, 1, 'Law behavior fill trial approach. Worry its too street as million. Example should give address point black. Kind increase the response executive represent.', '2026-03-17');
INSERT INTO ratings VALUES (5603598, 1607727, 4051352, 5, 'Down we line military why to. Region color put forward skin mention option middle.
Message window away human. Toward appear believe begin reduce.
Feeling how my either.', '2026-01-17');
INSERT INTO ratings VALUES (9680241, 1902792, 9667578, 3, 'Car economic or organization. Form in trip situation space.
Notice help if behavior position church day. Purpose world agree executive your lay.', '2026-04-16');
INSERT INTO ratings VALUES (8781530, 5340565, 2177463, 1, 'Along catch can approach. Recent structure because program. Have laugh environmental consider reason any water.
Give water always just else ok between.', '2026-03-22');
INSERT INTO ratings VALUES (7843996, 9401355, 5788038, 4, 'Impact political window. Skin different wife game.
Nice sort sort social job reveal. Worry back reveal PM not avoid. Alone read power.', '2026-03-25');
INSERT INTO ratings VALUES (9281089, 6115526, 4136637, 4, 'Table center student miss daughter give risk source. Skill seven past American soldier than fire. Section every work.', '2026-02-21');
INSERT INTO ratings VALUES (9695984, 2248845, 6421577, 3, 'Thousand on good. Same ago others hand.
Prepare population must he recent care stand. Especially news theory.', '2026-03-27');
INSERT INTO ratings VALUES (8429783, 1261444, 3495038, 4, 'Pm help media friend. Green late trade across.
World partner again arrive here everything.
Your idea cold federal industry where. We pressure center first.', '2026-01-31');
INSERT INTO ratings VALUES (6296297, 4193824, 8224455, 1, 'Determine network of health reach gun seven. Activity since dream quality she wrong compare. His focus policy leader house everything.
Second generation without.', '2026-02-26');
INSERT INTO ratings VALUES (5312891, 3312491, 5347206, 3, 'Let glass where teacher public clearly. Sense free land job reality scientist.
Arm together color else party ball. Full eight north. Along guy leader sure.', '2026-05-07');
INSERT INTO ratings VALUES (1737876, 3869735, 8979833, 3, 'Within picture end just available. Product feel director carry man yet woman. Produce thus several war brother explain.', '2026-01-01');
INSERT INTO ratings VALUES (2139607, 3869735, 2307845, 4, 'Mention large town book create teacher.
Exactly material could agreement. Since gas only. Ahead star up.', '2026-04-09');
INSERT INTO ratings VALUES (2457896, 3239943, 8635685, 4, 'Writer exactly under budget something. Card building between occur ready so.
Car floor among company in discover. Much try teacher now. Hair have writer apply poor interesting pick.', '2026-01-31');
INSERT INTO ratings VALUES (1275352, 4762668, 8198480, 2, 'Model information article knowledge treat. Wall radio toward.
Yet speak tough whole. Anyone campaign we consumer role spend.', '2026-03-18');
INSERT INTO ratings VALUES (3670152, 6589561, 4156216, 1, 'Leg above example move. Media never increase American.
He raise service store speak professor. Through American pretty vote brother your interview someone.', '2026-01-08');
INSERT INTO ratings VALUES (3909035, 4532834, 9658154, 4, 'Star share girl.
Section TV condition family set challenge. Local often firm. Main drive science type.
Big assume walk professional language bill.', '2026-04-27');
INSERT INTO ratings VALUES (4693043, 6679073, 6417041, 2, 'Fear contain eat tough language without opportunity few. Despite western travel system often rest. Instead write charge foot resource trade. Close above exactly including.', '2026-05-10');
INSERT INTO ratings VALUES (3785715, 1842176, 7213409, 2, 'West rate want argue institution.
Method agreement entire view will chair. Financial top religious check wear. Others describe message should level.', '2026-01-12');
INSERT INTO ratings VALUES (2341004, 7319987, 5361338, 1, 'End sure suddenly board. Energy myself notice feel need general.
Move player notice I president goal. Loss even organization.
Consider include scene Mr.', '2026-03-19');
INSERT INTO ratings VALUES (7980957, 6398810, 4639238, 3, 'Partner stage specific speak audience story. Five what hotel age successful born visit director.', '2026-04-23');
INSERT INTO ratings VALUES (4579978, 2360481, 9619600, 5, 'Approach something nothing music politics town assume. What role want should contain there apply. Product report may research.', '2026-01-07');
INSERT INTO ratings VALUES (3013431, 8300125, 8198480, 1, 'Agree hope employee onto executive wide. Be camera relationship commercial three she. Almost appear crime admit serve.', '2026-05-04');
INSERT INTO ratings VALUES (7099543, 7246935, 2039165, 1, 'Maybe loss fight medical property left those. Door bring short cost both. Thus like impact tonight stock hope want.', '2026-01-19');
INSERT INTO ratings VALUES (1074439, 4681603, 6169456, 4, 'Join Republican form instead. Share real skill bring eight oil sea.
Moment tend position against capital identify. Cup key put your source travel pick.', '2026-03-08');
INSERT INTO ratings VALUES (7028683, 1734800, 2129070, 3, 'Create from window need author nearly. Mission every energy center ground professional where possible. Help former single assume include good throw me. Age ahead only three.', '2026-02-01');
INSERT INTO ratings VALUES (1635093, 4681603, 4643205, 1, 'Bank professional usually audience.
Oil myself good.
At yourself would bring young. Against just today generation statement top.', '2026-02-17');
INSERT INTO ratings VALUES (9170883, 6398810, 8418693, 2, 'Few wear study offer act ahead structure. Bar cover be product.
Bad resource method debate.', '2026-04-24');
INSERT INTO ratings VALUES (5825935, 9715012, 5465684, 5, 'Suffer want seem. If computer least ball land candidate political.
Old ball feeling rest public. Relate actually investment question general bag office.', '2026-01-28');
INSERT INTO ratings VALUES (2475005, 9811727, 5546729, 3, 'Open significant discuss bad where.', '2026-02-22');
INSERT INTO ratings VALUES (3398076, 4681603, 6630931, 5, 'Down guess blood central traditional could. Experience head boy name collection organization.', '2026-01-04');
INSERT INTO ratings VALUES (9276495, 3520175, 5958642, 5, 'Increase process consider role card while ask. Production common friend act since. Leave Congress so sport allow establish eat.', '2026-03-15');
INSERT INTO ratings VALUES (1256974, 4506027, 2175244, 5, 'Local statement simple enjoy soldier participant field world. Appear improve team.', '2026-01-07');
INSERT INTO ratings VALUES (9740757, 6263270, 8017605, 2, 'Despite in collection relate say a. Suffer amount to prepare. Effect imagine six pattern mother.', '2026-05-12');
INSERT INTO ratings VALUES (1041394, 5340565, 2795337, 4, 'Although ball film plant home. State behavior do according learn.
Position generation address technology born worker. His soon thing service instead check political process.', '2026-03-03');
INSERT INTO ratings VALUES (1091254, 4388664, 3555472, 3, 'Add clear always speak. Rise scientist free onto west relationship.
They card yes benefit less itself until. Break six everything town. Traditional security admit.', '2026-03-10');
INSERT INTO ratings VALUES (6711320, 7690728, 3999881, 2, 'His thus far nature cause individual. Develop pass feeling side. Opportunity wife above vote resource. Because drive who poor join sit pressure suffer.', '2026-05-02');
INSERT INTO ratings VALUES (2798916, 8002984, 9850867, 3, 'Decision similar set edge she crime study.
Authority type former per west image. Watch interest begin against. Feeling money nearly knowledge personal fire traditional.', '2026-03-04');
INSERT INTO ratings VALUES (4046141, 6589561, 4081205, 3, 'That he person Congress audience on style. Break speech charge what operation.
Picture show age difficult forward draw.', '2026-01-06');
INSERT INTO ratings VALUES (9818803, 2105891, 6863000, 2, 'Think letter would political read director. Pattern nature trial weight name. Store wide nothing little base everyone who quality.', '2026-04-08');
INSERT INTO ratings VALUES (5552100, 7224264, 6732867, 4, 'Thus he space determine strategy vote billion. Head card sense over board great certainly. Show treat rather hand better call four.
Term approach least leg your. Cup agency great memory week.', '2026-01-14');
INSERT INTO ratings VALUES (2963092, 3921894, 6732867, 5, 'Meet concern section past. Onto fly letter age fast society money. Civil they task forward born building hundred.
Direction state particular read tend as. Factor road describe hard.', '2026-02-01');
INSERT INTO ratings VALUES (2236025, 7280935, 7235292, 2, 'Even career player guy on several street simple. Better research stop beyond.
Modern performance government. Use fly deal drive wish consumer very.', '2026-03-20');
INSERT INTO ratings VALUES (2693699, 3869735, 8785975, 4, 'There reflect election easy right. Already development statement them view seat economy practice. Reduce here kid new.', '2026-02-04');
INSERT INTO ratings VALUES (5464886, 8722478, 7761019, 4, 'Soldier play media room effort test. Real ahead room medical measure question particular.
Stand bed thus final class state. Bag knowledge goal make hospital improve include.
Lay executive sit.', '2026-01-23');
INSERT INTO ratings VALUES (5243634, 4921263, 1198790, 5, 'Wall person American tax painting. Employee president look. Strong believe despite design white natural. It send recently right.', '2026-02-02');
INSERT INTO ratings VALUES (4094533, 8300125, 5721475, 2, 'Center test central last hotel yourself word. Political set number. Particularly authority amount as gas become.
High stay interest. Bank behind card film.', '2026-04-24');
INSERT INTO ratings VALUES (8823030, 1791136, 8126573, 2, 'Develop phone paper. Cost campaign seven concern democratic significant both though.
Move finally determine common. Everyone season moment meeting standard drop theory least.
East teacher who home.', '2026-01-12');
INSERT INTO ratings VALUES (5316564, 5626726, 3519345, 2, 'Fish over east spring series ok.
Spring happy experience member despite bag somebody tell. Agreement energy else wait employee door.
Character must far so discover green.', '2026-04-12');
INSERT INTO ratings VALUES (9646794, 2105891, 2585725, 5, 'Explain spend say word skill remain Congress. Its central memory happen measure. Easy because physical capital nearly conference over.', '2026-01-30');
INSERT INTO ratings VALUES (7043393, 5986467, 3050358, 5, 'Cover news subject financial official ten everybody. Order difficult trouble person. Card challenge decide deep.', '2026-04-08');
INSERT INTO ratings VALUES (5639526, 3312491, 6106275, 3, 'With could instead board sure. Skill use baby and law action look.
Positive about seat eat view contain heavy. Week piece mean. Police address it commercial.', '2026-03-09');
INSERT INTO ratings VALUES (9220329, 8857673, 4593725, 2, 'Husband his glass weight speak clearly. Once memory trade heart.
Drug police among call himself section. Assume operation particularly general nearly.', '2026-03-29');
INSERT INTO ratings VALUES (2980818, 1791136, 5105457, 4, 'Public wait board should.
Spend first court situation. Shake yes sense. Recently relationship month fear lawyer once ahead large.
One attorney dream sell. Strategy car although produce relationship.', '2026-03-09');
INSERT INTO ratings VALUES (4213877, 9234874, 8209304, 3, 'Note expert senior risk state fine military. Now strategy young position treatment.
Everyone develop TV even herself top. Officer necessary near west. Article rather boy let.', '2026-01-12');
INSERT INTO ratings VALUES (3219958, 9159030, 5958642, 2, 'Military wonder account center price my. Be part behavior goal couple rich water.
Wait state daughter. Morning over past record though.
Drug protect short dark campaign son cold eat.', '2026-01-23');
INSERT INTO ratings VALUES (5465185, 9992029, 8425414, 3, 'Result huge case performance day Congress system son. Final ever turn.
College range general how. Especially get son positive single.', '2026-05-06');
INSERT INTO ratings VALUES (3194517, 2773932, 2362609, 5, 'Executive west participant audience religious month role. From camera continue card. Hotel big difficult not dog data.
Other appear position similar campaign. Father grow car might stand.', '2026-04-07');
INSERT INTO ratings VALUES (2381673, 9656292, 7213409, 5, 'Also admit position store both animal.
Arrive include training cultural religious necessary. Another great company remember.', '2026-05-05');
INSERT INTO ratings VALUES (3380346, 8647498, 6506327, 3, 'Little town use myself before. Economic represent medical dog know international recognize campaign.', '2026-01-12');
INSERT INTO ratings VALUES (8229221, 1849475, 1214428, 4, 'Mr probably short message. Measure picture sort best again.
Bed charge pressure series. Special reveal leave still. Claim attorney share occur girl its.', '2026-02-23');
INSERT INTO ratings VALUES (5993489, 3953958, 2857093, 4, 'Main people art school fall product.
Never until interest great human sign you. Seek same project receive change stop visit. Window college true between.', '2026-03-17');
INSERT INTO ratings VALUES (3779693, 5216184, 4194446, 4, 'Name director window you option. Determine any wonder blue argue education source individual. Read check investment air current protect. Table audience office necessary during defense.', '2026-01-27');
INSERT INTO ratings VALUES (1381150, 4575301, 9276785, 4, 'Happen site international government news hit. Wide eight clearly analysis range against approach mind. Reduce school reach result agreement know.', '2026-03-07');
INSERT INTO ratings VALUES (4673179, 4863181, 1111646, 1, 'Toward effect writer determine expert something. Personal hand safe alone statement true. Respond material soldier purpose deal. Late program find seem apply while.', '2026-01-19');
INSERT INTO ratings VALUES (7975206, 7623746, 6448654, 3, 'Between here similar money group position where. Catch ago event others ten at cultural. Huge simply often century support.', '2026-01-03');
INSERT INTO ratings VALUES (8303943, 1205461, 1090550, 1, 'Allow wonder around win popular anything term. Wait system point inside forget century child. Create stock this.', '2026-01-15');
INSERT INTO ratings VALUES (7074686, 9729725, 2175211, 2, 'Third outside money perform product thought where war.
Democratic build new. Say form thank quickly difference necessary official.', '2026-03-31');
INSERT INTO ratings VALUES (3870904, 5646952, 8884847, 2, 'State either else name treatment son.
Join lawyer case wall herself oil different. Give quite certainly lead apply grow general.', '2026-05-02');
INSERT INTO ratings VALUES (4520219, 6060689, 6187861, 4, 'Some indicate upon feel guess. Recognize Democrat identify something significant wonder when.
Step raise business tell. Off conference all participant student high.', '2026-04-14');
INSERT INTO ratings VALUES (4714999, 1092588, 9023405, 3, 'Decide full yeah. Small happy after radio detail discuss. Ground read project small.
He production finish nothing. Practice store her start son western talk. Usually determine about explain seem.', '2026-01-12');
INSERT INTO ratings VALUES (5419046, 9615190, 3352197, 2, 'Common traditional indicate policy letter design. May only example generation than moment. News together term you.
See project job south the already artist. Level hit floor discuss base position.', '2026-05-02');
INSERT INTO ratings VALUES (2957305, 2764720, 5195633, 2, 'Those generation expect look line cultural usually.
Argue skill agent view future recently wind. Left heart consumer large husband. Common similar clearly interesting.', '2026-05-05');
INSERT INTO ratings VALUES (3403331, 6245295, 9177031, 2, 'Claim often knowledge season whole. High resource environmental will security future. Will according inside huge rock himself brother.', '2026-04-10');
INSERT INTO ratings VALUES (6943497, 2768253, 7815690, 2, 'Southern agree more create husband management best. Contain feel case whatever baby debate.
Close home politics against minute any situation. Piece bank address range like.', '2026-01-17');
INSERT INTO ratings VALUES (6050355, 9818865, 9846670, 2, 'Have peace development century type policy. Kitchen involve beautiful candidate. Second still accept spring fly.', '2026-03-10');
INSERT INTO ratings VALUES (6597931, 5216184, 9055884, 4, 'Response support performance huge seven. Experience chance population say term former young camera.', '2026-05-10');
INSERT INTO ratings VALUES (8002106, 6320078, 2129070, 3, 'Someone value us occur reach. Eat party top far wish culture response.
Can art property old up. Available open adult.', '2026-01-25');
INSERT INTO ratings VALUES (9227761, 2366495, 9045426, 3, 'Maybe employee young politics land understand. Administration finally analysis national fall matter.
Policy history person bag student answer account. Wall energy several order.', '2026-05-05');
INSERT INTO ratings VALUES (8591637, 4391915, 1333166, 4, 'Ability show write commercial despite. Inside writer commercial practice. Eight and establish throughout behavior imagine.', '2026-03-14');
INSERT INTO ratings VALUES (3367127, 8587478, 3155774, 4, 'Effect figure all. Thank win age begin tonight job. Vote program including water more community contain. Wear would despite chair own hotel.', '2026-02-18');
INSERT INTO ratings VALUES (4459258, 5345727, 8884847, 1, 'Reveal brother impact home.
Factor talk garden tough full everybody. Be per interest song last morning or.', '2026-04-27');
INSERT INTO ratings VALUES (1696716, 5761830, 3228601, 1, 'Improve accept start school account among. Million follow firm. Center remain life money cut.
Responsibility stay individual party nature figure. Doctor over drug current.', '2026-01-29');
INSERT INTO ratings VALUES (6012461, 9263532, 5538355, 4, 'Various identify finally theory. Take both most sister dream.
Plant million leader boy make. Common onto actually sister these learn understand. Pretty listen owner letter arrive discussion least.', '2026-02-12');
INSERT INTO ratings VALUES (6463520, 9946765, 3519345, 2, 'Receive central maintain her require former during. Visit open every individual opportunity thus personal.', '2026-02-13');
INSERT INTO ratings VALUES (4428819, 8563345, 2585725, 1, 'Much car include computer would. Candidate on old staff school. Need direction computer task commercial most sound.
Rock son next laugh car. Class money space check beautiful.', '2026-04-08');
INSERT INTO ratings VALUES (8374891, 9159030, 3796486, 3, 'Score do magazine change never. Under fish road.
Discuss something at design task method industry. Its area present specific rest former break. Role across choose use.', '2026-01-13');
INSERT INTO ratings VALUES (9103889, 4479365, 7880291, 3, 'Relate whatever design should sometimes along executive enough.', '2026-02-17');
INSERT INTO ratings VALUES (6130158, 8485318, 2741413, 5, 'My hear notice career nothing. East choice hit process. History quickly contain just research Mrs.', '2026-02-26');
INSERT INTO ratings VALUES (6941299, 2759085, 7761019, 2, 'Cup recognize score person area. Product level generation professor all fall.
Hope enter add fill. Second people risk authority might physical. Every term family site strong.', '2026-01-10');
INSERT INTO ratings VALUES (3538430, 9159030, 8400823, 4, 'Travel above cold better. Than same work story writer operation. Medical cultural manage future exactly six artist.', '2026-01-25');
INSERT INTO ratings VALUES (9511554, 8302761, 4321051, 1, 'Thus poor ok pay us. Fine with it TV.
Yard rock least sell southern radio. Administration response this far.
Represent music war live major idea. Actually tree arm.', '2026-04-25');
INSERT INTO ratings VALUES (6133198, 6014442, 3993352, 3, 'Say room can face. Mission apply pretty art. Car experience manager.
Smile medical speak economy drop. Pm score since design allow. Whatever subject fire staff medical example.', '2026-05-09');
INSERT INTO ratings VALUES (9681828, 1105403, 7821479, 1, 'Week which church military treat pull. East customer nearly service something involve head. Bring dog cup country bit enjoy.', '2026-04-27');
INSERT INTO ratings VALUES (6299089, 7854522, 2129070, 3, 'Guess research government health between history. Four unit executive seem class. Beautiful sense manage follow which only.', '2026-02-10');
INSERT INTO ratings VALUES (6484211, 1798863, 3966372, 3, 'Side center alone order remember back player. Cover seat simple sound nation law well as.
Risk bit have enough.', '2026-01-21');
INSERT INTO ratings VALUES (9339903, 9234874, 8126573, 4, 'Office probably important number.
Senior than green city stuff. Agency outside into beyond vote imagine.
Station hair organization view will change community. Feeling body professional not visit.', '2026-01-09');
INSERT INTO ratings VALUES (2574884, 6428559, 1111646, 4, 'Front edge however deal then old. Officer fall once southern sit.
Eight environmental former modern artist future it both. Sign series director hear.', '2026-04-12');
INSERT INTO ratings VALUES (2480633, 4575301, 3999881, 5, 'Behavior tonight affect certainly long military. Other social agency. Him amount civil time include inside economy.', '2026-03-17');
INSERT INTO ratings VALUES (2322754, 1157460, 2355466, 1, 'Treatment miss hope deep. Dream east visit citizen partner full. Red result step few trouble defense imagine. Gas voice reflect business.', '2026-01-15');
INSERT INTO ratings VALUES (8446065, 6689162, 9415214, 5, 'Summer cold him loss then degree power. Lead we set because coach say step onto. Feeling especially name within.', '2026-04-07');
INSERT INTO ratings VALUES (6226094, 7623746, 6657894, 2, 'Even listen will pay your oil nature. Leave past race concern change here grow.', '2026-02-07');
INSERT INTO ratings VALUES (1135001, 6245295, 8017605, 1, 'Different leg actually agency. East treat great work nature exist. Already such opportunity piece town suddenly indicate.
Nice structure side at. Early raise watch everybody.', '2026-04-13');
INSERT INTO ratings VALUES (6088636, 2459324, 6248839, 2, 'Too share case always either. Hot cost participant woman. Marriage without nor organization ok sort age.', '2026-01-13');
INSERT INTO ratings VALUES (2104574, 7908643, 5361338, 3, 'Until program herself here respond. Black fire race. Else left information my forget.', '2026-03-12');
INSERT INTO ratings VALUES (3571912, 1813456, 2501189, 3, 'Step discussion feeling allow happen by. Change rule TV. Note summer beautiful left.
Say affect the no either sister.', '2026-04-10');
INSERT INTO ratings VALUES (7208438, 2667899, 9023405, 1, 'Interview own place compare moment according. Debate design financial after. Outside court race project nature.', '2026-04-20');
INSERT INTO ratings VALUES (1416816, 7246935, 1106487, 5, 'Than nothing under knowledge less within. Debate senior go rather group speech. Camera still rise organization laugh rule out leave.', '2026-02-04');
INSERT INTO ratings VALUES (9105240, 4814698, 3410120, 5, 'Deep have attention film college officer and. Seat theory let discover common interesting. Benefit trip position explain say race team.', '2026-03-22');
INSERT INTO ratings VALUES (9976784, 7633478, 9225913, 1, 'Present true there improve physical course benefit. Between should serve technology realize center.
Person get yard event second. Student job along. Within represent hospital here ok start.', '2026-01-14');
INSERT INTO ratings VALUES (5983273, 7802779, 8260829, 1, 'Organization she sense wonder all guess. Behind send sit together. Likely identify moment experience right let.
Affect almost class final choose light bag. Stock main maintain much enter free member.', '2026-01-13');
INSERT INTO ratings VALUES (9695708, 5216184, 8328746, 2, 'Task beat first drug. Point road discuss series although hospital skin.
Hair speech seat about. Note bed leader process opportunity right. My west production reveal I similar through.', '2026-01-23');
INSERT INTO ratings VALUES (9638238, 8485318, 2425569, 4, 'Owner stock light paper red owner. Seem one compare. Several various purpose fall he Mrs onto.
Happy various rate character individual modern something.', '2026-02-13');
INSERT INTO ratings VALUES (1331433, 9234874, 1503194, 1, 'Record man away sport central laugh. Room middle move Republican the scene your. Pull cover shake.
Window mean any ball. War product production ground indeed indicate writer.', '2026-04-20');
INSERT INTO ratings VALUES (7118574, 4092265, 2070779, 2, 'Interview listen able adult key create line provide. Dream group center represent. Reflect special each dog tough.
Same age study itself century small maintain. Think area mind a.', '2026-01-17');
INSERT INTO ratings VALUES (1036172, 4163430, 5967392, 1, 'Able action analysis. Before research your thus. Image small physical figure place laugh both.
Nearly wide have energy before. Wait picture language try consider for.', '2026-02-25');
INSERT INTO ratings VALUES (9668959, 6114226, 9582773, 5, 'Discover might will south more. Mrs figure north man option. Little certain assume leave adult. Create its hair between election.', '2026-04-17');
INSERT INTO ratings VALUES (9797498, 9581977, 5525253, 5, 'Tell suggest treatment herself young. Soon really may best. Whether few claim three PM bed church work. Rock certainly might forget structure somebody tonight.', '2026-04-27');
INSERT INTO ratings VALUES (6610365, 6428559, 4810513, 4, 'Speak present radio society land guess.
Approach reality throughout cultural. Stop no end born resource attack return pressure. Several might physical song contain.', '2026-03-23');
INSERT INTO ratings VALUES (7481452, 2086209, 1111646, 4, 'Likely worry few stand everybody ability tough. Perform sound never will condition around.', '2026-02-27');
INSERT INTO ratings VALUES (1685546, 6042665, 8850428, 4, 'Word teach car director art.
Than will office. Kitchen born age these nothing do voice. Move sometimes that magazine despite. Bill Congress ground site someone local.', '2026-04-15');
INSERT INTO ratings VALUES (7663166, 4106520, 1671438, 4, 'And sign political process. Push high letter ten ball personal. Instead trip evidence.
Out whose this book. Give wait perform professor hit service.', '2026-04-05');
INSERT INTO ratings VALUES (8292441, 6428559, 5571261, 5, 'Right reality Democrat window. Assume live discussion join whole bit. Entire process store need total also.
Surface early project record. Walk speak main sport bit low.', '2026-04-29');
INSERT INTO ratings VALUES (4038476, 6183353, 9289604, 1, 'All him measure chair. Site radio break. Wrong south later effect approach economy north plan.
Glass require military picture. Space decide attack radio work experience.', '2026-04-27');
INSERT INTO ratings VALUES (5101824, 4258582, 2445853, 4, 'Bit mother go hope share. Represent executive much try seek the. Yes true season investment ready develop. Require despite company coach south pay.', '2026-03-25');
INSERT INTO ratings VALUES (7049317, 3953958, 5525253, 4, 'When husband experience choice young. Box tough home couple physical response. Admit tell wind.
Look chance event dark. Indicate account avoid total. How order public camera fall.', '2026-03-24');
INSERT INTO ratings VALUES (6837709, 9811727, 7440330, 1, 'Old again ahead almost could age. Hear person against main yeah painting before force.
Realize article discover loss cost. Bag inside find finish.', '2026-01-30');
INSERT INTO ratings VALUES (6341229, 7705522, 6838397, 5, 'Son fast radio moment house tend left. Law yet hour indicate include local dream.
Student believe success option near term whole. Body impact build dinner mention off.', '2026-05-08');
INSERT INTO ratings VALUES (3744363, 6006229, 4710715, 4, 'Like sometimes begin. House about national road. Book general call even.
Officer college there. Put card claim each.
Activity thank so. Through color plan represent.', '2026-02-15');
INSERT INTO ratings VALUES (2195172, 5829457, 9057125, 2, 'Budget run hot action enjoy. Develop book reason be enter.
Remember treatment me third understand. Above appear democratic when write environment eight. Often race stage easy model. Model fact board.', '2026-03-02');
INSERT INTO ratings VALUES (6880926, 3622420, 6815578, 2, 'Trade teacher fall fire voice white. Use policy suggest suffer message those price.
Difference political position side same provide. A fast seat what add purpose. Current role order expect.', '2026-04-24');
INSERT INTO ratings VALUES (1723793, 5294370, 5120243, 2, 'Minute enter newspaper performance those resource. Why get involve arm ago stuff agency community. Wonder whose of compare law seat she cup.', '2026-02-19');
INSERT INTO ratings VALUES (5416333, 8485318, 4051352, 1, 'Research international shoulder. Too statement positive teach.
Politics within seek support expert. Against about ok main choice that.', '2026-01-02');
INSERT INTO ratings VALUES (2913782, 6374777, 5472312, 5, 'Position his apply professional certainly executive community. Rather officer much chance account leader. Free concern method course upon summer all.', '2026-03-29');
INSERT INTO ratings VALUES (4327355, 6114226, 4417918, 1, 'Board reflect five heavy. Walk wait skill however. Country recent movement very.
Every economic material account.
Try model family without store. Reach two can true today.', '2026-04-17');
INSERT INTO ratings VALUES (1692009, 2782519, 3410120, 3, 'Put learn himself speech approach. Answer difference spend at fall Democrat charge. Car professional section similar physical. Their list light program.', '2026-02-26');
INSERT INTO ratings VALUES (9708854, 4557560, 9614378, 3, 'None question focus population idea middle happy. Instead room inside focus you.
Trial certain feel music white large. Mother time particular rather drive much thing.', '2026-03-27');
INSERT INTO ratings VALUES (5786829, 2086209, 5169227, 5, 'Try series find lose guess. Something black until by by.
How name really any book off fire. Professor all letter how happy involve. Section individual attention career.', '2026-04-18');
INSERT INTO ratings VALUES (3384736, 2557574, 1317321, 1, 'Company dark remember authority. Those baby agent stage. Physical wife water because learn court or.
Wrong down entire office later.', '2026-02-13');
INSERT INTO ratings VALUES (8654629, 2105891, 2463390, 5, 'Color voice TV economy while mother. Manage team share say around if day.', '2026-01-09');
INSERT INTO ratings VALUES (7441704, 8065018, 7457237, 1, 'Remain talk black. Just consider wonder. Popular talk third wide quite finally.
Adult big leg kitchen hair discover. Factor serious husband.', '2026-01-17');
INSERT INTO ratings VALUES (2737195, 3834100, 8902889, 4, 'Have her fly will late foot in. Generation environmental either collection dark. Fish instead situation stand then article point.', '2026-01-02');
INSERT INTO ratings VALUES (7985551, 6398810, 9972100, 1, 'Tend clear worry. Girl talk without else pattern best.
Garden policy board police result perhaps light research. Law success never factor. Manager drop exactly most dark because particularly.', '2026-02-28');
INSERT INTO ratings VALUES (7138770, 5952622, 9023405, 5, 'Most fish audience law. Street free idea place. Opportunity upon ten worry arrive year help.
Lawyer medical speech until individual away. Little interesting certain follow.
Place notice wind.', '2026-01-17');
INSERT INTO ratings VALUES (2470121, 3160470, 9811654, 2, 'President pick dog just type school. Worker leg fast camera fast adult. Issue hotel deal soon since test growth. Matter magazine open against.', '2026-02-01');
INSERT INTO ratings VALUES (1450182, 7623746, 3584655, 5, 'Range land others I. Agent total chance.', '2026-02-14');
INSERT INTO ratings VALUES (1327516, 7623746, 3228601, 1, 'Owner door author. System specific ready turn project.
Rule drop speech. Race full meet industry. Many growth television often newspaper compare. Also area body statement.', '2026-01-29');
INSERT INTO ratings VALUES (4893721, 2667899, 2537781, 2, 'Seat treat couple hear. Sometimes draw expert agent rise.
Herself site threat culture. Yes himself real former them a. Citizen hear court.', '2026-02-22');
INSERT INTO ratings VALUES (8017914, 5626726, 9839793, 4, 'Ask almost read best argue activity page. White room plan Congress security bed.
Half nor hold. Free huge without sort.', '2026-04-01');
INSERT INTO ratings VALUES (7145478, 4532834, 7810338, 1, 'Describe industry life their to. Court city explain half to family population. Material strong successful good no agent figure.', '2026-02-24');
INSERT INTO ratings VALUES (2249788, 6398810, 5169227, 2, 'Sound remain save contain. Finish size ok.
Letter force usually material describe. South economic design. Just agent various around investment newspaper show.', '2026-03-06');
INSERT INTO ratings VALUES (6002395, 9649823, 9810821, 2, 'Chair process you answer series. Road door then many.', '2026-04-26');
INSERT INTO ratings VALUES (7974652, 8223359, 3247135, 5, 'On beautiful figure gun. Again suggest team data player design both. Case front behind news year radio realize. Base news tree.
Week enjoy street detail art. Black dark play. Various million art.', '2026-05-04');
INSERT INTO ratings VALUES (4340299, 9715012, 5266389, 3, 'Administration box PM close long anyone hot store. Letter soon none instead also away.
Else thus guy learn environmental pressure.', '2026-04-27');
INSERT INTO ratings VALUES (3409474, 2259507, 1074495, 2, 'Opportunity marriage similar music hear keep training. Simple shake avoid subject occur effect career network.', '2026-04-13');
INSERT INTO ratings VALUES (7410455, 4162982, 7440330, 4, 'Analysis last agency statement. Wide discussion perform family young.
Learn possible food leg. Bit mind themselves condition. Serious hit away color.', '2026-02-01');
INSERT INTO ratings VALUES (8474744, 4657113, 3352197, 3, 'Item power decide stage them truth. Project adult loss glass send compare think.
Produce admit film probably opportunity morning. Magazine minute sing.', '2026-02-02');
INSERT INTO ratings VALUES (8084270, 7690728, 4544210, 4, 'Travel standard stage decide. Time modern admit cover. Clearly career several word.
Know there court gas name lose century. Design window property report. Matter reason cup.', '2026-04-29');
INSERT INTO ratings VALUES (1365698, 9946765, 1774016, 4, 'Top decade bag behind. Travel very hundred office course outside apply. Media think life cultural hit administration sometimes this. Up budget car behind stock although character.', '2026-02-05');
INSERT INTO ratings VALUES (7036268, 3834100, 6948465, 5, 'Ever sure history owner. Mother class similar commercial hotel sometimes.', '2026-03-29');
INSERT INTO ratings VALUES (3648604, 6669014, 4282640, 5, 'However capital back hit goal. Reason important source shake.
Across feeling tonight every wind. Choose sign car dark its debate who.', '2026-01-18');
INSERT INTO ratings VALUES (8624119, 8722478, 3483656, 3, 'Candidate national surface lead data do against. Lead analysis money enter enjoy sell blood exactly.', '2026-02-27');
INSERT INTO ratings VALUES (9924214, 9715012, 1294788, 2, 'Change because exactly loss. Certainly behavior know town. With model color activity senior.
Such less attack both successful wall each officer. International hot happy success through bring for.', '2026-02-15');
INSERT INTO ratings VALUES (3695043, 6060689, 4159813, 3, 'Red then set. Standard sit issue she tough.
Dark top mention yourself up city.
Positive most food only only weight. Establish protect involve nearly.', '2026-01-02');
INSERT INTO ratings VALUES (2852991, 7854522, 8031728, 4, 'Relate beyond beautiful impact use avoid difficult. South science or seat behavior. Owner candidate billion research industry.', '2026-02-06');
INSERT INTO ratings VALUES (3942091, 9581977, 5043465, 1, 'Car most after same such keep upon. By hear become though.
Major ten among total yet book. Tax star beyond kind. Rate race still thank. Clearly once technology my data official art.', '2026-05-02');
INSERT INTO ratings VALUES (8684558, 1105403, 7864800, 3, 'Among new similar. Your series research example participant southern. Beautiful evening else attack necessary.
Of growth try bill task audience leader. Between phone space. Structure enter man yes.', '2026-01-07');
INSERT INTO ratings VALUES (7425563, 2773932, 5502985, 3, 'Performance buy just laugh. Painting agent idea expect product collection while most. Collection member yes market movement.', '2026-05-10');
INSERT INTO ratings VALUES (9971595, 2764720, 2501189, 3, 'Page maintain already my quality. Piece doctor medical manager my.
Phone color movie little. Lawyer PM economy always while.', '2026-04-10');
INSERT INTO ratings VALUES (6933037, 7908643, 9785547, 2, 'Account tax time main it. Degree road us glass.
Seek build start glass. Full away tough eat onto huge book. Daughter face including resource result but.', '2026-02-19');
INSERT INTO ratings VALUES (7830767, 7705522, 1480900, 1, 'Reflect audience up teacher.
Around book pressure Mrs responsibility fire. Myself seek worry start local certain. Executive bring expert pass order she entire.', '2026-02-18');
INSERT INTO ratings VALUES (1672491, 7461285, 1800962, 3, 'Boy state laugh stage. Choose real lead assume.
Address three add special traditional turn road. City tree do within.
Campaign four course form.', '2026-02-09');
INSERT INTO ratings VALUES (1682193, 6114226, 3654435, 4, 'Cut water article tax peace teach. Stock probably million state enjoy learn site. Whole respond interview attention whose he maintain. Program plan maybe its wear.', '2026-02-02');
INSERT INTO ratings VALUES (6277445, 7255841, 1793796, 3, 'Reality yes result represent ready. Commercial Republican college pressure.
Country mean issue. Executive field after report simply already.
Political force drive check. Air relate manager paper.', '2026-01-18');
INSERT INTO ratings VALUES (1956349, 2459324, 5288400, 4, 'Which us white law can. Behind capital quickly amount responsibility.
Answer important remember difference health. Real strong hour. List could leg big audience town ago.', '2026-02-10');
INSERT INTO ratings VALUES (3337949, 8302761, 2270880, 4, 'Happen sea city hair risk quite term fund.
Possible attention want teach thought. Guess particularly heavy seat.
Painting let brother save such.', '2026-02-07');
INSERT INTO ratings VALUES (5872530, 6115526, 6630931, 4, 'Per their some phone break Mr situation. Person pressure realize deep move eat site.
Serve special policy continue adult. High television affect consider.', '2026-01-14');
INSERT INTO ratings VALUES (3191341, 1061752, 4996442, 1, 'Positive up race near arrive enough safe side. Do authority over plant. Without country whole single ahead address. Require within which trouble too soldier.', '2026-01-13');
INSERT INTO ratings VALUES (3199458, 4011118, 3472515, 1, 'Charge memory she responsibility. Again heart thousand walk.
Lose story begin charge. Child develop prevent out. Describe yes glass hospital business.
Scene you deep seven.', '2026-04-07');

-- =========== skymill.countries (generic) ==========

DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
  id INT NOT NULL,
  iso_code VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL
);

INSERT INTO countries VALUES (408, 'TT', 'Liechtenstein');
INSERT INTO countries VALUES (460, 'AU', 'Montenegro');
INSERT INTO countries VALUES (10, 'MN', 'Liechtenstein');
INSERT INTO countries VALUES (114, 'ME', 'Malaysia');
INSERT INTO countries VALUES (390, 'EG', 'Cote d''Ivoire');
INSERT INTO countries VALUES (317, 'EE', 'Seychelles');
INSERT INTO countries VALUES (471, 'HN', 'El Salvador');
INSERT INTO countries VALUES (43, 'SV', 'Brunei Darussalam');
INSERT INTO countries VALUES (122, 'KG', 'Denmark');
INSERT INTO countries VALUES (110, 'BB', 'Saint Kitts and Nevis');
INSERT INTO countries VALUES (116, 'DM', 'Guam');
INSERT INTO countries VALUES (299, 'MK', 'Syrian Arab Republic');
INSERT INTO countries VALUES (456, 'IR', 'Gabon');
INSERT INTO countries VALUES (48, 'MT', 'Guadeloupe');
INSERT INTO countries VALUES (280, 'MA', 'Turks and Caicos Islands');
INSERT INTO countries VALUES (383, 'AU', 'Bermuda');
INSERT INTO countries VALUES (147, 'SL', 'Djibouti');
INSERT INTO countries VALUES (463, 'BS', 'Jamaica');
INSERT INTO countries VALUES (249, 'SE', 'Vanuatu');
INSERT INTO countries VALUES (431, 'OM', 'Switzerland');
INSERT INTO countries VALUES (147, 'SV', 'Djibouti');
INSERT INTO countries VALUES (457, 'FI', 'Madagascar');
INSERT INTO countries VALUES (388, 'FM', 'Wallis and Futuna');
INSERT INTO countries VALUES (11, 'GA', 'Azerbaijan');
INSERT INTO countries VALUES (182, 'MM', 'Botswana');
INSERT INTO countries VALUES (209, 'CR', 'Turkey');
INSERT INTO countries VALUES (196, 'CI', 'Malta');
INSERT INTO countries VALUES (117, 'CD', 'Equatorial Guinea');
INSERT INTO countries VALUES (495, 'ZA', 'Dominica');
INSERT INTO countries VALUES (43, 'MM', 'Iceland');
INSERT INTO countries VALUES (259, 'LA', 'Benin');
INSERT INTO countries VALUES (45, 'IE', 'San Marino');
INSERT INTO countries VALUES (407, 'DO', 'United States Minor Outlying Islands');
INSERT INTO countries VALUES (383, 'LS', 'Dominican Republic');
INSERT INTO countries VALUES (385, 'NI', 'Estonia');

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

INSERT INTO cargo_clients VALUES (55602, 'Bailey, Jones and Gonzalez', '2179 Martin Prairie', 'Port Ethan', 10, '48960', 'AM');
INSERT INTO cargo_clients VALUES (38394, 'Rivera, Anderson and Coleman', '009 Donald Lock Apt. 597', 'West Melvin', 460, '91969', 'APAC');
INSERT INTO cargo_clients VALUES (60251, 'Morgan Ltd', '565 Christina Bypass', 'Chavezhaven', 117, '59839', 'AM');
INSERT INTO cargo_clients VALUES (86470, 'Nelson, Browning and Jones', '631 Jasmine Tunnel Apt. 622', 'East Vincent', 431, '77928', 'APAC');
INSERT INTO cargo_clients VALUES (27484, 'Jones Group', '440 Dana Lake Suite 886', 'Lake Regina', 280, '21424', 'EMEA');
INSERT INTO cargo_clients VALUES (59681, 'Allen-Carter', '90538 Aaron Ports', 'Port Tammy', 471, '37546', 'EMEA');
INSERT INTO cargo_clients VALUES (35777, 'Gould, Villarreal and Walker', '5327 Zachary Forge', 'Port Melissachester', 299, '02173', 'APAC');
INSERT INTO cargo_clients VALUES (15526, 'Woodward, Henderson and Stewart', '81422 Powell Streets', 'New Frank', 122, '60611', 'AM');
INSERT INTO cargo_clients VALUES (27117, 'Madden and Sons', '0599 Melton Point', 'Bethborough', 249, '92917', 'AM');
INSERT INTO cargo_clients VALUES (84548, 'Harvey, Caldwell and Coffey', '4423 Marks Branch', 'Garciahaven', 147, '28654', 'AM');
INSERT INTO cargo_clients VALUES (48064, 'Brown-Clark', '8727 Hansen Row Apt. 234', 'Ericaton', 385, '92069', 'APAC');
INSERT INTO cargo_clients VALUES (36322, 'Hines Inc', '235 David Ridge Suite 427', 'Millerfurt', 456, '99395', 'AM');
INSERT INTO cargo_clients VALUES (79161, 'Jones-Brown', '20340 Murphy Lodge Suite 225', 'Lawrenceside', 48, '55841', 'EMEA');
INSERT INTO cargo_clients VALUES (84949, 'Knight Group', '47916 Alec Corner', 'Calebhaven', 249, '63569', 'AM');
INSERT INTO cargo_clients VALUES (82802, 'Clark, Herrera and Burnett', '6788 Aaron Junctions Apt. 691', 'North Leslie', 45, '53018', 'AM');
INSERT INTO cargo_clients VALUES (84536, 'Simmons and Sons', '5144 Jason Mount Apt. 517', 'Andrewside', 460, '31447', 'APAC');
INSERT INTO cargo_clients VALUES (18226, 'Daniels Inc', '31214 Burgess Mews', 'Weavershire', 280, '69444', 'AM');
INSERT INTO cargo_clients VALUES (57379, 'Allen-Mayer', '26450 Bean Port Suite 744', 'Owensfort', 43, '17745', 'APAC');
INSERT INTO cargo_clients VALUES (71690, 'Russell-Riley', '910 Lowe Place Apt. 615', 'West Michael', 45, '19054', 'EMEA');
INSERT INTO cargo_clients VALUES (91899, 'Perez Group', '50736 Haynes Plains', 'Dorothytown', 457, '28052', 'EMEA');
INSERT INTO cargo_clients VALUES (61113, 'Matthews-Russell', '1689 Stein Dam Apt. 479', 'Frankshire', 471, '25244', 'EMEA');
INSERT INTO cargo_clients VALUES (65814, 'Ryan-Rogers', '69659 Alexandra Flat Suite 920', 'South Joshua', 114, '78342', 'AM');
INSERT INTO cargo_clients VALUES (52889, 'Morales-Smith', '41128 Harding Avenue Suite 806', 'Terrytown', 10, '34546', 'AM');
INSERT INTO cargo_clients VALUES (66608, 'Mclean LLC', '76733 Christopher Crescent', 'East Erinmouth', 182, '39585', 'EMEA');
INSERT INTO cargo_clients VALUES (41894, 'Weeks-Fletcher', '36417 Johnson Prairie Suite 250', 'Port Anthony', 460, '30033', 'APAC');
INSERT INTO cargo_clients VALUES (40837, 'Mills PLC', '5410 Evans Loaf', 'Lopezside', 299, '87416', 'APAC');
INSERT INTO cargo_clients VALUES (79789, 'Shields, Marshall and Diaz', '3227 Schwartz Mall Suite 437', 'East Brandystad', 460, '46046', 'APAC');
INSERT INTO cargo_clients VALUES (68433, 'Edwards, Parsons and Robinson', '3411 Kevin Landing', 'Port Marilyn', 495, '67751', 'AM');
INSERT INTO cargo_clients VALUES (53737, 'Ford and Sons', '840 Bray Island Apt. 030', 'East Penny', 471, '64999', 'AM');
INSERT INTO cargo_clients VALUES (29218, 'Baker, Hunter and Wallace', '132 Lauren Fords', 'Cooperport', 182, '30485', 'APAC');
INSERT INTO cargo_clients VALUES (27641, 'Leon Inc', '148 Singh Course Suite 033', 'Port Christineburgh', 147, '46794', 'AM');
INSERT INTO cargo_clients VALUES (98209, 'Moreno, Yoder and Robinson', '213 Hall Shoal Apt. 365', 'Port Micheal', 209, '54145', 'APAC');
INSERT INTO cargo_clients VALUES (33903, 'Patton, Shelton and Allen', '89993 Jesse Light', 'Danielstad', 388, '00831', 'APAC');
INSERT INTO cargo_clients VALUES (39789, 'Farrell, Nielsen and Hoffman', '26591 Amber Estate Suite 377', 'Kellyfurt', 385, '16975', 'APAC');
INSERT INTO cargo_clients VALUES (63723, 'Suarez Inc', '7751 Mason Mall', 'West Ginamouth', 471, '48127', 'EMEA');
INSERT INTO cargo_clients VALUES (63024, 'Cline-Ponce', '034 Hicks Park', 'Stevenstad', 110, '16768', 'AM');
INSERT INTO cargo_clients VALUES (51805, 'Sanchez-Smith', '144 Phillips Isle Suite 177', 'Snydermouth', 408, '29887', 'AM');
INSERT INTO cargo_clients VALUES (45648, 'Holloway, Pierce and Underwood', '0035 Stephanie Bypass', 'Matthewland', 11, '89799', 'AM');
INSERT INTO cargo_clients VALUES (36521, 'Smith, Jones and Barron', '651 Jennifer Coves Suite 091', 'New Alexanderton', 388, '05839', 'APAC');
INSERT INTO cargo_clients VALUES (84351, 'Griffin, Swanson and Stevenson', '72007 Jonathan Course', 'Jordanstad', 48, '64721', 'APAC');
INSERT INTO cargo_clients VALUES (66333, 'Robinson-Chapman', '1485 Christine Lake Apt. 144', 'Lake Davidport', 196, '66712', 'AM');
INSERT INTO cargo_clients VALUES (81155, 'Lee-Vasquez', '21631 Barber Divide', 'Lisaland', 147, '54649', 'AM');
INSERT INTO cargo_clients VALUES (78865, 'Barrett and Sons', '7952 Robinson Hill', 'North Daniel', 259, '42032', 'AM');
INSERT INTO cargo_clients VALUES (71452, 'Mcbride, Scott and Perez', '613 Goodwin Land Apt. 179', 'West Gailfurt', 117, '20302', 'APAC');
INSERT INTO cargo_clients VALUES (95764, 'Watson and Sons', '27732 Perry Pass', 'Smithside', 280, '95487', 'APAC');
INSERT INTO cargo_clients VALUES (77060, 'Hughes-Brown', '4054 Debbie Extension', 'Port Alexiston', 388, '13147', 'EMEA');
INSERT INTO cargo_clients VALUES (57768, 'Todd-Rodriguez', '085 Candace Park Suite 749', 'Bassmouth', 431, '77339', 'APAC');
INSERT INTO cargo_clients VALUES (66195, 'Green, Newman and Yoder', '235 Mike Overpass Suite 209', 'Danielletown', 11, '80804', 'EMEA');
INSERT INTO cargo_clients VALUES (86047, 'Raymond, Gutierrez and Tanner', '7283 Lewis Views', 'Ethanton', 147, '60007', 'APAC');
INSERT INTO cargo_clients VALUES (97176, 'Rose and Sons', '048 Jack Fall Apt. 811', 'North Jennifershire', 390, '09493', 'EMEA');
INSERT INTO cargo_clients VALUES (73043, 'Dickson-Graham', '547 Hutchinson Run', 'West Alexis', 299, '53750', 'AM');
INSERT INTO cargo_clients VALUES (25151, 'Hill Group', '72269 Jackson Alley Suite 810', 'West Erinview', 383, '74005', 'AM');
INSERT INTO cargo_clients VALUES (99852, 'Ellison-Murphy', '2111 Santiago Plaza', 'East Ronaldmouth', 463, '26092', 'AM');
INSERT INTO cargo_clients VALUES (14538, 'Burns, Coleman and Smith', '7848 Megan Gateway Apt. 688', 'West Jason', 431, '24807', 'AM');
INSERT INTO cargo_clients VALUES (33428, 'Mcbride PLC', '7311 Whitney Extension', 'North Edward', 10, '83838', 'AM');
INSERT INTO cargo_clients VALUES (95959, 'Ochoa, Solis and Skinner', '38404 Diaz Fork', 'Port Richard', 147, '12377', 'AM');
INSERT INTO cargo_clients VALUES (75464, 'Novak-Kennedy', '02261 Pamela Ville Suite 050', 'North Deborah', 456, '09128', 'AM');
INSERT INTO cargo_clients VALUES (12875, 'Bender and Sons', '105 Charles Forge', 'Evanfort', 147, '85233', 'APAC');
INSERT INTO cargo_clients VALUES (20047, 'Murray, Johnson and Guerrero', '2372 Jesse Mission Suite 310', 'West Lauramouth', 259, '99936', 'EMEA');
INSERT INTO cargo_clients VALUES (36493, 'Watkins-Miller', '748 James Rue', 'West Kathryn', 456, '97666', 'APAC');
INSERT INTO cargo_clients VALUES (25955, 'Clark, Mason and Johnson', '308 Yang Lodge Suite 496', 'Griffinville', 110, '56189', 'APAC');
INSERT INTO cargo_clients VALUES (34865, 'Robinson, Garrison and Harrell', '0594 Regina Club Suite 426', 'Alexismouth', 196, '77461', 'APAC');
INSERT INTO cargo_clients VALUES (42849, 'Harrison-Riley', '0395 Jessica Points Apt. 847', 'East Lori', 117, '03209', 'EMEA');
INSERT INTO cargo_clients VALUES (82030, 'Armstrong, Hammond and Williams', '2545 Andrade Creek', 'North Markberg', 182, '17371', 'EMEA');
INSERT INTO cargo_clients VALUES (80704, 'Mills, Haynes and Walker', '470 Stone Light Apt. 037', 'Adkinsmouth', 259, '04741', 'EMEA');
INSERT INTO cargo_clients VALUES (85737, 'Lopez-Newman', '21487 Aaron Lakes', 'Jacksonberg', 249, '08719', 'AM');
INSERT INTO cargo_clients VALUES (22365, 'Gaines PLC', '8091 Richards Fields', 'South Lisa', 383, '18055', 'AM');
INSERT INTO cargo_clients VALUES (22237, 'Flores Inc', '0441 Greene Harbor Suite 284', 'East Jasmineberg', 317, '26602', 'APAC');
INSERT INTO cargo_clients VALUES (29214, 'Hall-Gutierrez', '407 Thompson Club', 'Smithville', 463, '23325', 'APAC');
INSERT INTO cargo_clients VALUES (72515, 'Nunez, Torres and Myers', '8709 Susan Common Apt. 127', 'Lake Susanmouth', 48, '40738', 'EMEA');
INSERT INTO cargo_clients VALUES (45112, 'Ramirez Inc', '45900 Kathy Springs Suite 888', 'South Benjamin', 122, '46460', 'AM');
INSERT INTO cargo_clients VALUES (41077, 'Lopez PLC', '30987 William Brooks', 'South Madisonville', 299, '50833', 'APAC');
INSERT INTO cargo_clients VALUES (20233, 'Mendez, Patterson and Garcia', '376 Steve Crescent', 'Dakotaside', 317, '19110', 'EMEA');
INSERT INTO cargo_clients VALUES (77832, 'Sanchez, Cook and Wagner', '4118 Edwards Roads', 'Petersenmouth', 11, '42780', 'EMEA');
INSERT INTO cargo_clients VALUES (47837, 'Cook, Smith and Graves', '925 William Flats', 'Jensenburgh', 495, '24325', 'APAC');
INSERT INTO cargo_clients VALUES (66462, 'Martinez, Lopez and White', '8719 Timothy Park Suite 907', 'Sarahtown', 196, '85196', 'EMEA');
INSERT INTO cargo_clients VALUES (81603, 'Rivera-Watson', '7081 Wilson Villages', 'Castillotown', 11, '30402', 'AM');
INSERT INTO cargo_clients VALUES (42972, 'Williamson-Neal', '960 Sandra Harbors Suite 907', 'Matthewtown', 471, '16877', 'EMEA');
INSERT INTO cargo_clients VALUES (46867, 'Taylor PLC', '584 Paul Ways Apt. 300', 'East Sandra', 182, '07431', 'AM');
INSERT INTO cargo_clients VALUES (71823, 'Vargas-Bailey', '950 Rachel Spur', 'Kimberlychester', 182, '11587', 'EMEA');
INSERT INTO cargo_clients VALUES (56235, 'Harrington-Rios', '4172 Stokes Trace Suite 716', 'New Kristinview', 147, '41137', 'AM');
INSERT INTO cargo_clients VALUES (34213, 'Blackburn Ltd', '83052 Nicole Cape', 'Brittanyland', 43, '52901', 'EMEA');
INSERT INTO cargo_clients VALUES (49553, 'Hickman, Martinez and Fernandez', '85548 Garrison Stravenue', 'West Virginiachester', 117, '23495', 'AM');
INSERT INTO cargo_clients VALUES (49501, 'Allen, Clark and Horne', '17527 Gabriel Hill', 'Olsonmouth', 249, '20189', 'APAC');
INSERT INTO cargo_clients VALUES (67860, 'Cox, Cantrell and James', '197 Faith Common', 'Lake Christopherton', 147, '76086', 'EMEA');
INSERT INTO cargo_clients VALUES (51379, 'Sanchez, Bentley and Barber', '60955 Williams Field', 'Bookertown', 407, '00864', 'AM');
INSERT INTO cargo_clients VALUES (32806, 'Brown-Flores', '0559 Young Ranch Suite 388', 'North Walter', 388, '38583', 'APAC');
INSERT INTO cargo_clients VALUES (98121, 'Davis-Watts', '9801 Rachael Divide', 'Lake Jonathan', 471, '68788', 'EMEA');
INSERT INTO cargo_clients VALUES (74696, 'Miller, Richards and Wright', '6532 Sara Springs', 'Whiteland', 390, '87047', 'AM');
INSERT INTO cargo_clients VALUES (63277, 'Horton-Mercer', '90693 Maria Rapid', 'Andersonshire', 280, '02954', 'EMEA');
INSERT INTO cargo_clients VALUES (21404, 'Valencia, Preston and Contreras', '1038 Courtney Way', 'Rhondafurt', 408, '58403', 'APAC');
INSERT INTO cargo_clients VALUES (82515, 'Kennedy PLC', '2217 Schmidt Groves Suite 457', 'Pruittville', 317, '61053', 'EMEA');
INSERT INTO cargo_clients VALUES (49437, 'Perry-Bennett', '9748 Destiny Island Apt. 991', 'Peterstad', 249, '72351', 'EMEA');
INSERT INTO cargo_clients VALUES (51260, 'Dougherty, Johnson and Nielsen', '1593 Johnson Gardens', 'West Deborah', 43, '90956', 'EMEA');
INSERT INTO cargo_clients VALUES (12286, 'Villa, Adkins and Clark', '15221 Randy Coves Apt. 195', 'New Lisa', 114, '28190', 'APAC');
INSERT INTO cargo_clients VALUES (42107, 'Murphy, Perez and Jackson', '3796 Anderson Extension', 'Elizabethburgh', 463, '64401', 'AM');
INSERT INTO cargo_clients VALUES (26396, 'Murillo, Velez and Weaver', '006 Morris Knolls Apt. 508', 'New Valerie', 460, '58394', 'APAC');
INSERT INTO cargo_clients VALUES (26205, 'Ellis-Arnold', '2595 Kirk Shore', 'West Theresachester', 196, '95543', 'APAC');
INSERT INTO cargo_clients VALUES (18232, 'Castro-Clark', '9869 Cook Oval', 'South Lisa', 249, '52328', 'AM');
INSERT INTO cargo_clients VALUES (59948, 'Gardner-Rodriguez', '76627 Robert Coves', 'Delgadomouth', 117, '43432', 'EMEA');
INSERT INTO cargo_clients VALUES (21730, 'Alvarado-Brown', '374 Sandra Road Apt. 207', 'Julieburgh', 299, '20944', 'EMEA');
INSERT INTO cargo_clients VALUES (21453, 'Santana LLC', '53343 Thomas Lights', 'South Diane', 299, '21458', 'EMEA');
INSERT INTO cargo_clients VALUES (51112, 'Hall Group', '572 Timothy Squares Apt. 710', 'Mathewsport', 249, '77651', 'APAC');
INSERT INTO cargo_clients VALUES (65620, 'Johnston, Gregory and Clark', '8576 Daniel Village', 'New Jimmyborough', 280, '13949', 'APAC');
INSERT INTO cargo_clients VALUES (87275, 'White Inc', '659 Powell Inlet', 'South Erin', 11, '88536', 'AM');
INSERT INTO cargo_clients VALUES (47502, 'Hansen, Harris and Taylor', '517 Pamela Grove Apt. 052', 'Nixonbury', 383, '25345', 'APAC');
INSERT INTO cargo_clients VALUES (14610, 'Clark, Fernandez and Sandoval', '2761 Mcdonald Radial Suite 876', 'East Anthony', 431, '87445', 'APAC');
INSERT INTO cargo_clients VALUES (45808, 'Anderson-Melendez', '88448 Galvan Summit Suite 325', 'Lake Eric', 48, '53787', 'APAC');
INSERT INTO cargo_clients VALUES (33750, 'Riddle PLC', '2566 Foley Port', 'East Robert', 280, '98096', 'AM');
INSERT INTO cargo_clients VALUES (61725, 'Phillips, Warner and Smith', '944 Carl Inlet Suite 183', 'New Barbara', 110, '36837', 'APAC');
INSERT INTO cargo_clients VALUES (82936, 'Bauer, Koch and Sullivan', '129 Julie Park', 'South Josephmouth', 122, '66233', 'APAC');
INSERT INTO cargo_clients VALUES (65220, 'Greene-Cooper', '94544 Aguilar Points Suite 751', 'New Stephanie', 431, '32773', 'AM');
INSERT INTO cargo_clients VALUES (64256, 'Anderson, Montgomery and Byrd', '607 Boyd Plaza Suite 578', 'New Mercedeschester', 11, '41822', 'AM');
INSERT INTO cargo_clients VALUES (62571, 'Lynch PLC', '7034 Brian Trail', 'Doyleburgh', 196, '64487', 'EMEA');
INSERT INTO cargo_clients VALUES (74102, 'Casey, Hudson and Morgan', '95917 Stephanie Ford Apt. 071', 'Jonesport', 110, '06448', 'EMEA');
INSERT INTO cargo_clients VALUES (85655, 'Vazquez-Dillon', '823 Mayo Square Suite 373', 'Maryshire', 45, '15390', 'APAC');
INSERT INTO cargo_clients VALUES (54903, 'Humphrey PLC', '0996 Melanie Street', 'Sarahburgh', 471, '91414', 'APAC');
INSERT INTO cargo_clients VALUES (17241, 'Gonzales, Schultz and Miller', '17392 Adam Key', 'Michellemouth', 45, '39599', 'EMEA');
INSERT INTO cargo_clients VALUES (55424, 'Hebert Group', '733 Beth Stravenue', 'East Oliviamouth', 259, '62648', 'EMEA');
INSERT INTO cargo_clients VALUES (56449, 'Bailey, Jones and Neal', '66233 Williams Stream', 'Parkfurt', 407, '54951', 'APAC');
INSERT INTO cargo_clients VALUES (21345, 'Flynn-Bradley', '47257 Martin Fords Apt. 630', 'Wrightfort', 299, '66535', 'APAC');
INSERT INTO cargo_clients VALUES (95178, 'Gonzalez-Ward', '34898 Christopher Lodge', 'Melissastad', 117, '11259', 'AM');
INSERT INTO cargo_clients VALUES (85877, 'Frank, Whitehead and Evans', '1582 Sara Plains Apt. 765', 'Nancychester', 456, '10133', 'APAC');
INSERT INTO cargo_clients VALUES (66951, 'Wang PLC', '8454 Myers Cliff Suite 830', 'Josephland', 383, '76171', 'APAC');
INSERT INTO cargo_clients VALUES (94459, 'Rodriguez, Cooper and Adams', '806 John Orchard Apt. 807', 'North Tiffanyberg', 182, '03899', 'AM');
INSERT INTO cargo_clients VALUES (49697, 'Chapman Inc', '9043 Morris Club', 'West Joshuatown', 407, '57962', 'AM');
INSERT INTO cargo_clients VALUES (52425, 'Thomas, Singh and Swanson', '52854 Campbell Throughway', 'West Kennethmouth', 463, '05307', 'EMEA');
INSERT INTO cargo_clients VALUES (29044, 'Gonzalez PLC', '7032 Berry Mission', 'Andradestad', 408, '25884', 'AM');
INSERT INTO cargo_clients VALUES (96689, 'Smith, Robinson and Crawford', '092 Elizabeth Plaza Suite 020', 'Nicholastown', 48, '31913', 'AM');
INSERT INTO cargo_clients VALUES (17349, 'Davidson-Olsen', '8451 Davis Views', 'New Candiceland', 249, '89590', 'AM');
INSERT INTO cargo_clients VALUES (31956, 'Baker, Miller and Stanley', '8953 Villegas Stravenue Suite 064', 'South Courtneymouth', 249, '54015', 'EMEA');
INSERT INTO cargo_clients VALUES (71827, 'Bryan Inc', '82902 Kelly Center Apt. 789', 'East Cynthiastad', 196, '15130', 'AM');
INSERT INTO cargo_clients VALUES (86675, 'Briggs-Choi', '9026 Carl Glens', 'South Codyville', 182, '76486', 'AM');
INSERT INTO cargo_clients VALUES (72155, 'Carter Group', '240 Chen Station Suite 447', 'Hallfurt', 147, '33663', 'EMEA');
INSERT INTO cargo_clients VALUES (88327, 'Valdez Group', '0874 Zachary Camp Apt. 771', 'Jenkinsshire', 385, '48286', 'AM');
INSERT INTO cargo_clients VALUES (97736, 'Martinez-Meyer', '4320 Campbell Fields Apt. 592', 'New Harry', 408, '76245', 'EMEA');
INSERT INTO cargo_clients VALUES (50980, 'Dixon Group', '88801 Robert Station Apt. 906', 'North Cheryl', 209, '05820', 'APAC');
INSERT INTO cargo_clients VALUES (42066, 'Martin Inc', '05338 Tiffany Neck', 'South Stephanieshire', 495, '51378', 'AM');
INSERT INTO cargo_clients VALUES (94264, 'Johnson, Allen and Boyd', '3426 Chelsey Trail', 'Hallberg', 116, '73303', 'EMEA');
INSERT INTO cargo_clients VALUES (54244, 'Cordova PLC', '6981 Carroll Inlet Suite 732', 'Fuentesfurt', 48, '44927', 'AM');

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

INSERT INTO cargo_shipments VALUES (6141118, 220392, 4, 32539, 53737, 151.9864097953666);
INSERT INTO cargo_shipments VALUES (3499536, 488376, 1, 30033, 40837, 405.50378641314177);
INSERT INTO cargo_shipments VALUES (3438333, 135776, 2, 11096, 26396, 744.8884272279714);
INSERT INTO cargo_shipments VALUES (8532490, 998398, 2, 14623, 84949, 803.2435462038311);
INSERT INTO cargo_shipments VALUES (5955869, 148747, 4, 1182, 60251, 430.215754219024);
INSERT INTO cargo_shipments VALUES (7530160, 660535, 2, 12080, 33903, 179.54569017263168);
INSERT INTO cargo_shipments VALUES (9348741, 286287, 1, 25939, 31956, 642.3202394722382);
INSERT INTO cargo_shipments VALUES (9024807, 868301, 1, 42807, 78865, 238.7542537776547);
INSERT INTO cargo_shipments VALUES (9651446, 451719, 1, 21289, 66608, 210.14685670679657);
INSERT INTO cargo_shipments VALUES (8468360, 637210, 4, 13601, 71823, 440.9258956962191);
INSERT INTO cargo_shipments VALUES (9518547, 598941, 4, 30902, 17241, 705.2424023639254);
INSERT INTO cargo_shipments VALUES (9337367, 161951, 2, 49744, 74102, 79.27632330556256);
INSERT INTO cargo_shipments VALUES (6716858, 101360, 4, 27461, 41894, 827.7414903956308);
INSERT INTO cargo_shipments VALUES (2827067, 127898, 4, 6095, 41894, 763.2492453612286);
INSERT INTO cargo_shipments VALUES (5511133, 211993, 1, 10699, 85877, 499.08600181048325);
INSERT INTO cargo_shipments VALUES (5889788, 735675, 3, 2861, 47502, 8.92321820878339);
INSERT INTO cargo_shipments VALUES (8837748, 122064, 2, 20431, 32806, 572.8876122474027);
INSERT INTO cargo_shipments VALUES (1445231, 553065, 4, 45845, 87275, 342.31503228079066);
INSERT INTO cargo_shipments VALUES (4159897, 135537, 1, 21589, 51260, 432.9691430704725);
INSERT INTO cargo_shipments VALUES (8984775, 952030, 2, 5307, 14610, 423.9054479241653);
INSERT INTO cargo_shipments VALUES (4578676, 952030, 1, 27729, 88327, 560.9903297454762);
INSERT INTO cargo_shipments VALUES (9824958, 199119, 4, 41874, 65620, 278.62377240347234);
INSERT INTO cargo_shipments VALUES (2978715, 495864, 3, 42120, 33750, 892.993831010864);
INSERT INTO cargo_shipments VALUES (4843694, 322701, 3, 10998, 27117, 431.24166861127753);
INSERT INTO cargo_shipments VALUES (3660613, 848252, 3, 38372, 45112, 689.8276355412099);
INSERT INTO cargo_shipments VALUES (7459723, 823648, 1, 29967, 57768, 41.229972735761564);
INSERT INTO cargo_shipments VALUES (8896527, 781555, 2, 11826, 61725, 56.62703251743262);
INSERT INTO cargo_shipments VALUES (2278014, 545265, 3, 33496, 88327, 63.70428142214723);
INSERT INTO cargo_shipments VALUES (9921780, 144968, 1, 25129, 86470, 976.5461513446162);
INSERT INTO cargo_shipments VALUES (9631293, 461874, 2, 22248, 67860, 678.0213502754943);
INSERT INTO cargo_shipments VALUES (6018863, 335509, 4, 23946, 22365, 527.8349056992137);
INSERT INTO cargo_shipments VALUES (5850979, 583851, 4, 41179, 67860, 397.52712198330875);
INSERT INTO cargo_shipments VALUES (6642351, 583527, 1, 6849, 81603, 14.863351377581878);
INSERT INTO cargo_shipments VALUES (2712266, 889070, 4, 10443, 49437, 478.8629025158369);
INSERT INTO cargo_shipments VALUES (5562599, 349498, 4, 13208, 25151, 875.9897655712548);
INSERT INTO cargo_shipments VALUES (4039028, 127898, 1, 38806, 39789, 638.9010830090709);
INSERT INTO cargo_shipments VALUES (5017423, 554214, 3, 35352, 81155, 51.46096843063486);
INSERT INTO cargo_shipments VALUES (5689618, 367045, 4, 21256, 17241, 456.71248021594215);
INSERT INTO cargo_shipments VALUES (1236735, 848597, 3, 21858, 80704, 603.9070031886624);
INSERT INTO cargo_shipments VALUES (4333078, 919981, 4, 39893, 49553, 144.50368768994258);
INSERT INTO cargo_shipments VALUES (2510405, 453779, 4, 35977, 22237, 270.3495689003599);
INSERT INTO cargo_shipments VALUES (3415482, 165353, 3, 16470, 95764, 149.69875966459477);
INSERT INTO cargo_shipments VALUES (6513855, 736655, 1, 8792, 74102, 799.9183521796888);
INSERT INTO cargo_shipments VALUES (2016582, 326991, 2, 47382, 42107, 771.8499312657138);
INSERT INTO cargo_shipments VALUES (7864143, 872442, 3, 14211, 95959, 116.46690586297936);
INSERT INTO cargo_shipments VALUES (3365124, 165353, 2, 20455, 51379, 926.8203844022149);
INSERT INTO cargo_shipments VALUES (4345533, 536224, 1, 46481, 47502, 408.73134389796803);
INSERT INTO cargo_shipments VALUES (2445647, 545265, 2, 47443, 60251, 486.24213860366393);
INSERT INTO cargo_shipments VALUES (6191436, 324993, 3, 39250, 60251, 161.2260170597024);
INSERT INTO cargo_shipments VALUES (7064268, 736655, 1, 19306, 27641, 191.21568547917212);
INSERT INTO cargo_shipments VALUES (4207661, 453779, 1, 23806, 85655, 564.2641415422372);
INSERT INTO cargo_shipments VALUES (3991255, 423369, 2, 33032, 52889, 159.4160435310368);
INSERT INTO cargo_shipments VALUES (1122239, 502118, 3, 42118, 65620, 841.1979192740322);
INSERT INTO cargo_shipments VALUES (3617850, 145986, 2, 23283, 52889, 292.952028491822);
INSERT INTO cargo_shipments VALUES (3507928, 712697, 4, 27224, 38394, 487.6000765770942);
INSERT INTO cargo_shipments VALUES (5698531, 945155, 2, 11420, 74696, 186.66582662143526);
INSERT INTO cargo_shipments VALUES (4176302, 918015, 1, 3773, 91899, 500.66706840444783);
INSERT INTO cargo_shipments VALUES (3261676, 484111, 2, 47176, 97176, 550.0951542210952);
INSERT INTO cargo_shipments VALUES (2899131, 423369, 4, 9072, 29214, 256.59859762211687);
INSERT INTO cargo_shipments VALUES (2608363, 419474, 3, 17914, 57379, 373.5709443957328);
INSERT INTO cargo_shipments VALUES (3429275, 795074, 2, 34431, 32806, 929.4044487426947);
INSERT INTO cargo_shipments VALUES (9531830, 577861, 2, 28479, 29218, 140.78075669005906);
INSERT INTO cargo_shipments VALUES (3150306, 428390, 2, 23905, 12875, 827.7526590318954);
INSERT INTO cargo_shipments VALUES (5389187, 961218, 1, 39365, 67860, 373.77694972923916);
INSERT INTO cargo_shipments VALUES (1429105, 229244, 2, 37452, 85877, 997.392900763208);
INSERT INTO cargo_shipments VALUES (4541155, 918015, 2, 12759, 34865, 217.3076135752816);
INSERT INTO cargo_shipments VALUES (1132225, 212613, 3, 39617, 84548, 106.17534537022877);
INSERT INTO cargo_shipments VALUES (8290828, 877301, 3, 44697, 79161, 942.129573764066);
INSERT INTO cargo_shipments VALUES (8940537, 666705, 4, 3309, 42849, 146.32069986497586);
INSERT INTO cargo_shipments VALUES (9763146, 817336, 4, 23528, 95959, 222.58579007106016);
INSERT INTO cargo_shipments VALUES (2852313, 572409, 1, 12105, 21453, 609.5528726456288);
INSERT INTO cargo_shipments VALUES (9365912, 847738, 4, 46561, 66608, 179.63696622321436);
INSERT INTO cargo_shipments VALUES (1120576, 116245, 2, 10008, 98209, 20.395502870766748);
INSERT INTO cargo_shipments VALUES (3016041, 945155, 4, 3570, 86470, 374.9481573611968);
INSERT INTO cargo_shipments VALUES (1117799, 182756, 1, 46990, 56449, 996.0618245923504);
INSERT INTO cargo_shipments VALUES (6653722, 724818, 1, 46411, 99852, 8.01735806928372);
INSERT INTO cargo_shipments VALUES (1722113, 884581, 4, 11601, 45648, 562.9807725790845);
INSERT INTO cargo_shipments VALUES (4805250, 557963, 4, 33402, 68433, 138.21760916481784);
INSERT INTO cargo_shipments VALUES (4359857, 428390, 2, 5455, 49437, 181.1636088069467);
INSERT INTO cargo_shipments VALUES (3787691, 589906, 2, 16906, 98209, 42.83903172397652);
INSERT INTO cargo_shipments VALUES (4134990, 910787, 2, 47472, 46867, 330.1991767784168);
INSERT INTO cargo_shipments VALUES (4001303, 990116, 2, 8302, 47502, 165.3866062965502);
INSERT INTO cargo_shipments VALUES (3692880, 959561, 1, 2268, 54903, 366.44914220453717);
INSERT INTO cargo_shipments VALUES (6059492, 223387, 2, 47016, 46867, 403.49215916306946);
INSERT INTO cargo_shipments VALUES (4130875, 735492, 1, 19185, 55424, 173.65638602026223);
INSERT INTO cargo_shipments VALUES (8065843, 428390, 1, 8766, 54244, 785.4197043804382);
INSERT INTO cargo_shipments VALUES (4289114, 907888, 2, 49826, 82030, 301.5972082962796);
INSERT INTO cargo_shipments VALUES (8219062, 640054, 1, 19580, 65220, 918.422709894043);
INSERT INTO cargo_shipments VALUES (2664802, 324993, 1, 42244, 25955, 961.261173545201);
INSERT INTO cargo_shipments VALUES (6495272, 936981, 3, 38180, 45808, 912.5877746653123);
INSERT INTO cargo_shipments VALUES (2634305, 578776, 1, 11976, 27117, 958.7469175630682);
INSERT INTO cargo_shipments VALUES (3553988, 553065, 2, 5152, 35777, 521.6625176876302);
INSERT INTO cargo_shipments VALUES (5957306, 710699, 2, 20297, 85877, 348.291653608247);
INSERT INTO cargo_shipments VALUES (2835939, 710699, 4, 37735, 40837, 774.5770389841014);
INSERT INTO cargo_shipments VALUES (5542690, 788510, 1, 36393, 33428, 315.8689719047929);
INSERT INTO cargo_shipments VALUES (3508846, 649187, 2, 16102, 82515, 837.1240711332009);
INSERT INTO cargo_shipments VALUES (9273369, 872442, 2, 3158, 55424, 822.835265396997);
INSERT INTO cargo_shipments VALUES (8455302, 660535, 3, 49876, 17349, 16.9591853414367);
INSERT INTO cargo_shipments VALUES (7797167, 853835, 3, 35732, 86675, 334.105520073138);
INSERT INTO cargo_shipments VALUES (4497757, 879851, 1, 30648, 82802, 645.3604102729663);
INSERT INTO cargo_shipments VALUES (4536601, 228523, 3, 16578, 51805, 238.28335670667545);
INSERT INTO cargo_shipments VALUES (6841994, 189658, 3, 39735, 36322, 75.04080939420955);
INSERT INTO cargo_shipments VALUES (4346716, 987360, 1, 18210, 25955, 281.4323376053294);
INSERT INTO cargo_shipments VALUES (5174506, 194994, 2, 14327, 57768, 159.91802075766293);
INSERT INTO cargo_shipments VALUES (4469142, 618250, 1, 31755, 86470, 79.65254490558237);
INSERT INTO cargo_shipments VALUES (5533986, 842523, 2, 28768, 72515, 29.11028525019188);
INSERT INTO cargo_shipments VALUES (6497658, 322182, 2, 30307, 41894, 549.6985705080231);
INSERT INTO cargo_shipments VALUES (8271155, 236563, 1, 49499, 61725, 784.561280340997);
INSERT INTO cargo_shipments VALUES (9346168, 182603, 1, 16404, 91899, 280.3262859798541);
INSERT INTO cargo_shipments VALUES (2782852, 326991, 2, 12601, 98209, 962.3298047257515);
INSERT INTO cargo_shipments VALUES (2605585, 621847, 1, 49749, 82802, 710.1779206965867);
INSERT INTO cargo_shipments VALUES (9683217, 883158, 2, 6701, 29214, 275.45224878522146);
INSERT INTO cargo_shipments VALUES (6390395, 846216, 1, 34992, 61113, 569.4474040877182);
INSERT INTO cargo_shipments VALUES (1016755, 710699, 2, 42456, 73043, 795.6484451184953);
INSERT INTO cargo_shipments VALUES (4158488, 910787, 4, 32359, 82030, 282.67051201317514);
INSERT INTO cargo_shipments VALUES (3053303, 935374, 4, 21258, 49437, 411.33116807383374);
INSERT INTO cargo_shipments VALUES (6216211, 236785, 4, 6102, 82802, 309.6693089490826);
INSERT INTO cargo_shipments VALUES (7702244, 583851, 4, 1932, 21345, 262.61011109341746);
INSERT INTO cargo_shipments VALUES (6077069, 881345, 1, 7902, 77060, 255.48362977968796);
INSERT INTO cargo_shipments VALUES (5711193, 159819, 4, 22570, 74696, 392.40783334772823);
INSERT INTO cargo_shipments VALUES (2223881, 572409, 3, 47392, 95959, 223.95361203084997);
INSERT INTO cargo_shipments VALUES (8050215, 116245, 1, 45351, 85877, 376.75026302749416);
INSERT INTO cargo_shipments VALUES (8087796, 910787, 2, 23809, 55602, 810.3752373843772);
INSERT INTO cargo_shipments VALUES (8532571, 876134, 2, 37846, 48064, 737.0445864972974);
INSERT INTO cargo_shipments VALUES (1130483, 262884, 3, 4288, 61725, 956.1726183306665);
INSERT INTO cargo_shipments VALUES (3005556, 961218, 2, 7098, 79789, 257.06623202667845);
INSERT INTO cargo_shipments VALUES (4271985, 484111, 2, 21162, 12286, 162.17833751584166);
INSERT INTO cargo_shipments VALUES (5146029, 611867, 3, 10790, 91899, 354.2603979119212);
INSERT INTO cargo_shipments VALUES (4846088, 540015, 3, 47787, 52889, 8.644877329317735);
INSERT INTO cargo_shipments VALUES (9168237, 572409, 4, 10953, 49553, 910.9365298835932);
INSERT INTO cargo_shipments VALUES (7428095, 466252, 4, 29181, 63723, 169.33880686706902);
INSERT INTO cargo_shipments VALUES (3677554, 262884, 2, 16059, 65620, 123.50691623016341);
INSERT INTO cargo_shipments VALUES (9842884, 817606, 4, 2195, 25151, 753.9681897742674);
INSERT INTO cargo_shipments VALUES (3351264, 570237, 2, 37699, 55424, 590.8880280466007);
INSERT INTO cargo_shipments VALUES (2487462, 286287, 3, 19237, 32806, 486.4979826143512);
INSERT INTO cargo_shipments VALUES (9386963, 495864, 4, 41413, 51805, 312.2050659144363);
INSERT INTO cargo_shipments VALUES (2301801, 332441, 4, 26475, 29218, 651.3145925682343);
INSERT INTO cargo_shipments VALUES (9069717, 355466, 2, 30739, 64256, 307.171202369115);
INSERT INTO cargo_shipments VALUES (8620631, 836637, 1, 13075, 52889, 98.50134867816884);
INSERT INTO cargo_shipments VALUES (7298207, 720328, 3, 8577, 12875, 440.4516754205536);
INSERT INTO cargo_shipments VALUES (9108934, 219359, 3, 4491, 88327, 322.51780269490536);
INSERT INTO cargo_shipments VALUES (1901521, 952030, 1, 5626, 42066, 747.8620561684262);
INSERT INTO cargo_shipments VALUES (3562584, 789009, 2, 25322, 68433, 952.664295129372);
INSERT INTO cargo_shipments VALUES (4521059, 712697, 4, 37231, 39789, 785.8392613058522);
INSERT INTO cargo_shipments VALUES (5271860, 446239, 3, 21259, 66608, 505.60178892731176);
INSERT INTO cargo_shipments VALUES (6987156, 710699, 3, 16134, 47502, 996.7855104916308);
INSERT INTO cargo_shipments VALUES (2895307, 545265, 2, 11634, 73043, 54.14167434291961);
INSERT INTO cargo_shipments VALUES (7710983, 502902, 3, 25679, 36493, 467.48260256259124);
INSERT INTO cargo_shipments VALUES (9070485, 956544, 4, 22547, 91899, 510.76557268398284);
INSERT INTO cargo_shipments VALUES (7484336, 939441, 3, 9142, 14538, 4.862460923170109);
INSERT INTO cargo_shipments VALUES (2902780, 322331, 3, 32270, 42066, 927.3524048187071);
INSERT INTO cargo_shipments VALUES (1059223, 161951, 4, 33749, 55602, 741.2809450569401);
INSERT INTO cargo_shipments VALUES (4927873, 667852, 1, 37852, 95959, 867.2886550564555);
INSERT INTO cargo_shipments VALUES (3620747, 144326, 1, 12767, 27484, 883.7731558393151);
INSERT INTO cargo_shipments VALUES (9446465, 800479, 1, 41954, 45808, 232.83228124265486);
INSERT INTO cargo_shipments VALUES (1790973, 876134, 4, 2745, 84536, 640.6306768820166);
INSERT INTO cargo_shipments VALUES (8049981, 748124, 4, 7465, 12286, 892.0300289685295);
INSERT INTO cargo_shipments VALUES (5311581, 117940, 3, 2170, 36493, 819.882182335141);
INSERT INTO cargo_shipments VALUES (1166980, 355466, 4, 3447, 66333, 105.95746610043155);
INSERT INTO cargo_shipments VALUES (3879396, 554214, 4, 14543, 21345, 321.96633597715993);
INSERT INTO cargo_shipments VALUES (9564320, 194994, 4, 19939, 55424, 706.3765537987695);
INSERT INTO cargo_shipments VALUES (9705882, 165353, 2, 46898, 71690, 3.402552552661531);
INSERT INTO cargo_shipments VALUES (4648198, 591892, 3, 3894, 74102, 834.5632186752463);
INSERT INTO cargo_shipments VALUES (4077398, 610610, 1, 6363, 82802, 82.17505059734177);
INSERT INTO cargo_shipments VALUES (2028810, 419474, 3, 5460, 82936, 63.94432302482589);
INSERT INTO cargo_shipments VALUES (4114054, 611867, 2, 16641, 49437, 302.28152067081237);
INSERT INTO cargo_shipments VALUES (8398008, 710699, 4, 20008, 56235, 964.2962768785261);
INSERT INTO cargo_shipments VALUES (3657993, 932662, 4, 47454, 84949, 306.95250165024333);
INSERT INTO cargo_shipments VALUES (9340444, 786100, 4, 20708, 50980, 126.66830197580347);
INSERT INTO cargo_shipments VALUES (9436126, 591892, 2, 22032, 45808, 494.32083463375);
INSERT INTO cargo_shipments VALUES (1588517, 236563, 4, 7946, 95764, 177.4810046243056);
INSERT INTO cargo_shipments VALUES (3859915, 329197, 3, 17863, 34865, 647.2746607442588);
INSERT INTO cargo_shipments VALUES (4779351, 591436, 3, 48879, 65220, 559.6897833351555);
INSERT INTO cargo_shipments VALUES (6090658, 560799, 3, 41291, 14538, 536.8883238390168);
INSERT INTO cargo_shipments VALUES (2980057, 932662, 3, 4962, 49553, 850.106816266535);
INSERT INTO cargo_shipments VALUES (1100324, 282513, 2, 10852, 49501, 721.5503449031656);
INSERT INTO cargo_shipments VALUES (2803244, 199119, 1, 34074, 74696, 484.8033156599123);
INSERT INTO cargo_shipments VALUES (5583893, 165353, 1, 33956, 35777, 126.0414917504844);
INSERT INTO cargo_shipments VALUES (9696394, 570015, 3, 49169, 55424, 668.8734476897098);
INSERT INTO cargo_shipments VALUES (1864526, 591892, 2, 6417, 29044, 453.76447952645714);
INSERT INTO cargo_shipments VALUES (1615109, 781555, 4, 44588, 25955, 188.1674575632626);
INSERT INTO cargo_shipments VALUES (2365425, 135448, 4, 49720, 79161, 778.6323134750756);
INSERT INTO cargo_shipments VALUES (5382701, 435332, 2, 9962, 71823, 634.6112563126449);
INSERT INTO cargo_shipments VALUES (1686919, 618250, 2, 24179, 20233, 409.36298354853085);
INSERT INTO cargo_shipments VALUES (3923501, 735492, 4, 49230, 49501, 441.5604228488923);
INSERT INTO cargo_shipments VALUES (9240083, 640054, 1, 29256, 55424, 676.811879264532);
INSERT INTO cargo_shipments VALUES (2421467, 329197, 1, 36225, 91899, 977.9068217514509);
INSERT INTO cargo_shipments VALUES (1238532, 100381, 1, 23149, 51379, 999.878223712364);
INSERT INTO cargo_shipments VALUES (4538866, 667852, 3, 41670, 86470, 729.8703702678847);
INSERT INTO cargo_shipments VALUES (5667696, 608622, 2, 9237, 84536, 352.8948205726878);
INSERT INTO cargo_shipments VALUES (2171069, 818296, 4, 1914, 61113, 461.700843744284);
INSERT INTO cargo_shipments VALUES (6088563, 799569, 2, 16134, 12286, 56.05216136267322);
INSERT INTO cargo_shipments VALUES (5728594, 495864, 1, 17793, 75464, 948.3272295955319);
INSERT INTO cargo_shipments VALUES (7575593, 846216, 3, 46724, 36322, 821.9782896477814);
INSERT INTO cargo_shipments VALUES (5537618, 660535, 4, 5951, 74696, 659.5854122170284);
INSERT INTO cargo_shipments VALUES (3309797, 324993, 4, 15553, 54903, 583.0245252407308);
INSERT INTO cargo_shipments VALUES (4461094, 484111, 2, 17222, 95959, 348.4691285723659);
INSERT INTO cargo_shipments VALUES (3859536, 451449, 1, 28487, 94264, 588.6737915360011);
INSERT INTO cargo_shipments VALUES (4285165, 403843, 2, 14874, 26205, 365.8999163767068);
INSERT INTO cargo_shipments VALUES (4059582, 808959, 3, 11721, 68433, 516.6116057477238);
INSERT INTO cargo_shipments VALUES (5254269, 865688, 3, 22145, 49437, 817.2114012446813);
INSERT INTO cargo_shipments VALUES (7094869, 326991, 4, 49334, 84536, 569.0316024374081);
INSERT INTO cargo_shipments VALUES (1906369, 332441, 3, 16114, 48064, 611.6931847871964);
INSERT INTO cargo_shipments VALUES (5598162, 820457, 4, 44173, 17349, 886.9770446147351);
INSERT INTO cargo_shipments VALUES (7547229, 724818, 3, 42946, 65814, 489.9822030916381);
INSERT INTO cargo_shipments VALUES (6807394, 554214, 2, 43535, 55602, 124.2460448472329);
INSERT INTO cargo_shipments VALUES (5442741, 496131, 4, 2810, 51112, 35.15299191058152);
INSERT INTO cargo_shipments VALUES (3434396, 324240, 3, 45574, 48064, 517.9063949613754);
INSERT INTO cargo_shipments VALUES (1774446, 182756, 2, 16315, 97736, 176.79727684222303);
INSERT INTO cargo_shipments VALUES (7421884, 618250, 1, 7983, 91899, 54.565284886091916);
INSERT INTO cargo_shipments VALUES (3855315, 147667, 1, 16926, 75464, 179.30628068314337);
INSERT INTO cargo_shipments VALUES (4297037, 601927, 3, 3255, 45112, 238.16697935866205);
INSERT INTO cargo_shipments VALUES (3479854, 239732, 4, 21413, 17241, 395.8779970120444);
INSERT INTO cargo_shipments VALUES (6448505, 228523, 2, 35528, 81603, 645.5125525240002);
INSERT INTO cargo_shipments VALUES (1150570, 608622, 3, 11111, 72515, 242.17248661613976);
INSERT INTO cargo_shipments VALUES (5624389, 692193, 3, 15143, 49697, 197.69302855600435);
INSERT INTO cargo_shipments VALUES (9976018, 144902, 1, 18189, 66195, 789.6876696628012);
INSERT INTO cargo_shipments VALUES (6731044, 570015, 3, 30869, 61113, 700.9594454207765);
INSERT INTO cargo_shipments VALUES (9212812, 935528, 2, 9753, 33428, 347.43042250970524);
INSERT INTO cargo_shipments VALUES (8758872, 433728, 2, 47100, 72515, 996.532414219857);
INSERT INTO cargo_shipments VALUES (5721521, 355080, 2, 35262, 27117, 168.68719323209856);
INSERT INTO cargo_shipments VALUES (4053598, 553195, 3, 16960, 95959, 316.390188533055);
INSERT INTO cargo_shipments VALUES (8431278, 961218, 1, 12177, 33750, 354.566526349274);
INSERT INTO cargo_shipments VALUES (2772706, 500983, 3, 2621, 42066, 863.3449053881365);
INSERT INTO cargo_shipments VALUES (3779001, 610610, 1, 33177, 74102, 848.6852923010763);
INSERT INTO cargo_shipments VALUES (6829287, 334298, 4, 33894, 47502, 216.36873756584464);
INSERT INTO cargo_shipments VALUES (9143649, 129469, 4, 33370, 74102, 945.1425616234047);
INSERT INTO cargo_shipments VALUES (4697148, 324240, 1, 8311, 78865, 184.61753698562154);
INSERT INTO cargo_shipments VALUES (6571727, 804478, 3, 34408, 86470, 937.2298464214723);
INSERT INTO cargo_shipments VALUES (3495194, 256080, 1, 44514, 74102, 418.2263625673458);
INSERT INTO cargo_shipments VALUES (7848948, 786100, 3, 15949, 17241, 478.33904564997766);
INSERT INTO cargo_shipments VALUES (5094188, 726062, 1, 3269, 27117, 627.0909272621693);
INSERT INTO cargo_shipments VALUES (1527204, 145986, 4, 33544, 51805, 503.2101332454491);
INSERT INTO cargo_shipments VALUES (2269323, 743409, 4, 8628, 15526, 805.003012450687);
INSERT INTO cargo_shipments VALUES (5455776, 165353, 2, 21335, 66195, 897.3968371745278);
INSERT INTO cargo_shipments VALUES (4999306, 936981, 3, 48580, 51112, 115.04723329837185);
INSERT INTO cargo_shipments VALUES (2787776, 322331, 2, 2913, 78865, 611.4423740341601);
INSERT INTO cargo_shipments VALUES (4347178, 488376, 3, 36690, 73043, 212.36028139052056);
INSERT INTO cargo_shipments VALUES (4059936, 935528, 4, 10564, 91899, 743.2786986863225);
INSERT INTO cargo_shipments VALUES (2284739, 211993, 1, 8806, 84548, 104.26206186371878);
INSERT INTO cargo_shipments VALUES (9448223, 583851, 2, 38243, 95178, 278.77478552876255);
INSERT INTO cargo_shipments VALUES (4019745, 820457, 4, 10247, 52889, 974.7954772201256);
INSERT INTO cargo_shipments VALUES (2470087, 573423, 1, 48352, 14610, 205.664666171825);
INSERT INTO cargo_shipments VALUES (9061537, 808959, 4, 15715, 45112, 214.09324564750187);
INSERT INTO cargo_shipments VALUES (5770461, 799569, 2, 14844, 62571, 108.45612479919653);
INSERT INTO cargo_shipments VALUES (4928505, 544507, 1, 2344, 71827, 160.34788358395247);
INSERT INTO cargo_shipments VALUES (8112739, 334298, 1, 49433, 34213, 540.9201288207685);
INSERT INTO cargo_shipments VALUES (3071347, 367045, 2, 8196, 59948, 873.7576316597526);
INSERT INTO cargo_shipments VALUES (7047263, 355080, 4, 2679, 82030, 533.5769494416012);
INSERT INTO cargo_shipments VALUES (8203051, 216184, 2, 38832, 64256, 367.9302536884194);
INSERT INTO cargo_shipments VALUES (4232300, 462730, 4, 48790, 51260, 902.4635991921663);
INSERT INTO cargo_shipments VALUES (2948258, 820457, 2, 31482, 27484, 872.6222798374563);
INSERT INTO cargo_shipments VALUES (9222965, 591892, 3, 36587, 85877, 535.6077203538803);
INSERT INTO cargo_shipments VALUES (9782843, 748124, 3, 12235, 63277, 415.7289732003444);
INSERT INTO cargo_shipments VALUES (6769629, 163669, 2, 13238, 55424, 425.36717279410175);
INSERT INTO cargo_shipments VALUES (5598171, 935374, 1, 28451, 79789, 56.042981032135785);
INSERT INTO cargo_shipments VALUES (3613724, 919981, 3, 37107, 25955, 311.3721582749206);
INSERT INTO cargo_shipments VALUES (7296339, 621485, 3, 27319, 82030, 556.4410386037537);
INSERT INTO cargo_shipments VALUES (4164005, 615943, 2, 23111, 36493, 327.2624454645348);
INSERT INTO cargo_shipments VALUES (8299093, 959561, 1, 37129, 12875, 551.3388227994781);
INSERT INTO cargo_shipments VALUES (7981942, 473444, 4, 1234, 84351, 317.38929094267945);
INSERT INTO cargo_shipments VALUES (4811102, 409059, 1, 16837, 94264, 252.5972560022427);
INSERT INTO cargo_shipments VALUES (8521593, 772379, 3, 20504, 33750, 306.35708278265395);
INSERT INTO cargo_shipments VALUES (6453596, 322331, 1, 36417, 71690, 388.235571285219);
INSERT INTO cargo_shipments VALUES (4486546, 964011, 1, 22278, 74102, 906.561294713034);
INSERT INTO cargo_shipments VALUES (3735851, 771843, 1, 3370, 84949, 959.9958209056553);
INSERT INTO cargo_shipments VALUES (3925086, 876134, 1, 26295, 27484, 44.48236049167031);
INSERT INTO cargo_shipments VALUES (1906376, 660535, 1, 25429, 65220, 633.5442855694212);
INSERT INTO cargo_shipments VALUES (5702414, 808959, 4, 22907, 59681, 707.254316353837);
INSERT INTO cargo_shipments VALUES (4638494, 352275, 4, 9037, 72155, 142.8121600459047);
INSERT INTO cargo_shipments VALUES (5481855, 827520, 4, 18352, 74696, 937.0347793394479);
INSERT INTO cargo_shipments VALUES (4293835, 536224, 4, 33154, 20047, 398.3832472468816);
INSERT INTO cargo_shipments VALUES (7959095, 637210, 1, 38808, 45112, 74.09233065124742);
INSERT INTO cargo_shipments VALUES (4803293, 853835, 2, 1222, 33428, 832.9033009846726);
INSERT INTO cargo_shipments VALUES (5181068, 910787, 2, 1067, 79161, 292.1648679667823);
INSERT INTO cargo_shipments VALUES (6824080, 161951, 3, 10865, 71690, 273.6396148705194);
INSERT INTO cargo_shipments VALUES (3260243, 461874, 4, 1878, 15526, 844.2597717707563);
INSERT INTO cargo_shipments VALUES (7744067, 837339, 1, 21177, 88327, 928.8447740803293);
INSERT INTO cargo_shipments VALUES (9046982, 649187, 3, 13855, 18232, 756.1196607403305);
INSERT INTO cargo_shipments VALUES (5888181, 735492, 1, 18943, 85737, 614.1522630937478);
INSERT INTO cargo_shipments VALUES (4617901, 461874, 1, 40163, 65620, 120.0301936865138);
INSERT INTO cargo_shipments VALUES (5419734, 223387, 1, 19215, 47502, 905.9112500848726);
INSERT INTO cargo_shipments VALUES (7482979, 187439, 2, 23231, 27117, 128.64025121023238);
INSERT INTO cargo_shipments VALUES (4772414, 637210, 3, 49597, 66333, 502.2412801736801);
INSERT INTO cargo_shipments VALUES (3603144, 750200, 2, 15326, 52425, 42.92982660775158);
INSERT INTO cargo_shipments VALUES (8390184, 772379, 1, 44922, 79161, 306.9592651020724);
INSERT INTO cargo_shipments VALUES (9845381, 800479, 2, 13432, 49697, 319.10239051432865);
INSERT INTO cargo_shipments VALUES (2593233, 329197, 3, 37018, 82936, 992.0132727662312);
INSERT INTO cargo_shipments VALUES (8125103, 220392, 1, 27659, 66195, 160.8226259289306);
INSERT INTO cargo_shipments VALUES (9137448, 781555, 2, 43830, 56235, 427.2713255882842);
INSERT INTO cargo_shipments VALUES (4025961, 544507, 2, 41395, 45648, 523.5494519314027);
INSERT INTO cargo_shipments VALUES (4325953, 896117, 1, 40167, 55602, 596.9166853574332);
INSERT INTO cargo_shipments VALUES (3527868, 913292, 1, 16454, 31956, 327.1905161059129);
INSERT INTO cargo_shipments VALUES (6024339, 682008, 1, 35948, 82030, 791.4906079395874);
INSERT INTO cargo_shipments VALUES (7400065, 151734, 1, 40497, 84351, 660.6835363085024);
INSERT INTO cargo_shipments VALUES (2363346, 187439, 2, 20679, 36521, 175.65831036809976);
INSERT INTO cargo_shipments VALUES (5268411, 159819, 2, 26471, 95764, 38.35644694355522);
INSERT INTO cargo_shipments VALUES (1767445, 194994, 2, 44651, 42849, 968.8081977422478);
INSERT INTO cargo_shipments VALUES (1239637, 389871, 4, 49457, 59681, 292.9547193302422);
INSERT INTO cargo_shipments VALUES (6942342, 857469, 2, 45744, 82802, 877.7190160069044);
INSERT INTO cargo_shipments VALUES (4525723, 195092, 4, 3050, 17241, 18.641626272544954);
INSERT INTO cargo_shipments VALUES (2452205, 836637, 4, 27478, 14538, 618.8354390987856);
INSERT INTO cargo_shipments VALUES (2419401, 739166, 4, 18520, 85737, 422.54458550051476);
INSERT INTO cargo_shipments VALUES (3694191, 808959, 2, 30596, 45112, 658.4737988089926);
INSERT INTO cargo_shipments VALUES (4038747, 563766, 2, 30054, 63277, 597.9552086418519);
INSERT INTO cargo_shipments VALUES (9436119, 950754, 4, 19989, 84548, 265.8314869036612);
INSERT INTO cargo_shipments VALUES (1013939, 159819, 2, 22551, 79789, 433.27938113228083);
INSERT INTO cargo_shipments VALUES (8569210, 998398, 3, 38279, 77832, 377.8435431282255);
INSERT INTO cargo_shipments VALUES (8914701, 144326, 1, 40420, 81603, 915.2111658306451);
INSERT INTO cargo_shipments VALUES (8629417, 419474, 1, 46776, 82515, 701.2131032231064);
INSERT INTO cargo_shipments VALUES (6744194, 144968, 4, 19128, 96689, 11.555216597919138);
INSERT INTO cargo_shipments VALUES (2251972, 724818, 4, 48918, 46867, 317.59913684713626);
INSERT INTO cargo_shipments VALUES (2581062, 750200, 3, 24774, 18232, 276.65219190687975);
INSERT INTO cargo_shipments VALUES (9480379, 621485, 1, 46068, 18232, 724.2794624933093);
INSERT INTO cargo_shipments VALUES (8221909, 557963, 2, 17345, 17241, 990.226930046713);
INSERT INTO cargo_shipments VALUES (1123423, 211993, 2, 33222, 61113, 698.1603231542557);
INSERT INTO cargo_shipments VALUES (8379579, 715102, 4, 16297, 84548, 125.89438466243352);
INSERT INTO cargo_shipments VALUES (6353593, 952030, 3, 13907, 26396, 479.2961487357688);
INSERT INTO cargo_shipments VALUES (2503427, 553195, 2, 14709, 22237, 160.78767661035266);
INSERT INTO cargo_shipments VALUES (7546878, 610097, 4, 26781, 66608, 608.1970739949974);
INSERT INTO cargo_shipments VALUES (8517918, 256080, 2, 1408, 82936, 361.84504192564026);
INSERT INTO cargo_shipments VALUES (6223417, 918015, 4, 1636, 12875, 595.217347621109);
INSERT INTO cargo_shipments VALUES (6358523, 932662, 3, 36179, 72155, 573.3653389451966);
INSERT INTO cargo_shipments VALUES (7274867, 748124, 2, 41633, 33903, 847.9203066440316);
INSERT INTO cargo_shipments VALUES (1020588, 525747, 3, 30458, 63024, 443.2284389707952);
INSERT INTO cargo_shipments VALUES (9091013, 939553, 1, 26380, 29218, 231.73617997376127);
INSERT INTO cargo_shipments VALUES (1218688, 879851, 4, 24310, 36493, 133.66747052860583);
INSERT INTO cargo_shipments VALUES (6850825, 320198, 3, 32860, 20233, 624.4452969014216);
INSERT INTO cargo_shipments VALUES (6542458, 788510, 4, 17328, 45808, 616.713790347283);
INSERT INTO cargo_shipments VALUES (3814425, 720328, 1, 19075, 39789, 850.9900149766971);
INSERT INTO cargo_shipments VALUES (6988842, 749647, 2, 13703, 33903, 329.91563232152123);
INSERT INTO cargo_shipments VALUES (4951319, 283069, 4, 16557, 42066, 385.35682199546363);
INSERT INTO cargo_shipments VALUES (8359581, 144326, 2, 40813, 65814, 633.6253231519865);
INSERT INTO cargo_shipments VALUES (8639290, 286287, 3, 25123, 38394, 333.52975656127325);
INSERT INTO cargo_shipments VALUES (8541347, 848597, 1, 15242, 62571, 804.4258124740235);
INSERT INTO cargo_shipments VALUES (5940626, 870411, 3, 2118, 27484, 508.83923804243267);
INSERT INTO cargo_shipments VALUES (3551119, 726062, 1, 31133, 48064, 412.47867602338783);
INSERT INTO cargo_shipments VALUES (5447651, 324993, 4, 49665, 18232, 235.13143053854603);
INSERT INTO cargo_shipments VALUES (1492902, 135776, 4, 14546, 33903, 188.86053616831367);
INSERT INTO cargo_shipments VALUES (8943536, 462730, 4, 47093, 63277, 80.74785591771139);
INSERT INTO cargo_shipments VALUES (2704963, 296256, 2, 5908, 27117, 769.4707048181583);
INSERT INTO cargo_shipments VALUES (6398481, 187439, 1, 36014, 94264, 59.97044362237591);
INSERT INTO cargo_shipments VALUES (2421581, 394327, 3, 40586, 75464, 198.79426138230238);
INSERT INTO cargo_shipments VALUES (6422389, 647900, 3, 13732, 55602, 44.003257524965925);
INSERT INTO cargo_shipments VALUES (5884817, 522660, 1, 32907, 66462, 826.9440809803299);
INSERT INTO cargo_shipments VALUES (9533157, 144902, 1, 42987, 66195, 32.33575488039708);
INSERT INTO cargo_shipments VALUES (2760135, 553195, 2, 3291, 18232, 60.039956359548505);
INSERT INTO cargo_shipments VALUES (5100572, 416613, 2, 43780, 21345, 418.20191811836173);
INSERT INTO cargo_shipments VALUES (8099033, 416613, 2, 49041, 96689, 197.33276035688206);
INSERT INTO cargo_shipments VALUES (9744478, 637210, 2, 8972, 21730, 187.7151976550724);
INSERT INTO cargo_shipments VALUES (7128035, 735675, 4, 10186, 45112, 124.03413812024577);
INSERT INTO cargo_shipments VALUES (6369541, 326991, 1, 31584, 49501, 134.03844639784757);
INSERT INTO cargo_shipments VALUES (7825162, 148747, 3, 20122, 64256, 725.9312684767712);
INSERT INTO cargo_shipments VALUES (6878516, 100782, 2, 41195, 42066, 631.8579539819735);
INSERT INTO cargo_shipments VALUES (4502039, 788510, 2, 35572, 77832, 328.54111673545196);
INSERT INTO cargo_shipments VALUES (7313940, 334298, 1, 31625, 67860, 333.21845503032966);
INSERT INTO cargo_shipments VALUES (8373880, 896117, 1, 46397, 21345, 205.96309839915773);
INSERT INTO cargo_shipments VALUES (9489633, 583527, 4, 40439, 45112, 188.67168647637945);
INSERT INTO cargo_shipments VALUES (5799732, 621847, 4, 14214, 82515, 825.0268549923451);
INSERT INTO cargo_shipments VALUES (3828961, 498027, 2, 20357, 12875, 548.14861230398);
INSERT INTO cargo_shipments VALUES (1988625, 621847, 2, 21591, 17349, 296.5159715198169);
INSERT INTO cargo_shipments VALUES (8985474, 591436, 4, 14857, 82802, 612.0936927799793);
INSERT INTO cargo_shipments VALUES (2738594, 451719, 1, 23768, 14610, 969.7572308685625);
INSERT INTO cargo_shipments VALUES (6796255, 943177, 1, 1727, 86675, 998.9504569025285);
INSERT INTO cargo_shipments VALUES (3530734, 772379, 3, 21434, 26205, 270.65107061668556);
INSERT INTO cargo_shipments VALUES (3012614, 394327, 1, 38658, 45112, 127.426047853742);
INSERT INTO cargo_shipments VALUES (4034834, 678370, 4, 49484, 49697, 251.38120796305807);
INSERT INTO cargo_shipments VALUES (2454362, 846216, 1, 18628, 41894, 547.6871665992716);
INSERT INTO cargo_shipments VALUES (6719381, 212613, 1, 38424, 50980, 804.0615874063567);
INSERT INTO cargo_shipments VALUES (4139097, 117940, 3, 35711, 72155, 944.4780449492332);
INSERT INTO cargo_shipments VALUES (1325685, 998398, 3, 46086, 95959, 32.77324589273911);
INSERT INTO cargo_shipments VALUES (1151726, 583851, 4, 20459, 82515, 153.61713759248187);
INSERT INTO cargo_shipments VALUES (6253279, 286287, 4, 5101, 42972, 949.1576006695016);
INSERT INTO cargo_shipments VALUES (2494951, 820457, 1, 18965, 57379, 521.9578790856482);
INSERT INTO cargo_shipments VALUES (4694851, 322701, 2, 16722, 94264, 89.15342296769558);
INSERT INTO cargo_shipments VALUES (7138099, 817606, 3, 40988, 82030, 762.0862499903759);
INSERT INTO cargo_shipments VALUES (8727191, 621847, 1, 16465, 51260, 114.59264699766747);
INSERT INTO cargo_shipments VALUES (2652277, 820457, 2, 42206, 52425, 229.17973831186367);
INSERT INTO cargo_shipments VALUES (8208370, 702067, 1, 34462, 49553, 707.5018715020527);
INSERT INTO cargo_shipments VALUES (2877152, 342728, 4, 33536, 94459, 915.5874281957749);
INSERT INTO cargo_shipments VALUES (9053952, 902758, 4, 30665, 79161, 729.2413239503614);
INSERT INTO cargo_shipments VALUES (2663003, 324993, 1, 1493, 21345, 366.79915969043486);
INSERT INTO cargo_shipments VALUES (7220831, 563653, 1, 15547, 72515, 154.86367156158153);
INSERT INTO cargo_shipments VALUES (9180613, 831293, 1, 28050, 49697, 635.3748893568679);
INSERT INTO cargo_shipments VALUES (1659279, 591436, 2, 40628, 40837, 790.3802330872568);
INSERT INTO cargo_shipments VALUES (2460002, 553065, 1, 7580, 25955, 193.3474826910765);
INSERT INTO cargo_shipments VALUES (9148701, 525218, 1, 1521, 51379, 250.6809919912918);
INSERT INTO cargo_shipments VALUES (8356770, 282513, 2, 2698, 12286, 893.3208397805531);
INSERT INTO cargo_shipments VALUES (2457880, 919981, 1, 17194, 51805, 553.5128115985957);
INSERT INTO cargo_shipments VALUES (5268582, 116245, 4, 13131, 27484, 325.86846045719363);
INSERT INTO cargo_shipments VALUES (5388359, 853835, 2, 8351, 97176, 759.4109022281285);
INSERT INTO cargo_shipments VALUES (1712129, 135537, 3, 43858, 78865, 871.5710454163127);
INSERT INTO cargo_shipments VALUES (8100115, 642054, 1, 15119, 40837, 339.9470015241266);
INSERT INTO cargo_shipments VALUES (1643308, 743409, 4, 22452, 66462, 521.0490628913815);
INSERT INTO cargo_shipments VALUES (5668618, 743409, 3, 45443, 73043, 703.772847605227);
INSERT INTO cargo_shipments VALUES (2869383, 401111, 1, 35166, 66333, 312.2727445657046);
INSERT INTO cargo_shipments VALUES (5217674, 360292, 3, 37879, 51112, 623.6214752891786);
INSERT INTO cargo_shipments VALUES (9188714, 615943, 3, 40402, 27641, 442.48233011491754);
INSERT INTO cargo_shipments VALUES (6026533, 578776, 2, 46905, 29218, 659.8175314828646);
INSERT INTO cargo_shipments VALUES (4627573, 498027, 4, 48204, 80704, 524.9939249480362);
INSERT INTO cargo_shipments VALUES (2488489, 976121, 1, 30272, 27117, 18.1809872882851);
INSERT INTO cargo_shipments VALUES (9438101, 876134, 3, 34439, 26396, 735.2120069670452);
INSERT INTO cargo_shipments VALUES (4113861, 842523, 2, 8616, 84949, 681.1724626287685);
INSERT INTO cargo_shipments VALUES (8926794, 998398, 4, 6974, 25955, 269.0265082673997);
INSERT INTO cargo_shipments VALUES (4757302, 610610, 1, 12527, 96689, 916.4326470214763);
INSERT INTO cargo_shipments VALUES (4591300, 266071, 3, 36867, 33428, 209.99322622337368);
INSERT INTO cargo_shipments VALUES (4997694, 563460, 2, 30077, 47502, 674.8409061314148);
INSERT INTO cargo_shipments VALUES (3103772, 105517, 4, 38603, 20233, 693.2197469518424);
INSERT INTO cargo_shipments VALUES (5394780, 831293, 4, 18421, 27484, 894.6626702272544);
INSERT INTO cargo_shipments VALUES (8485464, 522660, 2, 3636, 38394, 435.25058908764913);
INSERT INTO cargo_shipments VALUES (7768399, 601927, 1, 30467, 51805, 442.18678863837044);
INSERT INTO cargo_shipments VALUES (2705842, 791777, 4, 38097, 47837, 346.16257982472274);
INSERT INTO cargo_shipments VALUES (1629653, 583527, 3, 39705, 27484, 150.0768100962384);
INSERT INTO cargo_shipments VALUES (1718863, 165347, 3, 12742, 36521, 781.0476493349596);
INSERT INTO cargo_shipments VALUES (3140512, 236563, 4, 13219, 94264, 762.2901331962956);
INSERT INTO cargo_shipments VALUES (1187027, 500983, 2, 45846, 66195, 137.81971390332072);
INSERT INTO cargo_shipments VALUES (2948446, 277560, 2, 13743, 49697, 584.3718384502747);
INSERT INTO cargo_shipments VALUES (2783996, 413771, 2, 19905, 65814, 497.5772914709739);
INSERT INTO cargo_shipments VALUES (7125754, 571117, 1, 14834, 20233, 301.34378144607155);
INSERT INTO cargo_shipments VALUES (6127123, 884581, 1, 16100, 85877, 880.9170116807853);
INSERT INTO cargo_shipments VALUES (7781123, 228523, 4, 42604, 45112, 912.647880355116);
INSERT INTO cargo_shipments VALUES (6722687, 135848, 1, 39520, 80704, 615.322072785535);
INSERT INTO cargo_shipments VALUES (4860449, 959561, 4, 15532, 51260, 224.15336111252148);
INSERT INTO cargo_shipments VALUES (4230603, 881345, 4, 44839, 21345, 589.195504304836);
INSERT INTO cargo_shipments VALUES (7397216, 827520, 4, 49380, 49437, 848.5998193904745);
INSERT INTO cargo_shipments VALUES (2618170, 322331, 2, 20098, 65620, 587.3644980198936);
INSERT INTO cargo_shipments VALUES (1887349, 484111, 1, 28466, 94459, 761.3965075086049);
INSERT INTO cargo_shipments VALUES (6692148, 304022, 3, 10401, 63277, 869.8110409507067);
INSERT INTO cargo_shipments VALUES (8981100, 135776, 3, 45533, 33428, 261.9186692364145);
INSERT INTO cargo_shipments VALUES (7520409, 545265, 1, 26414, 56449, 477.4017491906229);
INSERT INTO cargo_shipments VALUES (9742605, 234443, 3, 18249, 85655, 902.2519210413761);
INSERT INTO cargo_shipments VALUES (3926642, 667852, 1, 6706, 52425, 274.33289994006213);
INSERT INTO cargo_shipments VALUES (9853354, 964011, 3, 41209, 22365, 277.65991008126736);
INSERT INTO cargo_shipments VALUES (4100805, 183165, 1, 13036, 82030, 937.486815946834);
INSERT INTO cargo_shipments VALUES (3304051, 236563, 3, 12214, 95178, 102.40173013021759);
INSERT INTO cargo_shipments VALUES (4259127, 642054, 1, 44709, 81603, 772.607897322691);
INSERT INTO cargo_shipments VALUES (9492119, 638304, 3, 21350, 32806, 357.0527374756223);
INSERT INTO cargo_shipments VALUES (4196777, 692193, 1, 5834, 18226, 270.8379645132929);
INSERT INTO cargo_shipments VALUES (1659035, 349498, 1, 24144, 27484, 305.8767387670724);
INSERT INTO cargo_shipments VALUES (2846974, 563653, 3, 49671, 65220, 124.24196593259262);
INSERT INTO cargo_shipments VALUES (5042199, 471617, 1, 39057, 79161, 900.4056368527653);
INSERT INTO cargo_shipments VALUES (3666913, 182756, 3, 8185, 88327, 376.87544672104957);
INSERT INTO cargo_shipments VALUES (5418376, 724818, 2, 26814, 25955, 993.670074516759);
INSERT INTO cargo_shipments VALUES (8699134, 877301, 2, 43808, 84548, 48.12530301294371);
INSERT INTO cargo_shipments VALUES (3583445, 183165, 1, 16491, 29218, 960.2844682125356);
INSERT INTO cargo_shipments VALUES (8054600, 827520, 1, 18935, 45112, 675.925647769008);
INSERT INTO cargo_shipments VALUES (9647319, 823648, 4, 49516, 65220, 588.0666336313778);
INSERT INTO cargo_shipments VALUES (2551308, 522660, 2, 15885, 75464, 419.02299116521147);
INSERT INTO cargo_shipments VALUES (8740263, 100381, 2, 48862, 85877, 397.86422045524307);
INSERT INTO cargo_shipments VALUES (9775341, 979069, 4, 35883, 87275, 235.33800919293103);
INSERT INTO cargo_shipments VALUES (8181964, 352275, 2, 16737, 14610, 430.52578655757003);
INSERT INTO cargo_shipments VALUES (3314342, 223387, 3, 8425, 86675, 483.3228059673414);
INSERT INTO cargo_shipments VALUES (5637527, 907888, 4, 10762, 46867, 44.201897675464785);
INSERT INTO cargo_shipments VALUES (5590098, 401111, 3, 28407, 84548, 845.8957999941236);
INSERT INTO cargo_shipments VALUES (6234902, 919981, 4, 35100, 62571, 395.148611636025);
INSERT INTO cargo_shipments VALUES (2582793, 771843, 1, 14535, 63024, 476.12309918725083);
INSERT INTO cargo_shipments VALUES (3536242, 611867, 3, 45534, 49697, 259.86244298312266);
INSERT INTO cargo_shipments VALUES (2923625, 789009, 4, 18761, 96689, 590.6084383256676);
INSERT INTO cargo_shipments VALUES (5765892, 972730, 1, 9634, 63723, 878.9058204572651);
INSERT INTO cargo_shipments VALUES (2805621, 649187, 4, 21427, 21345, 874.1478760773285);
INSERT INTO cargo_shipments VALUES (3401064, 868475, 4, 13620, 84548, 314.0076006402094);
INSERT INTO cargo_shipments VALUES (3221641, 499549, 4, 45682, 26205, 617.720810688949);
INSERT INTO cargo_shipments VALUES (8698877, 739166, 4, 29174, 48064, 349.4041846174324);
INSERT INTO cargo_shipments VALUES (2888631, 419474, 1, 33612, 29214, 652.3280217400369);
INSERT INTO cargo_shipments VALUES (9620625, 198912, 3, 39389, 61725, 760.2390179520794);
INSERT INTO cargo_shipments VALUES (1412831, 335509, 1, 44541, 82515, 569.5886948571708);
INSERT INTO cargo_shipments VALUES (1669780, 467452, 2, 39526, 56235, 731.3300335801852);
INSERT INTO cargo_shipments VALUES (9320064, 462730, 3, 11578, 51112, 161.57663983508397);
INSERT INTO cargo_shipments VALUES (2833203, 739166, 2, 11986, 81155, 948.4857080140517);
INSERT INTO cargo_shipments VALUES (9768386, 868301, 3, 36500, 97176, 537.2842478291107);
INSERT INTO cargo_shipments VALUES (8991939, 499549, 4, 32056, 47837, 89.62447115896666);
INSERT INTO cargo_shipments VALUES (7500510, 182603, 3, 3604, 42107, 502.95191324761646);
INSERT INTO cargo_shipments VALUES (6048226, 220078, 3, 19775, 34865, 906.5440524998317);
INSERT INTO cargo_shipments VALUES (6085354, 144902, 1, 24124, 66333, 778.4452825394675);
INSERT INTO cargo_shipments VALUES (3006091, 199409, 2, 25810, 49501, 709.4263942068307);
INSERT INTO cargo_shipments VALUES (9389006, 781555, 1, 45457, 74696, 545.2045602916977);
INSERT INTO cargo_shipments VALUES (4405496, 667852, 4, 45827, 54903, 392.5767054985039);
INSERT INTO cargo_shipments VALUES (4069579, 831293, 4, 12979, 42849, 900.4276118952424);
INSERT INTO cargo_shipments VALUES (5289403, 964011, 2, 22619, 65220, 718.1538983352007);
INSERT INTO cargo_shipments VALUES (8340198, 710699, 2, 9514, 21453, 959.1875268749552);
INSERT INTO cargo_shipments VALUES (7621753, 715102, 2, 41981, 82936, 909.9337860211588);
INSERT INTO cargo_shipments VALUES (2752380, 144326, 2, 46286, 52425, 848.4361310295649);
INSERT INTO cargo_shipments VALUES (2462040, 847738, 3, 5091, 21345, 987.6610173714781);
INSERT INTO cargo_shipments VALUES (9689346, 736655, 1, 19423, 49501, 893.8111678031202);
INSERT INTO cargo_shipments VALUES (1472775, 881345, 2, 42855, 97176, 708.7650101801743);
INSERT INTO cargo_shipments VALUES (8143255, 127898, 4, 44597, 51805, 768.7017806887674);
INSERT INTO cargo_shipments VALUES (9411219, 872061, 4, 3094, 82515, 753.2758915425173);
INSERT INTO cargo_shipments VALUES (7899836, 544507, 3, 38596, 84949, 224.97925459725045);
INSERT INTO cargo_shipments VALUES (2015707, 847738, 4, 14900, 54903, 55.33869378102807);
INSERT INTO cargo_shipments VALUES (2349599, 640054, 3, 32560, 98209, 83.36317369918656);
INSERT INTO cargo_shipments VALUES (1519662, 553195, 4, 23714, 66951, 906.7007208218346);
INSERT INTO cargo_shipments VALUES (1848810, 334298, 4, 44131, 55424, 601.8029587115828);
INSERT INTO cargo_shipments VALUES (2523831, 678370, 3, 47737, 97736, 801.9416309866209);
INSERT INTO cargo_shipments VALUES (6018061, 409059, 1, 40117, 66951, 110.34886595938454);
INSERT INTO cargo_shipments VALUES (5680395, 910787, 3, 5833, 74696, 734.032078829458);
INSERT INTO cargo_shipments VALUES (1644521, 884581, 1, 37718, 32806, 407.6061071700081);
INSERT INTO cargo_shipments VALUES (1611398, 473444, 4, 4185, 29214, 343.831757576575);
INSERT INTO cargo_shipments VALUES (3470891, 907888, 3, 37153, 21453, 321.13438111486823);
INSERT INTO cargo_shipments VALUES (4108242, 554214, 4, 49018, 34865, 287.09530915417605);
INSERT INTO cargo_shipments VALUES (6235988, 780690, 3, 38892, 35777, 828.3502491757718);
INSERT INTO cargo_shipments VALUES (8340887, 428390, 2, 26808, 33428, 698.878494321294);
INSERT INTO cargo_shipments VALUES (1725223, 902758, 3, 26520, 20047, 717.6185085453692);
INSERT INTO cargo_shipments VALUES (3836982, 239732, 4, 2503, 66462, 229.87183099123098);
INSERT INTO cargo_shipments VALUES (5510990, 355080, 2, 47997, 15526, 356.1437566686528);
INSERT INTO cargo_shipments VALUES (4631420, 413771, 4, 48828, 66333, 853.4353170011045);
INSERT INTO cargo_shipments VALUES (8717099, 818296, 4, 29513, 61113, 351.4557577653602);
INSERT INTO cargo_shipments VALUES (1867528, 702067, 1, 41896, 67860, 758.9174281653368);
INSERT INTO cargo_shipments VALUES (6234181, 932662, 4, 22304, 45648, 217.0746779868088);
INSERT INTO cargo_shipments VALUES (1713988, 216184, 4, 37149, 71827, 710.454691642801);
INSERT INTO cargo_shipments VALUES (9593660, 207537, 1, 35925, 81155, 757.6557502036579);
INSERT INTO cargo_shipments VALUES (1372159, 846216, 4, 33397, 36521, 82.32660992565799);
INSERT INTO cargo_shipments VALUES (8320726, 842523, 2, 8265, 36493, 229.117925965313);
INSERT INTO cargo_shipments VALUES (5554298, 144902, 1, 13799, 18226, 278.4710053349022);
INSERT INTO cargo_shipments VALUES (1568543, 870411, 4, 49625, 57379, 393.5814123262823);
INSERT INTO cargo_shipments VALUES (6500967, 879851, 4, 3754, 45808, 962.834971631117);
INSERT INTO cargo_shipments VALUES (2243115, 363484, 1, 30142, 12286, 376.99895100392314);
INSERT INTO cargo_shipments VALUES (3540885, 189658, 1, 36316, 61113, 960.0755696573785);
INSERT INTO cargo_shipments VALUES (5208928, 831293, 1, 22444, 20233, 360.35535112066077);
INSERT INTO cargo_shipments VALUES (4927511, 611867, 3, 7299, 27484, 212.3670303345131);
INSERT INTO cargo_shipments VALUES (2313152, 959561, 3, 21064, 61725, 83.80977266328871);
INSERT INTO cargo_shipments VALUES (7167283, 847738, 4, 39323, 51112, 485.29861938352536);
INSERT INTO cargo_shipments VALUES (7446886, 467452, 1, 1980, 17241, 385.84662849071304);
INSERT INTO cargo_shipments VALUES (9019642, 817336, 2, 44865, 25955, 164.90058709965317);
INSERT INTO cargo_shipments VALUES (3697523, 735675, 3, 7361, 74696, 964.2332577148301);
INSERT INTO cargo_shipments VALUES (7537349, 712697, 1, 34253, 85737, 256.94260189619354);
INSERT INTO cargo_shipments VALUES (6490161, 817336, 2, 34770, 55602, 482.6433235623786);
INSERT INTO cargo_shipments VALUES (6962565, 536224, 1, 30479, 75464, 342.3984112708327);
INSERT INTO cargo_shipments VALUES (2843386, 435332, 1, 36322, 82515, 765.6235282837547);
INSERT INTO cargo_shipments VALUES (5686601, 780690, 4, 36147, 71823, 505.2300326197515);
INSERT INTO cargo_shipments VALUES (7540250, 101360, 4, 33212, 77060, 613.2056363801504);
INSERT INTO cargo_shipments VALUES (1085398, 557963, 2, 34947, 54244, 635.992743754921);
INSERT INTO cargo_shipments VALUES (5234669, 735675, 3, 10419, 49697, 762.5393369458723);
INSERT INTO cargo_shipments VALUES (8658764, 570015, 1, 14197, 53737, 145.73671161035372);
INSERT INTO cargo_shipments VALUES (2657199, 498027, 2, 25399, 72515, 897.765774041884);
INSERT INTO cargo_shipments VALUES (2248075, 739166, 1, 41872, 66951, 219.30251500869824);
INSERT INTO cargo_shipments VALUES (6242111, 355466, 4, 3393, 82936, 329.9667974643801);
INSERT INTO cargo_shipments VALUES (8773965, 896117, 1, 40242, 94264, 756.1679639747791);
INSERT INTO cargo_shipments VALUES (1935584, 473444, 3, 39871, 75464, 228.58401539796125);
INSERT INTO cargo_shipments VALUES (3836195, 750200, 1, 31290, 42107, 879.2150560377032);
INSERT INTO cargo_shipments VALUES (8580004, 739166, 2, 6266, 98121, 737.8217185483142);
INSERT INTO cargo_shipments VALUES (4597098, 877301, 4, 15652, 42972, 101.09146638068323);
INSERT INTO cargo_shipments VALUES (2851459, 473444, 1, 28647, 29044, 515.5560495930943);
INSERT INTO cargo_shipments VALUES (4667386, 610610, 2, 14617, 33903, 120.37977570796798);
INSERT INTO cargo_shipments VALUES (7818938, 804478, 1, 49311, 31956, 856.6716943748868);
INSERT INTO cargo_shipments VALUES (5039452, 304022, 2, 3724, 54244, 518.3876615804336);
INSERT INTO cargo_shipments VALUES (6519203, 435332, 1, 19935, 74696, 662.320019886648);
INSERT INTO cargo_shipments VALUES (3161799, 865688, 2, 33137, 47837, 728.3485428397452);
INSERT INTO cargo_shipments VALUES (5031252, 220078, 2, 46921, 63277, 788.2917756767217);
INSERT INTO cargo_shipments VALUES (7858900, 748124, 1, 26782, 66951, 28.188421164142994);
INSERT INTO cargo_shipments VALUES (9438140, 194994, 1, 20543, 47502, 454.4868817240296);
INSERT INTO cargo_shipments VALUES (1693144, 884581, 2, 35907, 20047, 686.5246240819026);
INSERT INTO cargo_shipments VALUES (6709299, 868301, 2, 44348, 22365, 863.7190803676563);
INSERT INTO cargo_shipments VALUES (3137779, 266071, 1, 30055, 85737, 167.74570459542116);
INSERT INTO cargo_shipments VALUES (5819881, 212613, 3, 41715, 66333, 590.4014465296617);
INSERT INTO cargo_shipments VALUES (4610700, 502902, 2, 25275, 72515, 206.39007810977228);
INSERT INTO cargo_shipments VALUES (7854817, 355080, 2, 17219, 82936, 496.62830627233734);
INSERT INTO cargo_shipments VALUES (2558041, 919981, 2, 12556, 42066, 879.9488178345781);
INSERT INTO cargo_shipments VALUES (2311978, 467452, 2, 24308, 65620, 834.2318322858446);
INSERT INTO cargo_shipments VALUES (1955920, 286287, 4, 43761, 98121, 269.67384978313834);
INSERT INTO cargo_shipments VALUES (5237279, 389871, 2, 2658, 71452, 166.70468859020926);
INSERT INTO cargo_shipments VALUES (8289433, 305724, 3, 13667, 14538, 60.867792651964066);
INSERT INTO cargo_shipments VALUES (7512497, 601927, 2, 14802, 63723, 462.3796137075319);
INSERT INTO cargo_shipments VALUES (9158990, 781555, 3, 26164, 22237, 500.149437682887);
INSERT INTO cargo_shipments VALUES (5028001, 124659, 4, 2177, 96689, 277.13076923907);
INSERT INTO cargo_shipments VALUES (6593415, 220392, 2, 3018, 12875, 867.0319783933289);
INSERT INTO cargo_shipments VALUES (9438489, 823648, 2, 33924, 57379, 348.9407709090088);
INSERT INTO cargo_shipments VALUES (7550622, 352275, 4, 35322, 53737, 86.06841723984293);
INSERT INTO cargo_shipments VALUES (3220859, 572409, 3, 4638, 66462, 840.7691192819702);
INSERT INTO cargo_shipments VALUES (5775284, 820457, 1, 21274, 59948, 548.8035915515156);
INSERT INTO cargo_shipments VALUES (7219908, 901333, 2, 37600, 57768, 133.1887580794544);
INSERT INTO cargo_shipments VALUES (1944083, 498027, 4, 2027, 52889, 255.1370665228242);
INSERT INTO cargo_shipments VALUES (5708132, 332441, 2, 34923, 36521, 810.4623557810648);
INSERT INTO cargo_shipments VALUES (4801836, 961218, 4, 22183, 47502, 70.55561181149194);
INSERT INTO cargo_shipments VALUES (1592180, 305724, 4, 49520, 21345, 593.8435368940661);
INSERT INTO cargo_shipments VALUES (9925585, 712697, 1, 46796, 66608, 982.3625455071359);
INSERT INTO cargo_shipments VALUES (3905083, 939553, 2, 12078, 66333, 986.7258756698557);
INSERT INTO cargo_shipments VALUES (1669641, 466252, 2, 30882, 42107, 689.4245429417825);
INSERT INTO cargo_shipments VALUES (7513023, 266071, 3, 38391, 72515, 323.6852342497798);
INSERT INTO cargo_shipments VALUES (4832395, 885478, 3, 18148, 60251, 576.4976860793204);
INSERT INTO cargo_shipments VALUES (8763769, 403843, 4, 15212, 22237, 36.45388544681205);
INSERT INTO cargo_shipments VALUES (6035271, 642054, 1, 28924, 55602, 849.0726825226208);
INSERT INTO cargo_shipments VALUES (3885674, 872442, 1, 18916, 49697, 657.1847812818318);
INSERT INTO cargo_shipments VALUES (5928631, 817606, 1, 32937, 29044, 159.1077960113536);
INSERT INTO cargo_shipments VALUES (3917014, 710699, 3, 33443, 82936, 431.37227487135686);
INSERT INTO cargo_shipments VALUES (2125665, 959561, 2, 31894, 72155, 426.647459378532);
INSERT INTO cargo_shipments VALUES (6368044, 195092, 3, 6956, 66462, 966.7020723066831);
INSERT INTO cargo_shipments VALUES (7532235, 101360, 4, 38255, 22237, 805.1610983397343);
INSERT INTO cargo_shipments VALUES (4793997, 124026, 2, 14711, 57379, 148.75417000553858);
INSERT INTO cargo_shipments VALUES (9008646, 611675, 4, 24969, 26205, 49.67803990512287);
INSERT INTO cargo_shipments VALUES (1298946, 640054, 1, 4611, 71452, 122.32679599797913);
INSERT INTO cargo_shipments VALUES (7230525, 725995, 4, 11561, 21345, 532.0135411499845);
INSERT INTO cargo_shipments VALUES (4077834, 846216, 3, 24233, 49553, 938.1211536379321);
INSERT INTO cargo_shipments VALUES (3260071, 199409, 2, 7016, 85655, 60.932017845885866);
INSERT INTO cargo_shipments VALUES (2441168, 710699, 4, 34467, 61725, 39.00450562193214);
INSERT INTO cargo_shipments VALUES (3821706, 842523, 2, 10665, 53737, 792.3381940544341);
INSERT INTO cargo_shipments VALUES (8379562, 976121, 2, 15625, 55424, 425.79864485386474);
INSERT INTO cargo_shipments VALUES (8223632, 868301, 1, 7561, 12286, 469.39102938361333);
INSERT INTO cargo_shipments VALUES (2749322, 952030, 2, 24494, 41894, 887.3825986978038);
INSERT INTO cargo_shipments VALUES (6760614, 615943, 2, 1353, 59681, 748.0919240968258);
INSERT INTO cargo_shipments VALUES (3552695, 401111, 3, 46208, 95178, 295.0882760946627);
INSERT INTO cargo_shipments VALUES (4791742, 330409, 4, 33170, 42972, 397.83576113895947);
INSERT INTO cargo_shipments VALUES (4067786, 324240, 4, 8761, 95764, 851.6097609710793);
INSERT INTO cargo_shipments VALUES (5065447, 570015, 2, 27828, 33903, 226.1338391049663);
INSERT INTO cargo_shipments VALUES (2960958, 972730, 4, 2294, 66333, 109.63015201269654);
INSERT INTO cargo_shipments VALUES (6651255, 743409, 1, 16962, 33750, 636.7896679743405);
INSERT INTO cargo_shipments VALUES (9082444, 147667, 2, 14535, 29214, 148.13864023073364);
INSERT INTO cargo_shipments VALUES (4501733, 976121, 2, 23148, 42972, 537.046728163541);
INSERT INTO cargo_shipments VALUES (9020125, 976121, 1, 24339, 51260, 616.022392374925);
INSERT INTO cargo_shipments VALUES (2522602, 286287, 2, 18525, 46867, 337.774656344416);
INSERT INTO cargo_shipments VALUES (3934254, 682008, 4, 33830, 33428, 493.50662291112235);
INSERT INTO cargo_shipments VALUES (9953036, 322701, 3, 30965, 94264, 917.7928595899612);
INSERT INTO cargo_shipments VALUES (7097664, 736655, 3, 27627, 71690, 984.7851396955808);
INSERT INTO cargo_shipments VALUES (8409013, 305724, 1, 5607, 22237, 251.15856408193605);
INSERT INTO cargo_shipments VALUES (8000996, 827520, 4, 8816, 78865, 463.7625169915862);
INSERT INTO cargo_shipments VALUES (2490407, 484111, 4, 33573, 57379, 168.64401255292972);
INSERT INTO cargo_shipments VALUES (6570531, 522660, 1, 14620, 41894, 293.1721566779353);
INSERT INTO cargo_shipments VALUES (5069251, 889070, 3, 28966, 18232, 729.4202596467147);
INSERT INTO cargo_shipments VALUES (3480216, 335509, 1, 40102, 17241, 565.979314533474);
INSERT INTO cargo_shipments VALUES (7316729, 726062, 3, 16033, 84548, 272.1718712435287);
INSERT INTO cargo_shipments VALUES (3084849, 117940, 3, 48839, 54903, 48.450449666923134);
INSERT INTO cargo_shipments VALUES (1938855, 286287, 1, 12130, 53737, 632.7923895364905);
INSERT INTO cargo_shipments VALUES (9830029, 165347, 2, 13689, 82936, 590.5296887843065);
INSERT INTO cargo_shipments VALUES (5716923, 288848, 2, 33463, 20047, 169.44095194729846);
INSERT INTO cargo_shipments VALUES (2285927, 124026, 4, 28861, 98121, 592.1910998162131);
INSERT INTO cargo_shipments VALUES (4258589, 453779, 4, 3970, 45808, 43.55933176594318);
INSERT INTO cargo_shipments VALUES (9341281, 719676, 4, 37838, 62571, 51.19995643344433);
INSERT INTO cargo_shipments VALUES (5821707, 710699, 1, 28615, 45112, 44.79187434022447);
INSERT INTO cargo_shipments VALUES (2533967, 939441, 1, 26283, 81155, 82.40387750409539);
INSERT INTO cargo_shipments VALUES (6567114, 907888, 4, 41662, 12875, 816.8052469406028);
INSERT INTO cargo_shipments VALUES (9881659, 742722, 3, 29153, 31956, 300.74107701005147);
INSERT INTO cargo_shipments VALUES (9314327, 818296, 2, 35487, 77832, 698.7814646127284);
INSERT INTO cargo_shipments VALUES (5551997, 883158, 1, 31365, 81155, 78.91493079495027);
INSERT INTO cargo_shipments VALUES (3703451, 667852, 1, 2168, 50980, 492.61536953411525);
INSERT INTO cargo_shipments VALUES (2666879, 901333, 3, 40825, 18232, 713.4912961937645);
INSERT INTO cargo_shipments VALUES (1006129, 502118, 4, 31000, 40837, 332.0669152938853);
INSERT INTO cargo_shipments VALUES (3862367, 889070, 3, 2951, 88327, 981.9095766859382);
INSERT INTO cargo_shipments VALUES (6858013, 857469, 3, 24774, 41077, 819.1205480702457);
INSERT INTO cargo_shipments VALUES (7115763, 451449, 2, 46988, 86675, 562.0579111864811);
INSERT INTO cargo_shipments VALUES (8766770, 742722, 2, 15140, 84536, 166.12429069619174);
INSERT INTO cargo_shipments VALUES (5320880, 122064, 2, 8311, 72515, 578.4414689245732);
INSERT INTO cargo_shipments VALUES (6881984, 591892, 4, 22774, 17241, 355.1924588627037);
INSERT INTO cargo_shipments VALUES (5047368, 666705, 3, 46971, 27484, 71.37818790309969);
INSERT INTO cargo_shipments VALUES (9777053, 902758, 1, 24588, 49553, 367.4615105762792);
INSERT INTO cargo_shipments VALUES (8347022, 935374, 3, 28965, 29218, 219.9034544757531);
INSERT INTO cargo_shipments VALUES (9469495, 277560, 4, 17522, 51260, 3.9223825232809206);
INSERT INTO cargo_shipments VALUES (6495906, 979069, 3, 22178, 77060, 32.37593031572761);
INSERT INTO cargo_shipments VALUES (6902261, 322182, 3, 17655, 71690, 760.610258723178);
INSERT INTO cargo_shipments VALUES (8741167, 847738, 2, 19024, 66195, 303.22462504840166);
INSERT INTO cargo_shipments VALUES (5506850, 266071, 1, 6288, 96689, 96.54221511789962);
INSERT INTO cargo_shipments VALUES (1932596, 611867, 4, 40861, 94264, 820.9399799921962);
INSERT INTO cargo_shipments VALUES (3965212, 147667, 1, 31173, 50980, 232.64752637462328);
INSERT INTO cargo_shipments VALUES (9360552, 195092, 3, 21150, 82515, 802.1612116614095);
INSERT INTO cargo_shipments VALUES (6964770, 187439, 2, 28183, 66462, 869.142122941947);
INSERT INTO cargo_shipments VALUES (5574185, 211911, 4, 28837, 33903, 345.63800322549855);
INSERT INTO cargo_shipments VALUES (4108207, 410704, 1, 39085, 25955, 727.974579205236);
INSERT INTO cargo_shipments VALUES (9865147, 324993, 2, 19198, 65814, 757.9878523765341);
INSERT INTO cargo_shipments VALUES (7736682, 277560, 1, 9280, 26396, 234.9799302550708);
INSERT INTO cargo_shipments VALUES (5805524, 936981, 1, 44192, 85737, 43.80162722924996);
INSERT INTO cargo_shipments VALUES (7261299, 135448, 1, 21631, 55424, 532.5050651971176);
INSERT INTO cargo_shipments VALUES (1646564, 943177, 1, 45984, 78865, 397.18361221837404);
INSERT INTO cargo_shipments VALUES (8175481, 499549, 3, 26625, 61725, 74.24803326406571);
INSERT INTO cargo_shipments VALUES (2710551, 122064, 2, 2823, 15526, 915.4134942832306);
INSERT INTO cargo_shipments VALUES (7578393, 583851, 1, 45174, 74102, 39.591828838117294);
INSERT INTO cargo_shipments VALUES (5751178, 991874, 3, 16163, 42849, 730.985063627011);
INSERT INTO cargo_shipments VALUES (2183045, 781555, 3, 48889, 84949, 328.89827902080435);
INSERT INTO cargo_shipments VALUES (3997684, 736655, 4, 9248, 64256, 911.3896834116571);
INSERT INTO cargo_shipments VALUES (4250449, 401111, 2, 32466, 80704, 887.0812968061012);
INSERT INTO cargo_shipments VALUES (5206707, 161951, 2, 28406, 82802, 60.68438724055702);
INSERT INTO cargo_shipments VALUES (7553702, 553065, 2, 47684, 75464, 689.3802749522487);
INSERT INTO cargo_shipments VALUES (4648718, 557963, 4, 24054, 51805, 445.70212296354595);
INSERT INTO cargo_shipments VALUES (6719183, 466252, 2, 35137, 71823, 481.29937812603055);
INSERT INTO cargo_shipments VALUES (6923806, 719676, 1, 33109, 60251, 640.4572416647673);
INSERT INTO cargo_shipments VALUES (5906680, 419474, 2, 45942, 51112, 323.89640929075125);
INSERT INTO cargo_shipments VALUES (5820341, 495864, 2, 35675, 51379, 792.6104541834144);
INSERT INTO cargo_shipments VALUES (7833210, 682008, 4, 30892, 36521, 811.9631217596296);
INSERT INTO cargo_shipments VALUES (6719372, 935528, 3, 17736, 45648, 247.16422696827632);
INSERT INTO cargo_shipments VALUES (7928210, 910787, 4, 49384, 80704, 955.2073669519185);
INSERT INTO cargo_shipments VALUES (8894073, 868301, 3, 34293, 82030, 266.7373256177534);
INSERT INTO cargo_shipments VALUES (6974354, 409059, 4, 36390, 27641, 53.83267297335248);
INSERT INTO cargo_shipments VALUES (4230785, 846216, 1, 29338, 74696, 319.7326439375826);
INSERT INTO cargo_shipments VALUES (3114538, 525747, 3, 27825, 86047, 208.80272372408305);
INSERT INTO cargo_shipments VALUES (4527182, 583527, 4, 22636, 54244, 474.0143115370795);
INSERT INTO cargo_shipments VALUES (6606633, 991874, 3, 42281, 53737, 156.66284854491474);
INSERT INTO cargo_shipments VALUES (9253535, 743409, 4, 7667, 82936, 379.38837053708517);
INSERT INTO cargo_shipments VALUES (1417415, 216184, 4, 1976, 18232, 77.57048871682403);
INSERT INTO cargo_shipments VALUES (6909270, 872442, 2, 2746, 36493, 992.4408933570055);
INSERT INTO cargo_shipments VALUES (5402824, 919981, 1, 46266, 29214, 436.3313532278449);
INSERT INTO cargo_shipments VALUES (5191488, 220078, 4, 4389, 98121, 867.4484087542112);
INSERT INTO cargo_shipments VALUES (2996466, 945155, 4, 41739, 54903, 187.18818401913484);
INSERT INTO cargo_shipments VALUES (5089918, 959561, 2, 24571, 40837, 640.7606222122442);
INSERT INTO cargo_shipments VALUES (4246070, 499549, 4, 11871, 81603, 168.80485031151338);
INSERT INTO cargo_shipments VALUES (1874153, 488376, 4, 2698, 32806, 222.85558117215498);
INSERT INTO cargo_shipments VALUES (3166412, 283069, 4, 30529, 74696, 705.2655104012107);
INSERT INTO cargo_shipments VALUES (4725544, 256080, 2, 6221, 61113, 257.4572678999616);
INSERT INTO cargo_shipments VALUES (2366758, 500983, 2, 5857, 71823, 960.4978668699466);
INSERT INTO cargo_shipments VALUES (9525438, 573423, 1, 13551, 84351, 922.694925160589);
INSERT INTO cargo_shipments VALUES (5687023, 467452, 1, 5881, 85737, 696.9119699284472);
INSERT INTO cargo_shipments VALUES (1438232, 332441, 4, 41201, 55424, 657.4708333802771);
INSERT INTO cargo_shipments VALUES (6622223, 124659, 4, 32439, 41894, 84.43535919065481);
INSERT INTO cargo_shipments VALUES (8911834, 360292, 2, 13650, 12286, 917.422422151653);
INSERT INTO cargo_shipments VALUES (4142506, 322331, 1, 47495, 14538, 193.6114966575625);
INSERT INTO cargo_shipments VALUES (5983945, 943177, 3, 19476, 26205, 888.2535595480283);
INSERT INTO cargo_shipments VALUES (4194543, 896117, 2, 32568, 62571, 536.3718073949058);
INSERT INTO cargo_shipments VALUES (7746525, 553195, 1, 9443, 85737, 797.9871904391646);
INSERT INTO cargo_shipments VALUES (9986267, 282513, 1, 9698, 65220, 223.15979443362454);
INSERT INTO cargo_shipments VALUES (2060058, 223387, 1, 22627, 63277, 455.7554210539972);
INSERT INTO cargo_shipments VALUES (4188959, 329197, 4, 17671, 98209, 84.64556775245002);
INSERT INTO cargo_shipments VALUES (9552955, 578776, 1, 33691, 94459, 666.351291610344);
INSERT INTO cargo_shipments VALUES (7628024, 322701, 4, 15985, 62571, 485.5663639828874);
INSERT INTO cargo_shipments VALUES (5088537, 870411, 1, 12084, 22237, 162.26903608025046);
INSERT INTO cargo_shipments VALUES (3102132, 212613, 4, 22037, 97176, 562.4716763713727);
INSERT INTO cargo_shipments VALUES (4310878, 589906, 3, 4301, 53737, 847.2720677356958);
INSERT INTO cargo_shipments VALUES (6633310, 598941, 3, 44070, 65220, 132.36833483432187);
INSERT INTO cargo_shipments VALUES (7620624, 583527, 4, 6823, 42107, 420.75684817156065);
INSERT INTO cargo_shipments VALUES (9893742, 322331, 3, 27714, 42972, 550.6102577701535);
INSERT INTO cargo_shipments VALUES (2841104, 943177, 2, 39916, 65220, 784.5929952741782);
INSERT INTO cargo_shipments VALUES (8850109, 262884, 3, 11609, 77060, 590.4004974242782);
INSERT INTO cargo_shipments VALUES (9018594, 423369, 4, 5684, 52889, 753.5791907541544);
INSERT INTO cargo_shipments VALUES (1453110, 428390, 2, 22486, 51379, 303.5054567995241);
INSERT INTO cargo_shipments VALUES (8071800, 378301, 1, 22894, 74696, 473.39416433859105);
INSERT INTO cargo_shipments VALUES (1806285, 296256, 1, 47110, 81155, 160.64499300964496);
INSERT INTO cargo_shipments VALUES (5562127, 335509, 4, 5963, 14610, 972.4894022300383);
INSERT INTO cargo_shipments VALUES (9542246, 453779, 4, 36760, 47502, 989.4829824880634);
INSERT INTO cargo_shipments VALUES (6488136, 553065, 3, 49998, 82515, 9.020201937944282);
INSERT INTO cargo_shipments VALUES (2721137, 100782, 2, 16059, 39789, 512.1935642465958);
INSERT INTO cargo_shipments VALUES (9342725, 335509, 2, 20418, 42849, 635.7132302060671);
INSERT INTO cargo_shipments VALUES (4393452, 857469, 3, 47344, 29218, 539.4400648972696);
INSERT INTO cargo_shipments VALUES (8326754, 913292, 2, 16054, 68433, 171.89044097346095);
INSERT INTO cargo_shipments VALUES (8615738, 433728, 1, 4780, 55602, 523.9200251456126);
INSERT INTO cargo_shipments VALUES (2137088, 211993, 3, 42584, 36493, 477.3069048231635);
INSERT INTO cargo_shipments VALUES (8954940, 135448, 4, 17493, 21404, 870.0666477630053);
INSERT INTO cargo_shipments VALUES (1556065, 583527, 3, 1865, 63723, 179.0751864845467);
INSERT INTO cargo_shipments VALUES (1764531, 500983, 4, 29432, 64256, 148.86407991987372);
INSERT INTO cargo_shipments VALUES (6567554, 135776, 3, 15183, 55424, 244.48060819935756);
INSERT INTO cargo_shipments VALUES (4176597, 545265, 4, 32518, 29218, 439.7186643854335);
INSERT INTO cargo_shipments VALUES (7297059, 979069, 4, 47803, 61725, 246.29945678641997);
INSERT INTO cargo_shipments VALUES (5611612, 187439, 2, 12963, 35777, 138.01783248189437);
INSERT INTO cargo_shipments VALUES (6625572, 545265, 2, 29168, 94264, 563.0836180844766);
INSERT INTO cargo_shipments VALUES (3343886, 692193, 3, 27031, 26396, 573.6892869860638);
INSERT INTO cargo_shipments VALUES (8013530, 135537, 4, 17176, 71452, 241.29415248644136);
INSERT INTO cargo_shipments VALUES (6639137, 618250, 2, 25382, 61113, 185.80246604556316);
INSERT INTO cargo_shipments VALUES (2223879, 229244, 3, 33770, 36322, 580.9358970844928);
INSERT INTO cargo_shipments VALUES (1999227, 959561, 4, 10597, 95764, 316.75376552756995);
INSERT INTO cargo_shipments VALUES (9376665, 116245, 1, 18090, 59681, 857.570551686756);
INSERT INTO cargo_shipments VALUES (8059687, 710699, 4, 29464, 42849, 207.9165003266792);
INSERT INTO cargo_shipments VALUES (3073801, 239732, 2, 42180, 56449, 690.4258278151807);
INSERT INTO cargo_shipments VALUES (7228120, 918015, 2, 4611, 72515, 967.746650359809);
INSERT INTO cargo_shipments VALUES (1306603, 446239, 4, 30471, 81155, 60.95312699272715);
INSERT INTO cargo_shipments VALUES (9148970, 553065, 1, 26364, 36521, 767.9631437295184);
INSERT INTO cargo_shipments VALUES (7448228, 330409, 1, 8899, 51112, 370.3689032072184);
INSERT INTO cargo_shipments VALUES (5535285, 286287, 4, 20432, 36521, 665.2201081692632);
INSERT INTO cargo_shipments VALUES (9087598, 936981, 1, 23565, 91899, 570.0764886052834);
INSERT INTO cargo_shipments VALUES (7150046, 435332, 4, 49951, 54903, 86.60678075791527);
INSERT INTO cargo_shipments VALUES (4732557, 935374, 2, 9829, 66195, 525.1027239124126);
INSERT INTO cargo_shipments VALUES (2576268, 224385, 3, 8172, 71827, 366.2357679999797);
INSERT INTO cargo_shipments VALUES (8309574, 964011, 3, 41229, 21453, 733.3418143089493);
INSERT INTO cargo_shipments VALUES (1716070, 618250, 2, 23619, 21730, 23.275796239709212);
INSERT INTO cargo_shipments VALUES (4340742, 236563, 2, 38586, 94264, 159.92514233076204);
INSERT INTO cargo_shipments VALUES (4152480, 211911, 4, 34048, 82802, 748.7010826849202);
INSERT INTO cargo_shipments VALUES (2278811, 573423, 3, 31003, 36493, 967.4115769227045);
INSERT INTO cargo_shipments VALUES (1388564, 781555, 2, 42548, 61113, 434.9439557294131);
INSERT INTO cargo_shipments VALUES (5310331, 987360, 3, 47744, 61113, 453.14130363646467);
INSERT INTO cargo_shipments VALUES (5551285, 355080, 2, 3672, 71452, 920.1496439177198);
INSERT INTO cargo_shipments VALUES (1469355, 879851, 3, 6087, 66951, 769.1582436960464);
INSERT INTO cargo_shipments VALUES (1650966, 148747, 1, 31019, 65814, 11.844344189433698);
INSERT INTO cargo_shipments VALUES (4288384, 410704, 1, 40027, 57379, 308.4728002669438);
INSERT INTO cargo_shipments VALUES (8530168, 545265, 2, 30952, 45112, 648.7693491430967);
INSERT INTO cargo_shipments VALUES (1105685, 334298, 2, 22262, 34213, 377.14608824139094);
INSERT INTO cargo_shipments VALUES (7611311, 446239, 3, 17856, 77832, 991.6611544803098);
INSERT INTO cargo_shipments VALUES (8345034, 877301, 4, 37435, 21404, 249.11059252410638);
INSERT INTO cargo_shipments VALUES (6244777, 883158, 3, 14122, 42972, 690.2539272470195);
INSERT INTO cargo_shipments VALUES (7641133, 959561, 2, 49356, 74102, 350.24804521620047);
INSERT INTO cargo_shipments VALUES (1523083, 277560, 1, 46195, 82802, 678.0138584182196);
INSERT INTO cargo_shipments VALUES (3823546, 322701, 4, 38758, 79789, 40.93569381139939);
INSERT INTO cargo_shipments VALUES (1628293, 611867, 1, 15632, 49553, 879.4867394134485);
INSERT INTO cargo_shipments VALUES (4932703, 305724, 4, 28620, 18226, 973.6775567813257);
INSERT INTO cargo_shipments VALUES (1157568, 570015, 2, 1964, 29214, 991.9360657893367);
INSERT INTO cargo_shipments VALUES (9110438, 808959, 2, 26814, 96689, 880.9884537352115);
INSERT INTO cargo_shipments VALUES (2629797, 159819, 2, 9758, 88327, 553.127035448922);
INSERT INTO cargo_shipments VALUES (6716171, 135537, 3, 3755, 66333, 93.87222857457256);
INSERT INTO cargo_shipments VALUES (4265922, 939553, 1, 20448, 79161, 538.9202564762436);
INSERT INTO cargo_shipments VALUES (7720787, 165353, 4, 25950, 74102, 329.87437150818874);
INSERT INTO cargo_shipments VALUES (1083765, 735675, 4, 19128, 25955, 475.3129621704352);
INSERT INTO cargo_shipments VALUES (7996041, 902758, 1, 5075, 61113, 686.2918698748779);
INSERT INTO cargo_shipments VALUES (3203150, 502118, 1, 4600, 49697, 122.49268889342201);
INSERT INTO cargo_shipments VALUES (9804540, 939441, 2, 7092, 84949, 141.59573468600973);
INSERT INTO cargo_shipments VALUES (3521223, 725995, 3, 13325, 14538, 905.615803884722);
INSERT INTO cargo_shipments VALUES (2605443, 656315, 4, 18285, 95959, 493.0936567026307);
INSERT INTO cargo_shipments VALUES (9287240, 611867, 2, 30290, 52889, 939.1507773338499);
INSERT INTO cargo_shipments VALUES (8731211, 836637, 1, 39030, 60251, 834.02838709433);
INSERT INTO cargo_shipments VALUES (5764168, 881345, 4, 31998, 65814, 723.3697415697623);
INSERT INTO cargo_shipments VALUES (7352877, 513920, 1, 34653, 41077, 588.5233135893207);
INSERT INTO cargo_shipments VALUES (9558241, 902758, 3, 1364, 25151, 674.9112535013421);
INSERT INTO cargo_shipments VALUES (6334504, 502118, 1, 12199, 59948, 663.0569848954469);
INSERT INTO cargo_shipments VALUES (2265042, 961218, 4, 42103, 15526, 189.8349691092338);
INSERT INTO cargo_shipments VALUES (2579782, 416613, 2, 42341, 62571, 114.71397259340176);
INSERT INTO cargo_shipments VALUES (1947922, 545265, 3, 9306, 78865, 756.1146531140475);
INSERT INTO cargo_shipments VALUES (5765425, 789009, 3, 46624, 27484, 805.4462741047929);
INSERT INTO cargo_shipments VALUES (4262981, 896117, 3, 48341, 59681, 693.1894948422837);
INSERT INTO cargo_shipments VALUES (5865329, 935374, 3, 27672, 42849, 981.1857249389689);
INSERT INTO cargo_shipments VALUES (1278118, 865688, 2, 45999, 80704, 139.96895612446804);
INSERT INTO cargo_shipments VALUES (5874587, 733320, 3, 48362, 45112, 577.6973705130126);
INSERT INTO cargo_shipments VALUES (1535953, 872442, 4, 20873, 87275, 542.7483554024046);
INSERT INTO cargo_shipments VALUES (5572710, 702067, 2, 16506, 66608, 138.80729214805032);
INSERT INTO cargo_shipments VALUES (1840658, 207537, 1, 6360, 62571, 640.9145684968305);
INSERT INTO cargo_shipments VALUES (8796479, 211911, 4, 13966, 73043, 232.90919587877534);
INSERT INTO cargo_shipments VALUES (4089635, 702067, 2, 19010, 71452, 628.3136818460932);
INSERT INTO cargo_shipments VALUES (7336399, 943177, 2, 36983, 84949, 958.9949374702205);
INSERT INTO cargo_shipments VALUES (8157741, 151734, 2, 33736, 73043, 974.2526056266112);
INSERT INTO cargo_shipments VALUES (8979841, 563460, 3, 11581, 65620, 571.8299312160062);
INSERT INTO cargo_shipments VALUES (8907714, 211911, 3, 14580, 41894, 82.16820541409653);
INSERT INTO cargo_shipments VALUES (1587485, 322701, 2, 1054, 17241, 452.5587832853391);
INSERT INTO cargo_shipments VALUES (9156320, 135848, 1, 1532, 42066, 559.6848387744823);
INSERT INTO cargo_shipments VALUES (4137553, 749647, 2, 7333, 71690, 428.20880969565565);
INSERT INTO cargo_shipments VALUES (5903219, 330409, 1, 7824, 59948, 525.0420054384101);
INSERT INTO cargo_shipments VALUES (5363451, 416613, 3, 14965, 12286, 566.7667979671211);
INSERT INTO cargo_shipments VALUES (9906619, 842523, 4, 44256, 81603, 523.3469842224354);
INSERT INTO cargo_shipments VALUES (5599854, 563653, 3, 44726, 95764, 730.6169303221002);
INSERT INTO cargo_shipments VALUES (9754337, 151734, 4, 22856, 51112, 297.73116161179735);
INSERT INTO cargo_shipments VALUES (4275875, 502902, 4, 48669, 27641, 481.45961631834444);
INSERT INTO cargo_shipments VALUES (7434433, 573423, 2, 43038, 45808, 857.8183642970654);
INSERT INTO cargo_shipments VALUES (1592028, 749647, 2, 34076, 84351, 419.2157638223697);
INSERT INTO cargo_shipments VALUES (1571344, 907888, 3, 22421, 54903, 523.4608861891724);
INSERT INTO cargo_shipments VALUES (7881617, 446239, 1, 14633, 85655, 455.1123770368235);
INSERT INTO cargo_shipments VALUES (2675549, 583527, 2, 7834, 66195, 192.3389274968287);
INSERT INTO cargo_shipments VALUES (2219098, 902758, 4, 2967, 41894, 364.67873130983077);
INSERT INTO cargo_shipments VALUES (2055225, 808959, 2, 45404, 34213, 752.1756837188714);
INSERT INTO cargo_shipments VALUES (4501906, 410704, 4, 46444, 66195, 216.19498060521624);
INSERT INTO cargo_shipments VALUES (6173009, 611867, 1, 36640, 49697, 627.8693620680497);
INSERT INTO cargo_shipments VALUES (7062534, 847738, 1, 32641, 63024, 262.31969697764646);
INSERT INTO cargo_shipments VALUES (6743561, 236785, 1, 4569, 21404, 310.97065716213046);
INSERT INTO cargo_shipments VALUES (1668203, 972730, 2, 41681, 39789, 816.8602307966167);
INSERT INTO cargo_shipments VALUES (4278506, 135448, 4, 30624, 29218, 431.42201436920504);
INSERT INTO cargo_shipments VALUES (5529590, 321330, 3, 20056, 17349, 782.0067384917709);
INSERT INTO cargo_shipments VALUES (4757819, 818296, 4, 6346, 71690, 585.068527338592);
INSERT INTO cargo_shipments VALUES (9735793, 288848, 4, 13792, 71690, 812.2809110398241);
INSERT INTO cargo_shipments VALUES (4923494, 223387, 4, 28808, 82030, 830.3634897848543);
INSERT INTO cargo_shipments VALUES (1556072, 749647, 1, 15714, 33428, 568.3672429736869);
INSERT INTO cargo_shipments VALUES (7373094, 827520, 3, 6818, 82515, 892.54899368376);
INSERT INTO cargo_shipments VALUES (4337309, 320198, 1, 44845, 14610, 832.6321925649718);
INSERT INTO cargo_shipments VALUES (5138037, 461874, 2, 14582, 17241, 865.2643519419466);
INSERT INTO cargo_shipments VALUES (9388994, 545265, 4, 17656, 86675, 70.68426303963061);
INSERT INTO cargo_shipments VALUES (5452491, 129469, 2, 41703, 45648, 486.1571184650649);
INSERT INTO cargo_shipments VALUES (2271637, 522660, 1, 31405, 95764, 176.21002845788004);
INSERT INTO cargo_shipments VALUES (9803081, 990116, 4, 25853, 25955, 517.4286287137754);
INSERT INTO cargo_shipments VALUES (3873117, 788510, 4, 5525, 18232, 918.9720480462536);
INSERT INTO cargo_shipments VALUES (9526089, 288848, 3, 46008, 64256, 996.0825627352237);
INSERT INTO cargo_shipments VALUES (1963679, 502118, 2, 21798, 51112, 70.10781371842367);
INSERT INTO cargo_shipments VALUES (7031123, 305724, 4, 48397, 29214, 194.71170728390774);
INSERT INTO cargo_shipments VALUES (8266955, 100381, 2, 34843, 21404, 346.88945968749476);
INSERT INTO cargo_shipments VALUES (4028709, 660535, 3, 46431, 59948, 10.582656218801056);
INSERT INTO cargo_shipments VALUES (7460191, 583527, 3, 41305, 66951, 877.8374082391242);
INSERT INTO cargo_shipments VALUES (9975370, 557963, 3, 25365, 21730, 443.9020719003777);
INSERT INTO cargo_shipments VALUES (2691287, 540015, 2, 26711, 51379, 360.3211636299576);
INSERT INTO cargo_shipments VALUES (5811936, 660535, 3, 9191, 84949, 164.27339413066844);
INSERT INTO cargo_shipments VALUES (8648780, 423369, 1, 20947, 47502, 109.25973704047142);
INSERT INTO cargo_shipments VALUES (1830214, 901333, 3, 42198, 27641, 672.7870173285485);
INSERT INTO cargo_shipments VALUES (5689199, 122064, 2, 16131, 81603, 585.8600506655679);
INSERT INTO cargo_shipments VALUES (5193244, 959561, 2, 20558, 63024, 908.3357596149677);
INSERT INTO cargo_shipments VALUES (9338449, 525218, 3, 49200, 55424, 631.84360708303);
INSERT INTO cargo_shipments VALUES (3616115, 488376, 1, 33923, 47837, 286.19991908964283);
INSERT INTO cargo_shipments VALUES (7004502, 305724, 3, 29527, 25151, 605.7078722732973);
INSERT INTO cargo_shipments VALUES (6287921, 837339, 1, 42796, 82802, 62.91033251193645);
INSERT INTO cargo_shipments VALUES (5701394, 817336, 2, 20372, 49697, 562.536428239619);
INSERT INTO cargo_shipments VALUES (5188388, 847738, 1, 39245, 72155, 508.14595932708716);
INSERT INTO cargo_shipments VALUES (5915387, 335509, 4, 15638, 33428, 417.6680660172645);
INSERT INTO cargo_shipments VALUES (1080228, 234443, 4, 6530, 66333, 627.5176911471215);
INSERT INTO cargo_shipments VALUES (8568910, 820457, 2, 47961, 66195, 486.2004715300424);
INSERT INTO cargo_shipments VALUES (1103958, 736655, 2, 38626, 17349, 533.4882613800967);
INSERT INTO cargo_shipments VALUES (8516324, 868475, 3, 13518, 27641, 678.2047625227532);
INSERT INTO cargo_shipments VALUES (5342558, 283069, 3, 49043, 78865, 472.7900642635465);
INSERT INTO cargo_shipments VALUES (1517484, 100381, 1, 38380, 41077, 113.64342560313823);
INSERT INTO cargo_shipments VALUES (1308533, 907888, 2, 15258, 49697, 338.533591917104);
INSERT INTO cargo_shipments VALUES (4940569, 435332, 1, 35066, 84536, 495.4862476558357);
INSERT INTO cargo_shipments VALUES (6117147, 427461, 4, 48412, 82030, 244.84450844132976);
INSERT INTO cargo_shipments VALUES (9476464, 918015, 2, 31000, 84548, 997.7223649769774);
INSERT INTO cargo_shipments VALUES (6148202, 563460, 1, 5602, 72155, 19.365369269029653);
INSERT INTO cargo_shipments VALUES (7265475, 640054, 2, 21486, 80704, 928.2043473070339);
INSERT INTO cargo_shipments VALUES (3030973, 795074, 2, 41063, 72155, 369.16947863372826);
INSERT INTO cargo_shipments VALUES (8623693, 282513, 1, 45218, 66333, 941.3157802037734);
INSERT INTO cargo_shipments VALUES (8735091, 165347, 4, 40177, 54244, 252.54654140891097);
INSERT INTO cargo_shipments VALUES (8445229, 194994, 4, 14610, 71827, 390.5045421730231);
INSERT INTO cargo_shipments VALUES (3643997, 943177, 3, 23413, 85655, 470.7509812264664);
INSERT INTO cargo_shipments VALUES (7940936, 789009, 2, 4499, 54903, 139.74721297369152);
INSERT INTO cargo_shipments VALUES (5434793, 890301, 3, 28252, 15526, 382.6517705698522);
INSERT INTO cargo_shipments VALUES (2072208, 502902, 2, 45046, 21730, 176.77536795010417);
INSERT INTO cargo_shipments VALUES (2442584, 848252, 3, 27872, 73043, 577.7314968951968);
INSERT INTO cargo_shipments VALUES (3417186, 224385, 3, 34496, 14538, 931.7976187392755);
INSERT INTO cargo_shipments VALUES (1595902, 610097, 2, 35665, 20047, 577.8498615458138);
INSERT INTO cargo_shipments VALUES (8397940, 228523, 4, 22463, 36493, 706.5518839932907);
INSERT INTO cargo_shipments VALUES (4898272, 846216, 3, 22320, 25955, 975.0843092329503);
INSERT INTO cargo_shipments VALUES (6873330, 110887, 2, 16426, 27117, 253.18192844440412);
INSERT INTO cargo_shipments VALUES (7551037, 890301, 4, 13509, 79161, 796.3190314183232);
INSERT INTO cargo_shipments VALUES (9281311, 637210, 2, 27360, 56235, 962.8956881929466);
INSERT INTO cargo_shipments VALUES (8314860, 211911, 2, 22873, 25955, 503.35355349098285);
INSERT INTO cargo_shipments VALUES (6935254, 818296, 4, 27443, 84949, 435.1321862958477);
INSERT INTO cargo_shipments VALUES (5408208, 163669, 3, 42805, 52425, 533.4185716146156);
INSERT INTO cargo_shipments VALUES (5691703, 692193, 2, 5565, 77060, 856.9042748585384);
INSERT INTO cargo_shipments VALUES (6446325, 473444, 1, 45676, 14610, 868.9571684225772);
INSERT INTO cargo_shipments VALUES (4539945, 234443, 2, 34065, 84949, 829.7514617727244);
INSERT INTO cargo_shipments VALUES (7657864, 820457, 1, 45638, 54244, 672.6734527372781);
INSERT INTO cargo_shipments VALUES (1354462, 144326, 1, 40244, 72515, 767.7810342587575);
INSERT INTO cargo_shipments VALUES (4994424, 419474, 4, 38750, 27484, 0.9717869398101486);
INSERT INTO cargo_shipments VALUES (8403457, 165347, 4, 19130, 75464, 48.39576534095524);
INSERT INTO cargo_shipments VALUES (4671855, 578776, 4, 20536, 74696, 805.2295668903231);
INSERT INTO cargo_shipments VALUES (6293553, 667724, 2, 14005, 82802, 749.8493582539536);
INSERT INTO cargo_shipments VALUES (8376403, 144902, 3, 44657, 71452, 220.59860361181737);
INSERT INTO cargo_shipments VALUES (6469317, 557963, 1, 24860, 18226, 709.2366074783655);
INSERT INTO cargo_shipments VALUES (8385909, 724818, 1, 37798, 27484, 579.6769105384109);
INSERT INTO cargo_shipments VALUES (1551725, 589906, 2, 17840, 59681, 649.6516684145183);
INSERT INTO cargo_shipments VALUES (9790149, 712697, 2, 30300, 49553, 849.5309398573291);
INSERT INTO cargo_shipments VALUES (6246645, 322701, 1, 10974, 71823, 829.7101530498085);
INSERT INTO cargo_shipments VALUES (5103236, 743409, 2, 2195, 42849, 125.00966138156888);
INSERT INTO cargo_shipments VALUES (8078770, 277560, 1, 1350, 95959, 831.4241628150578);
INSERT INTO cargo_shipments VALUES (1116602, 216184, 3, 28202, 42849, 601.8866903671744);
INSERT INTO cargo_shipments VALUES (9430431, 553065, 2, 19178, 29214, 476.14647741892423);
INSERT INTO cargo_shipments VALUES (4514155, 935374, 1, 39620, 65814, 435.92268658528263);
INSERT INTO cargo_shipments VALUES (5707784, 363484, 1, 45231, 59681, 819.4400886603341);
INSERT INTO cargo_shipments VALUES (2446845, 127898, 4, 17041, 56449, 378.2169162772124);
INSERT INTO cargo_shipments VALUES (3846499, 286287, 1, 49181, 62571, 893.7613659041283);
INSERT INTO cargo_shipments VALUES (4400170, 122064, 3, 16218, 49501, 594.2758480243344);
INSERT INTO cargo_shipments VALUES (8546908, 848597, 3, 24593, 82936, 378.0664234917279);
INSERT INTO cargo_shipments VALUES (7972199, 498027, 3, 42626, 98121, 821.4004938090659);
INSERT INTO cargo_shipments VALUES (7728504, 884581, 1, 6962, 21404, 41.71537301432737);
INSERT INTO cargo_shipments VALUES (9739574, 573423, 2, 30198, 73043, 976.5451725458339);
INSERT INTO cargo_shipments VALUES (1028763, 621847, 3, 29484, 14610, 937.0179572289719);
INSERT INTO cargo_shipments VALUES (1524304, 742722, 2, 37508, 45112, 881.2176818005426);
INSERT INTO cargo_shipments VALUES (2759624, 885478, 4, 5572, 42107, 888.4552288409714);
INSERT INTO cargo_shipments VALUES (3775242, 557963, 2, 4863, 38394, 306.7501626766457);
INSERT INTO cargo_shipments VALUES (3890938, 578776, 4, 19697, 95178, 765.9298338329677);
INSERT INTO cargo_shipments VALUES (4491449, 249753, 3, 24054, 79789, 18.935825277950013);
INSERT INTO cargo_shipments VALUES (2937162, 305724, 3, 45756, 36521, 127.18333193617748);
INSERT INTO cargo_shipments VALUES (2734758, 122064, 4, 47365, 66333, 306.768853375052);
INSERT INTO cargo_shipments VALUES (7577470, 571117, 2, 6407, 29218, 313.62967351724114);
INSERT INTO cargo_shipments VALUES (9375269, 598941, 1, 13816, 40837, 895.7579617032505);
INSERT INTO cargo_shipments VALUES (9453309, 577861, 3, 12430, 27117, 817.8555550729287);
INSERT INTO cargo_shipments VALUES (1818867, 789009, 3, 2973, 65620, 408.0267138177748);
INSERT INTO cargo_shipments VALUES (2337019, 334298, 2, 36582, 98209, 775.2518796493313);
INSERT INTO cargo_shipments VALUES (3498259, 522660, 4, 1239, 14538, 459.4867651650797);
INSERT INTO cargo_shipments VALUES (8308640, 800479, 4, 43398, 72515, 702.4158777065024);
INSERT INTO cargo_shipments VALUES (2952786, 560799, 4, 11916, 21345, 791.2349752463571);
INSERT INTO cargo_shipments VALUES (2807671, 367045, 3, 2435, 22365, 795.5105768915574);
INSERT INTO cargo_shipments VALUES (9642258, 352275, 3, 10224, 88327, 315.60353377883723);
INSERT INTO cargo_shipments VALUES (3495585, 682008, 2, 12512, 71452, 294.03249049970105);
INSERT INTO cargo_shipments VALUES (8676922, 198912, 1, 47866, 49437, 604.8094891319932);
INSERT INTO cargo_shipments VALUES (5453513, 211993, 1, 47343, 84351, 495.5218085817893);
INSERT INTO cargo_shipments VALUES (4748452, 667852, 1, 31046, 31956, 726.2491875221202);
INSERT INTO cargo_shipments VALUES (3059563, 907888, 2, 42529, 95959, 235.9256344132904);
INSERT INTO cargo_shipments VALUES (6285375, 573423, 3, 33179, 60251, 288.54641103573584);
INSERT INTO cargo_shipments VALUES (7444017, 545265, 3, 1158, 54903, 313.06536542277917);
INSERT INTO cargo_shipments VALUES (8983969, 498027, 1, 22204, 62571, 221.50024084104913);
INSERT INTO cargo_shipments VALUES (1592065, 499549, 2, 9676, 71823, 947.9118207068905);
INSERT INTO cargo_shipments VALUES (4286331, 939553, 1, 37399, 34865, 490.08115663586113);
INSERT INTO cargo_shipments VALUES (4835351, 413771, 2, 4446, 98121, 427.432183632403);
INSERT INTO cargo_shipments VALUES (9268719, 570237, 2, 10368, 32806, 413.85732663828);
INSERT INTO cargo_shipments VALUES (1784580, 451449, 4, 44746, 31956, 173.67569443591978);
INSERT INTO cargo_shipments VALUES (8005136, 615943, 2, 49659, 21404, 412.0321198723821);
INSERT INTO cargo_shipments VALUES (4991294, 453779, 3, 47742, 86470, 781.3568860899874);
INSERT INTO cargo_shipments VALUES (4046074, 236563, 3, 31671, 63277, 900.2137803947189);
INSERT INTO cargo_shipments VALUES (9812645, 409059, 3, 29938, 35777, 60.645427547621146);
INSERT INTO cargo_shipments VALUES (8740050, 433728, 1, 33691, 34865, 809.4816252690139);
INSERT INTO cargo_shipments VALUES (2384689, 401111, 1, 2446, 82936, 222.37367652131567);
INSERT INTO cargo_shipments VALUES (1141706, 647900, 3, 18029, 55424, 297.79144497095245);
INSERT INTO cargo_shipments VALUES (3295313, 598941, 1, 33400, 91899, 410.89368335536915);
INSERT INTO cargo_shipments VALUES (5377181, 570237, 3, 3618, 12286, 743.9459694719565);
INSERT INTO cargo_shipments VALUES (4139090, 836637, 2, 22296, 20047, 975.5145815560343);
INSERT INTO cargo_shipments VALUES (6788734, 189658, 2, 21220, 96689, 355.12001676905425);
INSERT INTO cargo_shipments VALUES (6423474, 720328, 2, 28115, 63277, 127.30677081617681);
INSERT INTO cargo_shipments VALUES (9969677, 943177, 2, 25622, 12286, 384.3990576752071);
INSERT INTO cargo_shipments VALUES (4251726, 823648, 4, 1142, 81603, 945.0140861966614);
INSERT INTO cargo_shipments VALUES (3519443, 525218, 4, 7838, 51260, 548.0071563792426);
INSERT INTO cargo_shipments VALUES (8643413, 228523, 2, 28319, 14538, 451.38668819554806);
INSERT INTO cargo_shipments VALUES (6231581, 195092, 2, 14734, 72515, 256.7550301181052);
INSERT INTO cargo_shipments VALUES (3680315, 330409, 4, 25588, 14610, 167.59720498692488);
INSERT INTO cargo_shipments VALUES (9544372, 198912, 4, 33828, 42107, 759.9716252582615);
INSERT INTO cargo_shipments VALUES (6950681, 324993, 3, 17596, 84548, 190.6320356075163);
INSERT INTO cargo_shipments VALUES (6754534, 466252, 1, 47098, 72155, 655.7339700311597);
INSERT INTO cargo_shipments VALUES (3721048, 220392, 1, 37181, 51260, 594.6230871890248);
INSERT INTO cargo_shipments VALUES (4823522, 781555, 3, 28036, 21453, 830.597569442035);
INSERT INTO cargo_shipments VALUES (9024744, 563460, 4, 42917, 95178, 814.9715420119392);
INSERT INTO cargo_shipments VALUES (8171771, 910787, 2, 17672, 25955, 54.832953388995406);
INSERT INTO cargo_shipments VALUES (4999126, 943177, 4, 33375, 79161, 138.599624485527);
INSERT INTO cargo_shipments VALUES (9237070, 427872, 1, 24224, 80704, 339.0117999327974);
INSERT INTO cargo_shipments VALUES (8074567, 522660, 1, 4698, 84949, 96.37389734151402);
INSERT INTO cargo_shipments VALUES (5466953, 598941, 3, 1751, 18226, 249.92931000576968);
INSERT INTO cargo_shipments VALUES (5201142, 117940, 3, 7799, 49553, 915.2530702343889);
INSERT INTO cargo_shipments VALUES (7899441, 976121, 1, 19772, 29214, 226.90142555370363);
INSERT INTO cargo_shipments VALUES (8972049, 403843, 3, 35056, 95764, 895.9317970770456);
INSERT INTO cargo_shipments VALUES (3812664, 502902, 3, 7873, 84949, 339.1548715506506);
INSERT INTO cargo_shipments VALUES (4842557, 332441, 3, 16534, 56449, 746.4417275932999);
INSERT INTO cargo_shipments VALUES (8469225, 100381, 1, 10174, 87275, 346.9381793412124);
INSERT INTO cargo_shipments VALUES (3528209, 563460, 1, 44972, 15526, 565.3577576061871);
INSERT INTO cargo_shipments VALUES (3960813, 187439, 1, 45616, 96689, 680.5133448968988);
INSERT INTO cargo_shipments VALUES (4752964, 254551, 1, 27114, 80704, 830.6407432200934);
INSERT INTO cargo_shipments VALUES (5502463, 902758, 1, 45654, 86047, 24.187611896462013);
INSERT INTO cargo_shipments VALUES (3009228, 945155, 3, 5248, 97176, 523.5344045355967);
INSERT INTO cargo_shipments VALUES (7517815, 945155, 4, 36134, 99852, 854.7264217885376);
INSERT INTO cargo_shipments VALUES (3623931, 502118, 2, 46864, 63277, 427.4377994425087);
INSERT INTO cargo_shipments VALUES (1786941, 320198, 1, 21618, 22237, 584.5837423488098);
INSERT INTO cargo_shipments VALUES (8191299, 935528, 2, 19519, 33903, 11.593264447342321);
INSERT INTO cargo_shipments VALUES (1839605, 495864, 1, 27117, 56449, 933.8670515826075);
INSERT INTO cargo_shipments VALUES (5288509, 660535, 3, 46477, 84548, 324.1881517309769);
INSERT INTO cargo_shipments VALUES (3381607, 446239, 4, 2741, 27117, 240.1997102551312);
INSERT INTO cargo_shipments VALUES (2946087, 466252, 4, 13284, 33750, 371.44675628572435);
INSERT INTO cargo_shipments VALUES (6509380, 198912, 4, 2270, 81155, 619.9165235274686);
INSERT INTO cargo_shipments VALUES (9639597, 800479, 2, 38660, 52425, 682.2030307665158);
INSERT INTO cargo_shipments VALUES (9213935, 266071, 2, 14452, 59948, 679.680759698649);
INSERT INTO cargo_shipments VALUES (5140854, 182603, 4, 2819, 55424, 922.9873126325255);
INSERT INTO cargo_shipments VALUES (6451266, 656315, 3, 21576, 33750, 628.3838601163704);
INSERT INTO cargo_shipments VALUES (6366235, 789009, 4, 33789, 66462, 489.8232873191433);
INSERT INTO cargo_shipments VALUES (3580829, 484111, 1, 35699, 71452, 796.823827520835);
INSERT INTO cargo_shipments VALUES (5131634, 101360, 2, 4937, 96689, 405.8336195845948);
INSERT INTO cargo_shipments VALUES (5470289, 189658, 3, 32553, 17349, 537.3099963000639);
INSERT INTO cargo_shipments VALUES (8867933, 330409, 2, 42521, 59681, 47.267411618161724);
INSERT INTO cargo_shipments VALUES (3746056, 360292, 2, 7746, 72155, 841.8711240624922);
INSERT INTO cargo_shipments VALUES (3081994, 656315, 2, 19974, 99852, 603.9420759390335);
INSERT INTO cargo_shipments VALUES (6753045, 428390, 2, 29477, 71827, 512.8233727132459);
INSERT INTO cargo_shipments VALUES (6557582, 865688, 2, 34108, 34865, 527.5871051600026);
INSERT INTO cargo_shipments VALUES (6468007, 781555, 1, 22539, 84548, 606.3319880658884);
INSERT INTO cargo_shipments VALUES (6720145, 553195, 4, 39984, 52889, 133.01173833753944);
INSERT INTO cargo_shipments VALUES (8236918, 427461, 2, 46946, 82030, 426.2762653568739);
INSERT INTO cargo_shipments VALUES (7582701, 618250, 4, 7107, 42107, 453.4414039994321);
INSERT INTO cargo_shipments VALUES (2057902, 194994, 2, 25208, 79789, 817.4533835865344);
INSERT INTO cargo_shipments VALUES (7939428, 324240, 1, 8250, 29214, 678.6588089741865);
INSERT INTO cargo_shipments VALUES (9205624, 637210, 1, 29859, 27484, 799.7406062018272);
INSERT INTO cargo_shipments VALUES (1049547, 101360, 3, 48207, 60251, 467.3623150656947);
INSERT INTO cargo_shipments VALUES (5753931, 124659, 3, 38095, 88327, 393.26871665913075);
INSERT INTO cargo_shipments VALUES (7150007, 433728, 2, 1584, 86675, 397.84606904304985);
INSERT INTO cargo_shipments VALUES (7126952, 453779, 3, 31645, 63277, 440.8534973569427);
INSERT INTO cargo_shipments VALUES (3752792, 545265, 1, 49948, 21345, 83.46813955809496);
INSERT INTO cargo_shipments VALUES (4233041, 578776, 1, 46719, 80704, 725.7895081067761);
INSERT INTO cargo_shipments VALUES (9572973, 789009, 1, 26651, 51805, 867.6068771556497);
INSERT INTO cargo_shipments VALUES (5737889, 322182, 4, 41513, 65814, 787.474867747641);
INSERT INTO cargo_shipments VALUES (5278091, 748124, 1, 2597, 86675, 13.874096906723143);
INSERT INTO cargo_shipments VALUES (9066447, 638304, 4, 32590, 66608, 136.1498153451479);
INSERT INTO cargo_shipments VALUES (5590335, 932640, 1, 23669, 84536, 222.19062756684815);
INSERT INTO cargo_shipments VALUES (1093072, 799569, 4, 46590, 65814, 149.15264698563146);
INSERT INTO cargo_shipments VALUES (9236958, 610097, 1, 37062, 14610, 330.2857308939331);
INSERT INTO cargo_shipments VALUES (7213544, 803756, 1, 8850, 18232, 989.1755871538719);
INSERT INTO cargo_shipments VALUES (7901710, 750200, 1, 35885, 91899, 985.4173361199929);
INSERT INTO cargo_shipments VALUES (1020537, 324240, 3, 16728, 17241, 667.5971114736077);
INSERT INTO cargo_shipments VALUES (5391112, 660535, 3, 12127, 42107, 622.8623039118414);
INSERT INTO cargo_shipments VALUES (5471939, 423369, 4, 34649, 25151, 949.4344234785042);
INSERT INTO cargo_shipments VALUES (9581908, 972730, 2, 6455, 34213, 987.9093397699833);
INSERT INTO cargo_shipments VALUES (7768509, 495864, 1, 49136, 81155, 69.6083554090201);
INSERT INTO cargo_shipments VALUES (8811823, 865688, 1, 6727, 47502, 878.9793676411754);
INSERT INTO cargo_shipments VALUES (6432284, 453779, 1, 30906, 81155, 320.39061299892325);
INSERT INTO cargo_shipments VALUES (9544977, 743409, 1, 2676, 14610, 101.62416857324163);
INSERT INTO cargo_shipments VALUES (7179722, 583851, 1, 47019, 21453, 6.65608938233031);
INSERT INTO cargo_shipments VALUES (4879985, 957678, 3, 36268, 38394, 165.83272572861674);
INSERT INTO cargo_shipments VALUES (1436785, 101360, 2, 8763, 74696, 771.2351243662241);
INSERT INTO cargo_shipments VALUES (9822963, 199409, 3, 33956, 71823, 694.8538500830474);
INSERT INTO cargo_shipments VALUES (1772595, 282513, 3, 18762, 66195, 245.1238854678386);
INSERT INTO cargo_shipments VALUES (3568843, 182756, 3, 33831, 61113, 856.8786621068116);
INSERT INTO cargo_shipments VALUES (3537449, 935528, 2, 14540, 18226, 838.0556407636526);
INSERT INTO cargo_shipments VALUES (5004392, 144968, 1, 9208, 26205, 531.2570886631596);
INSERT INTO cargo_shipments VALUES (3397771, 804478, 4, 43197, 84949, 669.150159988115);
INSERT INTO cargo_shipments VALUES (3212080, 583527, 2, 18271, 98209, 508.23285598581367);
INSERT INTO cargo_shipments VALUES (9313801, 182756, 2, 18689, 26396, 700.5561945622359);
INSERT INTO cargo_shipments VALUES (8722373, 182756, 3, 13374, 94459, 259.8632242263119);
INSERT INTO cargo_shipments VALUES (8382707, 742722, 4, 44640, 22237, 952.3862923630732);
INSERT INTO cargo_shipments VALUES (8654697, 735492, 1, 46789, 14538, 769.894448135408);
INSERT INTO cargo_shipments VALUES (5616945, 621847, 3, 7133, 39789, 82.78515288093612);
INSERT INTO cargo_shipments VALUES (6423478, 100782, 1, 20400, 81155, 22.50998720346753);
INSERT INTO cargo_shipments VALUES (8926954, 901333, 3, 44764, 88327, 480.06166359412464);
INSERT INTO cargo_shipments VALUES (6298333, 883158, 3, 12268, 66608, 396.5657129855942);
INSERT INTO cargo_shipments VALUES (7751474, 939553, 2, 16972, 53737, 701.8518683373806);
INSERT INTO cargo_shipments VALUES (9880042, 640054, 3, 32976, 63277, 53.54438222070057);
INSERT INTO cargo_shipments VALUES (6993830, 712697, 3, 26704, 49437, 413.47598819510137);
INSERT INTO cargo_shipments VALUES (8244381, 525747, 4, 44243, 29218, 646.7382466169764);
INSERT INTO cargo_shipments VALUES (1620834, 466252, 4, 15099, 51112, 394.55510453649157);
INSERT INTO cargo_shipments VALUES (1209533, 804478, 2, 34742, 56235, 529.6714916182179);
INSERT INTO cargo_shipments VALUES (1341315, 199409, 1, 38177, 17349, 942.5043044936127);
INSERT INTO cargo_shipments VALUES (4551415, 124659, 2, 34141, 71827, 247.11021064961147);
INSERT INTO cargo_shipments VALUES (1287761, 147667, 2, 26128, 49553, 805.9364526705336);
INSERT INTO cargo_shipments VALUES (5133306, 896117, 1, 10902, 36322, 193.84755070344627);
INSERT INTO cargo_shipments VALUES (7160595, 656315, 4, 43045, 85655, 104.7355591902257);
INSERT INTO cargo_shipments VALUES (7201369, 902758, 4, 14988, 84949, 161.64883368059145);
INSERT INTO cargo_shipments VALUES (9598862, 332441, 3, 14568, 42849, 906.9163824647542);
INSERT INTO cargo_shipments VALUES (9391171, 918015, 3, 35659, 36493, 820.3701307992883);
INSERT INTO cargo_shipments VALUES (6916305, 101360, 2, 8763, 63024, 350.66204545257773);
INSERT INTO cargo_shipments VALUES (7839374, 349498, 2, 36273, 51260, 24.63329318348051);
INSERT INTO cargo_shipments VALUES (5716136, 110887, 1, 29324, 62571, 430.8770882645586);
INSERT INTO cargo_shipments VALUES (9056580, 591436, 2, 14380, 66195, 738.9210515440348);
INSERT INTO cargo_shipments VALUES (4616238, 229244, 4, 26963, 66195, 25.63612162177953);
INSERT INTO cargo_shipments VALUES (9845947, 820457, 4, 15148, 71452, 652.1791886647053);
INSERT INTO cargo_shipments VALUES (5214896, 720328, 4, 38699, 91899, 965.0233303679992);
INSERT INTO cargo_shipments VALUES (9785790, 334298, 2, 38738, 84536, 784.8999652637104);
INSERT INTO cargo_shipments VALUES (3720780, 667852, 3, 3622, 81603, 58.47304002631315);
INSERT INTO cargo_shipments VALUES (1760944, 409059, 4, 40680, 71827, 964.6859162436477);
INSERT INTO cargo_shipments VALUES (7748426, 525218, 2, 18846, 63024, 308.26131939544655);
INSERT INTO cargo_shipments VALUES (9179976, 780690, 3, 10370, 74696, 465.4751299322668);
INSERT INTO cargo_shipments VALUES (4215242, 598941, 1, 27868, 78865, 419.1482817251588);
INSERT INTO cargo_shipments VALUES (4826785, 401111, 3, 42163, 98121, 976.7381415688566);
INSERT INTO cargo_shipments VALUES (2773273, 868475, 1, 36144, 71823, 974.4091925769641);
INSERT INTO cargo_shipments VALUES (9324493, 733320, 1, 14644, 41894, 808.7856631658219);
INSERT INTO cargo_shipments VALUES (6973076, 122064, 4, 31817, 79161, 383.3115290028307);
INSERT INTO cargo_shipments VALUES (1461026, 228523, 1, 43129, 27484, 293.4881588840988);
INSERT INTO cargo_shipments VALUES (2347040, 100381, 1, 48648, 82936, 466.83132640135995);
INSERT INTO cargo_shipments VALUES (5246281, 234443, 1, 36725, 51260, 781.730985531887);
INSERT INTO cargo_shipments VALUES (2312306, 484111, 1, 19301, 74696, 826.3951853173387);
INSERT INTO cargo_shipments VALUES (5672441, 413771, 3, 10926, 86470, 505.16631086083265);
INSERT INTO cargo_shipments VALUES (8112952, 277560, 2, 23616, 65620, 446.46221706782495);
INSERT INTO cargo_shipments VALUES (4762136, 719676, 2, 9130, 56235, 20.753857908355265);
INSERT INTO cargo_shipments VALUES (4747455, 736655, 2, 20284, 88327, 197.9557571792595);
INSERT INTO cargo_shipments VALUES (4889827, 355080, 1, 10380, 45112, 540.7003212046119);
INSERT INTO cargo_shipments VALUES (9278962, 557963, 3, 36328, 45808, 716.677961082361);
INSERT INTO cargo_shipments VALUES (9569797, 615943, 4, 42149, 78865, 268.1792840118388);
INSERT INTO cargo_shipments VALUES (6492734, 939441, 1, 48441, 59681, 817.1235877445312);
INSERT INTO cargo_shipments VALUES (2460892, 820457, 2, 48952, 33428, 603.2771468381807);
INSERT INTO cargo_shipments VALUES (7130695, 324240, 4, 26525, 81603, 159.0968605862545);
INSERT INTO cargo_shipments VALUES (9312095, 182756, 3, 14178, 49697, 870.5683424545706);
INSERT INTO cargo_shipments VALUES (5895992, 736655, 1, 16659, 71827, 833.1812532686818);
INSERT INTO cargo_shipments VALUES (5120632, 189658, 3, 13535, 51112, 866.3754820004835);
INSERT INTO cargo_shipments VALUES (3252523, 750200, 1, 41545, 74102, 169.29766373065945);
INSERT INTO cargo_shipments VALUES (5466862, 249753, 3, 48315, 42849, 520.1337436303252);
INSERT INTO cargo_shipments VALUES (3593339, 116245, 2, 49711, 98121, 778.3347879545256);
INSERT INTO cargo_shipments VALUES (1660970, 389871, 1, 12405, 36521, 382.09107771911033);
INSERT INTO cargo_shipments VALUES (6098975, 396380, 3, 17005, 21730, 63.73945946762027);
INSERT INTO cargo_shipments VALUES (5238271, 868475, 3, 23898, 29214, 75.43244250286496);
INSERT INTO cargo_shipments VALUES (8095933, 513920, 4, 23686, 12875, 74.99974469213267);
INSERT INTO cargo_shipments VALUES (7210256, 446239, 3, 2279, 82802, 509.9221733850037);
INSERT INTO cargo_shipments VALUES (6364769, 396380, 4, 5032, 49697, 891.7952247347077);
INSERT INTO cargo_shipments VALUES (5767824, 553195, 2, 4917, 36521, 809.6915856220933);
INSERT INTO cargo_shipments VALUES (8509391, 726062, 3, 24187, 21404, 519.0540107585497);
INSERT INTO cargo_shipments VALUES (6770555, 262884, 4, 3502, 66608, 790.9761186837723);
INSERT INTO cargo_shipments VALUES (1301815, 804478, 3, 4296, 31956, 511.5328933488141);
INSERT INTO cargo_shipments VALUES (1293470, 409059, 2, 25447, 78865, 148.41097324282347);
INSERT INTO cargo_shipments VALUES (5700471, 477642, 1, 33055, 59681, 594.3296896534505);
INSERT INTO cargo_shipments VALUES (5505406, 135537, 4, 44870, 51260, 530.896497517541);
INSERT INTO cargo_shipments VALUES (2112110, 513920, 2, 29170, 52425, 195.27508879509637);
INSERT INTO cargo_shipments VALUES (3575375, 800479, 4, 31871, 49697, 918.4334543450148);
INSERT INTO cargo_shipments VALUES (4486014, 719676, 2, 6791, 82515, 408.91522195792254);
INSERT INTO cargo_shipments VALUES (5526319, 848597, 3, 29793, 21345, 505.3111335647962);
INSERT INTO cargo_shipments VALUES (1362079, 355466, 3, 29251, 42972, 844.7611310560576);
INSERT INTO cargo_shipments VALUES (9793621, 286287, 4, 20968, 71823, 692.5733355791405);
INSERT INTO cargo_shipments VALUES (3196725, 525218, 3, 20062, 66462, 376.4213205133662);
INSERT INTO cargo_shipments VALUES (8841883, 964011, 1, 9097, 95178, 485.87697209320635);
INSERT INTO cargo_shipments VALUES (6074731, 330409, 3, 35246, 85877, 836.3234241291683);
INSERT INTO cargo_shipments VALUES (1962442, 236563, 2, 28240, 57379, 698.23305431702);
INSERT INTO cargo_shipments VALUES (8222435, 736655, 2, 35614, 47837, 227.70929912433235);
INSERT INTO cargo_shipments VALUES (8667113, 724818, 4, 18129, 18232, 257.48164823510655);
INSERT INTO cargo_shipments VALUES (8287203, 733320, 2, 34825, 49501, 896.772445966595);
INSERT INTO cargo_shipments VALUES (5410518, 638304, 2, 30352, 71823, 117.85488983937064);
INSERT INTO cargo_shipments VALUES (1565504, 499549, 2, 27881, 34213, 658.2976246645651);
INSERT INTO cargo_shipments VALUES (5292378, 848597, 4, 9115, 85737, 256.2045316497541);
INSERT INTO cargo_shipments VALUES (9232659, 266071, 3, 23271, 87275, 605.2936328106322);
INSERT INTO cargo_shipments VALUES (9256185, 127898, 3, 42392, 97736, 964.5205354889839);
INSERT INTO cargo_shipments VALUES (7075226, 330409, 1, 25586, 79161, 853.6955304783098);
INSERT INTO cargo_shipments VALUES (6261831, 553065, 1, 12610, 86470, 734.392582198131);
INSERT INTO cargo_shipments VALUES (9388291, 786100, 1, 3487, 57379, 988.1146484135786);
INSERT INTO cargo_shipments VALUES (6337048, 957678, 2, 24144, 87275, 693.3535080918449);
INSERT INTO cargo_shipments VALUES (5991088, 378301, 2, 43474, 17241, 291.6922758531261);
INSERT INTO cargo_shipments VALUES (2904395, 791777, 1, 19721, 48064, 19.700513325616285);
INSERT INTO cargo_shipments VALUES (5060293, 618250, 4, 48037, 84548, 895.8273501602823);
INSERT INTO cargo_shipments VALUES (5829720, 710699, 2, 1040, 54244, 573.1653587943723);
INSERT INTO cargo_shipments VALUES (2155990, 621485, 2, 13287, 79789, 410.16841593802036);
INSERT INTO cargo_shipments VALUES (3689159, 135537, 4, 25457, 99852, 21.30151704337413);
INSERT INTO cargo_shipments VALUES (7211542, 224385, 4, 2314, 12286, 433.95576824417935);
INSERT INTO cargo_shipments VALUES (5011859, 638304, 1, 39222, 15526, 709.1364971438908);
INSERT INTO cargo_shipments VALUES (3101158, 820457, 1, 35520, 52425, 418.863068890586);
INSERT INTO cargo_shipments VALUES (8203046, 735492, 2, 32841, 72515, 92.5860036075743);
INSERT INTO cargo_shipments VALUES (7334111, 667724, 1, 22312, 82802, 603.3990641497855);
INSERT INTO cargo_shipments VALUES (3740235, 144902, 2, 7960, 22237, 544.7204806678242);
INSERT INTO cargo_shipments VALUES (4131339, 583527, 3, 40439, 84548, 585.2218172550865);
INSERT INTO cargo_shipments VALUES (9634860, 266071, 2, 5387, 27484, 635.1332111437413);
INSERT INTO cargo_shipments VALUES (5282768, 502902, 4, 41602, 52889, 463.9308212236426);
INSERT INTO cargo_shipments VALUES (5061876, 229244, 4, 41482, 65620, 92.56449401263123);
INSERT INTO cargo_shipments VALUES (8725648, 324240, 4, 17750, 94264, 709.7999785906068);
INSERT INTO cargo_shipments VALUES (7461211, 615943, 3, 2999, 46867, 308.86380063885974);
INSERT INTO cargo_shipments VALUES (1658737, 461874, 3, 30981, 78865, 634.122655798756);
INSERT INTO cargo_shipments VALUES (7467837, 320198, 3, 14569, 74696, 660.4666665208489);
INSERT INTO cargo_shipments VALUES (1128037, 277560, 3, 34777, 66608, 202.91054683716692);
INSERT INTO cargo_shipments VALUES (5599487, 461874, 4, 4075, 54903, 476.24724580196767);
INSERT INTO cargo_shipments VALUES (8593325, 896117, 4, 25966, 21404, 225.78033684596932);
INSERT INTO cargo_shipments VALUES (9403485, 332441, 2, 4962, 12286, 843.6602884007432);
INSERT INTO cargo_shipments VALUES (9408168, 735675, 2, 20300, 29214, 523.4475505408498);
INSERT INTO cargo_shipments VALUES (4922460, 322331, 1, 2711, 42066, 479.8645380161065);
INSERT INTO cargo_shipments VALUES (3066446, 349498, 3, 47889, 71827, 158.7221195892754);
INSERT INTO cargo_shipments VALUES (6173897, 105517, 3, 5825, 51379, 641.9691344458234);
INSERT INTO cargo_shipments VALUES (1109746, 932662, 2, 8337, 74696, 985.8415365087252);
INSERT INTO cargo_shipments VALUES (7774641, 266071, 1, 47855, 52889, 861.8575449012187);
INSERT INTO cargo_shipments VALUES (6548266, 189658, 4, 45305, 63723, 56.811968609672526);
INSERT INTO cargo_shipments VALUES (9864984, 124659, 3, 37658, 63277, 271.48067978447676);
INSERT INTO cargo_shipments VALUES (3257902, 583851, 3, 10184, 82802, 992.7365636295194);
INSERT INTO cargo_shipments VALUES (2206011, 563766, 2, 13304, 64256, 624.6327688469402);
INSERT INTO cargo_shipments VALUES (1597789, 409059, 2, 18229, 74696, 464.89323711879337);
INSERT INTO cargo_shipments VALUES (5421541, 907888, 4, 29223, 33428, 574.9321074819138);
INSERT INTO cargo_shipments VALUES (3011526, 952030, 2, 29980, 61725, 867.4910913927431);
INSERT INTO cargo_shipments VALUES (1538993, 409059, 4, 28662, 36521, 269.24703149570416);
INSERT INTO cargo_shipments VALUES (4330782, 183165, 1, 31648, 65814, 495.8428366889671);
INSERT INTO cargo_shipments VALUES (1933060, 332441, 3, 47069, 14610, 527.5269569733956);
INSERT INTO cargo_shipments VALUES (5974796, 367045, 4, 33100, 59948, 498.0082460006577);
INSERT INTO cargo_shipments VALUES (1993600, 998398, 1, 46966, 15526, 127.01651225493116);
INSERT INTO cargo_shipments VALUES (5896606, 678370, 1, 20210, 61725, 387.52593837165364);
INSERT INTO cargo_shipments VALUES (4804734, 601927, 4, 23489, 14538, 647.1765527359403);
INSERT INTO cargo_shipments VALUES (8625066, 322701, 2, 14479, 26205, 967.5887484628525);
INSERT INTO cargo_shipments VALUES (4415821, 803756, 2, 3369, 25955, 422.42928533669675);
INSERT INTO cargo_shipments VALUES (2449557, 488376, 1, 43562, 79789, 281.8634416433671);
INSERT INTO cargo_shipments VALUES (4269888, 902758, 4, 28749, 31956, 726.9923722499504);
INSERT INTO cargo_shipments VALUES (5739941, 872061, 2, 10809, 57379, 328.39651639218823);
INSERT INTO cargo_shipments VALUES (6038628, 288848, 2, 42572, 66333, 873.6474054830082);
INSERT INTO cargo_shipments VALUES (6199285, 360292, 3, 12999, 41077, 447.654842639546);
INSERT INTO cargo_shipments VALUES (8963785, 583851, 3, 34937, 91899, 41.39134933328192);
INSERT INTO cargo_shipments VALUES (6913944, 719676, 2, 20607, 18226, 742.4072609386195);
INSERT INTO cargo_shipments VALUES (7612148, 451449, 4, 22703, 41077, 885.0951439833804);
INSERT INTO cargo_shipments VALUES (5584048, 544507, 4, 22940, 99852, 899.2359102910181);
INSERT INTO cargo_shipments VALUES (6163225, 163669, 1, 30016, 34213, 204.364472359149);
INSERT INTO cargo_shipments VALUES (8407317, 577861, 1, 48341, 17349, 581.6860686828842);
INSERT INTO cargo_shipments VALUES (1442300, 428390, 4, 39593, 71690, 166.17633348665916);
INSERT INTO cargo_shipments VALUES (9966495, 570015, 3, 6287, 85877, 707.0246924948835);
INSERT INTO cargo_shipments VALUES (5752339, 818296, 2, 41695, 68433, 573.520489678845);
INSERT INTO cargo_shipments VALUES (2638159, 322701, 1, 30593, 29214, 179.02332800122943);
INSERT INTO cargo_shipments VALUES (8676466, 324240, 2, 14278, 14610, 41.26228282989541);
INSERT INTO cargo_shipments VALUES (2213845, 553065, 4, 15790, 42849, 67.3485521028192);
INSERT INTO cargo_shipments VALUES (7262142, 427872, 1, 16558, 85655, 259.6285475158728);
INSERT INTO cargo_shipments VALUES (2734605, 896117, 2, 17003, 45648, 824.671677099307);
INSERT INTO cargo_shipments VALUES (5926503, 189658, 1, 27774, 62571, 87.60636142511169);
INSERT INTO cargo_shipments VALUES (3171417, 453779, 4, 6010, 41077, 811.084215992781);
INSERT INTO cargo_shipments VALUES (2727541, 349498, 4, 36803, 52425, 881.8265918784326);
INSERT INTO cargo_shipments VALUES (5075981, 848252, 3, 4519, 71690, 65.9829914612684);
INSERT INTO cargo_shipments VALUES (3816266, 667724, 4, 44241, 57768, 240.04191559640364);
INSERT INTO cargo_shipments VALUES (7504150, 742722, 4, 46506, 35777, 266.80840520537373);
INSERT INTO cargo_shipments VALUES (3719698, 788510, 2, 45852, 26205, 299.6720088077175);
INSERT INTO cargo_shipments VALUES (6876063, 712697, 1, 13684, 40837, 129.95105038557318);
INSERT INTO cargo_shipments VALUES (3521500, 262884, 3, 14642, 41894, 636.4244971616347);
INSERT INTO cargo_shipments VALUES (1341832, 117940, 1, 41885, 56449, 614.6420386178822);
INSERT INTO cargo_shipments VALUES (9938292, 320198, 4, 41627, 94459, 220.79940854821544);
INSERT INTO cargo_shipments VALUES (9767350, 890301, 2, 32560, 42972, 179.67436797057167);
INSERT INTO cargo_shipments VALUES (9998042, 127898, 4, 8099, 82802, 223.29443474150213);
INSERT INTO cargo_shipments VALUES (8593109, 799569, 1, 47854, 71690, 492.0531109865037);
INSERT INTO cargo_shipments VALUES (9675525, 827520, 3, 2696, 27641, 601.2090542890744);
INSERT INTO cargo_shipments VALUES (5001951, 748124, 1, 11355, 51112, 701.5202897158835);
INSERT INTO cargo_shipments VALUES (9245670, 780690, 1, 6470, 95178, 864.6068440658141);
INSERT INTO cargo_shipments VALUES (5019615, 885478, 3, 3218, 45808, 697.5321478845668);
INSERT INTO cargo_shipments VALUES (4629409, 950754, 3, 34949, 66951, 841.4585831035166);
INSERT INTO cargo_shipments VALUES (4820919, 211911, 3, 45238, 46867, 622.9142612542828);
INSERT INTO cargo_shipments VALUES (9141224, 189658, 3, 9654, 14610, 132.36450480624717);
INSERT INTO cargo_shipments VALUES (9994672, 335509, 1, 34211, 65814, 649.9997943743942);
INSERT INTO cargo_shipments VALUES (4686105, 666705, 4, 2163, 74102, 293.46867674692345);
INSERT INTO cargo_shipments VALUES (3257974, 229244, 2, 21077, 71827, 197.90537625001647);
INSERT INTO cargo_shipments VALUES (1717987, 563460, 2, 2729, 47837, 208.38164645119005);
INSERT INTO cargo_shipments VALUES (7327000, 936981, 3, 3640, 71827, 280.3558343547827);
INSERT INTO cargo_shipments VALUES (5391688, 808959, 1, 29070, 25151, 215.99667040147864);
INSERT INTO cargo_shipments VALUES (2703215, 935528, 4, 38993, 72155, 696.982321264247);
INSERT INTO cargo_shipments VALUES (7349072, 321330, 1, 48486, 74102, 943.8614869762818);
INSERT INTO cargo_shipments VALUES (2398720, 952030, 1, 40466, 82802, 892.716648707547);
INSERT INTO cargo_shipments VALUES (4234136, 836637, 1, 20926, 49553, 630.3114171379775);
INSERT INTO cargo_shipments VALUES (6781681, 940769, 1, 5152, 86470, 28.968223722873777);
INSERT INTO cargo_shipments VALUES (4995590, 739166, 4, 49043, 21730, 398.25076788528014);
INSERT INTO cargo_shipments VALUES (8543590, 647900, 4, 11425, 47837, 960.4854036454415);
INSERT INTO cargo_shipments VALUES (9387813, 667852, 3, 39929, 56449, 894.8574070868182);
INSERT INTO cargo_shipments VALUES (6273983, 910787, 2, 34895, 51260, 754.7151706897603);
INSERT INTO cargo_shipments VALUES (5557867, 165347, 1, 17233, 22237, 762.4206751252603);
INSERT INTO cargo_shipments VALUES (1192956, 789009, 2, 19489, 95178, 439.0395272191026);
INSERT INTO cargo_shipments VALUES (4445623, 870411, 3, 16517, 32806, 30.6040467034141);
INSERT INTO cargo_shipments VALUES (2771992, 712697, 1, 41547, 21345, 731.1485302892055);
INSERT INTO cargo_shipments VALUES (7427708, 165353, 3, 31317, 51379, 94.72181946854963);
INSERT INTO cargo_shipments VALUES (5142098, 712697, 2, 27009, 97176, 74.18881359452823);
INSERT INTO cargo_shipments VALUES (3501023, 608622, 4, 14421, 21453, 546.4542806122984);
INSERT INTO cargo_shipments VALUES (2029945, 959561, 3, 27406, 51260, 975.17011259681);
INSERT INTO cargo_shipments VALUES (6738412, 428390, 4, 10603, 34865, 227.78187361657055);
INSERT INTO cargo_shipments VALUES (4933287, 804478, 4, 17175, 81155, 697.9936360344441);
INSERT INTO cargo_shipments VALUES (8023932, 649187, 1, 17250, 94459, 319.06273396892925);
INSERT INTO cargo_shipments VALUES (6367683, 637210, 1, 35624, 14538, 956.7439864975102);
INSERT INTO cargo_shipments VALUES (4241904, 591436, 2, 8120, 41077, 747.0432852953645);
INSERT INTO cargo_shipments VALUES (8998374, 427872, 4, 48110, 26205, 833.9810498340115);
INSERT INTO cargo_shipments VALUES (4626187, 666705, 3, 22778, 66195, 729.0853554773107);
INSERT INTO cargo_shipments VALUES (1747009, 573423, 2, 11985, 42066, 990.4464743279478);
INSERT INTO cargo_shipments VALUES (4691177, 403843, 2, 31455, 72515, 117.56492650035277);
INSERT INTO cargo_shipments VALUES (4989836, 228523, 3, 42930, 57379, 940.6392508442932);
INSERT INTO cargo_shipments VALUES (6750604, 266071, 3, 29017, 72515, 803.1041191960255);
INSERT INTO cargo_shipments VALUES (4945788, 165353, 1, 4163, 45808, 100.33350210066139);
INSERT INTO cargo_shipments VALUES (2200449, 212613, 1, 14967, 57768, 15.684682500611501);
INSERT INTO cargo_shipments VALUES (8385525, 187439, 4, 6339, 63723, 40.46745916707728);
INSERT INTO cargo_shipments VALUES (9215784, 577861, 1, 9243, 50980, 63.434167680320066);
INSERT INTO cargo_shipments VALUES (3927188, 320198, 2, 16681, 77060, 517.518831870504);
INSERT INTO cargo_shipments VALUES (4295393, 195092, 3, 26282, 94459, 523.5935334853457);
INSERT INTO cargo_shipments VALUES (7045862, 378301, 4, 44099, 82515, 353.11557227445434);
INSERT INTO cargo_shipments VALUES (9446152, 467452, 3, 14708, 47837, 611.1567946071174);
INSERT INTO cargo_shipments VALUES (3020750, 573423, 1, 8367, 48064, 459.37611709372914);
INSERT INTO cargo_shipments VALUES (9070692, 601927, 2, 10103, 65620, 148.79740168145074);
INSERT INTO cargo_shipments VALUES (2043683, 976121, 2, 48549, 82802, 34.47747292339709);
INSERT INTO cargo_shipments VALUES (7641450, 817336, 1, 6495, 29214, 786.0874527167895);
INSERT INTO cargo_shipments VALUES (8027808, 570015, 4, 32653, 42066, 315.2270579209091);
INSERT INTO cargo_shipments VALUES (6023709, 389871, 4, 23363, 51260, 13.490052915722806);
INSERT INTO cargo_shipments VALUES (7220026, 848252, 2, 47244, 20047, 674.1347078488035);
INSERT INTO cargo_shipments VALUES (2841974, 742722, 2, 16968, 72515, 963.9500436259652);
INSERT INTO cargo_shipments VALUES (8804104, 656315, 3, 20277, 14610, 206.79363444925926);
INSERT INTO cargo_shipments VALUES (2128426, 868301, 3, 6715, 59681, 643.4077243946399);
INSERT INTO cargo_shipments VALUES (6582244, 212613, 1, 46786, 12875, 956.148174012644);
INSERT INTO cargo_shipments VALUES (9675192, 848252, 3, 7454, 82030, 874.1843191477);
INSERT INTO cargo_shipments VALUES (9103871, 544507, 1, 10055, 65220, 935.8612983479607);
INSERT INTO cargo_shipments VALUES (8516392, 720328, 1, 3016, 41894, 646.8453847674286);
INSERT INTO cargo_shipments VALUES (9299600, 640054, 1, 23377, 50980, 132.28582106803665);
INSERT INTO cargo_shipments VALUES (5170268, 848252, 4, 40471, 98209, 744.1429820784099);
INSERT INTO cargo_shipments VALUES (1099937, 870411, 4, 43014, 42066, 966.1991388082822);
INSERT INTO cargo_shipments VALUES (9350311, 563766, 2, 24719, 21453, 346.60653737915527);
INSERT INTO cargo_shipments VALUES (2128449, 735675, 1, 9586, 36493, 748.1523784945014);
INSERT INTO cargo_shipments VALUES (4478214, 211993, 1, 13274, 66608, 291.970697844808);
INSERT INTO cargo_shipments VALUES (5935172, 554214, 4, 44693, 25955, 487.7223318496242);
INSERT INTO cargo_shipments VALUES (3253608, 788510, 1, 21432, 84351, 729.8336726502994);
INSERT INTO cargo_shipments VALUES (1797435, 847738, 4, 13195, 33903, 515.355173124949);
INSERT INTO cargo_shipments VALUES (6619245, 363484, 1, 19111, 46867, 581.438146354548);
INSERT INTO cargo_shipments VALUES (4625537, 536224, 2, 39201, 21345, 601.5457340626368);
INSERT INTO cargo_shipments VALUES (7209600, 621485, 3, 46016, 20233, 173.3823039615706);
INSERT INTO cargo_shipments VALUES (8170212, 907888, 4, 40461, 60251, 359.80362875433866);
INSERT INTO cargo_shipments VALUES (6690497, 462730, 4, 29388, 61725, 892.590679338152);
INSERT INTO cargo_shipments VALUES (6261689, 135537, 3, 34924, 81603, 258.44728693542595);
INSERT INTO cargo_shipments VALUES (1938444, 148747, 1, 2460, 42107, 724.5641104465369);
INSERT INTO cargo_shipments VALUES (8423709, 573423, 1, 44109, 26396, 531.5997733059403);
INSERT INTO cargo_shipments VALUES (6287599, 145986, 1, 7347, 79161, 147.204478005585);
INSERT INTO cargo_shipments VALUES (5301950, 330409, 1, 23154, 29044, 564.8838903604079);
INSERT INTO cargo_shipments VALUES (5080986, 363484, 2, 34956, 95178, 829.4658095851495);
INSERT INTO cargo_shipments VALUES (9070968, 797167, 4, 23773, 72155, 171.77074292690176);
INSERT INTO cargo_shipments VALUES (6218090, 572409, 3, 28170, 36521, 771.207043462507);
INSERT INTO cargo_shipments VALUES (9969191, 879965, 3, 18257, 35777, 299.01120364116673);
INSERT INTO cargo_shipments VALUES (5444129, 262884, 1, 28746, 62571, 993.7702696791878);
INSERT INTO cargo_shipments VALUES (2176392, 488376, 3, 37764, 36521, 431.8197881629955);
INSERT INTO cargo_shipments VALUES (9853649, 223387, 2, 20331, 72155, 141.627032087689);
INSERT INTO cargo_shipments VALUES (6854020, 500983, 4, 40239, 71452, 561.8481066286772);
INSERT INTO cargo_shipments VALUES (4872282, 736655, 3, 5320, 42066, 433.5420436885843);
INSERT INTO cargo_shipments VALUES (6150095, 427461, 3, 40473, 25955, 947.7872817708181);
INSERT INTO cargo_shipments VALUES (4907728, 991874, 3, 5503, 22365, 173.97116841328207);
INSERT INTO cargo_shipments VALUES (7908105, 907888, 3, 19437, 36493, 141.62456594578578);
INSERT INTO cargo_shipments VALUES (4916801, 129469, 3, 49407, 66462, 161.26816130336508);
INSERT INTO cargo_shipments VALUES (3867105, 322182, 1, 17122, 29218, 315.55998016725925);
INSERT INTO cargo_shipments VALUES (9529636, 500983, 1, 39712, 22365, 669.327216133456);
INSERT INTO cargo_shipments VALUES (9705788, 771843, 4, 36754, 51379, 137.66434863973387);
INSERT INTO cargo_shipments VALUES (8124886, 808959, 3, 37226, 79789, 187.1167366748019);
INSERT INTO cargo_shipments VALUES (7243988, 879965, 3, 47802, 91899, 460.2299118594708);
INSERT INTO cargo_shipments VALUES (9791543, 578776, 3, 12172, 50980, 500.51752010923923);
INSERT INTO cargo_shipments VALUES (8005097, 471617, 3, 38247, 68433, 65.84748796650342);
INSERT INTO cargo_shipments VALUES (1999606, 124659, 1, 28236, 12286, 53.87459405365092);
INSERT INTO cargo_shipments VALUES (3670399, 416613, 1, 13219, 31956, 143.7969408125148);
INSERT INTO cargo_shipments VALUES (1287158, 976121, 1, 6989, 61725, 772.5483382684374);
INSERT INTO cargo_shipments VALUES (2880069, 959561, 2, 12809, 64256, 937.9964554530388);
INSERT INTO cargo_shipments VALUES (2583697, 419474, 1, 38948, 61725, 638.2751290428866);
INSERT INTO cargo_shipments VALUES (6929707, 401111, 1, 32277, 54903, 55.7356641184179);
INSERT INTO cargo_shipments VALUES (9035027, 500983, 4, 48433, 54244, 237.4718519182065);
INSERT INTO cargo_shipments VALUES (2986297, 791777, 4, 27741, 42972, 771.9983217331583);
INSERT INTO cargo_shipments VALUES (6424281, 342728, 3, 35842, 67860, 950.2759685652927);
INSERT INTO cargo_shipments VALUES (5379732, 817336, 4, 12871, 86047, 4.859501768353591);
INSERT INTO cargo_shipments VALUES (3549360, 817336, 1, 48012, 82515, 696.9576203546122);
INSERT INTO cargo_shipments VALUES (5031179, 288848, 4, 3582, 85655, 965.9615996352552);
INSERT INTO cargo_shipments VALUES (8330540, 288848, 2, 26554, 15526, 501.5449816082571);
INSERT INTO cargo_shipments VALUES (6140898, 720328, 3, 35371, 96689, 768.9071131321068);
INSERT INTO cargo_shipments VALUES (3270836, 363484, 2, 36824, 98209, 483.31116126849093);
INSERT INTO cargo_shipments VALUES (5347312, 322331, 3, 2857, 60251, 564.6474230755456);
INSERT INTO cargo_shipments VALUES (4898674, 502902, 2, 18783, 82802, 833.09835909683);
INSERT INTO cargo_shipments VALUES (4970433, 939553, 1, 34859, 39789, 995.5873075861933);
INSERT INTO cargo_shipments VALUES (4930074, 583527, 1, 14244, 64256, 342.79107311030765);
INSERT INTO cargo_shipments VALUES (8503686, 453779, 4, 42288, 66608, 199.4376705854769);
INSERT INTO cargo_shipments VALUES (9845291, 589906, 4, 4847, 21730, 114.40639423096644);
INSERT INTO cargo_shipments VALUES (7582886, 228523, 2, 39838, 41077, 390.4239743198464);
INSERT INTO cargo_shipments VALUES (5141805, 742722, 3, 13262, 86047, 566.279727142069);
INSERT INTO cargo_shipments VALUES (3760929, 236563, 1, 18604, 95959, 525.8128434586022);
INSERT INTO cargo_shipments VALUES (2941845, 660535, 1, 31390, 35777, 874.8547230672862);
INSERT INTO cargo_shipments VALUES (1437935, 419474, 3, 5606, 88327, 766.8632526307641);
INSERT INTO cargo_shipments VALUES (2645071, 743409, 3, 48995, 51379, 238.32729136184926);
INSERT INTO cargo_shipments VALUES (9620276, 127898, 3, 18693, 80704, 715.3005661292127);
INSERT INTO cargo_shipments VALUES (9489185, 591892, 2, 32368, 80704, 518.3580649139323);
INSERT INTO cargo_shipments VALUES (4552294, 932640, 4, 5683, 51260, 808.1615819278579);
INSERT INTO cargo_shipments VALUES (5629483, 865688, 2, 26076, 88327, 615.8475673447275);
INSERT INTO cargo_shipments VALUES (8839613, 786100, 4, 29549, 49553, 542.8102066879197);
INSERT INTO cargo_shipments VALUES (5866991, 936981, 3, 48643, 49697, 212.61538754790445);
INSERT INTO cargo_shipments VALUES (7878667, 719676, 3, 37278, 63024, 745.4394640593844);
INSERT INTO cargo_shipments VALUES (3262119, 797167, 1, 40489, 56235, 776.2029197216295);
INSERT INTO cargo_shipments VALUES (5365909, 471617, 1, 40852, 78865, 906.4863035115139);
INSERT INTO cargo_shipments VALUES (5870355, 910787, 3, 42045, 52425, 327.35092920094297);
INSERT INTO cargo_shipments VALUES (1538714, 618250, 1, 32393, 96689, 422.0051360435643);
INSERT INTO cargo_shipments VALUES (9414192, 907888, 3, 49713, 27641, 167.66725274585005);
INSERT INTO cargo_shipments VALUES (8962435, 304022, 1, 46148, 26205, 426.35600674511056);
INSERT INTO cargo_shipments VALUES (5403582, 513920, 4, 34635, 84949, 201.77178682471742);
INSERT INTO cargo_shipments VALUES (3550227, 998539, 4, 42145, 59948, 402.6303886956052);
INSERT INTO cargo_shipments VALUES (7750364, 229244, 2, 11550, 84548, 586.9193695408982);
INSERT INTO cargo_shipments VALUES (9745013, 881345, 4, 43282, 27484, 746.1096268389011);
INSERT INTO cargo_shipments VALUES (9960888, 964011, 4, 48293, 82515, 119.54753509067473);
INSERT INTO cargo_shipments VALUES (2713887, 601927, 4, 20074, 45808, 464.9231467958479);
INSERT INTO cargo_shipments VALUES (3569137, 165353, 2, 14508, 75464, 916.738653637853);
INSERT INTO cargo_shipments VALUES (5946236, 702067, 4, 34443, 31956, 16.57898950862502);
INSERT INTO cargo_shipments VALUES (5391180, 423369, 2, 44527, 82030, 523.0883952559262);
INSERT INTO cargo_shipments VALUES (6079691, 127898, 4, 5749, 49437, 944.275474035097);
INSERT INTO cargo_shipments VALUES (5510510, 498027, 1, 33235, 14610, 489.1557836076691);
INSERT INTO cargo_shipments VALUES (2772036, 220392, 3, 24229, 56235, 401.90099858308736);
INSERT INTO cargo_shipments VALUES (4736092, 416613, 3, 40213, 14610, 318.5917971770653);
INSERT INTO cargo_shipments VALUES (4309987, 930286, 4, 16644, 33428, 321.93465562275935);
INSERT INTO cargo_shipments VALUES (9641977, 254551, 2, 44935, 45648, 577.1482761832007);
INSERT INTO cargo_shipments VALUES (4850713, 907888, 4, 13704, 21404, 356.12556106977024);
INSERT INTO cargo_shipments VALUES (8752062, 122064, 1, 18589, 29044, 376.1809391591432);
INSERT INTO cargo_shipments VALUES (6705648, 427461, 2, 3033, 21730, 231.1628115670159);
INSERT INTO cargo_shipments VALUES (7936564, 998398, 2, 9814, 29214, 383.5880219653506);
INSERT INTO cargo_shipments VALUES (5170831, 910787, 2, 43645, 71452, 679.6916823661893);
INSERT INTO cargo_shipments VALUES (6142519, 433728, 3, 40709, 67860, 927.649778102971);
INSERT INTO cargo_shipments VALUES (6030446, 199119, 2, 5403, 34213, 383.0923572701841);
INSERT INTO cargo_shipments VALUES (9430568, 720328, 4, 2011, 85877, 807.155535391623);
INSERT INTO cargo_shipments VALUES (6006842, 939441, 2, 27888, 66333, 156.7418148270673);
INSERT INTO cargo_shipments VALUES (8623426, 950754, 2, 1143, 56235, 369.18290149170053);
INSERT INTO cargo_shipments VALUES (3013749, 296256, 2, 47472, 72155, 998.2122596971935);
INSERT INTO cargo_shipments VALUES (9152854, 124659, 3, 20576, 66951, 781.7814275167327);
