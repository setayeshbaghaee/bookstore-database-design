-- جدول های پروژه
CREATE TABLE Book (
    BookID INT ,
    Title VARCHAR(255),
    Genre VARCHAR(100),
    Language VARCHAR(50),
    Publisher VARCHAR(100),
    BookStatus VARCHAR(50),
    Summary TEXT,
    NumberOfAvailable INT,
    ShopID INT ,
	PublishYear INT,
	PRIMARY KEY(BookID , ShopID)
);

CREATE TABLE BookAuthor (
    BookID INT,
    ShopID INT,
    AuthorName VARCHAR(255),
    PRIMARY KEY (BookID, ShopID, AuthorName),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID)
);

CREATE TABLE AudioBook(
    BookID INT,
    ShopID INT,
    Duration TIME,
    PRIMARY KEY (BookID, ShopID),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID)
);

CREATE TABLE EBook (
    BookID INT,
    ShopID INT,
    FileFormat VARCHAR(50),
    FileSizeMB DECIMAL(5,2),
    PRIMARY KEY (BookID, ShopID),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID)
);

CREATE TABLE PrintedBook (
    BookID INT,
    ShopID INT,
    PrintNumber INT,
    Price DECIMAL(10,2),
    PRIMARY KEY (BookID, ShopID),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID)
);

CREATE TABLE Customer (
    NationalCode INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address TEXT,
    UserType VARCHAR(50),
    NumOfOrder INT
);

