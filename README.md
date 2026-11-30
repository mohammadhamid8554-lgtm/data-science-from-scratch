# Data Science From Scratch

This repository contains Python, NumPy, Pandas, and SQL notebooks and practice files organized by learning phase.

## Contents

- [Python Basics](#python-basics)
- [NumPy](#numpy)
- [Pandas](#pandas)
- [SQL](#sql)
- [Data and Supporting Files](#data-and-supporting-files)
- [Setup and Usage](#setup-and-usage)

## Repository Structure

<a id="python-basics"></a>
<details open>
<summary><strong>Python Basics</strong></summary>

- [`phase_0.1_python_basics/`](./phase_0.1_python_basics/) — variables, data types, strings, lists, tuples, dictionaries, sets, indexing, control flow, loops, functions, built-in functions, modules, exceptions, file handling, CSV, and JSON
- [`phase_0.1_projects/`](./phase_0.1_projects/) — budget analysis, expense journaling, inventory, invoices, reports, grades, sales validation, and file/folder inspection
- [`phase_0.2_python_for_data_work/`](./phase_0.2_python_for_data_work/) — Jupyter and VS Code, virtual environments, package management, file handling, CSV and JSON, dates and times, reusable analysis functions, revision, and reports
- [`phase_0.2_projects/`](./phase_0.2_projects/) — sales data quality checking
- [`independent_practice_phase_0/`](./independent_practice_phase_0/) — independent Pandas practice

</details>

<a id="numpy"></a>
<details>
<summary><strong>NumPy</strong></summary>

[`phase_1.1_numpy/`](./phase_1.1_numpy/) contains notebooks covering NumPy arrays, attributes, indexing, slicing, operations, vectorization, axes, broadcasting, Boolean filtering, missing values, random numbers, reshaping, and practical analysis.

</details>

<a id="pandas"></a>
<details>
<summary><strong>Pandas</strong></summary>

[`phase_1.2_pandas/`](./phase_1.2_pandas/) contains notebooks covering Pandas Series and DataFrames, data types, transformation, filtering, sorting, missing and duplicate values, string operations, reshaping, combining datasets, date/time operations, file exports, data cleaning, and analysis.

</details>

<a id="sql"></a>
<details>
<summary><strong>SQL</strong></summary>

[`1.3-sql/`](./1.3-sql/) contains SQL notebooks, database fundamentals, tables and rows, warmups, reference notes, and the SQLite database.

</details>

## Data and Supporting Files

- [`phase_1.2_pandas/data/`](./phase_1.2_pandas/data/) contains CSV, Excel, JSON, SQL, text, and report files used by the Pandas notebooks.
- [`phase_1.2_pandas/data/raw/`](./phase_1.2_pandas/data/raw/) contains the raw Spine retail dataset copy.
- [`phase_1.2_pandas/data/processed/`](./phase_1.2_pandas/data/processed/) contains processed data, including `cleaned_orders.csv`.
- [`phase_1.2_pandas/data/README.md`](./phase_1.2_pandas/data/README.md) documents the Spine dataset structure and data-quality considerations.
- [`1.3-sql/data/spine.db`](./1.3-sql/data/spine.db) is the SQLite database used by the SQL workspace.
- [`1.3-sql/notebooks/`](./1.3-sql/notebooks/), [`1.3-sql/warmups/`](./1.3-sql/warmups/), and [`1.3-sql/notes/`](./1.3-sql/notes/) contain SQL lessons and practice material.
- [`requirements.txt`](./requirements.txt) lists the Python packages currently used in the workspace.
- [`.venv/`](./.venv/) contains the local Python virtual environment.

## Setup and Usage

The repository includes a local virtual environment, and Jupyter notebooks can also be run in a separately created environment.

Install the listed packages:

   ```bash
   pip install -r requirements.txt
   ```

Start Jupyter from the repository directory:

   ```bash
   jupyter notebook
   ```
