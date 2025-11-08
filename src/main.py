"""
Filename: main.py
Title: M4_Act_1
Description: Union-based SQL Injection
Author: Colorado Online
Student Name: [Enter your full name here]
"""

import mysql.connector
from configparser import ConfigParser
from getpass import getpass

# Read database configuration from db.ini
parser = ConfigParser()
parser.read('db.ini')

db_config = {
    'host': parser.get('mysql', 'host'),
    'user': parser.get('mysql', 'user'),
    'password': parser.get('mysql', 'password'),
    'database': parser.get('mysql', 'database'),
    'port': parser.getint('mysql', 'port', fallback=3306)
}

# Connect to the MySQL database using the configuration
conn = mysql.connector.connect(**db_config)
print("✅ Successfully connected to the database.")

# Prompt user for a product category
category = input("Enter a product category: ")

# SQL injection vulnerable code
cursor = conn.cursor()
sql = f"SELECT id, name, category FROM products WHERE category = '{category}'"
print(sql)
cursor.execute(sql)

# Fetch and display results
results = cursor.fetchall()
if results:
    print("\nProducts in category '{}':".format(category))
    for row in results:
        print(f"ID: {row[0]}, Name: {row[1]}, Category: {row[2]}")
else:
    print(f"\nNo products found in category '{category}'.")

# close connection
conn.close()