CREATE TABLE ReadEbook (
    BookID INT,
    ShopID INT,
    CustomerID INT,
    ReadDate DATE,
    PRIMARY KEY (BookID, ShopID, CustomerID),
    FOREIGN KEY (BookID, ShopID) REFERENCES EBook(BookID, ShopID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE Subscription (
    SubscriptionID INT PRIMARY KEY,
    CustomerID INT,
    ActivationDate DATE,
    PaymentCode VARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE BuySubscription (
    CustomerID INT,
    SubscriptionID INT,
    PRIMARY KEY (CustomerID, SubscriptionID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode),
    FOREIGN KEY (SubscriptionID) REFERENCES Subscription(SubscriptionID)
);

CREATE TABLE UseAudioBook (
    SubscriptionID INT,
    BookID INT,
    ShopID INT,
    PRIMARY KEY (SubscriptionID, BookID, ShopID),
    FOREIGN KEY (SubscriptionID) REFERENCES Subscription(SubscriptionID),
    FOREIGN KEY (BookID, ShopID) REFERENCES AudioBook(BookID, ShopID)
);

CREATE TABLE BuyPrintedBook (
    BookID INT,
    ShopID INT,
    CustomerID INT,
    PRIMARY KEY (BookID, ShopID, CustomerID),
    FOREIGN KEY (BookID, ShopID) REFERENCES PrintedBook(BookID, ShopID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE RentPrintedBook (
    BookID INT,
    ShopID INT,
    SubscriptionID INT,
    PRIMARY KEY (BookID, ShopID, SubscriptionID),
    FOREIGN KEY (BookID, ShopID) REFERENCES PrintedBook(BookID, ShopID),
    FOREIGN KEY (SubscriptionID) REFERENCES Subscription(SubscriptionID)
);

CREATE TABLE BookStoreManager (
    NationalCode INT PRIMARY KEY,
    FullName VARCHAR(100),
    PhoneNumber VARCHAR(20)
);

CREATE TABLE Shop (
    ShopID INT PRIMARY KEY,
    ManagerID INT,
    ShopName VARCHAR(100),
    PhoneNumber VARCHAR(20),
    WorkingHours VARCHAR(100),
    Address TEXT,
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);

CREATE TABLE ManagerShop (
    ManagerID INT,
    ShopID INT,
    PRIMARY KEY (ManagerID, ShopID),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode),
    FOREIGN KEY (ShopID) REFERENCES Shop(ShopID)
);

CREATE TABLE Employee (
    NationalCode INT PRIMARY KEY,
    FullName VARCHAR(100),
    PhoneNumber VARCHAR(20),
	Degree VARCHAR(20),
    ShopID INT,
    FOREIGN KEY (ShopID) REFERENCES Shop(ShopID)
);

CREATE TABLE EmployeesShop (
    ShopID INT,
	EmployeeID INT,
    PRIMARY KEY (EmployeeID, ShopID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(NationalCode)
);


CREATE TABLE BookRegistration (
    BookID INT,
    ShopID INT,
    EmployeeID INT NULL,
    ManagerID INT NULL,
    RegistrationDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (BookID, ShopID),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(NationalCode),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);


CREATE TABLE Accessory (
    AccessoryID INT ,
    Type VARCHAR(255),
    Genre VARCHAR(100),
    NumberOfAvailable INT,
    ShopID INT ,
	PRIMARY KEY(AccessoryID , ShopID)
);

CREATE TABLE AccRegistration (
    AccessoryID INT,
    ShopID INT,
    EmployeeID INT NULL,
    ManagerID INT NULL,
    RegistrationDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (AccessoryID, ShopID),
    FOREIGN KEY (AccessoryID, ShopID) REFERENCES Accessory(AccessoryID, ShopID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(NationalCode),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);

CREATE TABLE EmployeeRegistration (
    EmployeeID INT,
    ManagerID INT,
    ShopID INT,
    RegistrationDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (EmployeeID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(NationalCode),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode),
    FOREIGN KEY (ShopID) REFERENCES Shop(ShopID)
);

CREATE TABLE AccessoryPurchase (
    CustomerID INT,
    AccessoryID INT,
    ShopID INT,
    Quantity INT,
    PurchaseDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (CustomerID, AccessoryID, ShopID, PurchaseDate),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode),
    FOREIGN KEY (AccessoryID, ShopID) REFERENCES Accessory(AccessoryID, ShopID)
);

CREATE TABLE DiscountCode (
    DiscountCodeID INT PRIMARY KEY,
    CodeName VARCHAR(100),
    SubscriptionID INT,
    CustomerID INT,
    ExpirationDate DATE,
    ManagerID INT,
    DiscountPercent DECIMAL(5,2),
    FOREIGN KEY (SubscriptionID) REFERENCES Subscription(SubscriptionID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);

CREATE TABLE DiscountCodeCreation (
    CreationID INT PRIMARY KEY IDENTITY(1,1),
    DiscountCodeID INT,
    ManagerID INT,
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (DiscountCodeID) REFERENCES DiscountCode(DiscountCodeID),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);

CREATE TABLE Notification (
    NotificationID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(255),
    Message TEXT,
    CustomerID INT,
    SentDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE NotificationCreation (
    NotificationID INT,
    ManagerID INT,
    CreatedAt DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (NotificationID),
    FOREIGN KEY (NotificationID) REFERENCES Notification(NotificationID),
    FOREIGN KEY (ManagerID) REFERENCES BookStoreManager(NationalCode)
);

CREATE TABLE NotificationDelivery (
    DeliveryID INT PRIMARY KEY IDENTITY(1,1),
    NotificationID INT,
    CustomerID INT,
    SentAt DATETIME DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0,
    FOREIGN KEY (NotificationID) REFERENCES Notification(NotificationID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE DiscountNotification (
    DiscountCodeID INT,
    NotificationID INT,
    PRIMARY KEY (DiscountCodeID, NotificationID),
    FOREIGN KEY (DiscountCodeID) REFERENCES DiscountCode(DiscountCodeID),
    FOREIGN KEY (NotificationID) REFERENCES Notification(NotificationID)
);

CREATE TABLE [Order] (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT,
    DeliveryMethod VARCHAR(100),
    PaymentMethod VARCHAR(100),
    OrderDate DATETIME DEFAULT GETDATE(),
    ShippingStatus VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(NationalCode)
);

CREATE TABLE OrderItem (
    OrderItemID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT,
    BookID INT NULL,
    AccessoryID INT NULL,
    ShopID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (BookID, ShopID) REFERENCES Book(BookID, ShopID),
    FOREIGN KEY (AccessoryID, ShopID) REFERENCES Accessory(AccessoryID, ShopID)
);

CREATE TABLE OrderDiscount (
    OrderID INT,
    DiscountCodeID INT,
    AppliedAt DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (OrderID, DiscountCodeID),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (DiscountCodeID) REFERENCES DiscountCode(DiscountCodeID)
);

CREATE TABLE OrderRegistration (
    OrderID INT PRIMARY KEY,
    EmployeeID INT,
    RegisteredAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(NationalCode)
);




-- داده های جدول ها

INSERT INTO Book (BookID, Title, Genre, Language, Publisher, BookStatus, Summary, NumberOfAvailable, ShopID, PublishYear) VALUES
(1, 'Ketab Aval', 'Roman', 'Farsi', 'Nashr Ney', 'Available', 'Dastan asheganeh dar Tehran.', 5, 1, 2020),
(2, 'Zendegi be Sabk Elon Musk', 'Biography', 'Farsi', 'Nashr Novin', 'Available', 'Zendeginame Elon Musk.', 3, 1, 2021),
(3, 'Fekr kon va Servatmand Sho', 'Self-Help', 'Farsi', 'Ghatreh', 'Available', 'Ketabi darbareye zehniyat molat.', 6, 1, 2019),
(4, 'Tarikh Iran Bastan', 'History', 'Farsi', 'Amirkabir', 'Reserved', 'Naghd o barrasi tarikh Iran.', 2, 2, 2018),
(5, 'Python Baraye Shoma', 'Technology', 'Farsi', 'Nashr Danesh', 'Available', 'Amuzeshe barname nevisi Python.', 10, 2, 2022),
(6, 'Ravanshenasi Zanan', 'Psychology', 'Farsi', 'Nashr Roshd', 'Available', 'Ketabi darbareye ravanshenasi zanan.', 4, 2, 2015),
(7, 'Honar Zendegi', 'Philosophy', 'Farsi', 'Nashr Sales', 'Available', 'Falsafe zendegi be zaban sade.', 7, 1, 2020),
(8, 'Zendegi Modiriyat Shode', 'Management', 'Farsi', 'Nashr Mahan', 'Available', 'Amuzeshe modiriyat shakhsi.', 5, 2, 2019),
(9, 'Rah o Rasm Zendegi', 'Self-Help', 'Farsi', 'Nashr Hozour', 'Available', 'Rahkar baraye behtar zistan.', 3, 1, 2021),
(10, 'Karafarini Novin', 'Business', 'Farsi', 'Nashr ShahrAshob', 'Available', 'Tahlil business model ha.', 6, 2, 2023);

INSERT INTO BookAuthor (BookID, ShopID, AuthorName) VALUES
(1, 1, 'Mehdi Rahimi'),
(2, 1, 'Sara Jafari'),
(3, 1, 'Napoleon Hill'),
(4, 2, 'Ali Zamani'),
(5, 2, 'Mohammad Parsa'),
(6, 2, 'Narges Shams'),
(7, 1, 'Hamed Khaleghi'),
(8, 2, 'Reza Abbasi'),
(9, 1, 'Leila Amini'),
(10, 2, 'Ali Behnam');

INSERT INTO AudioBook (BookID, ShopID, Duration) VALUES
(2, 1, '01:30:00'),
(3, 1, '02:15:00'),
(6, 2, '00:45:00');

INSERT INTO EBook (BookID, ShopID, FileFormat, FileSizeMB) VALUES
(1, 1, 'PDF', 5.60),
(3, 1, 'EPUB', 3.20),
(5, 2, 'PDF', 4.75),
(8, 2, 'EPUB', 6.10),
(9, 1, 'MOBI', 2.90);

INSERT INTO PrintedBook (BookID, ShopID, PrintNumber, Price) VALUES
(1, 1, 2, 120000),
(4, 2, 1, 98000),
(5, 2, 3, 150000),
(7, 1, 2, 110000),
(10, 2, 1, 140000);

INSERT INTO Customer (NationalCode, FullName, Email, PhoneNumber, Address, UserType, NumOfOrder) VALUES
(2001, 'Mohammad Jalali', 'jalali@gmail.com', '09111111111', 'Tehran, Niavaran', 'Ostad', 2),
(2002, 'Leila Hosseini', 'leila.h@gmail.com', '09352223333', 'Mashhad, Daneshgah Blvd', 'Daneshjoo', 3),
(2003, 'Saeid Moradi', 'saeid.m@yahoo.com', '09121239876', 'Shiraz, Chamran Blvd', 'Karbar', 1),
(2004, 'Niloofar Rezaei', 'niloo@ymail.com', '09212223344', 'Isfahan, Sheikhbahaei', 'Daneshjoo', 0),
(2005, 'Yasaman Kaviani', 'y.kaviani@gmail.com', '09385559988', 'Tabriz, Abresan', 'Nasher', 4),
(2006, 'Alireza Fakhar', 'ali.fakhar@outlook.com', '09127891234', 'Karaj, Gohardasht', 'Karbar', 2),
(2007, 'Samira Afshar', 'samira.a@gmail.com', '09350000000', 'Qom, Azar St', 'Karbar', 3),
(2008, 'Farid Nikbakht', 'farid.nik@gmail.com', '09125551122', 'Rasht, Motahari', 'Ostad', 2),
(2009, 'Elham Doroodi', 'elham.d@gmail.com', '09129998877', 'Arak, Emam Khomeini', 'Daneshjoo', 1),
(2010, 'Parsa Salari', 'parsa.s@gmail.com', '09223334455', 'Kerman, Shariati', 'Karbar', 2);



INSERT INTO ReadEbook (BookID, ShopID, CustomerID, ReadDate) VALUES
(1, 1, 2001, '2024-10-01'),
(3, 1, 2002, '2024-10-05'),
(5, 2, 2003, '2024-10-12'),
(8, 2, 2002, '2024-11-03'),
(9, 1, 2005, '2024-11-10'),
(3, 1, 2005, '2024-11-15'),
(5, 2, 2007, '2024-11-18'),
(1, 1, 2010, '2024-12-01'),
(9, 1, 2009, '2024-12-04'),
(8, 2, 2010, '2024-12-10');


INSERT INTO Subscription (SubscriptionID, CustomerID, ActivationDate, PaymentCode) VALUES
(1, 2001, '2024-09-01', 'PAY2024001'),
(2, 2002, '2024-09-03', 'PAY2024002'),
(3, 2003, '2024-09-05', 'PAY2024003'),
(4, 2002, '2023-09-07', 'PAY2024004'),
(5, 2005, '2024-09-10', 'PAY2024005'),
(6, 2005, '2022-09-12', 'PAY2024006'),
(7, 2007, '2024-09-14', 'PAY2024007'),
(8, 2001, '2021-09-16', 'PAY2024008'),
(9, 2007, '2022-09-18', 'PAY2024009'),
(10, 2003, '2020-09-20', 'PAY2024010');


INSERT INTO BuySubscription (CustomerID, SubscriptionID) VALUES
(2001, 1),
(2002, 2),
(2003, 3),
(2002, 4),
(2005, 5),
(2005, 6),
(2007, 7),
(2001, 8),
(2007, 9),
(2003, 10);


INSERT INTO UseAudioBook (SubscriptionID, BookID, ShopID) VALUES
(1, 2, 1),
(2, 3, 1),
(3, 6, 2),
(4, 2, 1),
(5, 3, 1),
(6, 6, 2),
(7, 2, 1),
(8, 3, 1),
(9, 6, 2),
(10, 2, 1);



INSERT INTO BuyPrintedBook (BookID, ShopID, CustomerID) VALUES
(1, 1, 2001),
(4, 2, 2002),
(5, 2, 2003),
(7, 1, 2005),
(10, 2, 2005),
(1, 1, 2006),
(4, 2, 2007),
(7, 1, 2008),
(10, 2, 2009),
(5, 2, 2010);


INSERT INTO RentPrintedBook (BookID, ShopID, SubscriptionID) VALUES
(1, 1, 1),
(4, 2, 2),
(5, 2, 3),
(7, 1, 4),
(10, 2, 5),
(1, 1, 6),
(4, 2, 7),
(7, 1, 8),
(10, 2, 9),
(5, 2, 10);


INSERT INTO BookStoreManager (NationalCode, FullName, PhoneNumber) VALUES
(1001, 'Ali Ahmadi', '09121234567'),
(1002, 'Sara Karimi', '09123334455'),
(1003, 'Reza Mohammadi', '09357778899'),
(1004, 'Zahra Akbari', '09128889900'),
(1005, 'Hossein Gholami', '09123331234'),
(1006, 'Elham Zarei', '09201239876'),
(1007, 'Farhad Namazi', '09121231212'),
(1008, 'Mina Farhadi', '09352221111'),
(1009, 'Sina Bahadori', '09121112222'),
(1010, 'Shirin Modir', '09125557788');


INSERT INTO Shop (ShopID, ManagerID, ShopName, PhoneNumber, WorkingHours, Address) VALUES
(1, 1001, 'Ketabkadeh Tehran', '02112345678', '09:00-18:00', 'Valiasr St, Tehran'),
(2, 1002, 'Farhang Sara', '02187654321', '10:00-19:00', 'Enghelab St, Tehran'),
(3, 1003, 'Nashr Center', '02133445566', '09:30-17:30', 'Ferdowsi St, Shiraz'),
(4, 1005, 'Darya Bookstore', '02111223344', '08:00-16:00', 'Imam St, Mashhad'),
(5, 1005, 'Avaye Ketab', '02199887766', '10:00-20:00', 'Takhti St, Tabriz'),
(6, 1006, 'Roshd Book Shop', '02144332211', '09:00-18:00', 'Daneshgah Blvd, Karaj'),
(7, 1007, 'Kanoon Ketab', '02177665544', '10:00-18:00', 'Shariati St, Isfahan'),
(8, 1008, 'Danesh Ketab', '02166778899', '09:00-17:00', 'Motahari St, Rasht'),
(9, 1010, 'Aramesh Bookland', '02111220011', '11:00-19:00', 'Golestan St, Qom'),
(10, 1010, 'Pardis Bookstore', '02133441122', '10:00-19:00', 'Pardis Blvd, Ahvaz');

INSERT INTO ManagerShop (ManagerID, ShopID) VALUES
(1001, 1),
(1002, 2),
(1003, 3),
(1005, 4),
(1005, 5),
(1006, 6),
(1007, 7),
(1008, 8),
(1010, 9),
(1010, 10);


INSERT INTO Employee (NationalCode, FullName, PhoneNumber, Degree, ShopID) VALUES
(3001, 'Hamid Amini', '09121230001', 'Bachelor', 1),
(3002, 'Shiva Rostami', '09121230002', 'Master', 2),
(3003, 'Amir Abedi', '09121230003', 'Bachelor', 3),
(3004, 'Narges Mehr', '09121230004', 'Diploma', 4),
(3005, 'Ramin Azizi', '09121230005', 'Master', 5),
(3006, 'Faezeh Ghanbari', '09121230006', 'Bachelor', 6),
(3007, 'Mojtaba Kiani', '09121230007', 'Bachelor', 7),
(3008, 'Hanieh Bahrami', '09121230008', 'Master', 8),
(3009, 'Omid Dastjerdi', '09121230009', 'Bachelor', 9),
(3010, 'Nasrin Delavari', '09121230010', 'Diploma', 10);


INSERT INTO EmployeesShop (ShopID, EmployeeID) VALUES
(1, 3001),
(2, 3002),
(3, 3003),
(4, 3004),
(5, 3005),
(6, 3006),
(7, 3007),
(8, 3008),
(9, 3009),
(10, 3010);


INSERT INTO BookRegistration (BookID, ShopID, EmployeeID, ManagerID) VALUES
(1, 1, 3001, NULL),
(2, 1, 3001, NULL),
(3, 1, NULL, 1001),
(4, 2, 3002, NULL),
(5, 2, NULL, 1002),
(6, 2, 3002, NULL),
(7, 1, NULL, 1001),
(8, 2, 3002, NULL),
(9, 1, 3001, NULL),
(10, 2, NULL, 1002);


INSERT INTO AccRegistration (AccessoryID, ShopID, EmployeeID, ManagerID) VALUES
(101, 1, 3001, NULL),
(102, 1, NULL, 1001),
(103, 2, 3002, NULL),
(104, 2, NULL, 1002),
(105, 3, 3003, NULL),
(106, 4, 3004, NULL),
(107, 5, 3005, NULL),
(108, 6, NULL, 1006),
(109, 7, 3007, NULL),
(110, 8, NULL, 1008);


INSERT INTO EmployeeRegistration (EmployeeID, ManagerID, ShopID) VALUES
(3001, 1001, 1),
(3002, 1002, 2),
(3003, 1003, 3),
(3004, 1005, 4),
(3005, 1005, 5),
(3006, 1006, 6),
(3007, 1007, 7),
(3008, 1008, 8),
(3009, 1010, 9),
(3010, 1010, 10);


INSERT INTO AccessoryPurchase (CustomerID, AccessoryID, ShopID, Quantity) VALUES
(2001, 101, 1, 1),
(2002, 102, 1, 2),
(2003, 103, 2, 1),
(2004, 104, 2, 3),
(2005, 105, 3, 2),
(2006, 106, 4, 1),
(2007, 107, 5, 1),
(2008, 108, 6, 2),
(2009, 109, 7, 1),
(2010, 110, 8, 3);


INSERT INTO DiscountCode (DiscountCodeID, CodeName, SubscriptionID, CustomerID, ExpirationDate, ManagerID, DiscountPercent) VALUES
(1, 'OFF10', 1, 2001, '2025-12-31', 1001, 10.00),
(2, 'SAVE15', 2, 2002, '2025-11-30', 1002, 15.00),
(3, 'DIS20', 3, 2003, '2025-10-31', 1003, 20.00),
(4, 'NEW5', 4, 2002, '2025-12-01', 1002, 5.00),
(5, 'FALL25', 5, 2005, '2025-09-30', 1005, 25.00),
(6, 'SPRING30', 6, 2005, '2025-08-15', 1005, 30.00),
(7, 'HELLO20', 7, 2007, '2025-07-01', 1007, 20.00),
(8, 'BOOKLOVE', 8, 2001, '2025-10-10', 1001, 12.50),
(9, 'READMORE', 9, 2007, '2025-11-20', 1007, 18.00),
(10, 'ENDYEAR', 10, 2003, '2025-12-31', 1003, 25.00);


INSERT INTO DiscountCodeCreation (DiscountCodeID, ManagerID) VALUES
(1, 1001),
(2, 1002),
(3, 1003),
(4, 1002),
(5, 1005),
(6, 1005),
(7, 1007),
(8, 1001),
(9, 1007),
(10, 1003);


SET IDENTITY_INSERT Notification ON;
INSERT INTO [Notification] (NotificationID, Title, Message, CustomerID) VALUES
(1, 'Takhfif Jadid', 'Kod OFF10 ro faramoosh nakon!', 2001),
(2, 'Ketab Jadid', 'Ketab jadid be daftar vared shode.', 2002),
(3, 'Mosabeghe Nowruz', 'Dar mosabeghe Nowruzi shirkat konid.', 2003),
(4, 'Estefade az AudioBook', 'AudioBook ha montazer to hastand!', 2004),
(5, 'Kod Takhfif', 'Kod SAVE15 baraye shoma faal shod.', 2005),
(6, 'Barresi Ketab', 'Ketab entekhab shode ro barresi kon.', 2006),
(7, 'Bazi Jadid', 'Bazi ketabi be dastgahe shoma ersal shod.', 2007),
(8, 'Kod Jadid', 'Kod jadid baraye shoma faal shod.', 2008),
(9, 'Etelaresani Fori', 'Etelaresi baraye shoma ersal shod.', 2009),
(10, 'Tavalod Mobarak', 'Tavalodet mobarak! Hadie barat darim.', 2010);
SET IDENTITY_INSERT Notification OFF;


INSERT INTO NotificationCreation (NotificationID, ManagerID) VALUES
(1, 1001),
(2, 1002),
(3, 1003),
(4, 1004),
(5, 1005),
(6, 1006),
(7, 1007),
(8, 1008),
(9, 1009),
(10, 1010);


INSERT INTO NotificationDelivery (NotificationID, CustomerID) VALUES
(1, 2001),
(2, 2002),
(3, 2003),
(4, 2004),
(5, 2005),
(6, 2006),
(7, 2007),
(8, 2008),
(9, 2009),
(10, 2010);


INSERT INTO DiscountNotification (DiscountCodeID, NotificationID) VALUES
(1, 1),
(2, 5),
(3, 3),
(4, 2),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);


INSERT INTO [Order] (CustomerID, DeliveryMethod, PaymentMethod, ShippingStatus) VALUES
(2001, 'Posti', 'Kart Be Kart', 'Dar hal ersal'),
(2002, 'Pik', 'Online', 'Ersal shode'),
(2003, 'Posti', 'Online', 'Tahvil dade shode'),
(2004, 'Pik', 'Kart Be Kart', 'Dar entezar'),
(2005, 'Posti', 'Online', 'Tahvil dade shode'),
(2006, 'Pik', 'Cash', 'Ersal shode'),
(2007, 'Posti', 'Online', 'Dar hal ersal'),
(2008, 'Pik', 'Kart Be Kart', 'Tahvil dade shode'),
(2009, 'Posti', 'Cash', 'Tahvil dade shode'),
(2010, 'Pik', 'Online', 'Dar hal ersal');


INSERT INTO OrderItem (OrderID, BookID, AccessoryID, ShopID, Quantity) VALUES
(1, 1, NULL, 1, 1),
(2, NULL, 102, 1, 2),
(3, 5, NULL, 2, 1),
(4, NULL, 104, 2, 3),
(5, 10, NULL, 2, 1),
(6, NULL, 106, 4, 2),
(7, 7, NULL, 1, 1),
(8, NULL, 108, 6, 1),
(9, 9, NULL, 1, 1),
(10, NULL, 110, 8, 2);


INSERT INTO OrderDiscount (OrderID, DiscountCodeID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);


INSERT INTO OrderRegistration (OrderID, EmployeeID) VALUES
(1, 3001),
(2, 3002),
(3, 3003),
(4, 3004),
(5, 3005),
(6, 3006),
(7, 3007),
(8, 3008),
(9, 3009),
(10, 3010);


INSERT INTO Accessory (AccessoryID, Type, Genre, NumberOfAvailable, ShopID) VALUES
(101, 'Bookmark', 'Stationery', 20, 1),
(102, 'Notebook', 'Stationery', 15, 1),
(103, 'Pen', 'Stationery', 30, 2),
(104, 'Bag', 'Utility', 10, 2),
(105, 'Lamp', 'Lighting', 5, 3),
(106, 'Shelf', 'Furniture', 8, 4),
(107, 'Puzzle', 'Game', 12, 5),
(108, 'Calendar', 'Stationery', 25, 6),
(109, 'Poster', 'Art', 18, 7),
(110, 'Gift Card', 'Gift', 50, 8);


-- گزارشات پروژه
SELECT 
    r.BookID, 
    r.ShopID, 
    s.SubscriptionID, 
    s.CustomerID
FROM 
    RentPrintedBook r
JOIN 
    Subscription s ON r.SubscriptionID = s.SubscriptionID;


SELECT 
    u.BookID,
    u.ShopID,
    u.SubscriptionID,
    c.NationalCode AS CustomerID,
    c.FullName AS CustomerName
FROM 
    UseAudioBook u
JOIN 
    Subscription s ON u.SubscriptionID = s.SubscriptionID
JOIN 
    Customer c ON s.CustomerID = c.NationalCode;

SELECT 
    c.NationalCode AS CustomerID,
    c.FullName AS CustomerName,
    COUNT(*) AS NumberOfPrintedBooksBought
FROM 
    BuyPrintedBook bp
JOIN 
    Customer c ON bp.CustomerID = c.NationalCode
GROUP BY 
    c.NationalCode, c.FullName;



SELECT 
    ManagerID, 
    COUNT(ShopID) AS NumberOfShops
FROM 
    ManagerShop
GROUP BY 
    ManagerID
HAVING 
    COUNT(ShopID) > 1;


SELECT 
    e.NationalCode AS EmployeeID,
    e.FullName AS EmployeeName,
    e.Degree,
    s.ShopName,
    m.NationalCode AS ManagerID,
    m.FullName AS ManagerName
FROM 
    Employee e
JOIN 
    Shop s ON e.ShopID = s.ShopID
JOIN 
    BookStoreManager m ON s.ManagerID = m.NationalCode;


SELECT 
    o.OrderID,
    c.FullName AS CustomerName,
    o.PaymentMethod,
    o.ShippingStatus,
    e.FullName AS RegisteredByEmployee
FROM [Order] o
JOIN Customer c ON o.CustomerID = c.NationalCode
JOIN OrderRegistration r ON o.OrderID = r.OrderID
JOIN Employee e ON r.EmployeeID = e.NationalCode;


SELECT 
    nc.NotificationID,
    m.FullName AS ManagerName,
    n.Title,
    n.SentDate,
    c.FullName AS CustomerName
FROM NotificationCreation nc
JOIN BookStoreManager m ON nc.ManagerID = m.NationalCode
JOIN Notification n ON nc.NotificationID = n.NotificationID
JOIN Customer c ON n.CustomerID = c.NationalCode;


SELECT 
    c.NationalCode AS CustomerID,
    c.FullName,
    SUM(ap.Quantity) AS TotalAccessoriesPurchased
FROM AccessoryPurchase ap
JOIN Customer c ON ap.CustomerID = c.NationalCode
GROUP BY c.NationalCode, c.FullName
ORDER BY TotalAccessoriesPurchased DESC;


SELECT 
    s.ShopName,
    e.FullName AS EmployeeName,
    e.Degree,
    m.FullName AS ManagerName
FROM Employee e
JOIN Shop s ON e.ShopID = s.ShopID
JOIN BookStoreManager m ON s.ManagerID = m.NationalCode
ORDER BY s.ShopID;


SELECT 
    d.CodeName,
    c.FullName AS CustomerName,
    d.DiscountPercent,
    d.ExpirationDate
FROM DiscountCode d
JOIN Customer c ON d.CustomerID = c.NationalCode
ORDER BY d.DiscountPercent DESC;


SELECT * FROM Customer WHERE NationalCode NOT IN (SELECT CustomerID FROM BuyPrintedBook);

SELECT * FROM BuyPrintedBook;

SELECT * FROM Book WHERE BookID NOT IN (SELECT BookID FROM BuyPrintedBook);

SELECT * FROM Book WHERE BookID NOT IN (SELECT BookID FROM BuyPrintedBook) AND PublishYear > (SELECT AVG (PublishYear) FROM Book);

SELECT * FROM Book
join Shop on book.ShopID = Shop.ShopID
WHERE BookID NOT IN (SELECT BookID FROM BuyPrintedBook) AND PublishYear > (SELECT AVG (PublishYear) FROM Book) ;

SELECT * FROM PrintedBook WHERE Price >= (SELECT MAX (Price) FROM PrintedBook);
SELECT * FROM PrintedBook WHERE Price >= (SELECT SUM (Price)/ COUNT(*) FROM PrintedBook);

SELECT SUM (Price)/ COUNT(*) FROM PrintedBook;
SELECT AVG (Price) FROM PrintedBook;

--Delete & Update
DELETE TOP(1)
FROM BuyPrintedBook
WHERE BookID = 7; 

UPDATE TOP(1) BuyPrintedBook
SET Price = 20000  
WHERE BookID = 1;


-- Select
SELECT *
FROM BuyPrintedBook
WHERE BookID IN (
    SELECT BookID
    FROM (
        SELECT BookID
        FROM BuyPrintedBook
        GROUP BY BookID
        HAVING COUNT(*) = (
            SELECT MAX(BookCount)
            FROM (
                SELECT COUNT(*) AS BookCount
                FROM BuyPrintedBook
                GROUP BY BookID
            ) AS BookCounts
        )
    ) AS MostBoughtBooks
);
SELECT *
FROM EBook
WHERE BookID IN (
    SELECT BookID
    FROM (
        SELECT BookID
        FROM EBook
        GROUP BY BookID
        HAVING COUNT(*) = (
            SELECT MAX(BookCount)
            FROM (
                SELECT COUNT(*) AS BookCount
                FROM EBook
                GROUP BY BookID
            ) AS BookCounts
        )
    ) AS MostBoughtEBooks
);
SELECT ManagerID, FullName, NumberOfShops
FROM BookStoreManager
WHERE ManagerID IN (
    SELECT ManagerID
    FROM (
        SELECT ManagerID, COUNT(ShopID) AS NumberOfShops
        FROM ManagerShop
        GROUP BY ManagerID
        HAVING COUNT(ShopID) = (
            SELECT MAX(NumberOfShops)
            FROM (
                SELECT COUNT(ShopID) AS NumberOfShops
                FROM ManagerShop
                GROUP BY ManagerID
            ) AS ShopCounts
        )
    ) AS MostShopsManaged
);
SELECT Title
FROM Book
WHERE BookID IN (
    SELECT BookID
    FROM (
        SELECT BookID, COUNT(DISTINCT AuthorName) AS AuthorCount
        FROM BookAuthor
        GROUP BY BookID
        HAVING COUNT(DISTINCT AuthorName) = (
            SELECT MAX(AuthorCount)
            FROM (
                SELECT COUNT(DISTINCT AuthorName) AS AuthorCount
                FROM BookAuthor
                GROUP BY BookID
            ) AS AuthorCounts
        )
    ) AS MostAuthoredBooks
);


-- Trigger
CREATE TABLE DiscountCodeLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    DiscountCodeID INT,
    OldPercent DECIMAL(5,2),
    NewPercent DECIMAL(5,2),
    UpdatedAt DATETIME DEFAULT GETDATE()
);

CREATE TRIGGER trg_DiscountCodeUpdate
ON DiscountCode
AFTER UPDATE
AS
BEGIN
    INSERT INTO DiscountUpdateLog (DiscountCodeID, OldPercent, NewPercent)
    SELECT 
        d.DiscountCodeID,
        d.DiscountPercent AS OldPercent,
        i.DiscountPercent AS NewPercent
    FROM deleted d
    JOIN inserted i ON d.DiscountCodeID = i.DiscountCodeID
    WHERE d.DiscountPercent <> i.DiscountPercent;
END;

UPDATE DiscountCode
SET DiscountPercent = 0
WHERE ExpirationDate < '2025-08-15';

SELECT * FROM DiscountCode;

SELECT * FROM DiscountUpdateLog;


-- Function
CREATE FUNCTION Get_Book()
RETURNS TABLE 
AS
RETURN
( SELECT BookID , Title , ShopID FROM Book );
SELECT * FROM Get_Book();
	

-- Cursor
CREATE TABLE CustomerOrderLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    FullName NVARCHAR(100),
    NumOrders INT,
    LoggedAt DATETIME DEFAULT GETDATE()
);

DECLARE @CustomerID INT;
DECLARE @FullName NVARCHAR(100);
DECLARE @NumOrders INT;

DECLARE CustomerCursor CURSOR FOR
SELECT NationalCode, FullName
FROM Customer;

OPEN CustomerCursor;

FETCH NEXT FROM CustomerCursor INTO @CustomerID, @FullName;

WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @NumOrders = COUNT(*)
    FROM [Order]
    WHERE CustomerID = @CustomerID;

    INSERT INTO CustomerOrderLog (CustomerID, FullName, NumOrders)
    VALUES (@CustomerID, @FullName, @NumOrders);

    FETCH NEXT FROM CustomerCursor INTO @CustomerID, @FullName;
END

CLOSE CustomerCursor;
DEALLOCATE CustomerCursor;

SELECT * FROM CustomerOrderLog;

--Procedure
CREATE PROCEDURE CheckCustomerPurchases
    @CustomerID INT
AS
BEGIN
    DECLARE @PrintedBooksCount INT;
    DECLARE @EBooksCount INT;
    DECLARE @TotalBooks INT;

    SELECT @PrintedBooksCount = COUNT(*)
    FROM BuyPrintedBook
    WHERE CustomerID = @CustomerID;

    SELECT @EBooksCount = COUNT(*)
    FROM EBook
    WHERE CustomerID = @CustomerID;

    SET @TotalBooks = @PrintedBooksCount + @EBooksCount;

    IF @TotalBooks > 0  
    BEGIN
        IF @PrintedBooksCount > 0  
        BEGIN
            IF @EBooksCount > 0  
            BEGIN
                PRINT 'Customer has purchased both printed and e-books'; 
            END
            ELSE
            BEGIN
                IF @PrintedBooksCount > 2
                BEGIN
                    PRINT 'Customer has purchased more than 2 printed books';
                END
                ELSE
                BEGIN
                    PRINT 'Customer has purchased printed books only';  
                END
            END
        END
        ELSE
        BEGIN
            IF @EBooksCount > 0  
            BEGIN
                PRINT 'Customer has purchased e-books only';  
            END
        END
    END
    ELSE
    BEGIN
        PRINT 'Customer has not purchased any books';  
    END
END;