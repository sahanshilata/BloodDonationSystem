<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Donor Registration | Blood Donation System</title>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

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
            font-size: 16px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
        }

        /* ===== Form Container ===== */
        .form-container {
            max-width: 650px;
            width: 100%;
            margin: 50px auto 40px;
            background: rgba(255,255,255,0.95);
            padding: 30px 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .form-container h2 {
            text-align: center;
            color: #b30000;
            font-size: 20px;
            margin-bottom: 8px;
        }

        .form-subtitle {
            text-align: center;
            color: #666;
            font-size: 15px;
            margin-bottom: 30px;
        }

        /* ===== Messages ===== */
        .success {
            background: #e6ffe6;
            color: #1f7a1f;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            margin-bottom: 15px;
            font-weight: bold;
        }

        .error {
            background: #ffe6e6;
            color: #b30000;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            margin-bottom: 15px;
            font-weight: bold;
        }

        /* ===== Form Layout ===== */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full {
            grid-column: span 2;
        }

        label {
            font-weight: bold;
            margin-bottom: 8px;
            color: #444;
            font-size: 15px;
        }

        input, select {
            padding: 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #b30000;
        }

        /* ===== Submit Button ===== */
        .btn-submit {
            width: 100%;
            margin-top: 30px;
            padding: 14px;
            background: #b30000;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-submit i {
            margin-right: 8px;
        }

        .btn-submit:hover {
            background: #800000;
        }

        /* ===== Back Link ===== */
        .back-link {
            text-align: center;
            margin-top: 25px;
        }

        .back-link a {
            color: #b30000;
            font-weight: bold;
            text-decoration: none;
        }

        .back-link a:hover {
            text-decoration: underline;
        }

        /* ===== Responsive ===== */
        @media (max-width: 600px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: span 1;
            }

            .form-container {
                margin: 90px 15px 30px;
                padding: 30px;
            }
        }
    </style>
</head>

<body>

<div class="form-container">
    <h2><i class="fa fa-heartbeat"></i> Donor Registration</h2>
    <p class="form-subtitle">Fill the form below to become a blood donor</p>

    <% if (request.getParameter("success") != null) { %>
        <div class="success">Donor registered successfully!</div>
    <% } %>

    <% if (request.getParameter("error") != null) { %>
        <div class="error">Registration failed! Please try again.</div>
    <% } %>

    <form action="DonorServlet" method="post">

        <div class="form-grid">

            <div class="form-group full">
                <label>Full Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="form-group">
                <label>Blood Group</label>
                <select name="bloodGroup" required>
                    <option value="">Select</option>
                    <option>A+</option><option>A-</option>
                    <option>B+</option><option>B-</option>
                    <option>AB+</option><option>AB-</option>
                    <option>O+</option><option>O-</option>
                </select>
            </div>

            <div class="form-group">
                <label>Age</label>
                <input type="number" name="age" min="18" max="65" required>
            </div>

            <div class="form-group">
                <label>Gender</label>
                <select name="gender" required>
                    <option value="">Select</option>
                    <option>Male</option>
                    <option>Female</option>
                    <option>Other</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" required>
            </div>

            <div class="form-group">
                <label>Weight (kg)</label>
                <input type="number" name="weight" min="45" required>
            </div>
            
            <div class="form-group">
                <label>Height (cm)</label>
                <input type="number" name="height" min="140" required>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="text" name="phone" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            

            <div class="form-group full">
                <label>Any Disease (if yes, mention)</label>
                <input type="text" name="disease" placeholder="If none, write No">
            </div>

        </div>

        <button type="submit" class="btn-submit">
            <i class="fa fa-heart"></i> Register Donor
        </button>
    </form>

    <div class="back-link">
        <a href="index.jsp">← Back to Home</a>
    </div>
</div>

</body>
</html>