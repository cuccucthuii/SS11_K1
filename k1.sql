CREATE TABLE flights
(
    flight_id       SERIAL PRIMARY KEY,
    flight_name     VARCHAR(100),
    available_seats INT
);

CREATE TABLE bookings
(
    booking_id    SERIAL PRIMARY KEY,
    flight_id     INT REFERENCES flights (flight_id),
    customer_name VARCHAR(100)
);

INSERT INTO flights (flight_name, available_seats)
VALUES ('VN123', 3),
       ('VN456', 2);

BEGIN;

UPDATE flights
set available_seats = available_seats - 1
where flight_id = 1;


insert into bookings (flight_id, customer_name)
values (1, 'Nguyen Van A');

COMMIT;


BEGIN;

UPDATE flights
set available_seats = available_seats - 1
where flight_id = 1;


insert into bookings (flight_id, customer_name)
values (999, 'Nguyen Van A');

ROLLBACK ;

select * from bookings;
select * from flights;