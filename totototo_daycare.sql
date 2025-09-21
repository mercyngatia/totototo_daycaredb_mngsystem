-- Creating a daycare database
CREATE DATABASE totototo_daycare;
USE totototo_daycare;

-- Table for our little friends (children)
CREATE TABLE children ( 
	children_id INT AUTO_INCREMENT PRIMARY KEY, 	-- Unique identifier for each child (automatically increases)
	first_name VARCHAR(50) NOT NULL,				-- Child's first name (cannot be empty)
	last_name VARCHAR(50) NOT NULL,
	birth_date DATE NOT NULL,
	favorite_toy VARCHAR(100),						-- Child's favorite toy (optional)
	allergies TEXT									-- Any allergies the child has (optional)
);
-- Set auto-increment to start from 5 (so first child gets ID = 5)
ALTER TABLE children AUTO_INCREMENT = 5;


-- One-to-One Relationship - Emergency Contact Information
CREATE TABLE emergency_contacts (
children_id INT PRIMARY KEY,		-- Same as children_id, enforcing one-to-one
contact_name VARCHAR(100) NOT NULL,				-- Name of emergency contact
contact_phone VARCHAR(15) NOT NULL,				--  Phone number of emergency con
contact_relationship VARCHAR(50),				--  Relationship to child(Mum, Dad, Aunt, Uncle....)
FOREIGN KEY (children_id) REFERENCES children(children_id) ON DELETE CASCADE
);


-- Table for storing the parents/guardians information
CREATE TABLE parents ( 
	parent_id INT AUTO_INCREMENT PRIMARY KEY,		
	first_name VARCHAR(50) NOT NULL,			
	last_name VARCHAR(50) NOT NULL,	
	phone VARCHAR(15) NOT NULL,
	email VARCHAR(100)							-- Parent's email address (optional)
);

-- many-to-many relationship (junction table to connect children with their parents)
CREATE TABLE child_parents (
	children_id INT NOT NULL,         						-- References to a child
    parent_id INT NOT NULL,           						-- References to a parent
    relationship VARCHAR(50),								-- Relationship type (mother, father,..)
    PRIMARY KEY (children_id, parent_id),					-- primary key is the combination of shild and parent IDs
    FOREIGN KEY (children_id) REFERENCES children(children_id),	-- Links to children table
    FOREIGN KEY (parent_id) REFERENCES parents(parent_id)	--  Links to parents table
);


-- Table for storing infromation about daily activities
CREATE TABLE activities (
	activity_id INT AUTO_INCREMENT PRIMARY KEY, 	-- Unique identifier for each activity
    name VARCHAR(100) NOT NULL,		-- Name of the activity
    description TEXT,		-- Describe of what the activity invoves
    time_of_day ENUM('Morning', 'Afternoon')		-- When the activity typically occurs
);

-- Table to track which children participated in which activities
CREATE TABLE activity_participation (
	participation_id INT AUTO_INCREMENT PRIMARY KEY,	-- Unique identifier for each participation record
    children_id INT NOT NULL,		-- Reference to a child
    activity_id INT NOT NULL,		-- Reference to an activity
    activity_date DATE NOT NULL,		-- Date when the activity occurred
    enjoyed_it BOOLEAN,		-- Whether the chil enjoyed the activity
    FOREIGN KEY (children_id) REFERENCES children(children_id), 	-- Links to children table
    FOREIGN KEY (activity_id) REFERENCES activities(activity_id) 	-- Links to activities table
);

-- Table for tracking daily attendance(check-ins, check-outs)
CREATE TABLE attendance (
attendance_id INT AUTO_INCREMENT PRIMARY KEY,		-- Unique identifier for each attendance record
children_id INT NOT NULL,
check_in_time DATETIME, 		-- When child arrives at the daycare
check_out_time DATETIME, 		-- When chil left daycare
date DATE NOT NULL,			-- The date of attendance
FOREIGN KEY (children_id) REFERENCES children(children_id)		 -- Links to the children table
);

-- Table for storing information about meals and snacks served
CREATE TABLE meals (
meal_id INT AUTO_INCREMENT PRIMARY KEY, 		-- Unique identifier for each meal
meal_type ENUM('Breakfast', 'Morning Snack', 'Lunch', 'Afternoon Snack') NOT NULL, 	-- Type of meal
meal_date DATE NOT NULL, 		-- Date when the meal was served
main_dish VARCHAR(100) NOT NULL, 	-- Main dish served
side_dish VARCHAR(100),		-- Side dish served-optional
fruit VARCHAR(100),		-- fruit served-optional
vegetable VARCHAR(100), -- Vegetable served-optional
notes TEXT		-- Additional notes about the meal
);



