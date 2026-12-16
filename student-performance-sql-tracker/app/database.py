"""
====================================================================
PROJECT: Student Performance SQL Tracker
MODULE: app/database.py
PURPOSE: Manages SQLite 3 connection lifecycle, schema initialization,
         and secure parameterized query execution.
AUTHOR: Deepak R
====================================================================
"""

import os
import sqlite3
from typing import List, Tuple, Any

# Resolve absolute paths to data and sql directories dynamically
DB_PATH = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "students_performance.db")
SQL_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "sql")

def get_connection(db_path: str = DB_PATH) -> sqlite3.Connection:
    """
    Establishes and returns a thread-safe connection to the SQLite database.
    Configures row_factory to sqlite3.Row for dictionary-like column access
    (e.g., row['student_name'] instead of numerical index tuple).
    """
    os.makedirs(os.path.dirname(db_path), exist_ok=True)
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row
    return conn

def init_database(db_path: str = DB_PATH):
    """
    Initializes the relational database schema and loads benchmark seed records.
    Executes sql/01_schema.sql (DDL) followed by sql/02_seed_data.sql (DML).
    """
    schema_path = os.path.join(SQL_DIR, "01_schema.sql")
    seed_path = os.path.join(SQL_DIR, "02_seed_data.sql")

    with get_connection(db_path) as conn:
        with open(schema_path, "r", encoding="utf-8") as f:
            conn.executescript(f.read())
        with open(seed_path, "r", encoding="utf-8") as f:
            conn.executescript(f.read())
        conn.commit()
    print("Database initialized and seeded successfully.")

def execute_query(query: str, params: Tuple[Any, ...] = (), db_path: str = DB_PATH) -> List[sqlite3.Row]:
    """
    Executes a parameterized SQL query safely against the SQLite database,
    protecting against SQL injection vulnerabilities and returning fetched rows.
    """
    with get_connection(db_path) as conn:
        cursor = conn.cursor()
        cursor.execute(query, params)
        return cursor.fetchall()
