
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List,com.model.User"%>

<%
if (session.getAttribute("role") == null ||
    !"ADMIN".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}

List<User> users = (List<User>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Registered Users - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }

        .navbar {
            background: #171923;
        }

        .user-card {
            border: none;
            border-radius: 12px;
        }

        .table thead {
            background: #171923;
            color: white;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="anime">
            ANIME WORLD - ADMIN
        </a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#adminMenu">

            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminMenu">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="anime">
                        Manage Anime
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="users">
                        View Users
                    </a>
                </li>

                <li class="nav-item">
                    <a class="btn btn-danger ms-lg-3" href="logout">
                        Logout
                    </a>
                </li>

            </ul>

        </div>
    </div>
</nav>

<div class="container py-5">

    <div class="mb-4">

        <h2 class="fw-bold">Registered Users</h2>

        <p class="text-muted">
            View all registered Anime World users.
        </p>

    </div>

    <div class="card user-card shadow-sm">

        <div class="card-body p-4">

            <div class="d-flex justify-content-between align-items-center mb-3">

                <h5 class="fw-bold mb-0">User Details</h5>

                <span class="badge bg-primary">
                    Total Users: <%=users != null ? users.size() : 0%>
                </span>

            </div>

            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Mobile</th>
                            <th>Role</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                    if (users != null && !users.isEmpty()) {
                        for (User u : users) {
                    %>

                        <tr>

                            <td><%=u.getId()%></td>

                            <td class="fw-semibold">
                                <%=u.getName()%>
                            </td>

                            <td>
                                <%=u.getEmail()%>
                            </td>

                            <td>
                                <%=u.getMobile()%>
                            </td>

                            <td>
                                <span class="badge <%= "ADMIN".equals(u.getRole()) ? "bg-danger" : "bg-success" %>">
                                    <%=u.getRole()%>
                                </span>
                            </td>

                        </tr>

                    <%
                        }
                    } else {
                    %>

                        <tr>
                            <td colspan="5" class="text-center text-muted">
                                No registered users found.
                            </td>
                        </tr>

                    <%
                    }
                    %>

                    </tbody>

                </table>

            </div>

            <a href="anime" class="btn btn-secondary mt-3">
                Back to Admin Dashboard
            </a>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
