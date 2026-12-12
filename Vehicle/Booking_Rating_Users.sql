--Booking Details

select b.Booking_id,u.First_Name+' '+u.Last_Name As Customer_Name,
v.Brand,V.Model,b.start_datetime,b.end_datetime,
b.booking_status,b.total_cost
from BOOKING b
inner join [User] u on b.user_id=u.User_ID
inner join Vehicle v on b.vehicle_id=v.Vehicle_ID;





--Vehicle Rating Analysis
select v.Vehicle_ID,v.Brand,v.Model,
AVG(CAST(r.rating as Decimal(4,2)))
as Avg_Rating,
Count(*)as Review_Count
From Vehicle v
inner join Review r on v.Vehicle_ID=r.vehicle_id
Group by v.Vehicle_ID,v.Brand,v.Model
order By Avg_Rating desc;



--Unified Users Report
select User_ID as id ,First_Name,Last_Name,Email,'User' as Account_Type
from [User]
union all
select Owner_ID,First_Name,Last_Name,Email,'Owner' 
from Owner order by Account_type ,ID;