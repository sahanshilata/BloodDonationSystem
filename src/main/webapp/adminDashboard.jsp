<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,java.util.Set,java.util.HashSet,com.blooddonation.model.Donor,com.blooddonation.dao.DonorDAO,com.blooddonation.model.User"%>
<%@ page session="true" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if(currentUser == null || !"admin".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Donor> donorList = DonorDAO.getAllDonors();
    int totalDonors = donorList.size();

    // Count unique blood groups
    Set<String> bloodGroups = new HashSet<>();
    Set<String> cities = new HashSet<>();
    for(Donor d : donorList){
        bloodGroups.add(d.getBloodGroup());
        cities.add(d.getCity());
    }
    int totalBloodGroups = bloodGroups.size();
    int totalCities = cities.size();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Blood Donation System</title>

<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* ===== Background Image with Blur ===== */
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
    font-family: Arial, Helvetica, sans-serif;
    background-color: #f8f9fa;
}

.container {
    max-width: 1200px;
    margin-top: 40px;
    background-color: rgba(255,255,255,0.95);
    padding: 20px 30px;
    border-radius: 12px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
}

/* Header with Logout */
.dashboard-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
}

h2 {
    color: #b30000;
    font-weight: bold;
    margin: 0;
}

/* Dashboard summary cards */
.summary-cards {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    margin-bottom: 30px;
}

.card-summary {
    flex: 1;
    min-width: 200px;
    background-color: #ffe6e6;
    padding: 20px;
    border-left: 5px solid #b30000;
    border-radius: 8px;
    font-weight: bold;
    font-size: 16px;
    color: #333;
    text-align: center;
}

.card-summary span {
    display: block;
    font-size: 28px;
    margin-top: 8px;
    color: #b30000;
}

/* Table Styling */
table {
    background-color: #fff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

table th {
    background-color: #b30000 !important;
    color: #fff;
    text-align: center;
    font-weight: bold;
}

table td {
    vertical-align: middle;
    text-align: center;
}

table tr:nth-child(even) {
    background-color: #f9f9f9;
}

table tr:hover {
    background-color: #ffe6e6;
}

.btn-danger, .btn-primary {
    padding: 5px 10px;
    font-size: 14px;
}

.btn-danger:hover {
    background-color: #990000;
}

.btn-primary:hover {
    background-color: #800000;
    color: #fff;
}

/* Search box */
.search-box {
    margin-bottom: 20px;
    text-align: right;
}

.search-box input {
    padding: 7px 12px;
    width: 400px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

.fa-search {
    margin-left: -25px;
    color: #b30000;
}

/* Responsive table */
@media (max-width: 768px) {
    table {
        font-size: 14px;
    }

    h2 {
        font-size: 24px;
    }

    .btn-danger, .btn-primary {
        font-size: 12px;
        padding: 4px 8px;
    }

    .summary-cards {
        flex-direction: column;
    }
}

</style>
</head>
<body>
<div class="container">

    <div class="dashboard-header">
        <h2>Admin Dashboard</h2>
        <a href="AdminServlet?action=logout" class="btn btn-warning"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>

    <!-- ===== Dashboard Summary Cards ===== -->
    <div class="summary-cards">
        <div class="card-summary">Total Donors <span><%= totalDonors %></span></div>
        <div class="card-summary">Blood Groups <span><%= totalBloodGroups %></span></div>
        <div class="card-summary">Cities Covered <span><%= totalCities %></span></div>
    </div>

    <!-- Search 
    <div class="search-box">
        <input type="text" placeholder="Search by name, city or blood group...">
        <i class="fa fa-search"></i>
    </div> -->

    <!-- Donor Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-striped table-hover shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Blood Group</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>City</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
                if(donorList.isEmpty()){
            %>
                <tr>
                    <td colspan="7" class="text-center">No donors registered yet.</td>
                </tr>
            <%
                } else {
                    for(Donor d : donorList){
            %>
                <tr>
                    <td><%= d.getId() %></td>
                    <td><%= d.getName() %></td>
                    <td><%= d.getBloodGroup() %></td>
                    <td><%= d.getPhone() %></td>
                    <td><%= d.getEmail() %></td>
                    <td><%= d.getCity() %></td>
                    <td>
                        <a href="updateDonor.jsp?id=<%=d.getId()%>" class="btn btn-primary btn-sm"><i class="fa fa-edit"></i> Update</a>
                        <a href="DeleteDonorServlet?id=<%=d.getId()%>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this donor?');"><i class="fa fa-trash"></i> Delete</a>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>

    <div class="mt-4 text-center text-muted">
        <small>🩸 Blood Donation System Admin Panel. Always handle donor information responsibly.</small>
    </div>

</div>
</body>
</html>

