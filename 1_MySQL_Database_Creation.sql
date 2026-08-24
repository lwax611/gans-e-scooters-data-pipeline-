DROP SCHEMA IF EXISTS gans;
CREATE SCHEMA gans;

USE gans;

-- Create the 'cities' table
CREATE TABLE cities (
    city_id INT AUTO_INCREMENT, -- Automatically generated ID for each author
    city_name VARCHAR(255), -- Name of the city
    country VARCHAR(225), -- Name of the country
    latitude FLOAT, -- Latitude
    longitude FLOAT, -- Longitude
    PRIMARY KEY (city_id) -- Primary key to uniquely identify each author
);

select * from cities;

-- Create the 'populations' table
CREATE TABLE populations (
    city_id INT, -- City identifier same as in cities table
    population INT NOT NULL, -- Population of the city
    date_gathered DATE, -- Year the data was gathered
    FOREIGN KEY (city_id) REFERENCES cities(city_id), -- Foreign key to connect each population to its corresponding city
    PRIMARY KEY (city_id, date_gathered)
); 

select * from populations;

-- Create the 'weathers' table for weather forecasts
CREATE TABLE weathers (
	forecast_id INT AUTO_INCREMENT,
    city_id INT, -- City identifier same as in cities table
    temperature FLOAT(5),
    feels_like FLOAT(5),
    weather_condition VARCHAR(255),
    condition_status VARCHAR(255),
    wind_speed VARCHAR(255),
    visibility FLOAT,
    date_forecasted DATETIME, -- Time of the forecasted data
    FOREIGN KEY (city_id) REFERENCES cities(city_id),
    PRIMARY KEY (forecast_id)
); 
    
select * from weathers;

-- Create the 'airports' table
CREATE TABLE airports (
    airport_icao VARCHAR(10), -- Code of the airport
    airport_name VARCHAR(225), -- Name of the airport
    PRIMARY KEY (airport_icao)
);

select * from airports;

-- Create the 'city airports' table
CREATE TABLE city_airports (
    city_id INT, FOREIGN KEY (city_id) REFERENCES cities(city_id), 
    airport_icao VARCHAR(10), FOREIGN KEY (airport_icao) REFERENCES airports(airport_icao) -- Code of the airport
); 
   
select * from city_airports;

-- Create the 'flights' table
CREATE TABLE flights (
    flight_id INT AUTO_INCREMENT, 
    origin_icao VARCHAR(10),
    flight_number VARCHAR(250),
    status VARCHAR(250),
    arrival_icao VARCHAR(10),
    arrival_time DATETIME,
    PRIMARY KEY (flight_id),
    FOREIGN KEY (arrival_icao) REFERENCES airports(airport_icao)
);
    
select * from flights;