<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
body {
    margin: 0;
    padding: 0;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    font-family: Arial, sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.form-container {
    background: white;
    padding: 40px;
    width: 400px;
    border-radius: 10px;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    text-align: center;
}

.form-container h2 {
    margin-bottom: 25px;
    font-size: 28px;
    color: #333;
}

.form-container input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    font-size: 16px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

.form-container input[type="submit"] {
    background: #4facfe;
    color: white;
    border: none;
    font-size: 18px;
    cursor: pointer;
}

.form-container input[type="submit"]:hover {
    background: #00c6ff;
}

.error {
    color: red;
    font-size: 14px;
    text-align: left;
}
.login-btn {
    background: transparent;
    border: 2px solid #4facfe;
    color: #4facfe;
    font-size: 16px;
    padding: 10px;
    width: 100%;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 15px;
    transition: 0.3s;
}

.login-btn:hover {
    background: #4facfe;
    color: white;
}

</style>

<script>
function validateForm() {
    let email = document.forms["regForm"]["email"].value;
    let mobile = document.forms["regForm"]["mobile"].value;

    let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    let mobilePattern = /^[6-9]\d{9}$/;

    if (!emailPattern.test(email)) {
        alert("Enter a valid email address!");
        return false;
    }

    if (!mobilePattern.test(mobile)) {
        alert("Enter a valid 10-digit mobile number!");
        return false;
    }

    return true;
}
</script>

</head>
<body>

<div class="form-container">
    <h2>User Registration</h2>

    <form name="regForm" action="regForm" method="post" onsubmit="return validateForm()">
        <input type="text" name="name" placeholder="Enter Name" required>
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="text" name="mobile" placeholder="Enter Mobile Number" required>
        <input type="password" name="pass" placeholder="Enter Password" required>
        <input type="submit" value="Register">
    </form>
    <h3>Already have an account?</h3>

<form action="login.jsp" method="get">
    <button type="submit" class="login-btn">Login</button>
</form>
    
</div>

</body>
</html>
