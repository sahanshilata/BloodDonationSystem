<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login | Blood Donation System</title>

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

        /* ===== Login Container ===== */
        .container {
            max-width: 400px;
            margin: 120px auto 40px;
            background: rgba(255,255,255,0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }

        .container h2 {
            color: #b30000;
            margin-bottom: 20px;
        }

        /* ===== Error Message ===== */
        .error {
            background: #ffe6e6;
            color: #b30000;
            padding: 10px;
            border-radius: 6px;
            margin-bottom: 15px;
            font-weight: bold;
        }

        /* ===== Form Inputs ===== */
        form input {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        form input:focus {
            outline: none;
            border-color: #b30000;
        }

        /* ===== Button ===== */
        form button {
            width: 100%;
            padding: 12px;
            background: #b30000;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        form button:hover {
            background: #800000;
        }

        /* ===== Back Link ===== */
        .back-link {
            margin-top: 15px;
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
        @media (max-width: 500px) {
            .container {
                margin: 90px 15px 30px;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Admin Login</h2>

    <% 
        String error = request.getParameter("error");
        if (error != null) { 
    %>
        <div class="error">Invalid email or password</div>
    <% } %>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Admin Email" required>
        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Login</button>
    </form>

    <div class="back-link">
        <a href="index.jsp">← Back to Home</a>
    </div>
</div>


</body>
</html>
