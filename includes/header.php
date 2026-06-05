<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo isset($page_title) ? $page_title : "Lunu Ambula Family Restaurant"; ?></title>
    
    <!-- Meta Descriptions for SEO -->
    <meta name="description" content="Lunu Ambula Family Restaurant offers authentic Sri Lankan, Chinese & Family Dining Experiences in Ranna. Enjoy our special Kottu, Fried Rice, and Seafood dishes.">
    <meta name="keywords" content="Restaurant in Ranna, Lunu Ambula, Family Restaurant, Kottu, Fried Rice, Seafood, Sri Lankan Food, Chinese Food">
    
    <!-- Google Fonts: Playfair Display for headers and Montserrat for body/UI -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,400;0,600;0,700;0,800;1,400&display=swap" rel="stylesheet">
    
    <!-- FontAwesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- AOS Library for Scroll Animations -->
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- Navigation Bar -->
<header id="header" class="header">
    <div class="nav-container">
        <a href="#home" class="logo">
            <img src="images/logo.jpg" alt="Lunu Ambula Logo" class="logo-img">
            <span class="logo-text">Lunu<span class="primary-color">Ambula</span></span>
        </a>
        
        <nav class="navbar" id="navbar">
            <ul class="nav-links">
                <li><a href="#home" class="nav-link active">Home</a></li>
                <li><a href="#about" class="nav-link">About Us</a></li>
                <li><a href="#specials" class="nav-link">Special Dishes</a></li>
                <li><a href="#menu" class="nav-link">Food Menu</a></li>
                <li><a href="#gallery" class="nav-link">Gallery</a></li>
                <li><a href="#contact" class="nav-link">Contact</a></li>
            </ul>
        </nav>
        
        <div class="nav-buttons">
            <a href="tel:0712403247" class="btn btn-outline"><i class="fa-solid fa-phone"></i> Call Now</a>
            <div class="mobile-menu-btn" id="mobile-menu-btn">
                <i class="fa-solid fa-bars"></i>
            </div>
        </div>
    </div>
</header>