# Data Science From Scratch

I'm a second-year data science student building real-world problem-solving skills from December 2026 to August 2028.

Each phase is a business case, not a tutorial chapter. Every case ends with working code and a one-page decision memo: the recommendation, the evidence, the assumptions and the risks.

## Roadmap

1. SQL: finding where a business is leaking money (Olist e-commerce data)
2. Data quality and collection
3. Analysis, visualisation and dashboards
4. Statistics and A/B testing
5. Machine learning
6. Model evaluation
7. LLM and retrieval apps
8. Forecasting, text, clustering and recommendations
9. Deployment and monitoring
10. A real person's problem

## Progress

See `progress_card.md` for my latest status.

## Tools

MySQL, Python, Pandas, NumPy, Jupyter, scikit-learn, Git
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-013243?logo=numpy&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)

A hands-on data science learning portfolio covering Python, NumPy, Pandas, and SQL. It brings together focused notebooks, practical projects, reusable examples, and reference notes.

## Learning Path

| Phase | Area | Topics |
| :--- | :--- | :--- |
| 00 | Independent Practice | Python and exploratory exercises |
| 01 | Python Foundations | Syntax, variables, data types, control flow, functions, modules, files, CSV, and JSON |
| 02 | Python Projects | Small applications applying core Python concepts |
| 03 | Python for Data Work | Jupyter, environments, package management, dates, reusable analysis, CSV and JSON workflows |
| 04 | Data Projects | End-to-end exercises and data quality analysis |
| 05 | NumPy | Arrays, indexing, slicing, broadcasting, vectorization, aggregation, and missing values |
| 06 | Pandas | Series, DataFrames, cleaning, filtering, grouping, merging, reshaping, and data analysis |
| 07 | SQL | Database fundamentals, querying, joins, aggregation, window functions, data cleaning, and validation |

## Repository Structure

```text
data_science_portfolio/
├── 00_independent_practice/
├── 01_python_basics/
├── 02_python_projects/
├── 03_python_for_data_work/
├── 04_data_projects/
├── 05_numpy/
├── 06_pandas/
├── 07_sql/
├── requirements.txt
└── README.md
```

## Python

### 01_python_basics

Core Python concepts including variables, built-in data types, strings, lists, tuples, dictionaries, sets, indexing, slicing, loops, functions, exceptions, modules, file handling, CSV, and JSON.

### 02_python_projects

Applied beginner projects such as a budget analyzer, expense journal, inventory manager, invoice generator, grade calculator, sales validation system, and text report generator.

### 03_python_for_data_work

Practical tools and workflows for Jupyter Notebook, VS Code, virtual environments, package management, reusable analysis functions, CSV/JSON processing, dates and times, and reporting.

### 04_data_projects

End-to-end data exercises, including sales data quality checking.

## NumPy

The [`05_numpy/`](./05_numpy/) notebooks cover:

- Arrays, dimensions, shape, size, and attributes
- Array creation and random number generation
- Indexing, slicing, filtering, and Boolean masks
- Broadcasting and vectorized operations
- Axes and aggregation functions
- Reshaping and transposing
- Missing and special values
- Practical NumPy data analysis

## Pandas

The [`06_pandas/`](./06_pandas/) workspace covers:

- Series and DataFrame fundamentals
- Data types and data inspection
- Selecting, filtering, and sorting records
- Handling missing and duplicate values
- String, date, and time operations
- GroupBy analysis and aggregations
- Combining and reshaping datasets
- Data cleaning and analysis workflows
- Reading and exporting CSV, Excel, JSON, and SQL data

See the [`Pandas data README`](./06_pandas/data/README.md) for dataset documentation and data-quality considerations.

## SQL

The [`07_sql/`](./07_sql/) workspace contains a complete SQL learning area with:

- Database and table fundamentals
- `SELECT`, filtering, sorting, and limiting
- SQL operators and `NULL` handling
- `INSERT`, `UPDATE`, and `DELETE`
- Aggregate functions
- Joins, subqueries, CTEs, and set operations
- Window functions and ranking
- Date handling, data cleaning, and transactions
- Indexes, query performance, views, and temporary tables
- Data-quality validation and data science workflows

### SQL Reference

- [SQL workspace overview](./07_sql/README.md)
- [SQL for Data Science](./07_sql/notes/data_science_sql.md)
- [SQL cheat sheets](./07_sql/notes/cheat_sheets.md)
- [SQL glossary](./07_sql/notes/glossary.md)
- [Mistake log](./07_sql/notes/mistake_log.md)
- [Reusable SQL queries](./07_sql/sql/)
- **Practice database:** MySQL `shopdb`, accessed through MySQL Workbench. The database is not stored in this repository.

## Data and Supporting Files

- [`06_pandas/data/`](./06_pandas/data/) contains CSV, Excel, JSON, SQL, text, and report files used in Pandas analysis.
- [`06_pandas/data/raw/`](./06_pandas/data/raw/) contains raw source datasets.
- [`06_pandas/data/processed/`](./06_pandas/data/processed/) contains cleaned and processed datasets.
- [`requirements.txt`](./requirements.txt) lists the direct Python dependencies for the notebooks and Jupyter environment.

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/mohammadhamid8554-lgtm/data-science-from-scratch.git
cd data-science-from-scratch
```

### 2. Create a virtual environment

```bash
python -m venv .venv
```

### 3. Activate the environment

#### Windows PowerShell

```powershell
.venv\Scripts\Activate.ps1
```

#### Windows Command Prompt

```bat
.venv\Scripts\activate.bat
```

### 4. Install dependencies

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

### 5. Launch Jupyter

```bash
jupyter notebook
```

Open notebooks in VS Code or Jupyter Notebook and run cells sequentially.

## Tools

- **Python** for programming and data analysis
- **Jupyter Notebook** for interactive lessons
- **NumPy** for numerical computation
- **Pandas** for tabular data manipulation
- **MySQL Workbench** for SQL practice with the MySQL `shopdb` database
- **Matplotlib and Seaborn** for visualization
- **VS Code** for development

## Progress

The repository currently covers Python fundamentals, Python data workflows, NumPy, Pandas, and SQL. New notebooks, projects, exercises, and improvements are added as the learning portfolio grows.

## Purpose

This portfolio is designed to:

- Build data science skills from fundamentals
- Practice concepts through focused exercises
- Maintain reusable reference material
- Develop complete, reproducible analysis workflows
- Document progress with clear and practical examples
