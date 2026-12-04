/*
==============================================================================
database_exploration
==============================================================================
Script Purpose:
    This script explores the database structure by retrieving metadata about
    all tables and columns.

Key Operations:
    - Retrieves a list of all tables in the database.
    - Retrieves column-level metadata for all tables.
    - Supports filtering metadata for specific tables or columns using WHERE
      clauses.
==============================================================================
*/

-- Explore all Objects in the Database
SELECT * FROM INFORMATION_SCHEMA.TABLES


-- Explore all the Columns in the Database
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
-- Add WHERE clause to filter the data for specific Table or Column
