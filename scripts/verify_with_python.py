#!/usr/bin/env python3
"""
Python-based Azure SQL verification script for macOS
"""

import pyodbc
import os
import sys
import re
from pathlib import Path
import getpass

class AzureSQLVerifier:
    def __init__(self, server, database, username, password):
        self.connection_string = (
            f"Driver={{ODBC Driver 18 for SQL Server}};"
            f"Server={server};"
            f"Database={database};"
            f"Uid={username};"
            f"Pwd={password};"
            f"Encrypt=yes;"
            f"TrustServerCertificate=no;"
            f"Connection Timeout=30;"
        )
        self.conn = None
        
    def connect(self):
        """Establish database connection"""
        try:
            self.conn = pyodbc.connect(self.connection_string)
            print("✓ Database connection successful")
            return True
        except Exception as e:
            print(f"✗ Database connection failed: {e}")
            return False
            
    def execute_sql_file(self, file_path):
        """Execute SQL from file, splitting on lines containing only GO"""
        try:
            with open(file_path, 'r', encoding='utf-8') as f:
                sql_content = f.read()

            # Split by lines containing only GO (case-insensitive, optional whitespace)
            statements = re.split(r'^\s*GO\s*$', sql_content, flags=re.MULTILINE | re.IGNORECASE)
            with self.conn.cursor() as cursor:
                for statement in statements:
                    if statement.strip():
                        try:
                            cursor.execute(statement)
                        except Exception as stmt_err:
                            print(f"✗ Failed statement: {statement.strip().splitlines()[0][:80]}...\n  Error: {stmt_err}")
                            raise
            self.conn.commit()
            print(f"✓ Executed {file_path} successfully")
            return True
        except Exception as e:
            print(f"✗ Failed to execute {file_path}: {e}")
            return False
            
    def execute_query(self, query):
        """Execute a query and return results"""
        try:
            with self.conn.cursor() as cursor:
                cursor.execute(query)
                results = cursor.fetchall()
            return results
        except Exception as e:
            print(f"✗ Query failed: {e}")
            return None
            
    def close(self):
        """Close connection"""
        if self.conn:
            self.conn.close()

def main():
    # Get connection details from environment or arguments
    server = os.getenv('SERVER_NAME') or input("Enter server name: ")
    database = os.getenv('DATABASE_NAME') or input("Enter database name: ")
    username = os.getenv('USERNAME') or input("Enter username: ")
    password = os.getenv('PASSWORD') or getpass.getpass("Enter password: ")
    sql_path = os.getenv('SQL_FILES_PATH', './sql')

    verifier = AzureSQLVerifier(server, database, username, password)

    if not verifier.connect():
        sys.exit(1)

    try:
        # Create tables
        if not verifier.execute_sql_file(os.path.join(sql_path, 'create_tables.sql')):
            sys.exit(1)
        print("✓ Tables created successfully")

        # Insert data
        if not verifier.execute_sql_file(os.path.join(sql_path, 'insert_sample_data.sql')):
            sys.exit(1)
        print("✓ Sample data inserted successfully")

        # Verify data
        print("\n=== Data Verification ===")
        tables = verifier.execute_query("""
            SELECT name FROM sys.tables 
            WHERE name LIKE 'staging_%' 
            ORDER BY name
        """)

        if tables:
            print("Staging tables found:")
            for table in tables:
                print(f"  - {table[0]}")

                # Count records
                count = verifier.execute_query(f"SELECT COUNT(*) FROM {table[0]}")
                if count:
                    print(f"    Records: {count[0][0]}")

        print("\n✓ All operations completed successfully!")

    finally:
        verifier.close()

if __name__ == "__main__":
    main()