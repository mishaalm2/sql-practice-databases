-- Khayyal Restaurant database
-- Database design and SQL code by Mishaal Munshi

CREATE DATABASE IF NOT EXISTS KhayyalRestaurant;
USE KhayyalRestaurant;

CREATE TABLE Department (
    DepartmentID   INT PRIMARY KEY AUTO_INCREMENT,
    DeptName       VARCHAR(50) NOT NULL
);

CREATE TABLE Employee (
    EmployeeID   INT PRIMARY KEY AUTO_INCREMENT,
    FullName     VARCHAR(100) NOT NULL,
    Role         VARCHAR(50),
    Salary       DECIMAL(8,2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName   VARCHAR(100) NOT NULL,
    Phone      VARCHAR(15)
);

CREATE TABLE Category (
    CategoryID   INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(50) NOT NULL
);

CREATE TABLE MenuItem (
    MenuItemID INT PRIMARY KEY AUTO_INCREMENT,
    ItemName   VARCHAR(100) NOT NULL,
    Price      DECIMAL(6,2),
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE RestaurantTable (
    TableID   INT PRIMARY KEY AUTO_INCREMENT,
    TableNum  INT,
    Capacity  INT,
    Location  VARCHAR(30)
);

CREATE TABLE Reservation (
    ReservationID   INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID      INT,
    TableID         INT,
    ResDate         DATE,
    GuestsCount     INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (TableID)    REFERENCES RestaurantTable(TableID)
);

CREATE TABLE Orders (
    OrderID    INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    TableID    INT,
    EmployeeID INT,
    OrderDate  DATE,
    Status     VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (TableID)    REFERENCES RestaurantTable(TableID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID       INT,
    MenuItemID    INT,
    Quantity      INT,
    UnitPrice     DECIMAL(6,2),
    FOREIGN KEY (OrderID)    REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItem(MenuItemID)
);

CREATE TABLE Payment (
    PaymentID     INT PRIMARY KEY AUTO_INCREMENT,
    OrderID       INT,
    Amount        DECIMAL(8,2),
    PaymentMethod VARCHAR(30),
    PaymentDate   DATE,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Department VALUES
(1, 'Kitchen'),
(2, 'Service'),
(3, 'Management');

INSERT INTO Employee VALUES
(1, 'Ahmed Ali',    'Chef',    5000, 1),
(2, 'Sara Omar',    'Waiter',  3500, 2),
(3, 'Khalid Nasser','Manager', 8000, 3),
(4, 'Nora Salem',   'Waiter',  3500, 2),
(5, 'Yousef Hamad', 'Chef',    4500, 1);

INSERT INTO Customer VALUES
(1, 'Mohammed Salem', '0511111111'),
(2, 'Hessa Ali',      '0512222222'),
(3, 'Turki Rashid',   '0513333333'),
(4, 'Reem Fahad',     '0514444444'),
(5, 'Abdullah Saad',  '0515555555');

INSERT INTO Category VALUES
(1, 'Main Dishes'),
(2, 'Appetizers'),
(3, 'Desserts'),
(4, 'Drinks');

INSERT INTO MenuItem VALUES
(1, 'Kabsa',        45.00, 1),
(2, 'Mandi',        40.00, 1),
(3, 'Grilled Fish', 55.00, 1),
(4, 'Hummus',       15.00, 2),
(5, 'Fattoush',     18.00, 2),
(6, 'Umm Ali',      22.00, 3),
(7, 'Baklava',      18.00, 3),
(8, 'Arabic Coffee', 8.00, 4),
(9, 'Lemon Mint',   14.00, 4),
(10,'Mango Juice',  16.00, 4);

INSERT INTO RestaurantTable VALUES
(1, 1, 2, 'Indoor'),
(2, 2, 4, 'Indoor'),
(3, 3, 6, 'Outdoor'),
(4, 4, 8, 'VIP'),
(5, 5, 4, 'Indoor');

INSERT INTO Reservation VALUES
(1, 1, 4, '2026-05-03', 6),
(2, 2, 3, '2026-05-04', 3),
(3, 3, 2, '2026-05-05', 4),
(4, 4, 4, '2026-05-06', 7),
(5, 5, 1, '2026-05-07', 2);

INSERT INTO Orders VALUES
(1, 1, 2, 2, '2026-04-28', 'Served'),
(2, 2, 4, 2, '2026-04-28', 'Served'),
(3, 3, 3, 4, '2026-04-29', 'Served'),
(4, 4, 1, 2, '2026-04-29', 'Pending'),
(5, 5, 5, 4, '2026-04-27', 'Served');

INSERT INTO OrderDetails VALUES
(1,  1, 1, 2, 45.00),
(2,  1, 4, 1, 15.00),
(3,  1, 8, 2,  8.00),
(4,  2, 2, 1, 40.00),
(5,  2, 5, 2, 18.00),
(6,  3, 3, 1, 55.00),
(7,  3, 6, 2, 22.00),
(8,  4, 1, 3, 45.00),
(9,  4, 9, 2, 14.00),
(10, 5, 2, 2, 40.00);

INSERT INTO Payment VALUES
(1, 1, 121.00, 'Cash',        '2026-04-28'),
(2, 2,  76.00, 'Credit Card', '2026-04-28'),
(3, 3,  99.00, 'Cash',        '2026-04-29'),
(4, 5, 100.00, 'Debit Card',  '2026-04-27');

--  JOIN

-- INNER JOIN - الطلبات مع أسماء الزبائن
SELECT O.OrderID, C.FullName AS Customer, O.OrderDate, O.Status
FROM Orders O
INNER JOIN Customer C ON O.CustomerID = C.CustomerID;

-- LEFT JOIN - جميع الزبائن حتى من ليس لديهم طلبات
SELECT C.FullName AS Customer, O.OrderID, O.Status
FROM Customer C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID;

-- RIGHT JOIN - جميع الموظفين حتى من لم يخدم طلبات
SELECT E.FullName AS Employee, E.Role, O.OrderID
FROM Orders O
RIGHT JOIN Employee E ON O.EmployeeID = E.EmployeeID;

-- JOIN على 3 جداول - تفاصيل الطلب مع اسم الصنف والزبون
SELECT C.FullName AS Customer, MI.ItemName, OD.Quantity, OD.UnitPrice
FROM Orders O
JOIN Customer     C  ON O.CustomerID  = C.CustomerID
JOIN OrderDetails OD ON O.OrderID     = OD.OrderID
JOIN MenuItem     MI ON OD.MenuItemID = MI.MenuItemID;

-- LEFT JOIN مع GROUP BY - إجمالي مدفوعات كل زبون
SELECT C.FullName AS Customer, COALESCE(SUM(P.Amount), 0) AS TotalPaid
FROM Customer C
LEFT JOIN Orders  O ON C.CustomerID = O.CustomerID
LEFT JOIN Payment P ON O.OrderID    = P.OrderID
GROUP BY C.CustomerID, C.FullName
ORDER BY TotalPaid DESC;

-- SUBQUERIES

-- أغلى صنف في المنيو
SELECT ItemName, Price
FROM MenuItem
WHERE Price = (SELECT MAX(Price) FROM MenuItem);

-- الزبائن الذين لديهم حجوزات
SELECT FullName
FROM Customer
WHERE CustomerID IN (SELECT CustomerID FROM Reservation);

-- الأصناف التي سعرها أعلى من متوسط المنيو
SELECT ItemName, Price
FROM MenuItem
WHERE Price > (SELECT AVG(Price) FROM MenuItem);

-- الموظفون الذين خدموا طلبات بحالة Served
SELECT FullName, Role
FROM Employee
WHERE EmployeeID IN (
    SELECT EmployeeID FROM Orders WHERE Status = 'Served'
);

-- الطلبات التي مبلغها أعلى من متوسط المدفوعات
SELECT O.OrderID, C.FullName AS Customer, P.Amount
FROM Orders O
JOIN Customer C ON O.CustomerID = C.CustomerID
JOIN Payment  P ON O.OrderID    = P.OrderID
WHERE P.Amount > (SELECT AVG(Amount) FROM Payment);
