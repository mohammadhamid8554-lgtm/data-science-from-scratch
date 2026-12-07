# Data Science From Scratch

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-013243?logo=numpy&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-003B57?logo=sqlite&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)

A structured learning portfolio documenting my journey through Python, NumPy, Pandas, SQL, and practical data projects. It combines notebook-based lessons, reusable examples, hands-on exercises, reference notes, and applied analysis.

## Learning Path

| Phase | Area | Topics |
|---|---|---|
| 00 | Independent Practice | Python and exploratory exercises |
| 01 | Python Foundations | Syntax, variables, data types, control flow, functions, modules, files, CSV, and JSON |
| 02 | Python for Data Work | Jupyter, environments, package management, dates, reusable analysis, CSV and JSON workflows |
| 03 | Data Projects | End-to-end exercises and data quality analysis |
| 04 | NumPy | Arrays, indexing, slicing, broadcasting, vectorization, aggregation, and missing values |
| 05 | Pandas | Series, DataFrames, cleaning, filtering, grouping, merging, reshaping, and data analysis |
| 07 | SQL | Database fundamentals, querying, joins, aggregation, window functions, data cleaning, and validation |

## Repository Structure

```text
data_science_portfolio/
├── 00_independent_practice/
├── 01_python_basics/
├── 01_python_projects/
├── 02_python_for_data_work/
├── 03_data_projects/
├── 04_numpy/
├── 05_pandas/
├── 07_sql/
├── requirements.txt
└── README.md
```

## Python

<details open>
<summary><strong>01_python_basics</strong></summary>

Core Python concepts including variables, built-in data types, strings, lists, tuples, dictionaries, sets, indexing, slicing, loops, functions, exceptions, modules, file handling, CSV, and JSON.

</details>

<details>
<summary><strong>01_python_projects</strong></summary>

Applied beginner projects such as a budget analyzer, expense journal, inventory manager, invoice generator, grade calculator, sales validation system, and text report generator.

</details>

<details>
<summary><strong>02_python_for_data_work</strong></summary>

Practical tools and workflows for Jupyter Notebook, VS Code, virtual environments, package management, reusable analysis functions, CSV/JSON processing, dates and times, and reporting.

</details>

<details>
<summary><strong>03_data_projects</strong></summary>

End-to-end data exercises, including sales data quality checking.

</details>

## NumPy

The [`04_numpy/`](./04_numpy/) notebooks cover:

- Arrays, dimensions, shape, size, and attributes
- Array creation and random number generation
- Indexing, slicing, filtering, and Boolean masks
- Broadcasting and vectorized operations
- Axes and aggregation functions
- Reshaping and transposing
- Missing and special values
- Practical NumPy data analysis

## Pandas

The [`05_pandas/`](./05_pandas/) workspace covers:

- Series and DataFrame fundamentals
- Data types and data inspection
- Selecting, filtering, and sorting records
- Handling missing and duplicate values
- String, date, and time operations
- GroupBy analysis and aggregations
- Combining and reshaping datasets
- Data cleaning and analysis workflows
- Reading and exporting CSV, Excel, JSON, and SQL data

See the [`Pandas data README`](./05_pandas/data/README.md) for dataset documentation and data-quality considerations.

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
- [SQLite database](./07_sql/data/spine.db)

## Data and Supporting Files

- [`05_pandas/data/`](./05_pandas/data/) contains CSV, Excel, JSON, SQL, text, and report files used in Pandas analysis.
- [`05_pandas/data/raw/`](./05_pandas/data/raw/) contains raw source datasets.
- [`05_pandas/data/processed/`](./05_pandas/data/processed/) contains cleaned and processed datasets.
- [`07_sql/data/`](./07_sql/data/) contains the SQL practice database and source CSV files.
- [`requirements.txt`](./requirements.txt) lists the installed Python packages used by the workspace.
- [`.venv/`](./.venv/) contains the local Python virtual environment.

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

**Windows PowerShell**

```powershell
.venv\Scripts\Activate.ps1
```

**Windows Command Prompt**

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
- **SQLite** for SQL practice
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
