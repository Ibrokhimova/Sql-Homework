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
(9,'lily.cooper@sec.gov',101)

With  Base As(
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