Create database Railway;

Use Railway;



Create Table Userdetails(
	ID varchar(100) primary key,
    Firstname varchar(100),
    Middlename varchar(100),
    Lastname varchar(100),
    Password varchar(200),
    Securityquestion varchar(200),
    Securityanswer varchar(300),
	DOB date,
    Occupation varchar(100),
    Martialstatus varchar(20),
    Nationality varchar(100),
    Gender varchar(20),
    Email varchar(200),
    Mobile bigint,
    Flatno varchar(50),
    Street varchar(100),
    Locality varchar(100),
    State varchar(100),
    Pincode bigint,
    City varchar(100)
);

Create Table Passengerdetails(
	PassengerID int not null unique auto_increment,
	ID varchar(100),
    Name varchar(200),
    Gender varchar(20),
    Foodtype varchar(20),
    Age int,
    primary key(PassengerID),
    foreign key(ID) references Userdetails(ID)
);

Create Table Station(
	Stationcode varchar(10) primary key,
    Stationname varchar(200)
);

Create Table Foodservice(
	Foodservicetype varchar(100) primary key,
    Included boolean,
    BVegprice int,
    BNVegprice int,
    LVegprice int,
    LNVegprice int,
    Snacks int,
    DVegprice int,
    DNVegprice int
);

Create Table Traincategory(
	Category varchar(100) primary key,
    SLcompartments int,
    SLseats int,
    3Acompartments int,
    3Aseats int,
    2Acompartments int,
    2Aseats int,
    1Acompartments int,
    1Aseats int,
    CCcompartments int,
    CCseats int,
    Totalseats int,
    Foodservicetype varchar(100),
    foreign key(Foodservicetype) references Foodservice(Foodservicetype)
);

Create Table Traindetails(
	Trainno int primary key,
    Trainname varchar(100),
    Traincategory varchar(50),
    Startstation varchar(10),
    Starttime time,
    Endstation varchar(10),
    Endtime time,
    Totalhalts int,
    Monday boolean,
    Tuesday boolean,
    Wednesday boolean,
    Thursday boolean,
    Friday boolean,
    Saturday boolean,
    Sunday boolean,
    foreign key(Traincategory) references Traincategory(Category),
    foreign key(Startstation) references Station(Stationcode),
    foreign key(Endstation) references Station(Stationcode)
);

Create Table Ticket(
	PNR bigint not null,
    PassengerID int,
    ID varchar(100),
    Category varchar(100),
    Bookingtype varchar(100),
    Trainno int,
    Status varchar(25),
    Seat int,
    Boarding varchar(10),
    Boardingtime time,
    Destination varchar(10),
    Arrivaltime time,
    Date date,
    Price int,
    primary key(PNR,PassengerID),
    foreign key(PassengerID) references Passengerdetails(PassengerID),
    foreign key(Trainno) references Traindetails(Trainno),
    foreign key(ID) references Userdetails(ID),
    foreign key(Boarding) references Station(Stationcode),
    foreign key(Destination) references Station(Stationcode)
);

Create Table Route(
	RouteID bigint,
    Trainno int,
    Deptstation varchar(10),
    Depttime time,
    Deptday int,
    Arrivalstation varchar(10),
    Arrivaltime time,
    Arrivalday int,  
    Stopnumber int,
    primary key (RouteID,Trainno),
    foreign key (Trainno) references Traindetails(Trainno) on delete cascade,
    foreign key (Deptstation) references Station(Stationcode) on delete cascade,
    foreign key (Arrivalstation) references Station(Stationcode) on delete cascade    
);

Create Table Generalrouteprices(
	RouteID bigint primary key,
    SLprice int,
    3Aprice int,
    2Aprice int,
    1Aprice int,
    CCprice int,
    foreign key(RouteID) references Route(RouteID) on delete cascade
);

Create Table Tatkalrouteprices(
	RouteID bigint primary key,
    SLprice int,
    3Aprice int,
    2Aprice int,
    1Aprice int,
    CCprice int,
    foreign key(RouteID) references Route(RouteID) on delete cascade
);

Create Table Generalseatavailability(
	RouteID bigint,
    Trainno int,
    Date date,
    SLseats int,
    SLCF int,
    SLWL int,
    SLRAC int,
    3Aseats int,
    3ACF int,
    3AWL int,
    3ARAC int,
    2Aseats int,
    2ACF int,
    2AWL int,
    2ARAC int,
    1Aseats int,
    1ACF int,
    1AWL int,
    1ARAC int,
    CCseats int,
    CCCF int,
    CCWL int,
    CCRAC int,
    primary key (RouteID,Trainno,Date),
    foreign key (Trainno) references Route(Trainno) on delete cascade,
    foreign key (RouteID) references Route(RouteID) on delete cascade
);

