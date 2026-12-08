
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Register - Anime World</title>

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

        .register-card {
            max-width: 500px;
            margin: 45px auto;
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
            <a class="nav-link" href="login.jsp">Login</a>
        </div>

    </div>
</nav>

<div class="container">

    <div class="register-card shadow">

        <h2 class="text-center fw-bold mb-3">Join Anime World!</h2>

        <p class="text-center text-muted mb-4">
            Create your account and explore the world of anime.
        </p>

        <form action="register" method="post">

            <div class="mb-3">
                <label class="form-label">Name</label>

                <input type="text" name="name"
                       class="form-control"
                       placeholder="Enter your name"
                       required>
            </div>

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
                       placeholder="Create a password"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Mobile Number</label>

                <input type="tel" name="mobile"
                       class="form-control"
                       placeholder="Enter 10-digit mobile number"
                       pattern="[0-9]{10}"
                       required>
            </div>

            <button type="submit"
                    class="btn btn-primary w-100">
                Create Account
            </button>

        </form>

        <p class="text-center mt-4">
            Already registered?
            <a href="login.jsp">Login</a>
        </p>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
