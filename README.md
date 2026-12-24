# Hotel Booking and Rental Management System

A relational MySQL database for managing hotel guests, rooms, bookings and payments, with views, stored procedures, window-function analytics and reporting queries.

## Project structure

```
database/
  create_database.sql   # creates hotel_booking_rental_management
  create_tables.sql     # guest, room, booking, payment tables with keys and constraints
  insert_records.sql    # sample data
  views.sql             # reporting views
  procedures.sql        # book_room, check_in_guest, check_out_guest, make_payment, cancel_booking
  window_functions.sql  # rankings and running totals
  queries.sql           # business queries (availability, revenue, occupancy)
documentation/          # requirements, database design, ER diagram
scripts/run_all.sh      # runs every SQL file in order
```

## Run

Requires MySQL 8.0. Start one with Docker if you don't have it installed:

```bash
docker run -d --name mysql -e MYSQL_ROOT_PASSWORD=root -p 127.0.0.1:3306:3306 mysql:8.0
```

Run all scripts in order:

```bash
MYSQL_PWD=root ./scripts/run_all.sh -h 127.0.0.1 -u root
```

Or run them one by one in MySQL Workbench / the `mysql` client in this order: `create_database`, `create_tables`, `insert_records`, `views`, `procedures`, `window_functions`, `queries`.

## CI

`.github/workflows/ci.yml` starts a MySQL 8.0 service on every push and pull request and runs all the scripts, so any SQL error fails the build.

## Documentation

- [Requirements](documentation/requirements.md)
- [Database design](documentation/database_design.md)
- [ER diagram](documentation/er_diagram.md)
