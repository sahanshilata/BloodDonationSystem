<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Blood Donation System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ===== Background Image ===== */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url("images/b1.jpeg") no-repeat center center / cover;
            filter: blur(0px);
            opacity: 0.6;
            z-index: -1;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
        }

		/* ===== Sidebar ===== */
.sidebar {
    width: 220px;
    background-color: #9a1414;
    color: #fff;
    padding: 20px 15px;
    position: fixed;
    top: 0;
    left: 0;
    height: 100vh; /* Full height */
    overflow-y: auto;
    box-shadow: 2px 0 5px rgba(0,0,0,0.2);
    display: flex;
    flex-direction: column;
    align-items: center;
}

/* Sidebar logo image styling */
.sidebar-logo {
    text-align: center;
    margin-bottom: 25px;
    width: 100%;
}

.sidebar-logo img {
    width: 120px;           /* Adjust size as needed */
    height: auto;
    border-radius: 10px;    /* Rounded corners */
    border: 2px solid #fff; /* Optional white border for contrast */
    transition: transform 0.3s;
}

.sidebar-logo img:hover {
    transform: scale(1.1);  /* Slight zoom on hover */
}

/* Sidebar navigation */
.sidebar ul {
    list-style: none;
    padding: 0;
    width: 100%;
}

.sidebar ul li {
    margin: 15px 0;
}

.sidebar ul li a {
    color: #fff;
    text-decoration: none;
    display: flex;
    align-items: center;
    padding: 10px 12px;
    border-radius: 8px;
    transition: background 0.3s, transform 0.2s;
}

.sidebar ul li a i {
    margin-right: 10px;
    font-size: 16px;
}

.sidebar ul li a:hover {
    background-color: #800000;
    transform: translateX(5px); /* Slight slide effect on hover */
    box-shadow: 0 2px 8px rgba(0,0,0,0.2);
}
		

        /* ===== Top Navbar ===== */
        .top-navbar {
            position: fixed;
            top: 0.5cm; /* 2 cm below the top */
            left: 270px; /* start after sidebar */
            right: 0.5cm;
            height: 60px;
            background-color: rgba(179,0,0,0.95);
            display: flex;
            align-items: center;
            padding: 0 30px;
            z-index: 999;
            border-radius: 0 0 10px 10px;
        }

        .top-navbar .nav-left i {
            margin-right: 10px;
            color: #fff;
        }

        .top-navbar .brand-name {
            font-weight: bold;
            font-size: 20px;
            color: #fff;
        }

        .top-navbar .nav-right {
            margin-left: auto;
        }

        .top-navbar .nav-right a {
            color: #fff;
            text-decoration: none;
            margin-left: 25px;
            font-weight: bold;
            transition: color 0.3s;
        }

        .top-navbar .nav-right a i {
            margin-right: 5px;
        }

        .top-navbar .nav-right a:hover {
            color: #ffcccb;
        }

        /* ===== Main Content ===== */
        .main-content {
            margin-left: 220px; /* sidebar width */
            padding: 120px 30px 30px 30px; /* leave space for navbar above */
        }

        /* ===== Hero Section ===== */
        .hero-section {
            background-color: rgba(255,255,255,0.95);
            padding: 50px 30px;
            border-radius: 10px;
            margin-top: 1px;
            margin-left: 30px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 40px;
        }

        .hero-section h1 {
            color: #b30000;
            font-size: 48px;
            margin-bottom: 1px;
        }

        .hero-section p {
            font-size: 18px;
            margin-bottom: 25px;
        }

        .hero-actions .btn {
            display: inline-block;
            padding: 12px 22px;
            background: #b30000;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            margin: 1px;
            font-weight: bold;
            transition: background 0.3s ease;
        }

        .hero-actions .btn:hover {
            background: #800000;
        }

        /* ===== Info Cards ===== */
        .info-section {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .info-card {
            background: #ffffff;
            padding: 25px;
            flex: 1 1 250px;
            text-align: center;
            border-radius: 10px;
            margin-left: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .info-card i {
            color: #b30000;
            margin-bottom: 15px;
        }

        .info-card h3 {
            color: #b30000;
            margin-bottom: 10px;
        }

        .info-card p {
            font-size: 14px;
            color: #555;
        }

        /* ===== Footer ===== */
        .footer {
            background-color: #b30000;
            color: #fff;
            padding: 20px 0;
            text-align: center;
            margin-top: 40px;
            margin-left: 30px;
        }

        /* ===== Responsive ===== */
        @media (max-width: 768px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            .top-navbar {
                left: 0;
                top: 0.5cm;
                width: 100%;
                border-radius: 0;
            }

            .main-content {
                margin-left: 0;
                padding-top: 150px;
            }

            .info-section {
                flex-direction: column;
                align-items: center;
            }
        }

    </style>
</head>
<body>


<!-- ===== Sidebar ===== -->
<aside class="sidebar">
    <!-- Replace text with an image -->
    <div class="sidebar-logo" style="text-align:center; margin-bottom: 25px;">
        <img src="images/bi1.jpeg" alt="Blood Donation Logo" style="width: 120px; height: auto; border-radius: 10px;">
    </div>
    <ul>
        <li><a href="index.jsp"><i class="fa fa-home"></i> Home</a></li>
        <li><a href="register.jsp"><i class="fa fa-user-plus"></i> Register Donor</a></li>
        <li><a href="ViewDonorServlet"><i class="fa fa-users"></i> View Donors</a></li>
        <li><a href="login.jsp"><i class="fa fa-user-shield"></i> Admin Login</a></li>
    </ul>
</aside>



<!-- ===== Top Navbar ===== -->
<header class="top-navbar">
    <div class="nav-left">
        <i class="fa fa-droplet"></i>
        <span class="brand-name">Blood Donation System</span>
    </div>
    <nav class="nav-right">
        <a href="index.jsp"><i class="fa fa-home"></i> Home</a>
        <a href="about.jsp"><i class="fa fa-user-plus"></i> About</a>
        <a href="whyDonate.jsp"><i class="fa fa-users"></i> Why to donate?</a>
        <a href="help.jsp"><i class="fa fa-user-shield"></i> Help Center</a>
    </nav>
</header>


<!-- ===== Main Content ===== -->
<main class="main-content">

    <section class="hero-section">
        <h1>Blood Donation System</h1>
        <p>Donate blood, save lives. Your contribution can make a difference.</p>

        <div class="hero-actions">
            <a href="register.jsp" class="btn">Register as Donor</a>
            <a href="ViewDonorServlet" class="btn">View Donors</a>
        </div>
    </section>

    <section class="info-section">
        <div class="info-card">
            <i class="fa fa-heartbeat fa-3x"></i>
            <h3>Save Lives</h3>
            <p>One blood donation can save up to three lives.</p>
        </div>

        <div class="info-card">
            <i class="fa fa-hand-holding-medical fa-3x"></i>
            <h3>Easy Process</h3>
            <p>Register once and help patients in need.</p>
        </div>

        <div class="info-card">
            <i class="fa fa-users fa-3x"></i>
            <h3>Community Support</h3>
            <p>Be a part of a life-saving community.</p>
        </div>
    </section>

    <footer class="footer">
        <p>&copy; 2026 Blood Donation System | Java & Tomcat</p>
    </footer>

</main>

</body>
</html>
