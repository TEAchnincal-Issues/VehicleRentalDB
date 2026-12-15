
USE VehicleRentalDB;
GO



--Booking Details
SELECT Booking_ID,First_Name,Last_Name,Vehicle.Vehicle_ID,start_datetime,end_datetime,total_cost
FROM BOOKING 
JOIN [User] ON BOOKING.user_id=[User].User_ID
JOIN Vehicle ON BOOKING.vehicle_id = Vehicle.Vehicle_ID;


--Customers with Multiple Bookings
SELECT [User].User_ID,COUNT(Booking_ID) AS booking_count
FROM [User]
JOIN BOOKING
ON BOOKING.user_id=[User].User_ID
GROUP BY [User].User_ID
HAVING COUNT(Booking_ID)>1
