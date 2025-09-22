
<!-- Login backend php -->
<?php
// backend/auth/login.php
session_start();
include("../config/db.php");

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $email    = trim($_POST['email']);
    $password = trim($_POST['password']);

    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows == 1) {
        $user = $result->fetch_assoc();

        if (password_verify($password, $user['password'])) {
            // Save session
            $_SESSION['user_id'] = $user['user_id'];
            $_SESSION['name']    = $user['full_name'];
            $_SESSION['role']    = $user['role'];

            // Redirect based on role
            if ($user['role'] == 'admin') {
                header("Location: ../../frontend/admin_dashboard.html");
            } elseif ($user['role'] == 'delivery') {
                header("Location: ../../frontend/delivery_dashboard.html");
            } else {
                header("Location: ../../frontend/home.html");
            }
            exit();
        } else {
            $_SESSION['error'] = "Invalid password!";
            header("Location: ../../frontend/login.html");
        }
    } else {
        $_SESSION['error'] = "No account found with this email!";
        header("Location: ../../frontend/login.html");
    }
}
?>
