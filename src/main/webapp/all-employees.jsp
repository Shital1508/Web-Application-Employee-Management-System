<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Employees</title>

<style>
body{
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    margin:0;
    padding:0;
}

/* Navbar */
.navbar{
    background-color: #333;
    padding: 10px;
}

.navbar a{
    color: white;
    text-decoration: none;
    margin-right: 20px;
    font-size: 18px;
    font-weight: bold;
    transition: 0.3s;
}

.navbar a:hover{
    color: #ffcc00;
}

/* Container */
.container{
    width: 90%;
    margin: 30px auto;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

/* Heading */
h3{
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

/* Table */
table{
    width: 100%;
    border-collapse: collapse;
}

/* Table Header */
thead{
    background: #4CAF50;
    color: white;
}

th{
    padding: 12px;
}

/* Table Body */
td{
    padding: 10px;
    text-align: center;
}

/* Zebra Effect */
tbody tr:nth-child(even){
    background-color: #f2f2f2;
}

/* Hover Effect */
tbody tr:hover{
    background-color: #ddd;
}

/* Button (optional) */
.btn{
    display: block;
    margin: 15px auto;
    padding: 10px 20px;
    background: #4CAF50;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.btn:hover{
    background: #45a049;
}
</style>

</head>
<body>

<!-- Navigation Bar -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
</div>

<div class="container">

<h3>All Employees</h3>

<table>
<thead>
<tr>
<th>Id</th>
<th>Name</th>
<th>Dep</th>
<th>Salary</th>
<th>Gender</th>
<th>Address</th>
</tr>
</thead>

<tbody>
<c:forEach var="e" items="${employees}">
<tr>
<td>${e.id}</td>
<td>${e.name}</td>
<td>${e.dep}</td>
<td>${e.salary}</td>
<td>${e.gender}</td>
<td>${e.address}</td>
</tr>
</c:forEach>
</tbody>

</table>

</div>

</body>
</html>