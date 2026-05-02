<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
}

/* Navbar */
.navbar{
    background-color: #333;
    padding: 10px;
    text-align: left; /* LEFT SIDE */
}

.navbar a{
    color: white;
    text-decoration: none;
    margin-right: 20px; /* spacing between links */
    font-size: 18px;
    font-weight: bold;
    transition: 0.3s;
}

.navbar a:hover{
    background-color: #575757;
    padding: 8px 12px;
    border-radius: 5px;
}

/* Header */
.header{
    background-color: orange;
    color: white;
    font-size: 40px;
    text-align: center;
    padding: 20px;
    font-weight: bold;
}

/* Card Container */
.container{
    width: 400px;
    margin: 80px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
    text-align: center;
}

/* Buttons */
.btn{
    display: block;
    width: 100%;
    margin: 15px 0;
    padding: 12px;
    font-size: 20px;
    text-decoration: none;
    color: white;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
}

/* Different Colors */
.login{
    background-color: #4CAF50;
}
.login:hover{
    background-color: #45a049;
}

.register{
    background-color: #2196F3;
}
.register:hover{
    background-color: #0b7dda;
}

.view{
    background-color: #ff5722;
}
.view:hover{
    background-color: #e64a19;
}
</style>

</head>
<body>

<!-- Navigation Bar (LEFT SIDE) -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
</div>

<!-- Header -->
<div class="header">
    Employee Management System
</div>

<!-- Main Container -->
<div class="container">

    <a href="login.jsp" class="btn login">Login Here</a>

    <a href="register.jsp" class="btn register">Register Here</a>

    <a href="all-employees" class="btn view">Get All Employees</a>

</div>

</body>
</html>