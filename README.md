#Global Seismic Trends – Earthquake Data Analysis

#Project Overview

Global Seismic Trends is an end-to-end data analysis project that analyzes worldwide earthquake activity using earthquake data obtained from the USGS Earthquake API.

The project covers data retrieval, data cleaning, MySQL database insertion, SQL analysis, visualization, and an interactive Streamlit dashboard.

#Project Workflow

1. Data Retrieval
2. Data Cleaning
3. SQL Insertion
4. Query Solution Retrieval
5. Streamlit Dashboard
6. Conclusion and Report Making

#Dataset

- Source: USGS Earthquake API
- Period: 2021–2025
- Minimum Magnitude: 2.5
- Total Records: 132,735
- Original Features: 26

A reduced dashboard dataset containing the required visualization fields is included in this repository.

#Technologies Used

- Python
- Pandas
- NumPy
- Requests
- MySQL
- SQL
- SQLAlchemy
- PyMySQL
- Matplotlib
- Streamlit
- GitHub

#Data Processing

Earthquake data was retrieved from the USGS API and processed using Python and Pandas.

The data-cleaning process included:

- Handling missing values
- Converting date and time columns
- Selecting required earthquake features
- Cleaning numerical columns
- Exporting the cleaned dataset
- Preparing a deployment dataset for the Streamlit dashboard

#SQL Analysis

The cleaned earthquake dataset was inserted into a MySQL database.

SQL queries were used to analyze:

- Strongest earthquakes
- Deepest earthquakes
- Earthquake frequency by year
- Monthly earthquake patterns
- Day and hour based patterns
- Magnitude statistics
- Depth statistics
- Tsunami-related earthquakes
- Seismic station coverage
- GAP and RMS measurements
- Regional earthquake activity

#Streamlit Dashboard

The interactive Streamlit dashboard provides:

- Year selection
- Minimum magnitude filter
- Earthquake summary
- Earthquake data table
- Magnitude distribution
- Year-wise earthquake trend
- Depth and magnitude analysis
- Regional seismic analysis

#Live Dashboard

The project has been deployed using Streamlit Community Cloud.

Live App:

https://global-seismic-trends-t74jseweekystw75bfkfe4.streamlit.app

#Repository Files

- `Earthquake.ipynb` – Data retrieval, cleaning and analysis
- `earthquake_dashboard.csv` – Dataset used by the deployed dashboard
- `global_seismic_analysis.sql` – SQL analysis queries
- `app.py` – Streamlit dashboard application
- `requirements.txt` – Required Python libraries
- `README.md` – Project documentation

#How to Run

Install the required libraries:

    pip install -r requirements.txt

Run the Streamlit dashboard:

    streamlit run app.py

#Conclusion

This project demonstrates an end-to-end data analysis workflow using global earthquake data.

Earthquake records were retrieved from the USGS API, cleaned and transformed using Python and Pandas, stored and analyzed using MySQL, and visualized through an interactive Streamlit dashboard.

The analysis provides insights into earthquake magnitude, depth, frequency, temporal patterns, tsunami events, and regional seismic activity.
