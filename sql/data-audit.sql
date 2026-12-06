-- DATA AUDIT FINDINGS

-- Issue 1:
-- Booking references room_id = 9 but room does not exist.

-- Issue 2:
-- Booking references guest_id = 42 but guest does not exist.

-- Issue 3:
-- Guest email fatima.khanexample.com is invalid.

-- Issue 4:
-- Room 202 has NULL price.

-- Issue 5:
-- Room 203 has price 0.

-- Issue 6:
-- Duplicate room number 101 exists.

-- Issue 7:
-- Booking ID 3 has check-in date after checkout date.

-- Issue 8:
-- Status values are inconsistent:
-- 'confirmed' and 'Confirmed'.
