<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Login - MyShop</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap"
      rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f0f2f5;
        height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    /* Smooth fade animation */
    .login-container {
        width: 380px;
        margin-top: 90px;
        padding: 35px;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        animation: fadeIn 0.6s ease forwards;
        opacity: 0;
    }

    @keyframes fadeIn {
        from { opacity:0; transform: translateY(20px); }
        to   { opacity:1; transform: translateY(0); }
    }

    .login-title {
        font-size: 26px;
        font-weight: 700;
        color: #222;
        text-align: center;
        margin-bottom: 20px;
    }

    label {
        font-weight: 500;
    }

    .btn-login {
        width: 100%;
        padding: 10px;
        background: #222;
        color: white;
        border: none;
        border-radius: 6px;
        font-weight: 600;
        transition: 0.25s;
    }

    .btn-login:hover {
        background: #444;
        letter-spacing: 1px;
    }

    .bottom-text {
        font-size: 14px;
        margin-top: 12px;
        text-align: center;
    }
    .bottom-text a {
        color: #222;
        font-weight: bold;
        text-decoration: none;
    }
</style>
</head>

<body>

<!-- NAVBAR -->
<%@ include file="include/navbar.jsp" %>

<!-- LOGIN CARD -->
<div class="login-container">

    <h2 class="login-title">Login</h2>

    <form action="user-login" method="post">

        <!-- ROLE SELECTOR -->
        <label>Select Login Type</label><br>
        <input type="radio" name="role" value="user" required> User &nbsp;&nbsp;
        <input type="radio" name="role" value="admin"> Admin
        <br><br>

        <label>Email</label>
        <input type="email" name="login-email" class="form-control mb-3" required>

        <label>Password</label>
        <input type="password" name="login-password" class="form-control mb-3" required>

        <button class="btn-login">Login</button>

        <div class="bottom-text">
            Don’t have an account?
            <a href="register.jsp">Register</a>
        </div>
    </form>

</div>

</body>
</html>
