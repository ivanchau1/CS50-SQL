
-- *** The Lost Letter ***
SELECT id FROM "addresses" WHERE address = "900 Somerville Avenue"
SELECT to_address_id, FROM "packages" WHERE from_address_id = 432 AND contents = "Congratulatory letter";
SELECT address, type FROM "addresses" WHERE id = 854;

-- *** The Devious Delivery ***
SELECT * FROM "packages" WHERE from_address_id IS NULL;
SELECT * FROM scans JOIN packages ON packages.id = scans.package_id WHERE packages.from_address_id IS NULL and scans.action = "Drop";
SELECT scans.address_id FROM pacakges JOIN scans ON packages.id = scans.package_id WHERE scans.timestamp = "2023-10-24 10:08:55.610754";
SELECT type FROM addresses WHERE id = 348;

-- *** The Forgotten Gift ***
SELECT * FROM addresses WHERE address = "109 Tileston Street";
SELECT * FROM packages WHERE from_address_id = 9873;
SELECT * FROM scans JOIN packages ON packages.id = scans.package_id WHERE packages.id = 9523;
SELECT name FROM drivers WHERE id = 17;
