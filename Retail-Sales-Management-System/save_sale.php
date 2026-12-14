<?php

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "supermarket_db";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $item_id = $_POST['item_id'];
    $quantity = $_POST['quantity'];
    $total_price = $_POST['total_price'];
    $sale_date = $_POST['sale_date'];

    $sql = "INSERT INTO sales (item_id, quantity_sold, total_price, sale_date) 
            VALUES ('$item_id', '$quantity', '$total_price', '$sale_date')";

    if ($conn->query($sql) === TRUE) {
        echo "<h2 style='color: green; font-family: Arial;'>New sale record added successfully to the database!</h2>";
        echo "<a href='sales_page.html'>Go Back to Sales Page</a>";
    } else {
        echo "Error: " . $sql . "<br>" . $conn->error;
    }
}

$conn->close();
?>
