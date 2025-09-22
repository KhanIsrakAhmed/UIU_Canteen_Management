<?php
// backend/auth/logout.php
session_start();
session_unset();
session_destroy();
header("Location: ../../frontend/index.html");
exit();
?>
<?php
session_start();
session_destroy();
header("Location: ../../frontend/login.html");
exit();
?>