Create Table Tatkalseatavailability(
	RouteID bigint,
    Trainno int,
    Date date,
    SLseats int,
    SLCF int,
    SLWL int,
    SLRAC int,
    3Aseats int,
    3ACF int,
    3AWL int,
    3ARAC int,
    2Aseats int,
    2ACF int,
    2AWL int,
    2ARAC int,
    1Aseats int,
    1ACF int,
    1AWL int,
    1ARAC int,
    CCseats int,
    CCCF int,
    CCWL int,
    CCRAC int,
    primary key (RouteID,Trainno,Date),
    foreign key (Trainno) references Route(Trainno) on delete cascade,
    foreign key (RouteID) references Route(RouteID) on delete cascade
);

Insert into Foodservice values ("Special",1,60,80,180,200,50,230,250);
Insert into Foodservice values ("Normal",0,40,50,80,100,30,100,120);



INSERT INTO Station VALUES ("MAS", "Chennai Central");
INSERT INTO Station VALUES ("CBE", "Coimbatore Junction");
INSERT INTO Station VALUES ("MDU", "Madurai Junction");
INSERT INTO Station VALUES ("TCR", "Thrissur");
INSERT INTO Station VALUES ("ERS", "Ernakulam Junction");
INSERT INTO Station VALUES ("TVC", "Thiruvananthapuram Central");
INSERT INTO Station VALUES ("SBC", "Bengaluru City Junction");
INSERT INTO Station VALUES ("MYS", "Mysuru Junction");
INSERT INTO Station VALUES ("HYB", "Hyderabad Deccan");
INSERT INTO Station VALUES ("SC", "Secunderabad Junction");
INSERT INTO Station VALUES ("BZA", "Vijayawada Junction");
INSERT INTO Station VALUES ("GNT", "Guntur Junction");
INSERT INTO Station VALUES ("TBM", "Tambaram");
INSERT INTO Station VALUES ("SA", "Salem Junction");
INSERT INTO Station VALUES ("ED", "Erode Junction");
INSERT INTO Station VALUES ("TJ", "Thanjavur Junction");
INSERT INTO Station VALUES ("TPJ", "Tiruchirappalli Junction");

INSERT INTO Traincategory VALUES ("Special", 0, 0, 0, 0, 0, 0, 0, 0, 5, 50, 50, "Special");
INSERT INTO Traincategory VALUES ("Express", 4, 40, 3, 30, 2, 20, 1, 10, 0, 0, 100, "Normal");
-- Chennai to Bengaluru Shatabdi
INSERT INTO Traindetails VALUES (12027, "Chennai-Bangalore Shatabdi", "Special", "MAS", "06:00:00", "SBC", "11:00:00", 5, 1, 1, 1, 1, 1, 0, 0);

-- Chennai to Hyderabad Express
INSERT INTO Traindetails VALUES (12759, "Charminar Express", "Express", "MAS", "18:10:00", "HYB", "08:00:00", 16, 1, 1, 1, 1, 1, 1, 1);

-- Bengaluru to Chennai Shatabdi
INSERT INTO Traindetails VALUES (12028, "Bangalore-Chennai Shatabdi", "Special", "SBC", "14:00:00", "MAS", "19:00:00", 5, 1, 1, 1, 1, 1, 0, 0);

-- Chennai to Thiruvananthapuram Express
INSERT INTO Traindetails VALUES (12623, "Thirukural Express", "Express", "MAS", "22:20:00", "TVC", "10:15:00", 12, 1, 1, 1, 1, 1, 1, 1);
Insert into Route values (1,12009,"BCT","06:25:00",1,"BVI","06:57:00",1,1);
Insert into Route values (2,12009,"BVI","06:59:00",1,"VAPI","08:28:00",1,2);
Insert into Route values (3,12009,"VAPI","08:30:00",1,"ST","09:40:00",1,3);
Insert into Route values (4,12009,"ST","09:42:00",1,"BH","10:24:00",1,4);
Insert into Route values (5,12009,"BH","10:26:00",1,"BRC","11:15:00",1,5);
Insert into Route values (6,12009,"BRC","11:17:00",1,"ANND","11:50:00",1,6);
Insert into Route values (7,12009,"ANND","11:52:00",1,"ND","12:07:00",1,7);
Insert into Route values (8,12009,"ND","12:09:00",1,"ADI","13:10:00",1,8);

