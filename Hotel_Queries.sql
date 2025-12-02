		--QUESTION 1

SELECT
    u.user_id,
    b.room_no
FROM users u
JOIN (
    SELECT
        user_id,
        MAX(booking_date) AS last_booking_date
    FROM bookings
    GROUP BY user_id
) lb ON u.user_id = lb.user_id
JOIN bookings b
  ON b.user_id = lb.user_id
 AND b.booking_date = lb.last_booking_date;