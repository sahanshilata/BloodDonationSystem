<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Why Donate - Blood Donation System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ===== Common Background Image ===== */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url("images/b3.jpeg") no-repeat center center / cover;
            filter: blur(0px);
            opacity: 0.6;
            z-index: -1;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f5f5f5;
        }

        .container {
            max-width: 900px;
            margin: 120px auto;
            padding: 30px;
            background: rgba(255,255,255,0.95);
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            position: relative;
            z-index: 1;
        }

        h1 {
            color: #b30000;
            text-align: center;
            margin-bottom: 20px;
        }

        p {
            font-size: 16px;
            line-height: 1.7;
            color: #555;
        }
        .back-link {
    text-align: center;
    margin-top: 25px;
}

.back-link a {
    color: #b30000;
    text-decoration: none;
    font-weight: bold;
    font-size: 16px;
}

.back-link a:hover {
    text-decoration: underline;
}
        
    </style>
</head>

<body>

<div class="container">
    <h1>Why Donate Blood?</h1>

    <p>
        Donating blood is a simple, safe, and life-saving act. One donation can save up to three lives.
        Blood is essential for surgeries, emergencies, cancer treatment, and many medical conditions.
    </p>

    <p>
        By donating blood, you help accident victims, patients undergoing surgery, and those suffering
        from serious illnesses. It is a noble act that strengthens the community and brings hope to many.
    </p>

    <p>
        🩸 <strong>Your one step can become someone’s second chance at life.</strong>
    </p>
    <div class="back-link">
    <a href="index.jsp">← Back to Home</a>
</div>
</div>

</body>
</html>
