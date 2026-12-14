use Northwind

--Table: Customers
--1. Display the “Company Name” and “Contact Name” from Customers table
--2. Find the Customers who are staying wither in USA, UK, Germany, France
--3. Find the Customers whose “Company Name” starts with G
--4. List all the Customers who are located in Paris
--5. List the Customer details whose postal code start with 4
--6. List all the Customers who neither stay in Canada nor in Brazil
--7. Print UnitPrice * Quantity number of Customers for each country.
--8. List Customers detail based on Country and City
--9. List all the manager from the Customers table
--10. List all Customers details where “company name” contains aphostophy (‘)

select CompanyName, ContactName from Customers

select * from Customers

select CustomerID, Country from Customers where Country in ( 'USA' , 'UK', 'Germany' , 'France')

select CustomerID from Customers where CompanyName like 'G%'

select CustomerID from Customers where City = 'Paris'

select * from Customers where PostalCode like '4%' 

select CustomerID from Customers where Country not in ( 'Canada', 'Brazil')  

select count(CustomerID), Country from Customers group by Country

select CustomerID, Country, City from Customers order by Country,City

select [ContactTitle] from Customers where [ContactTitle] like '%Manager%'

select * from Customers where CompanyName like '%''%' 

select * from Products

--Table: Products
--11. List all the products for CategoryID 4 and UnitsInStock is more then 50

select * from Products where CategoryID = 4 and UnitsInStock > 90

--12. List ProductName, UnitPrice, UnitsInStock, NetStock (i.e. UnitPrice * UnitsInStock)

select ProductName, UnitPrice, UnitsInStock, UnitPrice*UnitsInStock as NetStock from Products  

--13. List Maximum and Minimum UnitPrice

Select MAX(UnitPrice) as [max unitprice], MIN(UnitPrice) as [min unitprice] from Products

--14. Count the number of products whose UnitPrice is more then 50

select count(ProductID) as [no of products] from Products where UnitPrice>50

--15. List product count base on CategoryID. List the data where count is more then 10

select count(ProductID)  as [count productid], CategoryID from Products group by CategoryID having count(ProductID) > 10  

select * from Products

--16. Find all the products where UnitsInStock in less than Reorder Level

select ProductID from Products where UnitsInStock < ReorderLevel 

--17. List Category wise, Supplier wise product count

select count(*) as productcount, CategoryID, SupplierID from Products group by CategoryID, SupplierID 

--18. All Products whose UnitsInStock is less than 5 units are entitles for placing order by 50 units for others place the order by 30 units. Display ProductID, ProductName, UnitsInStock, OrderedUnits.

select ProductID, ProductName, UnitsInStock,  
case 
  when UnitsInStock < 5 then 50
  else 30  
  end as OrderedUnits
from Products

--19. List 3 costliest product

select top 3 ProductName , UnitPrice from Products order by UnitPrice desc

--20. List all the products whose CategoryID is 1 and SupplierID is either 10 or 12 or CategoryID is 4 and SupplierID is either 14 or 15.

select ProductName, CategoryID,SupplierID from Products where CategoryID = 1 and SupplierID in (10, 12) or CategoryID = 4 and SupplierID in (14,15) 

--Table: Orders

select * from Orders

--21. List all the orders placed in month of February

SELECT *FROM Orders WHERE MONTH(OrderDate) = 2

--22. List year wise order count

SELECT YEAR(OrderDate) AS OrderYear,
       COUNT(*) AS OrderCount
FROM Orders
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear;

--23. List the ShipCountry for which UnitPrice * Quantity order placed is more than 100 Example ShipCountry OrderCount USA 122 …

SELECT ShipCountry,
       COUNT(*) AS OrderCount
FROM Orders
GROUP BY ShipCountry
HAVING COUNT(*) > 100

--24. List the data as per the order month (Jan – Dec)

select * from Orders order by MONTH(OrderDate)

SELECT DATENAME(MONTH, OrderDate) AS MonthName,
       COUNT(*) AS OrderCount
FROM Orders
GROUP BY DATENAME(MONTH, OrderDate), MONTH(OrderDate)
ORDER BY MONTH(OrderDate);

