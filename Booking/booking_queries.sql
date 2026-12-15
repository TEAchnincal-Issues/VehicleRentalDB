
USE VehicleRentalDB;
GO



--Booking Details
SELECT Booking_ID,First_Name,Last_Name,Vehicle.Vehicle_ID,start_datetime,end_datetime,total_cost
FROM BOOKING 
JOIN [User] ON BOOKING.user_id=[User].User_ID
JOIN Vehicle ON BOOKING.vehicle_id = Vehicle.Vehicle_ID;
GO

--Customers with Multiple Bookings
SELECT [User].User_ID,COUNT(Booking_ID) AS booking_count
FROM [User]
JOIN BOOKING
ON BOOKING.user_id=[User].User_ID
GROUP BY [User].User_ID
HAVING COUNT(Booking_ID)>1;
GO

--Payment Details View
CREATE VIEW PaymentDetailsView AS
SELECT Payment_ID ,Payment.Booking_ID,amount,payment_date,payment_method ,payment_status ,start_datetime ,end_datetime
FROM Payment
JOIN BOOKING
ON Payment.Booking_ID=BOOKING.Booking_ID;
GO


SELECT *FROM PaymentDetailsView;


--Vehicle Rental Duration
SELECT BOOKING.Booking_ID , BOOKING.Vehicle_ID , start_datetime ,end_datetime,DATEDIFF(DAY,start_datetime,end_datetime) AS Rental_Duration
FROM BOOKING
ORDER BY Rental_Duration DESC;
GO

--Owner Vehicle Statistics
SELECT Owner.Owner_ID , COUNT(Vehicle_ID) AS Vehicle_count
FROM Vehicle
JOIN Owner
ON Vehicle.Owner_ID = Owner.Owner_ID
GROUP BY Owner.Owner_ID
HAVING COUNT(Vehicle_ID)>1;
GO

--Monthly Revenue Analysis
SELECT MONTH(payment_date) AS Payment_Month,
       YEAR(payment_date) AS Payment_Year,
       SUM(amount) AS Monthly_Revenue
FROM Payment
GROUP BY MONTH(payment_date), YEAR(payment_date);
GO


--Customer Review Analysis
SELECT [User].User_ID , COUNT(Review_ID) AS Review_count
FROM Review
JOIN [User]
ON Review.user_id = [User].User_ID
GROUP BY [User].User_ID
HAVING COUNT(Review_ID)>1;
GO