<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
body {
    margin: 0;
    padding: 0;
    background: linear-gradient(to right, #ff758c, #ff7eb3);
    font-family: Arial, sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-container {
    background: white;
    padding: 40px;
    width: 380px;
    border-radius: 10px;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    text-align: center;
}

.login-container h2 {
    margin-bottom: 20px;
    font-size: 28px;
    color: #333;
}

.login-container input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    font-size: 16px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

.login-container input[type="submit"] {
    background: #ff758c;
    color: white;
    border: none;
    font-size: 18px;
    cursor: pointer;
    transition: 0.3s;
}

.login-container input[type="submit"]:hover {
    background: #ff3f6c;
}

/* Signup button style */
.signup-btn {
    background: transparent;
    border: 2px solid #ff758c;
    color: #ff758c;
    font-size: 16px;
    padding: 10px;
    width: 100%;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 10px;
    transition: 0.3s;
}

.signup-btn:hover {
    background: #ff758c;
    color: white;
}
</style>

</head>
<body>

<div class="login-container">
    <h2>User Login</h2>

    <form action="loginForm" method="post">
        <input type="text" name="email" placeholder="Enter Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>

    <h3>Don't have an account?</h3>

    <!-- Signup Button -->
    <form action="register.jsp" method="get">
        <button type="submit" class="signup-btn">Sign Up</button>
    </form>

</div>

</body>
</html>
