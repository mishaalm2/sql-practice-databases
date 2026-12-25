# sql-practice-databases

MySQL practice scripts. Each file creates a database, adds sample data and runs queries. The people and phone numbers in the data are made up.

Most files start with `DROP DATABASE IF EXISTS`, so running one again resets that database.

## Files

| File | What it does |
|---|---|
| [`company_rewards.sql`](company_rewards.sql) | Employees and rewards: aliases, upper/lower case, distinct, substring |
| [`company_projects_and_dependents.sql`](company_projects_and_dependents.sql) | Six linked company tables with named constraints |
| [`employee_filters_and_math.sql`](employee_filters_and_math.sql) | `BETWEEN`, `IN`, `NOT IN` and math functions |
| [`shop_sales_orders.sql`](shop_sales_orders.sql) | Salesmen, customers and orders: joins, `GROUP BY`, subqueries |
| [`khayyal_restaurant_management.sql`](khayyal_restaurant_management.sql) | Ten linked restaurant tables (staff, menu, tables, reservations, orders, payments) with joins and subqueries |
| [`store_database.sql`](store_database.sql) | Products, customers and orders with joins and subqueries |
| [`restaurant_orders.sql`](restaurant_orders.sql) | Orders filtered by date and amount, with sorting |
| [`date_and_number_filters.sql`](date_and_number_filters.sql) | Small table filtered by date and number |
| [`traffic_signals.sql`](traffic_signals.sql) | Traffic staff, signal states and locations |
| [`university_database.sql`](university_database.sql) | Departments, instructors, courses and enrollment |
| [`university_score_reports.sql`](university_score_reports.sql) | Scores with `GROUP BY`, `HAVING`, `LIKE` and totals |
| [`university_joins_and_normalization.sql`](university_joins_and_normalization.sql) | Left, right, full and self joins, then 1NF to 3NF |
| [`university_joins_and_subqueries.sql`](university_joins_and_subqueries.sql) | Bigger university database with joins and nested subqueries |

## Run order

Run `company_rewards.sql`, `university_database.sql`, `university_score_reports.sql` and `university_joins_and_normalization.sql` in that order. The other files run on their own.

## Credits

`khayyal_restaurant_management.sql` comes from a group project. I (Mishaal Munshi) did all the database and SQL work, and my teammates helped with the written report.
