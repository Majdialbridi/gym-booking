# \# Gym class booking

# 

# Needs MariaDB and Python 3.

# 

# 1\. Create the database and user. On Linux or Mac use `sudo mariadb`. On Windows, open the MariaDB command prompt and use `mariadb -u root -p`.

# 

# ```

# CREATE DATABASE gym;

# CREATE USER 'gym'@'localhost' IDENTIFIED BY 'gym';

# GRANT ALL ON gym.\* TO 'gym'@'localhost';

# ```

# 

# 2\. Install the Python package:

# 

# ```

# pip install mysql-connector-python

# ```

# 

# 3\. Create the tables and test data, then start the program:

# 

# ```

# python seed.py

# python app.py

# ```

# 

# To load the database dump instead of running `seed.py`:

# 

# ```

# mariadb -u root -p gym < dump.sql

# ```

# 

# The dump was created with:

# 

# ```

# mariadb-dump --routines --triggers gym > dump.sql

# ```

