
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List,com.model.Anime"%>

<%
if (session.getAttribute("role") == null ||
    !"ADMIN".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}

List<Anime> list = (List<Anime>) request.getAttribute("animes");
int count = list != null ? list.size() : 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Admin Dashboard - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }

        .navbar {
            background: #171923;
        }

        .anime-image {
            height: 220px;
            object-fit: cover;
        }

        .anime-card {
            height: 100%;
            transition: 0.3s;
        }

        .anime-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="getAllAnimes">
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
                    <a class="nav-link active" href="getAllAnimes">
                        Manage Anime
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="users">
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

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>
            <h2 class="fw-bold">Admin Dashboard</h2>
            <p class="text-muted">Manage your anime collection</p>
        </div>

        <a href="anime-form.jsp" class="btn btn-primary">
            + Add Anime
        </a>

    </div>

    <div class="card border-0 shadow-sm mb-4">

        <div class="card-body">

            <h6 class="text-muted">Total Anime</h6>

            <h2 class="fw-bold text-primary">
                <%=count%>
            </h2>

        </div>

    </div>

    <h4 class="fw-bold mb-4">Anime Collection</h4>

    <div class="row g-4">

        <%
        if (list != null && !list.isEmpty()) {
            for (Anime a : list) {
        %>

        <div class="col-12 col-sm-6 col-lg-4 col-xl-3">

            <div class="card anime-card shadow-sm">

                <img src="<%=a.getImageUrl()%>"
                     class="card-img-top anime-image"
                     alt="<%=a.getName()%>"
                     onerror="this.onerror=null;this.src='https://placehold.co/300x400?text=No+Image';">

                <div class="card-body">

                    <h5 class="fw-bold">
                        <%=a.getName()%>
                    </h5>

                    <p class="text-muted">
                        📅 <%=a.getYear()%>
                        <br>
                        📺 <%=a.getSeasons()%> Seasons
                    </p>

                    <p class="text-warning fw-bold">
                        ⭐ <%=a.getRating()%>/10
                    </p>

                    <p>
                        <%=a.getDescription()%>
                    </p>

                    <div class="d-flex gap-2">

                        <a href="getAllAnimes?action=edit&id=<%=a.getId()%>"
                           class="btn btn-primary btn-sm flex-fill">
                            Edit
                        </a>

                        <form action="deleteAnime" method="post"
                              class="flex-fill"
                              onsubmit="return confirm('Delete this anime?');">

                            <input type="hidden" name="id"
                                   value="<%=a.getId()%>">

                            <button type="submit"
                                    class="btn btn-danger btn-sm w-100">
                                Delete
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>

        <%
            }
        } else {
        %>

        <div class="col-12">

            <div class="alert alert-info text-center">

                <h5>No Anime Found!</h5>

                <p>Click Add Anime to add your first anime.</p>

            </div>

        </div>

        <%
        }
        %>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
