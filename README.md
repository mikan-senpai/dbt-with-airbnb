# Airbnb Data Transformation with dbt

![dbt](https://img.shields.io/badge/dbt-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![Snowflake](https://img.shields.io/badge/snowflake-29B5E8?style=for-the-badge&logo=snowflake&logoColor=white)
![Airflow](https://img.shields.io/badge/Airflow-017CEE?style=for-the-badge&logo=Apache%20Airflow&logoColor=white)

## 📊 Project Overview

This project demonstrates a modern data engineering pipeline using **dbt (data build tool)** to transform raw Airbnb data into actionable insights. The goal is to clean, standardize, and model data to analyze listing performance, host metrics, and review sentiments.

The pipeline follows a **ELT (Extract, Load, Transform)** pattern, where raw data is loaded into the warehouse and then transformed using dbt models.

### 📚 Resources
-   [**Project Presentation Slides**](https://docs.google.com/presentation/d/1ZFU-bPVnF7n1-5h9wWws5_FUHpGnM7ev0CS42IGwMwM/edit?slide=id.g1596c9e71e9_0_787#slide=id.g1596c9e71e9_0_787) - Detailed walkthrough of the project.

## 🏗️ Architecture

The project is structured into three main layers:

1.  **Source Layer (`src`)**: Raw data ingestion and initial casting.
2.  **Dimension Layer (`dim`)**: Cleaning and standardizing data (e.g., handling missing values, currency conversion).
3.  **Mart Layer (`mart`)**: Business-level aggregates and metrics (e.g., revenue per host, occupancy rates).

### Data Flow
`Raw Data` -> `Source Models` -> `Dimension Models` -> `Fact/Mart Models` -> `BI Dashboard`

## 🛠️ Tech Stack

-   **Transformation**: [dbt Core](https://www.getdbt.com/)
-   **Data Warehouse**: Snowflake (or adaptable to BigQuery/Redshift)
-   **Orchestration**: Airflow (optional integration)
-   **Language**: SQL (Jinja templating)
-   **Version Control**: Git

## 🔑 Key Models

| Model Name | Type | Description |
| :--- | :--- | :--- |
| `dim_listings_cleansed` | Dimension | Cleansed listing data with standardized prices and room types. |
| `dim_hosts_cleansed` | Dimension | Host profiles with verification status and response rates. |
| `src_reviews` | Source | Raw review data from guests. |
| `src_listings` | Source | Raw listing data from Airbnb. |
| `src_hosts` | Source | Raw host data. |

## 🚀 Getting Started

### Quick Setup
For a guided setup experience, use our **[Streamlit Setup App](https://udemy-dbt-setup.streamlit.app/)**.

### Prerequisites

-   **Python 3.8+**
-   **dbt Core** (`pip install dbt-core`)
-   **dbt Adapter** (e.g., `pip install dbt-snowflake`)

### Installation

1.  **Clone the repository**
    ```bash
    git clone https://github.com/yourusername/airbnb-dbt-project.git
    cd airbnb-dbt-project
    ```

2.  **Install dependencies**
    ```bash
    dbt deps
    ```

3.  **Configure profiles**
    Update your `~/.dbt/profiles.yml` with your warehouse credentials.

### Running the Project

-   **Run all models**
    ```bash
    dbt run
    ```

-   **Test data quality**
    ```bash
    dbt test
    ```

-   **Generate documentation**
    ```bash
    dbt docs generate
    dbt docs serve
    ```

## 📈 Future Improvements

-   [ ] Add **Singular Tests** for custom business logic.
-   [ ] Implement **Incremental Models** for large tables.
-   [ ] Integrate **Great Expectations** for advanced data quality checks.

## 👤 Author

**Your Name**
-   [LinkedIn](https://www.linkedin.com/in/yourprofile)
-   [GitHub](https://github.com/yourusername)

---
*This project is part of a Data Engineering portfolio.*