-- Routes for Chennai-Bangalore Shatabdi (12027)
INSERT INTO Route VALUES (101, 12027, "MAS", "06:00:00", 1, "TBM", "06:25:00", 1, 1);
INSERT INTO Route VALUES (102, 12027, "TBM", "06:26:00", 1, "SA", "08:30:00", 1, 2);
INSERT INTO Route VALUES (103, 12027, "SA", "08:32:00", 1, "ED", "09:30:00", 1, 3);
INSERT INTO Route VALUES (104, 12027, "ED", "09:32:00", 1, "MYS", "10:30:00", 1, 4);
INSERT INTO Route VALUES (105, 12027, "MYS", "10:32:00", 1, "SBC", "11:00:00", 1, 5);

-- Routes for Bangalore-Chennai Shatabdi (12028)
INSERT INTO Route VALUES (106, 12028, "SBC", "14:00:00", 1, "MYS", "14:45:00", 1, 1);
INSERT INTO Route VALUES (107, 12028, "MYS", "14:47:00", 1, "ED", "15:45:00", 1, 2);
INSERT INTO Route VALUES (108, 12028, "ED", "15:47:00", 1, "SA", "16:45:00", 1, 3);
INSERT INTO Route VALUES (109, 12028, "SA", "16:47:00", 1, "TBM", "18:45:00", 1, 4);
INSERT INTO Route VALUES (110, 12028, "TBM", "18:47:00", 1, "MAS", "19:00:00", 1, 5);

-- Routes for Thirukural Express (12623)
INSERT INTO Route VALUES (111, 12623, "MAS", "22:20:00", 1, "CBE", "03:15:00", 2, 1);
INSERT INTO Route VALUES (112, 12623, "CBE", "03:20:00", 2, "TCR", "05:15:00", 2, 2);
INSERT INTO Route VALUES (113, 12623, "TCR", "05:17:00", 2, "ERS", "06:30:00", 2, 3);
INSERT INTO Route VALUES (114, 12623, "ERS", "06:35:00", 2, "TVC", "10:15:00", 2, 4);

-- General Route Prices for Chennai-Bangalore Shatabdi
INSERT INTO Generalrouteprices VALUES (101, 0, 0, 0, 0, 150);
INSERT INTO Generalrouteprices VALUES (102, 0, 0, 0, 0, 200);
INSERT INTO Generalrouteprices VALUES (103, 0, 0, 0, 0, 100);
INSERT INTO Generalrouteprices VALUES (104, 0, 0, 0, 0, 150);
INSERT INTO Generalrouteprices VALUES (105, 0, 0, 0, 0, 100);

-- Tatkal Route Prices for Chennai-Bangalore Shatabdi
INSERT INTO Tatkalrouteprices VALUES (101, 0, 0, 0, 0, 180);
INSERT INTO Tatkalrouteprices VALUES (102, 0, 0, 0, 0, 240);
INSERT INTO Tatkalrouteprices VALUES (103, 0, 0, 0, 0, 120);
INSERT INTO Tatkalrouteprices VALUES (104, 0, 0, 0, 0, 180);
INSERT INTO Tatkalrouteprices VALUES (105, 0, 0, 0, 0, 120);

-- For Chennai-Bangalore Shatabdi (12027) - Current week dates
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-12", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-13", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-14", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-15", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-16", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);

-- For the next 6 days of the week
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-18", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12027, "2025-05-20", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (101, 12028, "2025-05-12", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);
INSERT INTO Generalseatavailability VALUES (102, 12623, "2025-05-25", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0);

-- Similarly update the Tatkal seat availability for current week
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2023-10-27", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2023-12-01", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2025-05-12", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2025-05-13", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2025-05-14", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2025-05-15", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (101, 12027, "2025-05-27", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);

INSERT INTO Tatkalseatavailability VALUES (102, 12027, "2023-10-27", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (103, 12027, "2023-12-01", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (103, 12027, "2025-05-12", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (103, 12027, "2025-05-13", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (104, 12027, "2025-05-14", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (104, 12027, "2025-05-15", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (104, 12027, "2025-05-27", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (105, 12027, "2023-10-27", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (105, 12027, "2023-12-01", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);
INSERT INTO Tatkalseatavailability VALUES (105, 12027, "2025-05-12", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0);