--25. List unique country name in ascending order where product is shipped

SELECT DISTINCT ShipCountry
FROM Orders
ORDER BY ShipCountry;

--26. List CustomerID, ShipCity, ShipCountry, ShipRegion from Ordrs table. If ShipRegion is null than display message as “No Region”

select CustomerID, ShipCity, ShipCountry, isnull(ShipRegion, 'No Region') as shipregion from Orders 

--27. List the detail of first order placed

SELECT TOP 1 *
FROM Orders
ORDER BY OrderDate;

--28. List Customer wise, Year wise (Order date) order placed 
      --Example
        --CustomerID    Year      OrderCount
        --ANATR         1996       1
        --BONAP         1997       8      …

SELECT CustomerID,
       YEAR(OrderDate) AS OrderYear,
       COUNT(*) AS OrderCount
FROM Orders
GROUP BY CustomerID, YEAR(OrderDate)
ORDER BY CustomerID, OrderYear;

--29. List all the orders handled by employeeid 4 for the month of December

select * from Orders where EmployeeID=4 and month(OrderDate)=12

--30. List employee wise , year wise, month wise ordercount

select EmployeeID, year(OrderDate) as orderyear, month(OrderDate) as ordermonth, count(*) as ordercount from Orders group by  EmployeeID, year(OrderDate), month(OrderDate) order by  EmployeeID, year(OrderDate), month(OrderDate)

--Table: [Order Details]
--31. List all the data of [Order Details] table

select * from [Order Details]

--32. List ProductID, UnitPrice, Qty and Total. Sort data on Total column with highest value on top

select distinct ProductID,  UnitPrice, Quantity, UnitPrice * Quantity as Total from [Order Details] order by Total desc 

--33. In above query, 
--If Total is more than 10000 display 10% discount on Total cost 
--If Total is more than 5000 display 5% discount on Total cost 
--If Total is more than 3000 display 2% discount on Total cost 
--else Rs. 300 as discount if total is more than 1000 
--No discount for Total less than 1000

select distinct ProductID,  UnitPrice, Quantity, UnitPrice * Quantity as Total,
case 
  when UnitPrice * Quantity > 10000 then (UnitPrice * Quantity)*0.10 
  when UnitPrice * Quantity > 5000 then (UnitPrice * Quantity)*0.05
  when UnitPrice * Quantity > 3000 then (UnitPrice * Quantity)*0.02
  when UnitPrice * Quantity > 1000 then 300
  else 0
end as Discount
from [Order Details]  
order by Total desc

--34. List UnitPrice * Quantity order placed for each OrderId

SELECT OrderID, SUM(UnitPrice * Quantity) AS OrderValue
FROM [Order Details]
GROUP BY OrderID

--35. List minimum cost and maximum cost order value
SELECT MIN(OrderValue) AS MinimumCost,
       MAX(OrderValue) AS MaximumCost
FROM
(
    SELECT OrderID,
           SUM(UnitPrice * Quantity) AS OrderValue
    FROM [Order Details]
    GROUP BY OrderID
) AS OrderTotals

--JOIN AND SUBQUERY ASSIGNMENT

--1 LIST ALL THE PRODUCTS DETAILS WHOSE CATEGORY IS SAME AS 'TOFU' 
SELECT* FROM Products
select * from Categories

SELECT * FROM Products where CategoryID = ( select CategoryID from Products where ProductName= 'Tofu')

--2 LIST ALL THE PRODUCTS DETAILS FOR THE CATEGORY 'BEVERAGES'

SELECT * FROM Products where CategoryID = ( select CategoryID from Categories where CategoryName = 'Beverages')

--3 LIST ALL THE ORDERS PLACED BY THE COMPANY NAME "ISLAND TRADING" 

select * from Orders

select o.* from Orders o
join
Customers as c on o.CustomerID = c.CustomerID 
where c.CompanyName = 'Island Trading' 

--4 LIST COMPANY NAME AND NO OF ORDER COUNT PLACED BY EACH COMPANY 

SELECT c.CompanyName, COUNT(o.OrderID) AS OrderCount
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
ORDER BY c.CompanyName;

