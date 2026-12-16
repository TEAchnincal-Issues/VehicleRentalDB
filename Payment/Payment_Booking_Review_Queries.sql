-- Payment Details View — VIEW + JOIN
CREATE VIEW Payment_Details_View AS
SELECT
    p.Payment_ID,
    p.booking_id,
    b.user_id,
    b.vehicle_id,
    p.amount,
    b.total_cost,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    b.booking_status
FROM Payment p
INNER JOIN Booking b
    ON p.Booking_ID = b.Booking_ID;
GO

SELECT * FROM Payment_Details_View;
GO

-- Above Average Ratings — SUBQUERY + AVG
SELECT
    Review_ID,
    user_id,
    vehicle_id,
    booking_id,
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
    user_id,
    vehicle_id,
    start_datetime,
    end_datetime,
    DATEDIFF(DAY, start_datetime, end_datetime) AS Rental_Duration_Days,
    booking_status,
    total_cost
FROM Booking
ORDER BY Rental_Duration_Days DESC;
GO
