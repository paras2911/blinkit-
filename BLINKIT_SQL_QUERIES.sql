
-- CREATION OF THE DATA BASE 
create database blinkitdb;


-- SELECTION OF THE TABLE
select * from blinktable;


-- SELECTION OF THE ITEM FAT CONTENT 
select Item_Fat_Content from blinktable ;


-- MODIFICATION OF THE DATA USING UPDATION   
UPDATE blinktable
 SET Item_Fat_Content = 
 case 
 when Item_Fat_Content in ('low fat' , 'LF') then 'Low Fat'
 when Item_Fat_Content = 'reg' then 'Regular'
 else Item_Fat_Content
 end;
 
 
 
 -- TOTAL SALES IN MILLIONS
 select cast(sum(Sales) / 100000 as decimal (10,2)) as Total_Sales_Millions from blinktable ;
 
 
 -- AVERAGE SALES 
 select round(avg(Sales) , 2) as Avg_Sales from blinktable;
 
 
 -- TOATAL NUMBER OF ITEMS  
 select  distinct count(Item_Type) as Number_of_Items from blinktable;
 
 
 -- AVERAGE RATINGS BY THE CUSTOMERS 
 select round(avg(Rating) , 1) as Avg_Rating from blinktable; 
 
 
 --  FINDING THE TOTAL AND AVERAGE SALES AND THE CUSTOMER RATINGS ON THE BASIS OF ITEM FAT CONTENT
SELECT Item_Fat_Content,
	round(SUM(Sales) , 2) AS Total_Sales,
     round(avg(Sales) , 2) as Avg_Sales ,
	count(*) as Number_of_Items,
    round(avg(Rating) , 1) as Avg_Rating 
From blinktable
GROUP BY Item_Fat_Content ; 


--  NOW ON THE BASIS OF ITEM TYPE WITH THE SIMILAR FEATURES
SELECT Item_Type,
	round(SUM(Sales) , 2) AS Total_Sales,
     round(avg(Sales) , 2) as Avg_Sales ,
	count(*) as Number_of_Items,
    round(avg(Rating) , 1) as Avg_Rating 
From blinktable
GROUP BY Item_Type ; 


--  FILTERING THE TOATL SALES , AVERAGE SALES , NUMBER OF ITEMS AND RATINGS ON THE BASIS OF ITEM FAT CONTENT AND THE OUTLET LOCATION
select Item_Fat_Content , Outlet_Location_Type , 
round(sum(Sales) , 2)  as Total_sales ,
round(avg(Sales) , 2) as Avg_Sales ,
count(*) as Number_of_Items,
round(avg(Rating) , 1) as Avg_Rating 
from blinktable
group by Item_Fat_Content , Outlet_Location_Type order by Item_Fat_Content;


-- FILTERING THE SAME WITH OUTLET ESTABLISHMENT YEAR
select Item_Fat_Content , Outlet_Establishment_Year , 
round(sum(Sales) , 2)  as Total_sales ,
round(avg(Sales) , 2) as Avg_Sales ,
count(*) as Number_of_Items,
round(avg(Rating) , 1) as Avg_Rating 
from blinktable
group by Item_Fat_Content , Outlet_Establishment_Year order by Item_Fat_Content;
 
 
 -- FILTERING THE SAME USING OUTLET SIZE
 select Item_Fat_Content , Outlet_Size, 
round(sum(Sales) , 2)  as Total_sales ,
round(avg(Sales) , 2) as Avg_Sales ,
count(*) as Number_of_Items,
round(avg(Rating) , 1) as Avg_Rating 
from blinktable
group by Item_Fat_Content , Outlet_Size order by Item_Fat_Content;


-- FILTERING THE SAME USING THE OUTLET TYPE  
 select Item_Fat_Content , Outlet_Type, 
round(sum(Sales) , 2)  as Total_sales ,
round(avg(Sales) , 2) as Avg_Sales ,
count(*) as Number_of_Items,
round(avg(Rating) , 1) as Avg_Rating 
from blinktable
group by Item_Fat_Content , Outlet_Type order by Item_Fat_Content;


 
-- TATAL SALES PERCENTAGE ON THE BASIS OF OUTLET SIZE
 select Outlet_Size, 
cast(((sum(Sales) / count(*) ) * 100) as decimal(10,2)) as Total_sales_Percentage
from blinktable
group by Outlet_Size ;



-- TOTAL SALES ON THE BASIS OF OUTLET LOCATION TYPE 
select  Outlet_Location_Type , 
round(sum(Sales) , 2)  as Total_sales 
from blinktable
group by  Outlet_Location_Type ;

