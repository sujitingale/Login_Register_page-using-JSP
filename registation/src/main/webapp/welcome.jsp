<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>

<style>
body {
    background: linear-gradient(to right, #43e97b, #38f9d7);
    font-family: Arial;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.box {
    background: white;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 0 20px rgba(0,0,0,0.2);
    text-align: center;
    width: 350px;
}

h1 {
    color: #333;
}

button {
    margin-top: 20px;
    padding: 12px 25px;
    background: #ff4b5c;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #e60023;
}
</style>

</head>
<body>
<div class="box">
    <h1>Welcome 🎉</h1>
    <h2>You have successfully logged in</h2>

    <form action="LogoutServlet" method="post">
        <button type="submit">Logout</button>
    </form>
</div>
</body>
</html>
