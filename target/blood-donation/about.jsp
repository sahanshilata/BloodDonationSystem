<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>About - Blood Donation System</title>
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
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background-color: #f5f5f5;
}
       
        .container { max-width: 900px; margin: 100px auto; padding: 30px; background: #fff; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        h1 { color: #b30000; text-align: center; }
        p { font-size: 16px; line-height: 1.6; color: #555; }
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
        <h1>About Blood Donation System</h1>
        <p>This Blood Donation System is designed to help connect blood donors with patients in need. Our mission is to save lives by facilitating easy access to blood donation and maintaining a reliable donor database.</p>
        <p>Users can register as donors, view available donors, and contact them directly. Admins can manage donor data efficiently.</p>
        <div class="back-link">
	    <a href="index.jsp">← Back to Home</a>
		</div>
    </div>
    
    
</body>
</html>
