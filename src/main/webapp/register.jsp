<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Registration</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #4e73df, #1cc88a);
            margin: 0;
        }

        /* Navbar */
        .navbar {
            background-color: #222;
            padding: 12px 20px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-right: 25px;
            font-size: 18px;
            font-weight: 500;
            transition: 0.3s;
        }

        .navbar a:hover {
            color: #00e6e6;
        }

        /* Center layout */
        .main {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 60px);
            padding: 20px;
        }

        /* Card */
        .container {
            background-color: white;
            padding: 35px;
            border-radius: 15px;
            width: 420px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            animation: fadeIn 0.6s ease-in-out;
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h2 {
            text-align: center;
            margin-bottom: 10px;
            color: #333;
        }

        .msg {
            text-align: center;
            color: green;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .login-link {
            display: block;
            text-align: center;
            margin-bottom: 20px;
            color: #4e73df;
            text-decoration: none;
            font-size: 14px;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        label {
            font-weight: 600;
            color: #444;
        }

        input, select, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: 0.3s;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #4e73df;
            outline: none;
            box-shadow: 0 0 5px rgba(78,115,223,0.5);
        }

        .gender {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .gender input {
            margin-right: 5px;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(to right, #4e73df, #224abe);
            color: white;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }

        button:hover {
            background: linear-gradient(to right, #224abe, #1cc88a);
            transform: scale(1.03);
        }
    </style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
</div>

<!-- Main Content -->
<div class="main">

<div class="container">

    <div class="msg">${msg}</div>

    <a href="login.jsp" class="login-link">Already have an account? Login</a>

    <h2>Employee Registration</h2>

    <form action="do-registration" method="post">

        <label>Employee ID</label>
        <input type="text" name="id" required>

        <label>Employee Name</label>
        <input type="text" name="name" required>

        <label>Department</label>
        <select name="dep" required>
            <option value="">Select Department</option>
            <option>HR</option>
            <option>IT</option>
            <option>Finance</option>
            <option>Marketing</option>
        </select>

        <label>Salary</label>
        <input type="number" name="salary" required>

        <label>Gender</label>
        <div class="gender">
            <label><input type="radio" name="gender" value="Male" required> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
            <label><input type="radio" name="gender" value="Other"> Other</label>
        </div>

        <label>Address</label>
        <textarea name="address" rows="3" required></textarea>

        <button type="submit">Register</button>

    </form>
</div>

</div>

</body>
</html>