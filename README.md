# gans-e-scooters-data-pipeline-

## 🎯 Project Overview

This project focuses on building a local data pipeline that collects data from multiple external sources, transforms it using Python, and stores it in a SQL database for **Gans'** use.

The project demonstrates two main data acquisition methods:

- **Web scraping** using Wikipedia
- **API integration** using OpenWeatherMap and AeroDataBox

The collected data is transformed into structured datasets and stored in a **MySQL database**, providing a foundational data pipeline.

---

## 🎯 Project Objectives

The main objectives of this project were to:

- Collect city information through web scraping.
- Collect population data through web scraping.
- Retrieve weather forecasts using an API.
- Retrieve airport information using an API.
- Retrieve flight arrival information using an API.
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
