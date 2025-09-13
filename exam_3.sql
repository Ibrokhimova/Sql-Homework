drop table if exists SalesInfo;
Create Table SalesInfo(
Continents varchar(30),
Country varchar(30),
Sales Bigint
)

Insert into SalesInfo Values('Asia','India',50000)
Insert into SalesInfo Values('Asia','India',70000)
Insert into SalesInfo Values('Asia','India',60000)
Insert into SalesInfo Values('Asia','Japan',10000)
Insert into SalesInfo Values('Asia','Japan',20000)
Insert into SalesInfo Values('Asia','Japan',40000)
Insert into SalesInfo Values('Asia','Thailand',20000)
Insert into SalesInfo Values('Asia','Thailand',30000)
Insert into SalesInfo Values('Asia','Thailand',40000)
Insert into SalesInfo Values('Europe','Denmark',40000)
Insert into SalesInfo Values('Europe','Denmark',60000)
Insert into SalesInfo Values('Europe','Denmark',10000)
Insert into SalesInfo Values('Europe','France',60000)
Insert into SalesInfo Values('Europe','France',30000)
Insert into SalesInfo Values('Europe','France',40000)
 
 With CountryTotals AS(
 Select
      Continents,
	  Country,
	  Sum(Sales) AS TotalSales
	  
	From SalesInfo
	Group By Continents, Country)
	Ranked As
	(
	Select
	     Continents,
		 Country,
		 TotalSales,
		 Row_Number() Over (Partition By Continents Order by TotalSales Desc) as rn
		 from CountryTotals)

	Select
	 Row_Number() Over(Order By continents) AS No,
	 Continents,
	 Country,
	 TotalSales
	 from ranked
	 Where rn=1;



