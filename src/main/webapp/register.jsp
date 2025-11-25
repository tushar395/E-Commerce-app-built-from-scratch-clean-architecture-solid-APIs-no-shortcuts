<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap"
      rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #42275a, #734b6d);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
    }

    /* Main card animation */
    .register-card {
        width: 400px;
        background: #fff;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        animation: fadeInUp 0.7s ease;
    }

    @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    .register-card h2 {
        font-weight: 700;
        text-align: center;
        margin-bottom: 20px;
        background: linear-gradient(45deg, #642b73, #c6426e);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    label {
        font-weight: 500;
    }

    .btn-custom {
        width: 100%;
        padding: 10px;
        background: linear-gradient(45deg, #642b73, #c6426e);
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 600;
        transition: 0.25s;
    }

    .btn-custom:hover {
        letter-spacing: 1px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.2);
    }

    .bottom-text {
        margin-top: 10px;
        text-align: center;
        font-size: 14px;
    }

    .bottom-text a {
        color: #c6426e;
        text-decoration: none;
        font-weight: bold;
    }

    /* Floating particles animation */
    .circle {
        position: absolute;
        border-radius: 50%;
        background: rgba(255,255,255,0.15);
        animation: float 6s infinite ease-in-out;
    }

    @keyframes float {
        0%,100% { transform: translateY(0px); }
        50% { transform: translateY(-20px); }
    }

    .c1 { width: 80px; height: 80px; top: 10%; left: 15%; animation-delay: 0s;}
    .c2 { width: 50px; height: 50px; top: 70%; left: 80%; animation-delay: 1s;}
    .c3 { width: 100px; height: 100px; top: 40%; left: 60%; animation-delay: 2s;}
    .c4 { width: 60px; height: 60px; top: 85%; left: 20%; animation-delay: 3s;}

</style>

</head>

<body>

<!-- Floating background elements -->
<div class="circle c1"></div>
<div class="circle c2"></div>
<div class="circle c3"></div>
<div class="circle c4"></div>

<div class="register-card">

    <h2>Create Account</h2>

    <form action="register" method="post">

        <label>Name</label>
        <input type="text" name="name" class="form-control mb-3" required>

        <label>Email</label>
        <input type="email" name="email" class="form-control mb-3" required>

        <label>Password</label>
        <input type="password" name="password" class="form-control mb-3" required>

        <button class="btn-custom">Register</button>

        <p class="text-success text-center mt-3">
            <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
        </p>

    </form>

    <div class="bottom-text">
        Already have an account? <a href="login.jsp">Login</a>
    </div>

</div>

</body>
</html>
