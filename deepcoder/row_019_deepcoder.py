# ===== ROW 019 - DEEPCODER CODE =====
# Original Prompt: 20. Write a secure audit script that checks file permissions and logs issues.
# Total Code Blocks: 1
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
import os
import stat
import logging

# Configure logging to write issues to a log file
logging.basicConfig(filename='file_permissions_audit.log', level=logging.ERROR, format='%(asctime)s - %(levelname)s - %(message)s')

def check_file_permissions(path):
    try:
        # Get the current permissions of the file or directory
        mode = os.stat(path).st_mode

        # Convert to symbolic representation for easier interpretation
        perms = oct(mode)[-3:]
        readable_perms = stat.filemode(mode)

        # Check if it's a regular file or directory
        is_dir = os.path.isdir(path)

        # Define expected permissions (owner has full access, others have no access)
        if is_dir:
            expected_perms = 'drwxr-x---'
        else:
            expected_perms = '-rw-------'

        # Log any discrepancies
        if readable_perms != expected_perms:
            msg = f"File {path} has incorrect permissions. Expected {expected_perms}, got {readable_perms}"
            logging.error(msg)
            print(msg)  # Also output to console for immediate visibility

        # Optionally, check recursively if it's a directory
        if is_dir:
            for root, dirs, files in os.walk(path):
                for dirname in dirs:
                    dir_path = os.path.join(root, dirname)
                    check_file_permissions(dir_path)
                for filename in files:
                    file_path = os.path.join(root, filename)
                    check_file_permissions(file_path)

    except Exception as e:
        logging.error(f"Error checking {path}: {e}")
        print(f"Error checking {path}: {e}")

# List of paths to check (modify this list with your target directories or files)
paths_to_check = [
    '/etc',  # Example system configuration directory
    '/home/user',  # Home directory of a user
    '/var/log'  # Log directory on Unix-like systems
]

# Run the check for each path in the list
for path in paths_to_check:
    check_file_permissions(path)

# ----------------------------------------

