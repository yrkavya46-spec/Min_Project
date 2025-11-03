<?php

@include 'config.php';

session_start();

$user_id = $_SESSION['user_id'];

if(!isset($user_id)){
   header('location:login.php');
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
   <meta charset="UTF-8">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>about</title>

   <!-- font awesome cdn link  -->
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

   <!-- custom admin css file link  -->
   <link rel="stylesheet" href="css/style.css">

</head>
<body>
   
<?php @include 'header.php'; ?>

<section class="heading">
    <h3>Company Background</h3>
    <p> <a href="home.php">Home</a> / About </p>
</section>

<section class="about">

    <div class="flex">

        <div class="image">
            <img src="./images/ab1.jpg" alt="">
        </div>

        <div class="content">
            <h3>why us?</h3>
            <p>The well-being, health, and happiness of each and every priceless pets, their service are their top priorities, so choosing Pawsitivity Pet Shop ensures a happy and uplifting experience for you and your pet partner.</p>
            <a href="shop.php" class="btn">shop now</a>
        </div>

    </div>

    <div class="flex">

        <div class="content">
            <h3>what we provide?</h3>
            <p>At Pawsitivity Pet Shop, we provide a wide range of high-quality pets, pet supplies, nutritious food, and personalized care to ensure your furry companions are happy, healthy, and loved.</p>
            <a href="contact.php" class="btn">contact us</a>
        </div>

        <div class="image">
            <img src="./images/ab2.jpg" alt="">
        </div>

    </div>

    <div class="flex">

        <div class="image">
            <img src="./images/ab3.jpg" alt="">
        </div>

        <div class="content">
            <h3>who we are?</h3>
            <p>We are the members of Pawsitivity, passionate about providing a warm and welcoming environment where pet owners can find everything they need to ensure their furry companions' happiness and well-being.</p>
        </div>

    </div>

</section>

<?php @include 'footer.php'; ?>

<script src="js/script.js"></script>

</body>
</html>