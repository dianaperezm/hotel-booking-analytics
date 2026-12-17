# Hotel Booking Analytics

## Project Overview

Having previously worked in hospitality, I wanted to explore how
booking behavior affects hotel performance and identify opportunities
to reduce cancellations and improve operations.

This project analyzes 119,390 hotel reservations from two hotels
in Portugal between July 2015 and August 2017.

## Dashboard Preview

![Hotel Booking Performance Dashboard](hotel-dashboard.png)

## Business Questions

- How does booking lead time relate to cancellation rates?
- Which booking channels have the highest completion rates?
- How do cancellation rates differ between city and resort hotels?
- How does booking demand vary throughout the year?

## Tools & Technologies

- **Microsoft Excel:** PivotTables, conditional formulas, KPI dashboards and data visualization
- **MySQL:** Data aggregation, CASE statements, GROUP BY, filtering and data validation

## Key Performance Indicators

| Metric | Result |
|--------|--------:|
| Total Bookings | 119,390 |
| Completed Stays | 75,166 |
| Cancellations | 43,017 |
| No-Shows | 1,207 |
| Cancellation Rate | 36.0% |

## Key Findings

- Reservations made 181+ days in advance had a cancellation
  rate of 56.7%, compared to 7.9% for reservations made
  within 7 days of arrival.
- Direct bookings had an 82.5% completion rate, compared
  to 59.0% for travel agencies and tour operators.
- City hotel bookings had a cancellation rate of 40.6%,
  compared to 27.0% for resort hotel bookings.
- First-time guests had a cancellation rate of 36.78%, compared to 13.31% for repeat guests.

## Business Recommendations

- Test reservation reminders and special packages for guests who book several months in advance.
- Encourage direct bookings through exclusive offers.
- Explore loyalty incentives to encourage repeat stays.

## Project Files

- [SQL Analysis](hotel_booking_analysis.sql)
- [Dashboard Preview](hotel-dashboard.png)
- [Excel Workbook](hotel_booking_analysis.xlsx)
