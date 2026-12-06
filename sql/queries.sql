-- Query 1:
-- Display each room along with confirmed booking count and total booking value.

SELECT
    r.id AS room_id,
    r.room_number,
    COUNT(b.id) AS confirmed_booking_count,
    COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
    ON r.id = b.room_id
    AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number
ORDER BY r.room_number;

-- Query 2:
-- Find guests with more than one booking.

SELECT
    g.id AS guest_id,
    g.firstname,
    g.lastname,
    COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b
    ON g.id = b.guest_id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY booking_count DESC;

-- Query 3:
-- Find rooms free from 2026-03-12 to 2026-03-14.

SELECT
    r.id AS room_id,
    r.room_number
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.room_number;

-- Query 4:
-- Calculate nights booked per room in March 2026.

SELECT
    r.id AS room_id,
    r.room_number,
    COALESCE(
        SUM(
            GREATEST(
                0,
                LEAST(b.checkout, DATE '2026-04-01')
                - GREATEST(b.checkin, DATE '2026-03-01')
            )
        ), 0
    ) AS nights_booked_in_march
FROM rooms r
LEFT JOIN bookings b
    ON b.room_id = r.id
   AND LOWER(b.status) = 'confirmed'
   AND b.checkin < DATE '2026-04-01'
   AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number
ORDER BY r.room_number;