-- Table to track which children ate which meals and how they enjoy them
CREATE TABLE meal_consumption (
consumption_id INT AUTO_INCREMENT PRIMARY KEY, 		-- Unique identifier for each consumption record
children_id INT NOT NULL,	-- References to a child
meal_id INT NOT NULL, 		-- References to a meal
ate_well BOOLEAN, 		-- whether the child ate well
special_notes TEXT, 	-- Any special notes about the child's eating
FOREIGN KEY (children_id) REFERENCES children(children_id),		 -- Links to the children table
FOREIGN KEY (meal_id) REFERENCES meals(meal_id)		 -- Links to the children table
);


-- Table for sorting progress reports and developmental milestones
CREATE TABLE progress_reports (
report_id INT AUTO_INCREMENT PRIMARY KEY, 		-- Unique identifier for each report
children_id INT NOT NULL,	-- References to a child
report_date DATE NOT NULL, 	-- Date of the report
report_type ENUM('Weekly', 'Monthly', 'Quarterly') DEFAULT 'Monthly',		-- Type of report
physical_development TEXT,		-- Notes on physical development
cognitive_development TEXT,		-- Notes on cognitive development
social_development TEXT,		-- Notes on social development
emotional_development TEXT,		-- Notes on emotional development
notes TEXT,		-- Notes which are general
FOREIGN KEY (children_id) REFERENCES children(children_id)	 -- Links to the children table
);

-- Table for storing information about staff members
CREATE TABLE staff (
staff_id INT AUTO_INCREMENT PRIMARY KEY, 		-- Unique identifier for each staff
first_name VARCHAR(50) NOT NULL,			
last_name VARCHAR(50) NOT NULL,	
role ENUM('Teacher', 'Assistant', 'Director', 'Cook', 'Aide', 'Cleaner', 'Play Coordinator'),	-- Staff role
phone VARCHAR(15),		-- Staff phone number-optional
email VARCHAR(100),		-- staff email-optional
hire_date DATE NOT NULL		-- Date when staff was hired
);

-- Set auto-increment to start from 26 (so first staff gets ID = 26)
ALTER TABLE staff AUTO_INCREMENT = 26;


-- Junction table to connect staff members with children they work with
CREATE TABLE child_staff (
children_id INT NOT NULL,	-- References to a children
staff_id INT NOT NULL, 		-- References to a staff member
PRIMARY KEY (children_id, staff_id), 	-- Primary key is the combination of child and staff IDs
FOREIGN KEY (children_id) REFERENCES children(children_id), 	-- Links to children table
FOREIGN KEY (staff_id) REFERENCES staff(staff_id) 	-- Links to staff table
);

-- Table for tracking supplies and inventory
CREATE TABLE supplies (
supply_id INT AUTO_INCREMENT PRIMARY KEY,		-- Unique identifier for each supply item
item_name VARCHAR(100) NOT NULL,		-- Name of the supply item
category ENUM('Art', 'Educational', 'Hygiene','Food', 'Cleaning') NOT NULL, 	-- Category of item
quantity INT DEFAULT 0,		-- Current quantity in stock
min_quantity INT DEFAULT 5,		-- Minimum quantity before restocking is needed
last_restock DATE		-- Date when last restocked
);


-- Now lets add data in the above tables
-- Insert data for children in children table
INSERT INTO children (first_name, last_name, birth_date, favorite_toy, allergies) VALUES
('Ann', 'John', '2021-10-11', 'The Teddy', 'None'),
('Ken', 'Wilson', '2017-02-15', 'The Blocks', 'Fish'),
('Brian', 'Kuruga', '2023-06-01', 'Trucks', 'None'),
('Susan', 'Ericks', '2022-12-21', 'Dolls', 'Peanuts');
 

-- Insert emergency contacts information
INSERT INTO emergency_contacts (children_id, contact_name, contact_phone, contact_relationship) VALUES
(5, 'Lewis Smith', '456-234', 'Dad'),	-- Parent to Susan as mum
(6, 'Becky Merap', '987-124', 'Mom'),	-- Parent to Ken and Ann as Mum
(7, 'Mercy Kimemia', '739-198', 'Mum'),	-- Parent to Brian as mum
(8, 'Austin Fields', '909-112', 'Dad');	-- Parent to Ken and Ann dad

-- SELECT * FROM emergency_contacts;

