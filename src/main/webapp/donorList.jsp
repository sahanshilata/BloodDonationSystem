<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.blooddonation.model.Donor" %>
<%@ page import="com.blooddonation.model.User" %>

<!DOCTYPE html>
<html>
<head>
<title>Donor List | Blood Donation System</title>

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
/* ===== Background ===== */
body::before{
    content:"";
    position:fixed;
    inset:0;
    background:url("images/b3.jpeg") no-repeat center / cover;
    filter: blur(4px);
    opacity:0.6;
    z-index:-1;
}

body{
    margin:0;
    font-family:Arial, Helvetica, sans-serif;
}

/* ===== Main Card ===== */
.container{
    max-width:1200px;
    margin:50px auto 40px;
    background:rgba(255,255,255,0.96);
    padding:40px;
    border-radius:12px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.page-title{
    text-align:center;
    color:#b30000;
    margin-bottom:5px;
    font-size:32px;
}

.page-subtitle{
    text-align:center;
    color:#555;
    margin-bottom:25px;
    font-size:16px;
}

/* ===== Summary ===== */
.summary-box{
    background:#fff3f3;
    padding:20px;
    border-left:5px solid #b30000;
    margin-bottom:25px;
    font-size:16px;
    font-weight:bold;
}

/* ===== Search ===== */
.search-box{
    position:relative;
    margin-bottom:25px;
}

.search-box input{
    width:95%;
    padding:12px 40px 12px 15px;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:14px;
}

.search-box i{
    position:absolute;
    right:15px;
    top:50%;
    transform:translateY(-50%);
    color:#999;
}

/* ===== Table ===== */
table{
    width:100%;
    border-collapse:collapse;
    font-size:15px;
}

th{
    background:#b30000;
    color:#fff;
    padding:14px;
    text-align:left;
}

td{
    padding:14px;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f9f9f9;
}

.no-data{
    text-align:center;
    color:#888;
}

/* ===== Blood Badge ===== */
.blood-badge{
    background:#b30000;
    color:#fff;
    padding:5px 12px;
    border-radius:20px;
    font-size:14px;
    font-weight:bold;
}

/* ===== Info ===== */
.info-box{
    margin-top:25px;
    background:#f7f7f7;
    padding:15px;
    border-radius:8px;
    font-size:14px;
}

/* ===== Back to Home Link ===== */
.back-link{
    text-align:center;
    margin-top:25px;
}

.back-link a{
    color:#b30000;
    font-weight:bold;
    font-size:16px;
    text-decoration:none;
}

.back-link a:hover{
    text-decoration:underline;
}
/* ===== Blood Donation Theme Pagination ===== */
.pagination .page-link {
    color: #b30000;                 /* text color */
    border: 1px solid #b30000;      /* border color */
}

.pagination .page-link:hover {
    background-color: #b30000;
    color: #fff;
}

.pagination .page-item.active .page-link {
    background-color: #b30000;
    border-color: #b30000;
    color: #fff;
}

.pagination .page-item.disabled .page-link {
    color: #999;
    border-color: #ddd;
    background-color: #f8f9fa;
    cursor: not-allowed;
}


</style>
</head>

<body>

<%
    List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
	int totalDonors = (int) request.getAttribute("totalDonors"); // ✅ FIXED		
%>

<div class="container">

    <h2 class="page-title">🩸 Available Blood Donors</h2>
    <p class="page-subtitle">Registered donors ready to save lives</p>

    <div class="summary-box">
        Total Donors: <%= totalDonors %>
    </div>

    <div class="search-box">
    <form method="get" action="ViewDonorServlet" class="d-flex">
        <input type="text" name="search"
               value="<%= request.getAttribute("search") != null ? request.getAttribute("search") : "" %>"
               class="form-control"
               placeholder="Search by name, city or blood group...">
        <button type="submit" class="btn btn-danger ms-2">Search</button>
    </form>
	</div>
    

    <table id="donorTable">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Blood Group</th>
            <th>Phone</th>
            <th>Email</th>
            <th>City</th>
        </tr>

        <%
        if(donorList != null && !donorList.isEmpty()){
            for(Donor donor : donorList){
        %>
        <tr>
            <td><%= donor.getId() %></td>
            <td><%= donor.getName() %></td>
            <td>
                <span class="blood-badge"><%= donor.getBloodGroup() %></span>
            </td>
            <td><%= donor.getPhone() %></td>
            <td><%= donor.getEmail() %></td>
            <td><%= donor.getCity() %></td>
        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="6" class="no-data">No donors found</td>
        </tr>
        <% } %>
    </table>
	
	<%
    int currentPage = (int) request.getAttribute("currentPage");
    int totalPages  = (int) request.getAttribute("totalPages");
    String search = request.getAttribute("search") != null ? (String) request.getAttribute("search") : "";
	%>
	
	<nav aria-label="Page navigation example">
	  <ul class="pagination justify-content-center mt-4">
	
	    <!-- Previous -->
	    <li class="page-item <%= (currentPage == 1) ? "disabled" : "" %>">
	      <a class="page-link"
	         href="ViewDonorServlet?page=<%= currentPage - 1 %>&search=<%= search %>">
	         Prev
	      </a>
	    </li>
	
	    <!-- Page Numbers -->
	    <%
	    for(int i = 1; i <= totalPages; i++){
	    %>
	      <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
	        <a class="page-link" href="ViewDonorServlet?page=<%= i %>&search=<%= search %>">
	            <%= i %>
	        </a>
	      </li>
	    <%
	    }
	    %>
	
	    <!-- Next -->
	    <li class="page-item <%= (currentPage == totalPages) ? "disabled" : "" %>">
	      <a class="page-link"
	         href="ViewDonorServlet?page=<%= currentPage + 1 %>&search=<%= search %>">
	         Next
	      </a>
	    </li>
	
	  </ul>
	</nav>
	
	
 	<div class="info-box">
        🩸 <strong>Note:</strong> All donors are voluntarily registered.
        Please contact responsibly and respect privacy.
    </div>
    
     <div class="back-link">
	    <a href="index.jsp">← Back to Home</a>
	</div>
	


</body>
</html>
