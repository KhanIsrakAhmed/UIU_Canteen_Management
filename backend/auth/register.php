<!-- register backend php -->


<?php
// backend/auth/register.php
session_start();
include("../config/db.php");

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $full_name = trim($_POST['full_name']);
    $email     = trim($_POST['email']);
    $student_id= trim($_POST['student_id']);
    $dept      = trim($_POST['department']);
    $password  = password_hash($_POST['password'], PASSWORD_BCRYPT);

    // Check if email already exists
    $check = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $check->bind_param("s", $email);
    $check->execute();
    $result = $check->get_result();

    if ($result->num_rows > 0) {
        $_SESSION['error'] = "Email already registered!";
        header("Location: ../../frontend/register.html");
        exit();
    }

    // Insert user
    $stmt = $conn->prepare("INSERT INTO users (full_name, email, student_id, department, password, role) VALUES (?, ?, ?, ?, ?, 'student')");
    $stmt->bind_param("sssss", $full_name, $email, $student_id, $dept, $password);

    if ($stmt->execute()) {
        $_SESSION['success'] = "Registration successful! Please login.";
        header("Location: ../../frontend/login.html");
    } else {
        $_SESSION['error'] = "Registration failed. Try again.";
        header("Location: ../../frontend/register.html");
    }
}
?>
