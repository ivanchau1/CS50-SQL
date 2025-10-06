CREATE TABLE "passengers" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "age" INTEGER NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE "check-ins" (
    "passenger_id" INTEGER,
    "flight_id" INTEGER,
    "date" TEXT NOT NULL,
    "time" NUMERIC NOT NULL,
    "destination" TEXT NOT NULL,
    FOREIGN KEY("passenger_id") REFERENCES "passengers"("id"),
    FOREIGN KEY("flight_id") REFERENCES "flights"("id")
);

CREATE TABLE "airlines" (
    "id" INTEGER,
    "concourse_id" INTEGER,
    "name" TEXT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("concourse_id") REFERENCES "concourses"("id")
);

CREATE TABLE "concourses" (
    "id" INTEGER,
    "airline_concourse" TEXT CHECK("airline_concourse" IN ('A','B', 'C', 'D', 'E', 'F', 'T'))
);

CREATE TABLE "flights" (
    "id" INTEGER,
    "flight_number" INTEGER NOT NULL,
    "airline" TEXT NOT NULL,
    "airport_departure_code" TEXT NOT NULL CHECK(LENGTH("airport_departure_code") = 3),
    "airport_arrival_code" TEXT NOT NULL CHECK(LENGTH("airport_arrival_code") = 3),
    "departure_date" TEXT NOT NULL,
    "departure_time" NUMERIC NOT NULL,
    "arrival_date" TEXT NOT NULL,
    "arrival time" NUMERIC NOT NULL,
    PRIMARY KEY("id")
);