--5 LIST ORDERID, CUSTOMER_COMAPNAYNAME FOR ALL THE ORDERS WHICH ARE HANDLE BY THE EMPLOYEES WHOSE TITLE IS "SALES MANAGER" 

select o.OrderID, c.CompanyName from Orders o
join Customers c
on c.CustomerID = o.CustomerID
join Employees e
on o.EmployeeID = e.EmployeeID
where e.Title= 'Sales Manager'

--6 LIST 3RD HIGHEST COSTLIEST PRODUCT 

select top 1 * from ( select top 3 * from Products order by UnitPrice desc) as T order by UnitPrice

SELECT *
FROM Products
ORDER BY UnitPrice DESC
OFFSET 2 ROWS
FETCH NEXT 1 ROW ONLY;

--7 FOR THE PRODUCT TABLE DISPLAY PRODUCTNAME AND CATEGORYNAME. ARRANGE AS PER THE CATEGORYNAME 

select p.ProductName, c.CategoryName from Products p
join Categories c
on p.CategoryID = c.CategoryID 
order by c.CategoryName

select * from Categories
select * from Orders
select * from Customers
select * from Employees
select * from Suppliers
select * from [Order Details]
select * from Products

--8 FOR THE ORDERS TABLE DISPLAY ORDERID CUSTOMER_COMPANYNAME AND EMPLOYEE_FULLNAME

select o.OrderID, c.CompanyName, e.FirstName + '' + e.LastName as EmployeeName  from Orders o
join Customers c
on o.CustomerID = c.CustomerID
join Employees e
on o.EmployeeID = e.EmployeeID


--9 LIST ORDERID, EMPLOYEE_FULLNAME, CUSTOMER_COMPANYNAME, CATEGORYNAME, SUPPLIER_COMPANYNAME, PRODUCTNAME, ORDERDETAIS_UNIRPRICE, ORDERDETAILS_QUANTITY , NETSTOCK 

select o.OrderID, c.CompanyName as [customer companyname], e.FirstName + '' + e.LastName as EmployeeName , cat.CategoryName, s.CompanyName as [supplier companyname] , p.ProductName, od.UnitPrice, od.Quantity, p.UnitsInStock 
from Orders o
join 
Customers c
on c.CustomerID = o.CustomerID
join Employees e
on o.EmployeeID = e.EmployeeID
join [Order Details] od
on od.OrderID = o.OrderID
join Products p
on od.ProductID = p.ProductID
join Suppliers s
on p.SupplierID = s.SupplierID
join Categories cat
on cat.CategoryID = p.CategoryID

--10 LIST ALL THE ORDERS (ORDERID, PRODUCTNAME) PLACED BY THE CUSTOMER IN LONDON

select * from Orders
select * from Products
select * from [Order Details]
select * from Customers

select o.OrderID, p.ProductName from Orders o
join Customers c 
on c.CustomerID= o.CustomerID
join [Order Details] od 
on o.OrderID = od.OrderID
join Products p
on p.ProductID = od.ProductID
 where c.City= 'London'

 --11 FOR THE COSTLIEST PRODUCT DISPLAY PRODUCTNAME, UNITPRICE, CATEGORYNAME, SUPPLIER_CONTACTNAME
 EXEC sp_help 'Products'

 select top 1 p.ProductName, p.UnitPrice, c.CategoryName, s.ContactName from Products p join  Categories c on c.CategoryID = p.CategoryID
 join Suppliers s on s.SupplierID= p.SupplierID
 order by p.UnitPrice desc

--12 LIST ALL THE PRODUCTNAME WHOSE ORDER PLACED IN MONTH OF AUGUST 

select p.ProductName from Orders o
join  [Order Details] od on o.OrderID=od.OrderID 
join Products p on p.ProductID = od.ProductID
where month(o.OrderDate)= 8

--13 LIST ORDERID, QUANTITY FOR ALL THE ORDERS. ASSIGNED RANK AS PER THE HIGHEST OT LOWEST QUANTITY. DO NOT MISS ANY NUMBER WHILE ASSIGNING THE RANK 

select OrderID,Quantity, dense_rank() over (order by Quantity desc) as rankno from [Order Details]

