USE hotel_booking_analysis;

SELECT COUNT(*) AS total_bookings
FROM hotels;


SELECT
    CASE
        WHEN is_repeated_guest = 1 THEN 'Repeat Guest'
        ELSE 'First-Time Guest'
    END AS guest_type,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN reservation_status = 'Canceled'
        THEN 1 ELSE 0 END) AS cancellations,
    ROUND(100.0 * SUM(CASE WHEN reservation_status = 'Canceled'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate
FROM hotels
GROUP BY guest_type
ORDER BY cancellation_rate DESC;

-- 2. Overall Booking Performance

SELECT
    COUNT(*) AS total_bookings,
    SUM(reservation_status = 'Check-Out') AS completed_stays,
    SUM(reservation_status = 'Canceled') AS cancellations,
    SUM(reservation_status = 'No-Show') AS no_shows,
    ROUND(100.0 * SUM(reservation_status = 'Canceled')
        / COUNT(*), 2) AS cancellation_rate
FROM hotels;

-- 3. Cancellation Rate by Hotel Type

SELECT
    hotel,
    COUNT(*) AS total_bookings,
    SUM(reservation_status = 'Canceled') AS cancellations,
    ROUND(100.0 * SUM(reservation_status = 'Canceled')
        / COUNT(*), 2) AS cancellation_rate
FROM hotels
GROUP BY hotel
ORDER BY cancellation_rate DESC;

-- 4. Cancellation Rate by Lead Time

SELECT
    CASE
        WHEN lead_time <= 7 THEN '0-7 Days'
        WHEN lead_time <= 30 THEN '8-30 Days'
        when lead_time <= 90 then '31-90 days' 
        WHEN lead_time <= 180 THEN '91-180 Days'
else '181+ Days'
END AS lead_time_group,

    COUNT(*) AS total_bookings,
    SUM(reservation_status = 'Canceled') AS cancellations,
    ROUND(100.0 * SUM(reservation_status = 'Canceled')
        / COUNT(*), 2) AS cancellation_rate
FROM hotels
GROUP BY lead_time_group
ORDER BY MIN(lead_time);

-- 5. Completion Rate by Booking Channel

select
    distribution_channel,
    COUNT(*) AS total_bookings,
    SUM(reservation_status = 'Check-Out') AS completed_stays,
    ROUND(100.0 * SUM(reservation_status = 'Check-Out')
        / COUNT(*), 2) AS completion_rate
FROM hotels
GROUP BY distribution_channel
ORDER BY completion_rate DESC;
        