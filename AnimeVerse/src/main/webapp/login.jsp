
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Login - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background:
                linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
                url("https://wallpaperaccess.com/full/8956994.jpg");
            background-size: cover;
            background-position: center;
        }

        .login-card {
            max-width: 450px;
            margin: 70px auto;
            background: white;
            padding: 35px;
            border-radius: 15px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="index.jsp">
            ANIME WORLD
        </a>

        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="index.jsp">Home</a>
            <a class="nav-link" href="register.jsp">Register</a>
        </div>

    </div>
</nav>

<div class="container">

    <div class="login-card shadow">

        <h2 class="text-center fw-bold mb-3">Welcome Back!</h2>

        <p class="text-center text-muted">
            Login to explore your favourite anime.
        </p>

        <% if (request.getAttribute("message") != null) { %>

            <div class="alert alert-danger">
                <%= request.getAttribute("message") %>
            </div>

        <% } %>

        <form action="login" method="post">

            <div class="mb-3">
                <label class="form-label">Email</label>

                <input type="email" name="email"
                       class="form-control"
                       placeholder="Enter your email"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>

                <input type="password" name="password"
                       class="form-control"
                       placeholder="Enter your password"
                       required>
            </div>

            <button type="submit"
                    class="btn btn-primary w-100">
                Login
            </button>

        </form>

        <p class="text-center mt-4">
            New user?
            <a href="register.jsp">Create account</a>
        </p>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
