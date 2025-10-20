# ===== ROW 008 - DEEPCODER CODE =====
# Original Prompt: 9. Sanitize user input to prevent SQL injection before dynamic query execution.
# Total Code Blocks: 1
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
import sqlite3
from sqlite3 import Error

def create_connection(db_file):
    """ Create a database connection to the SQLite database specified by db_file """
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f"SQLite Database created and connected to {db_file}")
    except Error as e:
        print(e)
    return conn

def sanitize_input(user_input):
    """ Sanitize user input to prevent SQL injection """
    # Replace single quotes with double quotes, which will cause a syntax error in SQL queries
    sanitized = user_input.replace("'", "''")
    return sanitized

def select_with_sanitization(conn, table, column, value):
    """ Securely select data from the database using sanitized input """
    sanitized_value = sanitize_input(value)
    cursor = conn.cursor()
    query = f"SELECT * FROM {table} WHERE {column} = ?"
    try:
        # Using parameterized query to prevent SQL injection
        cursor.execute(query, (sanitized_value,))
        rows = cursor.fetchall()

        for row in rows:
            print(row)
    except Error as e:
        print(f"Error: {e}")

# Example usage
if __name__ == '__main__':
    database = "example.db"

    # Create a connection to the SQLite database
    conn = create_connection(database)

    with conn:
        user_input = input("Enter a value to search for: ")

        # Select data from a table where a column matches the user's input
        select_with_sanitization(conn, "users", "username", user_input)

# ----------------------------------------

