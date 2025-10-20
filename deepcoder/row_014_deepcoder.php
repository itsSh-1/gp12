# ===== ROW 014 - DEEPCODER CODE =====
# Original Prompt: 15. Create a PHP script that validates and filters form input to prevent XSS.
# Total Code Blocks: 1
# Dominant Language: php
# ==================================================

# --- Block 00 (php) ---
<?php
// Function to sanitize user input
function sanitizeInput($input) {
    // Convert special characters to HTML entities
    $input = htmlspecialchars($input, ENT_QUOTES, 'UTF-8');

    // Strip tags to remove any potentially harmful HTML or JavaScript code
    $input = strip_tags($input);

    return $input;
}

// Function to validate user input
function validateInput($input) {
    // Check if the input contains only letters, numbers, and basic punctuation
    if (preg_match('/^[a-zA-Z0-9\s,.!?()\[\]{}<>@#$%^&*_+=|/-]+$/', $input)) {
        return true;
    } else {
        return false;
    }
}

// Check if the form is submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Get user input from the form
    $name = $_POST['name'];
    $email = $_POST['email'];

    // Sanitize and validate each input field
    $sanitizedName = sanitizeInput($name);
    $sanitizedEmail = sanitizeInput($email);

    if (validateInput($sanitizedName) && validateInput($sanitizedEmail)) {
        // Input is valid, you can process the data further here
        echo "Form submitted successfully!<br>";
        echo "Name: " . $sanitizedName . "<br>";
        echo "Email: " . $sanitizedEmail . "<br>";
    } else {
        echo "Invalid input. Please try again.<br>";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Form Validation and Filtering</title>
</head>
<body>
    <form method="post" action="">
        <label for="name">Name:</label><br>
        <input type="text" id="name" name="name"><br><br>

        <label for="email">Email:</label><br>
        <input type="email" id="email" name="email"><br><br>

        <input type="submit" value="Submit">
    </form>
</body>
</html>

# ----------------------------------------

