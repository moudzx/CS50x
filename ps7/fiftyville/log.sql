-- Keep a log of any SQL queries you execute as you solve the mystery.

-- Find the crime report for the theft on July 28, 2025
-- I want to confirm what happened and where the theft took place
SELECT *
FROM crime_scene_reports
WHERE year = 2025
AND month = 7
AND day = 28
AND street = 'Humphrey Street';

-- Read the interviews from July 28
-- The witnesses may give clues about the thief
SELECT *
FROM interviews
WHERE year = 2025
AND month = 7
AND day = 28;

-- Find withdrawals from the Leggett Street ATM on the day of the theft
-- Eugene said he saw the thief withdrawing money there
SELECT *
FROM atm_transactions
WHERE year = 2025
AND month = 7
AND day = 28
AND atm_location = 'Leggett Street'
AND transaction_type = 'withdraw';

-- Find the people who own those bank accounts
-- I want to identify the people who withdrew money from that ATM
SELECT people.name, bank_accounts.account_number
FROM people
JOIN bank_accounts
ON people.id = bank_accounts.person_id
WHERE bank_accounts.account_number IN (
28500762,
28296815,
76054385,
49610011,
16153065,
25506511,
81061156,
26013199
);

-- Find cars that left the bakery within 10 minutes of the theft
-- Ruth said the thief left the bakery parking lot within ten minutes
SELECT *
FROM bakery_security_logs
WHERE year = 2025
AND month = 7
AND day = 28
AND hour = 10
AND minute BETWEEN 15 AND 25;

-- Match the cars leaving the bakery with people
-- This should narrow down the possible suspects
SELECT people.name, people.license_plate
FROM people
WHERE people.license_plate IN (
'5P2BI95',
'94KL13X',
'6P58WS2',
'4328GD8',
'G412CB7',
'L93JTIZ',
'322W7JE',
'0NTHK55'
);

-- Find short phone calls made on the day of the theft
-- Raymond said the thief called someone for less than a minute
SELECT *
FROM phone_calls
WHERE year = 2025
AND month = 7
AND day = 28
AND duration < 60;

-- Identify the people involved in those short calls
-- I want to see if any of the remaining suspects made one of these calls
SELECT name, phone_number
FROM people
WHERE phone_number IN (
'(130) 555-0289',
'(996) 555-8899',
'(499) 555-9472',
'(892) 555-8872',
'(367) 555-5533',
'(375) 555-8161',
'(717) 555-1342',
'(286) 555-6063',
'(676) 555-6554',
'(770) 555-1861',
'(725) 555-3243',
'(031) 555-6622',
'(910) 555-3251',
'(826) 555-1652',
'(066) 555-9701',
'(338) 555-6650',
'(704) 555-2131'
);

-- Check the short calls made by the two remaining suspects
-- Bruce and Diana were both connected to short calls
SELECT caller, receiver, duration
FROM phone_calls
WHERE year = 2025
AND month = 7
AND day = 28
AND duration < 60
AND caller IN (
'(770) 555-1861',
'(367) 555-5533'
);

-- Find the earliest flight leaving Fiftyville on July 29
-- Raymond said the thief planned to take the earliest flight the next day
SELECT *
FROM flights
WHERE year = 2025
AND month = 7
AND day = 29
ORDER BY hour, minute
LIMIT 1;

-- Check whether Bruce or Diana was on the earliest flight
-- This should identify the thief
SELECT people.name, passengers.flight_id
FROM passengers
JOIN people
ON passengers.passport_number = people.passport_number
WHERE passengers.flight_id = 36
AND people.name IN ('Bruce', 'Diana');

-- Find the person who received Bruce's call
-- This person is a possible accomplice
SELECT name
FROM people
WHERE phone_number = '(375) 555-8161';

-- Find the destination city of the earliest flight
-- This tells where the thief escaped to
SELECT airports.city
FROM flights
JOIN airports
ON flights.destination_airport_id = airports.id
WHERE flights.id = 36;
