-- TAsk 1
Drop table if exists Customers;
create table Customers(BuyerID int, email varchar(100), Running_Total float)
insert into Customers values 
(1,'jack.dorsey@twitter.com',110),
(2,'jimmy.hendrix@mtv.com',223),
(3,'jimmy.carry@mtv.com',232),
(4,'john.smith@twitter.com',433),
(5,'lily.cooper@twitter.com',343),
(6,'jack.dorsey@fox.com',121),
(7,'lily.cooper@mtv.com',131),
(8,'jack.dorsey@ratheon.com',353),
(9,'lily.cooper@sec.gov',101);

;With  Base As(
  Select
      BuyerId,
    email,
    Running_Total,
    Left(email, CHARINDEX('@',email)-1) AS BaseName
   From Customers),

   Numbered AS(
   Select
   BuyerId,
    email,
    Running_Total,
    BaseName,
    Row_Number() Over(PArtition By BAseName Order by BuyerId)-1 As DupRank
  From BAse)
  Select 
  BuyerId,
    email,
    Running_Total,
    Case When DupRank = 0
         Then BaseName
       else BAseName + Cast(DupRank As varchar)
       End As UserName

       From Numbered
       order by BuyerID;
       go


-- Task2

DROP TABLE IF EXISTS Orders;
GO

CREATE TABLE Orders
(
OrderID     INTEGER PRIMARY KEY,
CustomerID  INTEGER NOT NULL,
[Count]     MONEY NOT NULL,
Vendor      VARCHAR(100) NOT NULL
);
GO

INSERT INTO Orders (OrderID, CustomerID, [Count], Vendor) VALUES
(1,1001,12,'Direct Parts'),
(2,1001,54,'Direct Parts'),
(3,1001,32,'ACME'),
(4,2002,7,'ACME'),
(5,2002,16,'ACME'),
(6,2002,5,'Direct Parts');

GO
 With VendorToTals AS(
 Select
     CustomerID,
   Vendor,
   SUM([count]) AS TotalOrders
   from orders
   Group By CustomerID, VEndor),
   RankedVendors AS
   (
   Select
       CustomerID,
     Vendor, 
     TotalOrders,
     ROW_NUMBER() Over (Partition By CustomerID order by TotalOrders Desc) AS rn
      From VendorToTals
      )

  Select 
  CustomerID,
  Vendor
From RankedVendors
Where rn=1;
go

-- Task 3
drop table if exists SalesInfo;
CREATE TABLE SalesInfo(
    Continents varchar(30),
    Country varchar(30),
    Sales Bigint
);

INSERT INTO SalesInfo VALUES
('Asia','India',50000),
('Asia','India',70000),
('Asia','India',60000),
('Asia','Japan',10000),
('Asia','Japan',20000),
('Asia','Japan',40000),
('Asia','Thailand',20000),
('Asia','Thailand',30000),
('Asia','Thailand',40000),
('Europe','Denmark',40000),
('Europe','Denmark',60000),
('Europe','Denmark',10000),
('Europe','France',60000),
('Europe','France',30000),
('Europe','France',40000);

;WITH CountryTotals AS
(
    SELECT
        Continents,
        Country,
        SUM(Sales) AS TotalSales
    FROM SalesInfo
    GROUP BY Continents, Country
),
Ranked AS
(
    SELECT
        Continents,
        Country,
        TotalSales,
        ROW_NUMBER() OVER (PARTITION BY Continents ORDER BY TotalSales DESC) AS rn
    FROM CountryTotals
)
SELECT
    ROW_NUMBER() OVER (ORDER BY Continents) AS No,
    Continents,
    Country,
    TotalSales
FROM Ranked
WHERE rn = 1;

