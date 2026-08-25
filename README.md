# gans-e-scooters-data-pipeline-

## 🎯 Project Overview

**Gans**, a startup developing an e-scooter-sharing system, aims to operate in the most populous cities around the world. It has identified that operational success depends on having scooters parked where users actually need them. Scooter distribution is affected by patterns like terrains, morning commutes toward city centres, weather-driven drops in usage, and tourist demand concentrated around landmarks. To address these imbalances, Gans needs reliable, up-to-date data about the cities it operates in.

This project supports that need by building a local data pipeline that collects city, weather, and flight data from external sources, transforms it using Python, and stores it in a SQL database for Gans' use.


The project demonstrates two main data acquisition methods:

- **Web scraping** using Wikipedia
- **API integration** using OpenWeatherMap and AeroDataBox

The collected data is transformed into structured datasets and stored in a **MySQL database**, providing a foundational data pipeline.

---

## 🎯 Project Objectives

The main objectives of this project were to:

- Collect city information through web scraping.
- Collect population data through web scraping.
- Retrieve [weather forecasts](https://openweathermap.org/api/forecast5?collection=current_forecast) using an API.
- Retrieve [airport information](https://rapidapi.com/aedbx-aedbx/api/aerodatabox/playground/apiendpoint_40271c13-cd08-40be-954d-3290219fb71d) using an API.
- Retrieve [flight arrival information](https://rapidapi.com/aedbx-aedbx/api/aerodatabox/playground/apiendpoint_3dbf8f9a-22de-4a99-8e7d-e542f6e63e4f) using an API.
- Transform the collected data into structured Pandas DataFrames.
- Store the data in a relational SQL database.
- Retrieve the stored data from SQL for validation and further use.

---

## 🔄 Data Pipeline

```text
External Sources
      ↓
Web Scraping / APIs
      ↓
Python & Pandas
      ↓
Data Transformation
      ↓
MySQL Database
      ↓
SQL Tables

```

![Data Pipeline](DataPipeline.png)
