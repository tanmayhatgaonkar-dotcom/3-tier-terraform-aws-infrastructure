<?php

require_once __DIR__ . '/db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name = trim($_POST["name"] ?? "");
    $email = trim($_POST["email"] ?? "");

    if ($name === "" || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        die("Please enter a valid name and email.");
    }

    try {
        $stmt = $pdo->prepare(
            "INSERT INTO registrations (name, email)
             VALUES (:name, :email)"
        );

        $stmt->execute([
            ':name' => $name,
            ':email' => $email
        ]);

        echo "<h1>Registration Successful!</h1>";
        echo "<p>Welcome, " . htmlspecialchars($name) . "</p>";
        echo "<p>Email: " . htmlspecialchars($email) . "</p>";

    } catch (PDOException $e) {
        error_log("Registration failed: " . $e->getMessage());
        http_response_code(500);
        echo "Registration failed. Please try again.";
    }

} else {
    echo "Invalid request";
}

?>