-- Insert data for in parents table
INSERT INTO parents (first_name, last_name, phone, email) VALUES
('Lewis', 'Smith', '456-234', 'lewis.smith@totototo.com'),		-- Parent to Susan as a dad
('Becky', 'Merap', '987-124', 'becky.merap@totototo.com'),		-- Parent to Ann and Ken as a mom
('Mercy', 'Kimemia', '739-198', 'mercy.kimemia@totototo.com'),	-- Parent to Brian as a mom
('Austin', 'Fields', '909-112', 'austin.fields@totototo.com');	-- Parent to Ken and Ann as a dad

-- Connect children with their parents
INSERT INTO child_parents (children_id, parent_id, relationship) VALUES
(5, 2, 'Mom'),		-- Ann John is connected to Becky Merap as Mom
(5, 4, 'Dad'),		-- Ann John is connected to Austin Fields as Dad
(6, 2, 'Mom'),		-- Ken Wilson is connected to Becky Merap as Mom
(6, 4, 'Dad'),		-- Ken Wison is connected to Austin Fields as Dad
(7, 3, 'Mom'),		-- Brian Kuruga is connected to Mercy Kimemia as Mom
(8, 1, 'Dad');		-- Susan Ericks is connected to Lewis Smith as Dad


-- Add activities
INSERT INTO activities (name, description, time_of_day) VALUES
('Story Time', 'Reading fun books', 'Morning'),		-- Morning story time activities
('Art and Crafts', 'Painting and making things', 'Morning'),		-- Morning arts and crafts activities
('Outdoor play', 'Playing in the playground', 'Afternoon'),		-- Afternoon outdoor play activities
('Nap Time', 'Quiet rest time', 'Afternoon');		-- Afternoon nap time activities

-- Record sample activity participation
INSERT INTO activity_participation (children_id, activity_id, activity_date, enjoyed_it) VALUES
(5, 1, '2023-10-15', TRUE),		-- Ann participated in Story Time on Oct 15 and enjoyes it
(6, 2, '2023-10-15', TRUE),		-- Ken participated in Arts and Crafts on Oct 15 and enjoyed it
(7, 4, '2023-10-15', FALSE),	-- Brian participated in Nap Time on Oct 15 and didn't enjoy it
(7, 3, '2023-10-15', FALSE),	-- Brian participated in Outdoor play on Oct 15 and enjoyed it
(8, 3, '2023-10-15', TRUE);		-- Susan participated in Outdoor play on Oct 15 and enjoyed it


-- Records for attendance data
INSERT INTO attendance (children_id, check_in_time, check_out_time, date) VALUES
(5, '2025-10-15 08:15:00', '2025-10-15 16:30:00', '2025-10-15'),		-- Ann's attendance on Oct 15
(6, '2025-10-15 08:27:00', '2025-10-15 17:45:00', '2025-10-15'),		-- Ken's attendance on Oct 15
(7, '2025-10-15 08:30:00', '2025-10-15 17:30:00', '2025-10-15'),		-- Brian's attendance on Oct 15
(8, '2025-10-15 08:45:00', '2025-10-15 17:15:00', '2025-10-15');		-- Susan's attendance on Oct 15

-- Add staff members
INSERT INTO staff (first_name, last_name, role, phone, email, hire_date) VALUES
('Ms.', 'Davis', 'Teacher', '555-324', 'davis.teach@totototo.com', '2022-01-12'),  -- Teacher - Ms. Davis
('Mr.', 'Mwangi', 'Assistant', '555-101', 'mwangi.care@totototo.com', '2021-09-05'),  -- Mr. Mwangi Assistant
('Auntie', 'Wanjiku', 'Cook', '555-202', 'wanjiku.kitchen@totototo.com', '2020-06-18'),  -- Auntie Wanjiku Brings warmth and chapati magic-cook
('Coach', 'Omari', 'Play Coordinator', '555-303', 'omari.play@totototo.com', '2023-03-22'),  -- Coach Omari Outdoor giggle master-
('Mama', 'Njeri', 'Cleaner', '555-404', 'njeri.clean@totototo.com', '2019-11-30'),  -- Mama Njeri Keeper of sparkle and safety-cleaner
('Ms.', 'Kamau', 'Teacher', '555-111', 'kamau.teach@totototo.com', '2021-08-10'),       -- Ms. Kamau - Teacher
('Mr.', 'Otieno', 'Assistant', '555-222', 'otieno.assist@totototo.com', '2022-05-03'),  -- Mr. Otieno - Assistant
('Dr.', 'Mumbi', 'Director', '555-333', 'mumbi.direct@totototo.com', '2020-01-20'),     -- Dr. Mumbi - Director
('Chef', 'Kariuki', 'Cook', '555-444', 'kariuki.cook@totototo.com', '2019-07-15'),      -- Chef Kariuki - Cook
('Miss', 'Achieng', 'Aide', '555-555', 'achieng.aide@totototo.com', '2023-02-28');      -- Miss Achieng - Aide



