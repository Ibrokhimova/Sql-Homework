select 1 as a -- One column, one row
select 1a, 2b -- Two column, one row
select *,
	(select SUM(Price) from OrderDetails where ProductID = 1)
from OrderDetails


select *,
	(select SUM(Price) from OrderDetails where ProductID = 1),
	(select MAX(Price) from OrderDetails where ProductID = 1)
from OrderDetails;


select *
	--,(select Price from OrderDetails where ProductID = 1)
from OrderDetails

select Price from OrderDetails where ProductID = 1
-- Only one expression can be specified in the select list when the subquery is not introduced with EXISTS.
-- Subquery returned more than 1 value. This is not permitted when the subquery follows =, !=, <, <= , >, >= or when the subquery is used as an expression.


select Category, ProductName, Price
into newtable
from OrderDetails od
join Products p
	on od.ProductID = p.ProductID;


select *
from (
	select --TOP 100 PERCENT
		*, DENSE_RANK() OVER(PARTITION BY Category ORDER BY Price desc) as rn
	from newtable
	--order by rn
) as mytable
order by rn;

-- No column name was specified for column 4 of 't'.
-- The ORDER BY clause is invalid in views, inline functions, derived tables, subqueries, and common table expressions, unless TOP, OFFSET or FOR XML is also specified.

select * 
from OrderDetails
where Price > (
	select avg(price) from OrderDetails
);


select * 
from OrderDetails
where CONCAT(ProductID, ProductName) IN (
	select CONCAT(ProductID, ProductName) from Products where Category = 'Electronics'
)

;with cte as (
	select *,ROW_NUMBER() OVER(order by (select NULL)) rn from newtable
)
update cte
set Category = 'Stationery'
where rn in (5, 6)
