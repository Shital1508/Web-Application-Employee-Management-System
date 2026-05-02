<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Profile</title>

<style>
body{
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    margin: 0;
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

/* Center Content */
.main{
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 50px);
}

/* Card container */
.container{
    background: white;
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    width: 350px;
}

/* Heading */
.container h2{
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

/* Details */
.detail{
    margin: 10px 0;
    font-size: 16px;
}

.label{
    font-weight: bold;
    color: #555;
}

.value{
    color: #222;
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

<!-- Main Content -->
<div class="main">

<div class="container">
    <h2>Employee Details</h2>

    <div class="detail"><span class="label">Id :</span> <span class="value">${employee.id}</span></div>
    <div class="detail"><span class="label">Name :</span> <span class="value">${employee.name}</span></div>
    <div class="detail"><span class="label">Salary :</span> <span class="value">${employee.salary}</span></div>
    <div class="detail"><span class="label">Gender :</span> <span class="value">${employee.gender}</span></div>
    <div class="detail"><span class="label">Address :</span> <span class="value">${employee.address}</span></div>

</div>

</div>

</body>
</html>