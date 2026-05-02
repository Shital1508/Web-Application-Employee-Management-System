<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<style>
body{
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
    margin: 0;
}

/* Navbar */
.navbar{
    background-color: #222;
    padding: 12px 20px;
}

.navbar a{
    color: white;
    text-decoration: none;
    margin-right: 25px;
    font-size: 18px;
    font-weight: 500;
    transition: 0.3s;
}

.navbar a:hover{
    color: #00e6e6;
}

/* Center Layout */
.main{
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: calc(100vh - 60px);
    padding: 20px;
}

/* Card */
.login-box{
    background-color: white;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.3);
    width: 340px;
    animation: fadeIn 0.6s ease-in-out;
}

/* Animation */
@keyframes fadeIn{
    from{
        opacity: 0;
        transform: translateY(20px);
    }
    to{
        opacity: 1;
        transform: translateY(0);
    }
}

h2{
    text-align: center;
    margin-bottom: 15px;
    color: #333;
}

.msg{
    text-align: center;
    color: red;
    font-weight: bold;
    margin-bottom: 10px;
}

/* Register Link */
.register-link{
    display: block;
    text-align: center;
    margin-bottom: 15px;
    color: #4e73df;
    text-decoration: none;
    font-size: 14px;
}

.register-link:hover{
    text-decoration: underline;
}

label{
    font-weight: 600;
    color: #444;
}

input{
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
    transition: 0.3s;
}

input:focus{
    border-color: #667eea;
    outline: none;
    box-shadow: 0 0 5px rgba(102,126,234,0.5);
}

/* Button */
input[type="submit"]{
    background: linear-gradient(to right, #667eea, #5a67d8);
    color: white;
    border: none;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

input[type="submit"]:hover{
    background: linear-gradient(to right, #5a67d8, #434190);
    transform: scale(1.03);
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

<div class="login-box">

<a href="register.jsp" class="register-link">New Employee? Please register first</a>

<div class="msg">${msg}</div>

<h2>Login</h2>

<form action="do-login" method="post">

<label>ID:</label>
<input type="number" required name="id">

<label>Name:</label>
<input type="text" required name="name">

<input type="submit" value="Login">

</form>

</div>

</div>

</body>
</html>