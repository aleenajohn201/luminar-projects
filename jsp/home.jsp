<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Flora Shop - Admin Login</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', sans-serif;
    background: #FFFBEA;
    min-height: 100vh;
    color: #4A4030;
}

/* Navbar */
.navbar {
    background: #FFFFFF;
    padding: 16px 50px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 8px rgba(120, 95, 30, 0.08);
}

.logo {
    font-size: 21px;
    font-weight: 600;
    color: #B58B20;
    letter-spacing: 0.5px;
}

.navbar a {
    text-decoration: none;
    color: #A67C16;
    font-size: 14px;
    font-weight: 500;
}

/* Hero Section */
.hero {
    min-height: 85vh;
    display: flex;
    justify-content: center;
    align-items: center;
    text-align: center;
    padding: 25px;
}

/* Main Content */
.content {
    background: #FFFFFF;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 6px 20px rgba(120, 95, 30, 0.08);
    max-width: 420px;
    width: 100%;
    border: 1px solid #F5EBCB;
}

/* Heading */
h1 {
    font-size: 27px;
    font-weight: 600;
    color: #A67C16;
    margin-bottom: 10px;
}

.subtitle {
    font-size: 14px;
    color: #766B57;
    line-height: 1.6;
    margin-bottom: 25px;
}

/* Login Form */
.login-form {
    text-align: left;
}

label {
    display: block;
    font-size: 13px;
    font-weight: 500;
    color: #78643A;
    margin-bottom: 7px;
}

input {
    width: 100%;
    padding: 11px 12px;
    margin-bottom: 18px;
    border: 1px solid #E8DDBB;
    border-radius: 7px;
    background: #FFFDF5;
    font-size: 14px;
    outline: none;
}

input:focus {
    border-color: #D9B548;
    box-shadow: 0 0 5px rgba(217, 181, 72, 0.2);
}

/* Login Button */
.login-btn {
    width: 100%;
    padding: 12px;
    border-radius: 25px;
    border: 1px solid #D9B548;
    background: #D9B548;
    color: #FFFFFF;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: 0.3s ease;
}

.login-btn:hover {
    background: #BE982D;
    border-color: #BE982D;
    transform: translateY(-2px);
}

/* Error Message */
.error {
    color: #C0392B;
    font-size: 13px;
    text-align: center;
    margin-bottom: 15px;
}

/* Footer */
.footer {
    text-align: center;
    padding: 15px;
    font-size: 12px;
    color: #A67C16;
}

/* Responsive */
@media (max-width: 600px) {
    .navbar {
        padding: 15px 20px;
    }

    .content {
        padding: 25px 20px;
    }

    h1 {
        font-size: 23px;
    }
}
</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">

    <div class="logo">
        🌻 Flora Shop
    </div>

    

</div>


<div class="hero">

    <div class="content">

        <h1>Welcome to Flora Shop</h1>

        <p class="subtitle">
            Making flower shop management simple and beautiful.
            <br>
            Please login to continue.
        </p>

        <% if (request.getAttribute("error") != null) { %>

            <div class="error">
                <%= request.getAttribute("error") %>
            </div>

        <% } %>

        <form class="login-form"
              action="${pageContext.request.contextPath}/admin/login"
              method="post">

            <label>Username</label>

            <input type="text"
                   name="adminUsername"
                   placeholder="Enter admin username"
                   autocomplete="username"
                   required>

            <label>Password</label>

            <input type="password"
                   name="adminPassword"
                   placeholder="Enter password"
                   autocomplete="current-password"
                   required>

            <button type="submit" class="login-btn">
                Admin Login
            </button>

        </form>

    </div>

</div>

<div class="footer">
    © Flora Shop | Admin Panel
</div>

</body>
</html>