--Student ID
--Student Name

-- *********แบบฝึกหัด Basic Query #1 ***************

--1. แสดงข้อมูลสินค้า 10 รายการแรก
SELECT TOP 10 * FROM Products;
--2. จงแสดงข้อมูล รหัสพนักงาน ชื่อ นามสกุล ของพนักงานทุกคน
SELECT EmployeeID, FirstName, LastName 
FROM Employees;
--3. แสดงรหัสพนักงาน ชื่อและนามสกุลต่อกัน อายุ ของพนักงานแต่ละคน
SELECT EmployeeID,(Firstname + SPACE(3) + Lastname) AS Employeesname,
        YEAR(GETDATE()) - YEAR(BirthDate) AS Age
FROM Employees;
/*4. แสดงข้อมูลรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย จำนวนคงเหลือ รหัสประเภทสินค้า
จัดเรียงข้อมูลตามรหัสประเภทสินค้า จากน้อยไปหามาก และจำนวนคงเหลือจากมากไปหาน้อย */
SELECT ProductID,Productname,Unitprice,UnitsInStock,CategoryID
from Products
ORDER BY CategoryID ASC, UnitsInstock DESC;

--5. แสดงจำนวนรายการสินค้าที่จัดอยู่ในประเภทสินค้ารหัส 1
SELECT COUNT(*)
FROM Products
WHERE CategoryID = 1;

--6. แสดงจำนวนลูกค้าที่อยู่ในประเทศสหรัฐอเมริกา
SELECT COUNT(*)
FROM Customers
WHERE Country ='USA';

--7. แสดงจำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศฝรั่งเศส ในปี 1997
SELECT COUNT(*) as numorders
from Orders
WHERE ShipCountry = 'France' and YEAR(ShippedDate) = '1997';

--8. แสดงราคาต่อหน่วยของสินค้าที่แพงสุด และถูกที่สุด
select max(UnitPrice) as max_price , min(unitprice) as min_price
from Products

--9. จงแสดงอายุของพนักงานที่มากสุดและอายุน้อยสุด
SELECT max(YEAR(GETDATE())- YEAR(BirthDate)) as adg, MIN(YEAR(GETDATE())-YEAR(BirthDate))
from Employees

--10. แสดงรหัสสินค้า ราคาต่อหน่วย จำนวนที่ซื้อ ราคารวม ของรายการสั่งซื้อที่อยู่ในใบสั่งซื้อหมายเลข10248
SELECT ProductID,UnitPrice,Quantity,(UnitPrice*Quantity) 
from [Order Details]
where OrderID = 10248
--11. แสดงยอดสั่งซื้อรวมของใบสั่งซื้อหมายเลข 10248
SELECT SUM(UnitPrice * Quantity) AS TotalAmount
FROM [Order Details]
WHERE OrderID = 10248;

--12. แสดงอายุเฉลี่ยของพนักงาน
SELECT AVG(DATEDIFF(year, BirthDate, GETDATE())) AS AverageAge
FROM Employees;

--13. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท
SELECT CategoryID, COUNT(*) AS ProductCount
FROM Products
GROUP BY CategoryID;

/*14. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท 
เฉพาะประเภทสินค้าที่มีรายการสินค้าอยู่ในประเภทนั้น 10 รายการขึ้นไป */
SELECT CategoryID, COUNT(*) AS ProductCount
FROM Products
GROUP BY CategoryID
HAVING COUNT(*) >= 10;

--15. แสดงชื่อประเทศและจำนวนลูกค้าที่อยู่ในแต่ละประเทศ เฉพาะประเทศที่มีลูกค้าไม่ถึง 5 ราย
SELECT Country, COUNT(*) AS CustomerCount
FROM Customers
GROUP BY Country
HAVING COUNT(*) < 5;

/*16. แสดงรหัสใบสั่งซื้อและยอดสั่งซื้อรวมในแต่ละใบสั่งซื้อ เฉพาะใบสั่งซื้อที่มียอดสั่งซื้อรวมเกิน $10000
จัดเรียงข้อมูลตามยอดสั่งซื้อรวมจากมากไปหาน้อย */
SELECT o.OrderID,
           SUM(od.UnitPrice * od.Quantity) AS OrderTotal
FROM Orders o
INNER JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY o.OrderID
HAVING SUM(od.UnitPrice * od.Quantity) > 10000
ORDER BY OrderTotal DESC;
