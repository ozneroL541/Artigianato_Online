-- Script to create the user and database for the project
CREATE ROLE postgres WITH LOGIN ENCRYPTED PASSWORD 'postgres' CREATEDB;
CREATE DATABASE artigianato_online_db
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8';
GRANT ALL PRIVILEGES ON DATABASE artigianato_online_db TO postgres;