--14 List all the products for the category “Dairy Product” 

SELECT p.ProductName
FROM Products p
JOIN Categories c
ON p.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Dairy Products'

--15 List all the products which is supplied by the company “Bigfoot Breweries” for the category “Beverages” 

select * from Suppliers
select * from Products
select * from Categories

select p.ProductName, c.CategoryName,s.CompanyName from Products p join Categories c on c.CategoryID=p.CategoryID  join Suppliers s on s.SupplierID = p.SupplierID
where s.CompanyName= 'Bigfoot Breweries' and  c.CategoryName= 'Beverages'

--16 Print CategoryName , Supplier Comapny name and product count for each category and supplier 

select c.CategoryName , s.CompanyName, count(*) as [productcount] from  Products p  join Categories c on c.CategoryID=p.CategoryID  join Suppliers s on s.SupplierID = p.SupplierID group by c.CategoryName , s.CompanyName order by c.CategoryName , s.CompanyName 

--17 PRINT REGION AND TERRITORYDESCRIPTION NAME IN ASCENDING ORDER 

select r.RegionDescription, t.TerritoryDescription from Region r join Territories t on r.RegionID = t.RegionID order by r.RegionDescription, t.TerritoryDescription

--18 PRINT EMPLOYEES NAME, REGION NAME, CITY AND COUNTRY --(check for the error, no region relationship) 

SELECT e.FirstName + ' ' + e.LastName AS EmployeeName,
       r.RegionDescription,
       e.City,
       e.Country
FROM Employees e
JOIN EmployeeTerritories et
ON e.EmployeeID = et.EmployeeID
JOIN Territories t
ON et.TerritoryID = t.TerritoryID
JOIN Region r
ON t.RegionID = r.RegionID;


--19 FOR EACH CATEGORIES PRINT CATEGORYNAME AND SUPPLIERS NAME 

select distinct c.CategoryName, s.CompanyName from Products p join Categories c on c.CategoryID= p.CategoryID join Suppliers s on s.SupplierID=p.SupplierID order by c.CategoryName, s.CompanyName

--20 PRINT EMPLOYEE TITLEOFCOURTESY, EMPLOYEE FIRST + LASTNAME , EMPLOYEE TITLE, MANAGER TITLEOFCURTASY, MANAGER FIRSTNAME + LASTNAME, MANAGER TITLE
select * from Employees

select e.TitleOfCourtesy AS EmpCourtesy,
e.FirstName + ' ' + e.LastName AS EmployeeName,
e.Title AS EmployeeTitle,
m.TitleOfCourtesy AS ManagerCourtesy,
m.FirstName + ' ' + m.LastName AS ManagerName,
m.Title AS ManagerTitle
FROM Employees e
left join Employees m
on e.ReportsTo = m.EmployeeID;

--PROCEDURES AND CURSORS

--1. WRITE A PROCEDURE WHICH TAKES CATEGORY NAME AS A PARAMETER AND RETURN ALL PRODUCTS WHICH MATCH WITH THE CATEGORY NAME. IF NAME NOT EXIST PRINT MESSAGE 

CREATE PROCEDURE GetProductsByCategory
    @CategoryName VARCHAR(50)
AS
BEGIN
    IF EXISTS
    (
        SELECT *
        FROM Categories
        WHERE CategoryName=@CategoryName
    )
    BEGIN
        SELECT *
        FROM Products
        WHERE CategoryID=
        (
            SELECT CategoryID
            FROM Categories
            WHERE CategoryName=@CategoryName
        );
    END
    ELSE
    BEGIN
        PRINT 'Category does not exist';
    END
END
exec GetProductsByCategory 'Beverages'

--2. TAKE COUNTRY NAME AS THE PARAMETER AND RETURN ALL CUSTOMERS FROM THAT COUNTRY 

create proc customercountry 
@Country varchar(50)
as begin
  select * from Customers where Country= @Country
end

exec customercountry USA

