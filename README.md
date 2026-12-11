# Urban Mobility & Transit Delay Analysis (Iași, Romania)

**End-to-end data pipeline, predictive modeling, and BI dashboard for public transport**

---

## TL;DR
Built an end-to-end data pipeline and ML model to analyze public transport performance in Iași, Romania. Ingested and processed **142,444 GPS schedule segments** (GTFS data), aggregated them in **Google BigQuery** using advanced SQL (CTEs, JOINs), trained an **XGBoost model** (MAE = 0.42 min) to predict travel times, and designed an interactive **Power BI dashboard** to identify bottlenecks and slow routes.

![Power BI Dashboard](Dashboard.png)
*Interactive Power BI dashboard showing transit KPIs, route performance, and stop-level delays.*

---

## Problem
Public transport users and city planners lack visibility into actual travel times between stops. This project aims to:
1. Predict the travel time between stops based on route, stop, and hour of the day.
2. Identify routes with the highest delays (bottlenecks) to suggest schedule optimizations.
3. Provide an interactive dashboard for stakeholders to explore transit performance.

---

## Data & Tech Stack
- **Data Source:** Open GTFS (General Transit Feed Specification) data for CTP Iași (`external.gtfs.ro`).
- **Size:** 633 stops, 52 routes, 142,444 route segments.
- **Languages:** Python, SQL
- **Cloud:** Google Cloud Platform (BigQuery)
- **ML:** XGBoost, scikit-learn (Pandas, NumPy)
- **BI:** Power BI (DAX, Data Modeling, Mapping)

---

## Methodology

### 1. Data Ingestion & ETL (Python)
- Downloaded GTFS ZIP archive and extracted tables (`stops.txt`, `routes.txt`, `trips.txt`, `stop_times.txt`).
- Calculated travel times between consecutive stops using time deltas.
- Extracted time-based features (hour of day) and saved the processed dataset for modeling.

### 2. Cloud Data Warehouse & SQL (BigQuery)
- Uploaded the processed dataset (142k rows) to Google BigQuery.
- Wrote SQL queries using **Common Table Expressions (CTEs)** to aggregate data and filter anomalies.
- Created analytical **Views** (`v_powerbi_transit` and `v_stops_performance`) optimized for BI tools.
- SQL scripts are available in the `GCP-sql/` folder.

### 3. Machine Learning (XGBoost)
- **Features:** `route_id`, `stop_id`, `hour`.
- **Target:** `travel_time_min` (time to next stop).
- **Results:** 
  - **MAE (Mean Absolute Error):** 0.42 minutes (approx. 25 seconds).
  - **RMSE:** 0.58 minutes.
- *Insight:* Feature importance analysis showed that the specific stop location (`stop_id`) is the strongest predictor of travel time, followed by route and hour.

### 4. Visualization (Power BI)
- Connected Power BI directly to BigQuery.
- Built an interactive dashboard featuring:
  - **KPI Cards:** Total Trips Analyzed, Average Time Between Stops.
  - **Line Chart:** Average travel time by hour of day (revealing morning/evening peaks).
  - **Bar Chart:** Top 10 slowest routes.
  - **Map:** Stop-level performance map showing geographic bottlenecks in Iași.

---

## Key Insights
- **Route 43** is the most inefficient route, with an average travel time of **6.71 minutes** per segment (more than 3x the city average of 2.08 min).
- The city average travel time between stops is **2.08 minutes**, with a slight increase during late evening hours.
- The model predicts travel times with an error of just **25 seconds**, proving that static schedule data is highly predictable.

---

## Repository Contents
├── README.md
├── dashboard.png # Power BI dashboard screenshot
├── romania_urban_mobility.pbix # Power BI source file
├── requirements.txt
├── GCP-sql/ # SQL scripts for BigQuery Views
├── data/ # Data folders (raw/processed)
├── models/ # Trained XGBoost model (.pkl)
├── notebooks/ # Jupyter Notebook with ETL, EDA, and ML

## Future Work
- Integrate real-time GPS data (GTFS-Realtime) to predict actual delays caused by traffic.
- Build a REST API (FastAPI) to serve the ML model for passenger apps.
- Expand the analysis to other Romanian cities (Bucharest, Cluj-Napoca).

---

## Author
**Yazgul Charyyeva**
MSc Applied Statistics and Data Science · Bucharest, Romania
📧 yazkachariyeva@gmail.com · 🔗 [LinkedIn](https://linkedin.com/in/charyyeva-yazgul) · 💻 [GitHub](https://github.com/yazka22)
