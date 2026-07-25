<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>

    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>

<body>

<nav>
    <div class="logo">
        <i class="fa-solid fa-hospital"></i>
        HealthCare Hub
    </div>
</nav>

<div class="form-container">

    <div class="form-card">

        <h2>
            <i class="fa-solid fa-user-shield"></i>
            Admin Login
        </h2>

        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">

            <input type="text"
                   name="username"
                   placeholder="Enter Username"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Enter Password"
                   required>

            <button type="submit">
                <i class="fa-solid fa-right-to-bracket"></i>
                Login
            </button>

        </form>

    </div>

</div>

<footer>
    <p>© 2026 HealthCare Hub | All Rights Reserved</p>
</footer>

</body>
</html>