--3. WRITE INSERT, UPDATE AND DELETE PROCEDURE FOR EMPLOYEES TABLE. IF ANY STATEMENT FAIL RAISE PROPER ERROR MESSAGE PARAMETER : EMPLOYEEID LASTNAME FIRSTNAME TITLE TITLEOFCOURTESY BIRTHDATE HIREDATE ADDRESS CITY REGION POSTALCODE COUNTRY 

CREATE PROCEDURE InsertEmployee
@LastName varchar(20),
@FirstName varchar(20),
@Title varchar(30)
AS
BEGIN
BEGIN TRY
INSERT INTO Employees (LastName, FirstName, Title) VALUES(@LastName,@FirstName,@Title);
PRINT 'Inserted';
END TRY
BEGIN CATCH
PRINT ERROR_MESSAGE();
END CATCH
END

exec InsertEmployee Bhatt, Vaidehi, LnT

CREATE PROCEDURE UpdateEmployee
@EmployeeID int, @LastName varchar(20)
AS BEGIN
BEGIN TRY
UPDATE Employees
SET LastName=@LastName
WHERE EmployeeID=@EmployeeID;
END TRY
BEGIN CATCH
PRINT ERROR_MESSAGE();
END CATCH
END

exec UpdateEmployee 2,Bhatt

CREATE PROCEDURE DeleteEmployee
@EmployeeID int
AS BEGIN
BEGIN TRY
DELETE Employees
WHERE EmployeeID=@EmployeeID;
END TRY
BEGIN CATCH
PRINT ERROR_MESSAGE();
END CATCH
END

select * from Employees
exec DeleteEmployee 10

--4. TAKE REGIONDESCRIPTION AS A PARAMETER PRINT REGIONDESCRIPTION, TERRITORY DESCRIPTION, AND EMPNAME 

create proc regiondes
@RegionDescription varchar(50)
as 
begin
  select r.RegionDescription, t.TerritoryDescription, e.FirstName + '' + e.LastName from Region r join Territories t on r.RegionID = t.RegionID join EmployeeTerritories et on et.TerritoryID= t.TerritoryID join Employees e on e.EmployeeID = et.EmployeeID 
  where r.RegionDescription= @RegionDescription 
  end

  exec regiondes 'Eastern'

--5. PRODUCTS TABLE WRITE A PROCEDURE WHICH CHECKS UNITSINSTOCK AND UNITSONORDER DISPLAY ALL PRODUCTS DETAILS (PRODUCTNAME, UNITPRICE, UNITSINSTOCK, UNITSONORDER, DIFFERENCE ) where UNITSONORDER is more then UNITSINSTOCK 

create proc stockdiff
as begin
SELECT ProductName, UnitPrice, UnitsInStock, UnitsOnOrder, UnitsOnOrder-UnitsInStock AS Difference FROM Products WHERE UnitsOnOrder>UnitsInStock;
end
 exec stockdiff

--6. ORDER DETAILS TABLE TAKE ORDERID AS PARAMETER FOR THE ORDERID PRINT PRODUCTNAME, UNITPRICE, QUANTITY, DISCOUNT, TOTAL I.E UNITPRICE * QUNATITY, DISCOUNTAMOUNT, FINAL PRICE I.E. TOTAL – DISCOUNT AMOUNT 

create proc produc @orderid int
as begin
select p.ProductName, o.UnitPrice, o.Quantity, o.Discount, o.UnitPrice*o.Quantity as total, (o.UnitPrice*o.Quantity*o.Discount) as DiscountAmount, (o.UnitPrice*o.Quantity)- (o.UnitPrice*o.Quantity*o.Discount) as FinalPrice
from [Order Details] o   join Products p on o.ProductID= p.ProductID where o.OrderID= @orderid 
end

select * from [Order Details]
exec produc 10248

--7. WRITE A PROCEDURE WHICH INSERT IN PRODUCTTABLE PARAMETER FOR PROCEDURE PRODUCTNAME, UNITPRICE AND CATEGORYNAME CHECK IF CATEGORYNAME EXIST THEN ADD PRODUCTS WITH EXISTING CATEGORYID IF CATEGORYNAME DOES NOT EXIST FIRST INSERT IN CATEGORY TABLE READ CATEGORYID WHICH IS IDENTITY FIELD AND INSERT NEW INSERTED ID IN PRODUCT TABLE AS CATEGORYID 

