# Smarted Innovations Projects

Root repository for Smarted Innovations. Each project lives in its own GitHub repository and is included here as a git submodule.

## Major project

**[Sales Forecasting for a Retail Chain](https://github.com/deepak007679/sales-forecasting-retail-chain)** — `sales-forecasting-retail-chain`

End-to-end retail demand system: a SQL data warehouse, exploratory analysis, feature engineering, regression models (linear, ridge, random forest, and gradient boosting), and a FastAPI dashboard for store rankings and forecasts.

## Minor project

**[Student Performance SQL Tracker](https://github.com/deepak007679/student-performance-sql-tracker)** — `student-performance-sql-tracker`

Relational SQL analytics for student marks: joins across departments, subjects, exams, and scores, plus window functions for top performers, subject trends, and pass rates.

## Clone this root with both projects

```bash
git clone --recurse-submodules https://github.com/deepak007679/smarted-innovations-projects.git
```

If the root is already cloned:

```bash
git submodule update --init --recursive
```
