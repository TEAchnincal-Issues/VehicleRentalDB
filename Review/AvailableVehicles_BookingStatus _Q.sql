--Available Vehicles
select Vehicle_ID,Brand,Model,Color,Price_Per_Day
from Vehicle
where
Availability='Available'
order  by Price_Per_Day ASC;







--booking Status Classification
select Booking_ID,user_id,vehicle_id,total_cost,
case booking_status
	when 'Completed' then 'Finished'
	when 'Confirmed' then 'Active'
	when 'Cancelled' then 'Cancelled'
	else 'Unknown'
end as Booking_State
from BOOKING;
