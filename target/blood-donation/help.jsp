<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Help Center | Blood Donation System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ===== Background ===== */
        body::before {
            content: "";
            position: fixed;
            inset: 0;
            background: url("images/b3.jpeg") no-repeat center / cover;
            filter: blur(0px);
            opacity: 0.6;
            z-index: -1;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ===== Container ===== */
        .container {
            max-width: 900px;
            margin: 110px auto 40px;
            padding: 35px;
            background: rgba(255,255,255,0.95);
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h1 {
            color: #b30000;
            text-align: center;
            margin-bottom: 20px;
        }

        p {
            font-size: 16px;
            line-height: 1.6;
            color: #555;
        }

        /* ===== Help List ===== */
        ul {
            margin-top: 20px;
            padding-left: 0;
            list-style: none;
        }

        li {
            font-size: 15px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            color: #444;
        }

        li i {
            color: #b30000;
            margin-right: 10px;
            font-size: 18px;
        }

        /* ===== Back Link ===== */
        .back-link {
            text-align: center;
            margin-top: 25px;
        }

        .back-link a {
            color: #b30000;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link a:hover {
            text-decoration: underline;
        }


        /* ===== Responsive ===== */
        @media (max-width: 600px) {
            .container {
                margin: 90px 15px 30px;
                padding: 25px;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Help Center</h1>

    <p>
        If you need assistance using the <strong>Blood Donation System</strong>,
        please contact us through the options below. We are happy to help you.
    </p>

    <ul>
        <li><i class="fa fa-envelope"></i> Email: support@bloodsystem.com</li>
        <li><i class="fa fa-phone"></i> Phone: +91 1204507890</li>
        <li><i class="fa fa-location-dot"></i> Office: 123 Blood Donation Camp, Pimpari-Chinchwad, Pune, Maharashtra </li>
    </ul>

    <p>
        You can contact us for donor registration issues, finding blood donors,
        account support, or any system-related questions.
    </p>

    <div class="back-link">
        <a href="index.jsp">← Back to Home</a>
    </div>
</div>



</body>
</html>
