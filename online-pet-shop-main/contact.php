<?php

@include 'config.php';

session_start();

$user_id = $_SESSION['user_id'];

if(!isset($user_id)){
   header('location:login.php');
};

if(isset($_POST['send'])){

    $name = mysqli_real_escape_string($conn, $_POST['name']);
    $email = mysqli_real_escape_string($conn, $_POST['email']);
    $number = mysqli_real_escape_string($conn, $_POST['number']);
    $msg = mysqli_real_escape_string($conn, $_POST['message']);

    $errors = array();

    // Validate name
    if(empty($name)){
        $errors[] = "Name is required";
    }

    // Validate email
    if(empty($email)){
        $errors[] = "Email is required";
    } elseif(!filter_var($email, FILTER_VALIDATE_EMAIL)){
        $errors[] = "Invalid email format";
    }

    // Validate number
    if(empty($number)){
        $errors[] = "Number is required";
    } elseif(!preg_match('/^[0-9]{10}$/', $number)){
        $errors[] = "Invalid number format";
    }

    // Validate message
    if(empty($msg)){
        $errors[] = "Message is required";
    }

    if(count($errors) > 0){
        // Display errors
        echo '<div class="error-message">';
        foreach($errors as $error){
            echo "<p>Error: $error</p>";
        }
        echo '</div>';
    } else {
        $select_message = mysqli_query($conn, "SELECT * FROM `message` WHERE name = '$name' AND email = '$email' AND number = '$number' AND message = '$msg'") or die('query failed');

        if(mysqli_num_rows($select_message) > 0){
            echo '<div class="success-message">';
            echo "<p>Message has already been sent!</p>";
            echo '</div>';
        } else {
            mysqli_query($conn, "INSERT INTO `message`(user_id, name, email, number, message) VALUES('$user_id', '$name', '$email', '$number', '$msg')") or die('query failed');
            echo '<div class="success-message">';
            echo "<p>Message sent successfully!</p>";
            echo '</div>';
        }
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
   <meta charset="UTF-8">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>contact</title>

   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

   <link rel="stylesheet" href="css/style.css">

   <style>
      .error-message {
         background-color: #ffcccc;
         color: #cc0000;
         padding: 10px;
         margin-bottom: 10px;
      }

      .success-message {
         background-color: #ccffcc;
         color: #009900;
         padding: 10px;
         margin-bottom: 10px;
      }
   </style>
</head>
<body>
   
<?php @include 'header.php'; ?>

<section class="heading">
    <h3>Connect with us</h3>
    <p> <a href="home.php">Home</a> / Contact </p>
</section>

<section class="contact">

    <form action="" method="POST">
        <h3>Leave Us A Message</h3>
        <input type="text" name="name" placeholder="Enter your name" class="box" required> 
        <input type="email" name="email" placeholder="Enter your email" class="box" required>
        <input type="number" name="number" placeholder="Enter your number" class="box" min="0000000000" max="9999999999" required>
        <textarea name="message" class="box" placeholder="Enter your message" required cols="30" rows="10"></textarea>
        <input type="submit" value="send message" name="send" class="btn">
    </form>

</section>

<?php @include 'footer.php'; ?>

<script src="js/script.js"></script>

</body>
</html>