CREATE PROCEDURE InsertProduct
(@ProductName VARCHAR(40), @UnitPrice MONEY, @CategoryName VARCHAR(50))
AS
BEGIN
DECLARE @CategoryID INT;
IF EXISTS
(SELECT * FROM Categories WHERE CategoryName=@CategoryName)
BEGIN
SELECT @CategoryID=CategoryID
FROM Categories
WHERE CategoryName=@CategoryName;
END
ELSE
BEGIN
INSERT INTO Categories
(CategoryName)
VALUES
(@CategoryName);
SET @CategoryID=SCOPE_IDENTITY();
END
INSERT INTO Products
(ProductName,CategoryID,UnitPrice)
VALUES
( @ProductName, @CategoryID, @UnitPrice);
PRINT 'Product Inserted';
END;
select * from Categories
DECLARE @ID INT
SET @ID=SCOPE_IDENTITY()
 exec InsertProduct 'Chai', 18, 'Beverages'  --didnt understood the que.

--8. ORDERS TABLE TAKE YEAR AS PARAMETER TO PROCEDURE PRINT IN EACH QUARTER HOW MANY ORDERS BOOKED, EXAMPLE IN Q-1 100 Q-2 150 …. IF YEAR NOT EXIST PRINT ERROR MESSAGE

CREATE PROCEDURE QuarterOrders
@Year INT
AS BEGIN
   IF EXISTS
   ( SELECT * FROM Orders WHERE YEAR(OrderDate)=@Year)
 BEGIN
   SELECT DATEPART(QUARTER,OrderDate) AS Quarter, COUNT(*) AS OrderCount FROM Orders
   WHERE YEAR(OrderDate)=@Year
   GROUP BY DATEPART(QUARTER,OrderDate)
   ORDER BY Quarter;
 END
ELSE
  BEGIN
  PRINT 'Year does not exist'
 END
END;

exec QuarterOrders 1998

--9. TABLE ORDERS AND ORDER DETAILS – OUT PARAMETER TAKE YEAR AND MONTH AS PARAMETER AND RETURN TOTAL REVENUE GENERATED SUM(UNITPRICE * QTY – DISCOUNT) 

CREATE PROCEDURE Revenue
@Year INT, @Month INT, @Revenue MONEY OUTPUT  
AS
BEGIN
SELECT /* output parameter*/ @Revenue= SUM((UnitPrice*Quantity)-(UnitPrice*Quantity*Discount))
FROM Orders o
JOIN [Order Details] od ON o.OrderID=od.OrderID
WHERE YEAR(OrderDate)=@Year AND MONTH(OrderDate)=@Month;
END;

DECLARE @R MONEY
exec Revenue 1997,3, @R OUTPUT
SELECT @R AS TOTALREVENUE

--10. FOR EACH EMPLOYEE PRINT EMPLOYEE FULL NAME, BIRTHDATE, HIREDATE, AGE (IN YEARS) AT THE TIME OF HIRING, RETIREMENT DATE. (60 YEARS)

CREATE PROCEDURE EmployeeAgeDetails
AS
BEGIN
SELECT
FirstName+' '+LastName AS EmployeeName,
BirthDate,
HireDate,
DATEDIFF(YEAR,BirthDate,HireDate) AS AgeAtHiring,
DATEADD(YEAR,60,BirthDate) AS RetirementDate
FROM Employees;
END;

exec EmployeeAgeDetails;

--FUNCTIONS 

--1. TAKE PRODUCTNAME AS PARAMETER AND RETURN UNITPRICE 

CREATE FUNCTION GetUnitPrice
( @ProductName VARCHAR(40))
RETURNS MONEY
AS
BEGIN
DECLARE @Price MONEY;
SELECT @Price = UnitPrice
FROM Products
WHERE ProductName = @ProductName;
RETURN @Price;
END;

SELECT name
FROM sys.objects
WHERE type = 'FN';

SELECT dbo.GetUnitPrice('Chai') AS UnitPrice;

--2. TAKE PRODUCTNAME AS PARAMETER AND RETURN UNITSINSTOCK AND UNINTSONORDER

