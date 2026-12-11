# Clinic Database

A MySQL database for a clinic appointment system(doctors, patients, departments, appointments, payments and more), with Python code that connects to it and runs SQL queries.

## Files
- `clinic.sql`: creates the CLINIC database with its tables and data
- `clinic.py`: connects to the database with mysql-connector-python and runs queries
- `config_example.py`: template for your MySQL login details

## How to run
1. Import `clinic.sql` into MySQL (in MySQL Workbench: Server → Data Import, or `mysql -u root -p < clinic.sql`).
2. Install the connector: `pip install mysql-connector-python`
3. Copy `config_example.py`, rename the copy to `config.py`, and put in your own MySQL password.
4. Run: `python clinic.py`