-- Connect staff with children they work with
INSERT INTO child_staff (children_id, staff_id) VALUES
(5, 26), (5, 27), (5, 28), (5, 32),	-- Ann works with Ms.Davis,Mr.Mwangi,Auntie Wanjiku,Ms.	Kamau
(6, 26), (6, 27), (6, 34),  		-- Ken works with Ms.Davis,Mr.Mwangi,Chef Kariuki
(7, 26), (7, 27), (7, 29), (7, 31),	-- Brian works with Ms.Davis,Mr.Mwangi,Coach Omari,Ms.Kamau,
(8, 26), (8, 27), (8, 29), (8, 34);	-- SUsan works with Ms.Davis,Mr.Mwangi,Coach Omari,Chef Kariuki

-- Add meals
INSERT INTO meals (meal_type, meal_date, main_dish, side_dish, fruit, vegetable, notes) VALUES
('Lunch', '2023-09-01', 'Carrots and Rice', 'Bread', 'Orange slices', 'Peas', 'Healthy lunch'),
('Lunch', '2023-09-01', 'Mac and Cheese', NULL, 'Banana slices', 'Broccoli', 'Cheesy meal'),
('Afternoon Snack', '2023-09-01', 'Crackers', 'Milk', 'Apple wedges', NULL, 'Light snack');


-- Record of meal consumption
INSERT INTO meal_consumption (children_id, meal_id, ate_well, special_notes) VALUES
(5, 1, TRUE, 'Ate all carrots and asked for more'),		-- Ann ate lunch well
(6, 2, FALSE, 'Only ate a few bites of mac and cheese'),	-- Ken didn't eat lunch well
(7, 1, FALSE, 'Enjoyed the meal but didn''t eat carrots'),	-- Brian ate lunch well but skipped carrots
(8, 2, TRUE, 'Ate all the mac and cheese'),	-- Susan ate lunch well and loved it
(5, 3, TRUE, 'Loved the orange wedges'),	-- Ann enjoyed afternoon snack
(6, 3, TRUE, 'Ate all crackers'),	-- Ken enjoyed afternoon snack
(7, 3, FALSE, 'Didn''t want snack today'),	-- Brian didn''t want afternoon snack
(8, 2, FALSE, 'Vomited after eating banana slices');	-- Susan vomited after afternoon snack


-- Some progress report
INSERT INTO progress_reports (children_id, report_date, report_type, physical_development, 
cognitive_development, social_development, emotional_development, notes) VALUES
(5, '2025-10-15', 'Monthly', 'Running well, can hop on one foot', 'Knows all colors and can count to 20', 
'Plays well with others, shares toys', 'Expresses feelings with words', 'Ann is doing great!'),
(6, '2023-10-15', 'Monthly', 'Climbing well, good balance', 'Recognizes most letters', 
'Sometimes hesitant to join group play', 'Gets frustrated easily', 'Ken is working on patience and sharing'),
(7, '2023-10-15', 'Monthly', 'Good fine motor skills with puzzles', 'Can sort objects by color and shape', 
'Very social, makes friends easily', 'Generally happy and cheerful', 'Brian is a joy to have in class'),
(8, '2023-10-15', 'Monthly', 'Can skip and throw a ball with control', 'Identifies numbers up to 50 and basic shapes', 
'Enjoys group games, takes turns', 'Shows empathy when others are upset', 'Susan is growing into a thoughtful leader');

-- Add supplies inventory
INSERT INTO supplies (item_name, category, quantity, min_quantity, last_restock) VALUES
('Crayons', 'Art', 25, 10, '2025-09-15'),		-- Art suppliers-crayons
('Construction Papers', 'Art', 100, 50, '2025-07-11'),		-- Hygiene-Baby Wipes
('Baby Wipes', 'Hygiene', 12, 9, '2025-08-22'),		-- Hygiene-Baby Wipes
('Glue Sticks', 'Art', 25, 15, '2025-03-03'),		-- Art supplies-Glue
('Snack Packs', 'Food', 60, 30, '2025-09-20'),     -- Food-Snacks
('Alphabet Flashcards', 'Educational', 40, 20, '2025-09-05');     -- Play Educational-flashcards



SELECT * FROM emergency_contacts;