CREATE
FUNCTION
StockDetails
(@ProductName VARCHAR(40))
RETURNS TABLE
AS
RETURN
( SELECT UnitsInStock, UnitsOnOrder FROM Products WHERE ProductName=@ProductName)

select * from StockDetails('Chai')

--3. TAKE POSTALCODE AS PARAMETER AND RETURN CUSTOMER NAME. IF POSTAL CODE IS NOT VALID DISPLAY ERROR MESSAGE 

create function CustomerName ( @PostalCode varchar(15) )
returns varchar(15)
as begin
declare @CustomerName varchar(30)
select @CustomerName=CompanyName from Customers where PostalCode= @PostalCode
  return @CustomerName
  end

  SELECT dbo.CustomerName('12209') as customername

--4. TAKE COUNTRY AS PARAMETER AND RETURN CITY AND POSTALCODE FOR A CUSTOMERS
create function customerdetails
( @Country varchar(20))
returns table
as return (select City, PostalCode from Customers where Country=@Country)

select  * from customerdetails ('USA')

--5. TAKE EMPLOYEE FIRSTNAME AND LASTNAME AS PARAMETER AND RETURN ALL CUSTOMERS COMPANY NAME, CONTACTNAME, CONTACTTILE

create function customerdata
(@firstname varchar(20), @lastname varchar(20))
returns table as return

(select c.CompanyName, c.ContactName, c.ContactTitle from Customers c join Orders o on o.CustomerID=c.CustomerID join Employees e on e.EmployeeID=o.EmployeeID where (e.FirstName+ '' + e.LastName) = (@firstname + '' + @lastname ))

select * from customerdata ('Andrew', 'Bhatt')

--6. TAKE YEAR AND EMPLOYEENAME AND DISPLAY AMOUNT OF ORDERS HANDLE BY THE EMPLOYEE IN A YEAR (SUM OF QUANTITY)
create function totalquantity 
(@year int, @firstname varchar(20), @lastname varchar(20))
returns int
as begin
declare  @total int
select @total= sum(od.Quantity) from Employees e join Orders o on e.EmployeeID=o.EmployeeID join [Order Details] od on od.OrderID=o.OrderID where YEAR(o.OrderDate) = @year and e.FirstName = @FirstName and e.LastName = @LastName
return @total
end 

SELECT dbo.totalquantity(1997,'Nancy','Davolio');    

--7. TAKE YEAR AND MONTH AS PARAMETER AND RETURN NO OF ORDERS SHIPPED IN THE GIVEN MONTH 

CREATE FUNCTION OrderCount
( @Year INT,  @Month INT)
RETURNS INT
AS
BEGIN
declare  @Count INT
SELECT @Count = COUNT(*) FROM Orders WHERE YEAR(ShippedDate)=@Year AND MONTH(ShippedDate)=@Month;
RETURN @Count;
END

SELECT dbo.OrderCount(1997,3) as ordercount

--8. TAKE PRODUCTNAME AS PARAMTER AND RETURN TOTLA UNITS OF ORDER PLACED FOR THE PRODUCT (SUM(ORDERED QUANTITY) Hint: use Products and [Order Details] table

CREATE FUNCTION fn_TotalUnits
(@ProductName VARCHAR(40))
RETURNS INT
AS
BEGIN
DECLARE @Qty INT;
(SELECT
@Qty=SUM(od.Quantity)
FROM Products p
JOIN [Order Details] od
ON p.ProductID=od.ProductID
WHERE p.ProductName=@ProductName)
RETURN @Qty
END

SELECT dbo.fn_TotalUnits('Chai') as  totalunits


--9. TAKE ORDERID AS PARAMETER AND RETURN TOTAL UNITS OF ORDER PLACE FOR THE ORDERID

CREATE FUNCTION OrderQuantity
(@OrderID INT)
RETURNS INT
AS
BEGIN
DECLARE @Qty INT
SELECT
@Qty=SUM(Quantity)
FROM [Order Details]
WHERE OrderID=@OrderID
RETURN @Qty
END

select dbo.OrderQuantity(10248) as orderqty