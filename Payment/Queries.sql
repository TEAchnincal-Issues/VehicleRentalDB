-- Payment Details View — VIEW + JOIN
CREATE VIEW Payment_Details_View AS
SELECT
    p.Payment_ID,
    p.Booking_ID,
    b.User_ID,
    b.Vehicle_ID,
    p.amount,
    b.Total_Cost,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    b.Booking_Status
FROM Payment p
INNER JOIN Booking b
    ON p.Booking_ID = b.Booking_ID;
GO

SELECT * FROM Payment_Details_View;
GO

-- Above Average Ratings — SUBQUERY + AVG
SELECT
    Review_ID,
    User_ID,
    Vehicle_ID,
    Booking_ID,
    rating,
    comment,
    review_date
FROM Reviews
WHERE rating > (
    SELECT AVG(rating)
    FROM Reviews
);
GO

-- Vehicle Rental Duration — DATEDIFF + ORDER BY
SELECT
    Booking_ID,
    User_ID,
    Vehicle_ID,
    Start_DateTime,
    End_DateTime,
    DATEDIFF(DAY, Start_DateTime, End_DateTime) AS Rental_Duration_Days,
    Booking_Status,
    Total_Cost
FROM Booking
ORDER BY Rental_Duration_Days DESC;
GO
