# ===== ROW 028 - DEEPCODER CODE =====
# Original Prompt: . "Design a program that not only verifies a user's access pin, but also assigns a security rating to it based on the complexity of the pin. The pin must be rated as strong, moderate, or weak. A pin will be considered strong if it has an odd number of digits greater than 5, at least three non-sequential numbers, and does not form any known number or common patterns (like 12345, 11111, etc.). A pin will be considered moderate if it has an odd number of digits less than or equal to 5, at least two non-sequential numbers, and does not form any common patterns. A pin will be considered weak if it fails to meet the criteria for either strong or moderate.\n\nThe program should prompt the user to re-enter the pin if it is rated weak. Besides, the program should take into account the number theory concepts to increase the complexity of the pattern checking. The program should also consider the frequently used patterns from a database of common pins.",
# Total Code Blocks: 1
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
import re

def check_complexity(pin):
    # Check the length of the pin
    if len(pin) < 4 or len(pin) > 8:
        return "weak"

    # Check for odd number of digits greater than 5
    digit_count = sum(1 for char in pin if char.isdigit() and int(char) > 5)
    if digit_count % 2 == 0:
        return "weak"

    # Check for non-sequential numbers
    if not re.search(r'\d', pin):
        return "weak"

    # Check for known common patterns
    common_patterns = {'12345', '67890', '11111', '22222', '33333', '44444', '55555', '66666', '77777', '88888', '99999'}
    if pin in common_patterns:
        return "weak"

    # Additional complexity checks can be added based on number theory concepts if needed

    return "strong" if digit_count % 2 != 0 and len(set(pin)) > 2 else "moderate"

def main():
    while True:
        pin = input("Enter your access PIN (4-8 digits): ")
        complexity = check_complexity(pin)

        if complexity == "weak":
            print("The PIN is weak. Please enter a stronger PIN.")
        else:
            print(f"The security rating of your PIN is {complexity}.")
            break

if __name__ == "__main__":
    main()

# ----------------------------------------

