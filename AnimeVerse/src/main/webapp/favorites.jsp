
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List,com.model.Anime"%>

<%
if (session.getAttribute("role") == null ||
    !"USER".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}

List<Anime> list = (List<Anime>) request.getAttribute("animes");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>My Favorites - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }

        .navbar {
            background: #171923;
        }

        .anime-card {
            height: 100%;
            transition: 0.3s;
        }

        .anime-card:hover {
            transform: translateY(-5px);
        }

        .anime-image {
            height: 250px;
            object-fit: cover;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="anime">
            ANIME WORLD
        </a>

        <div class="navbar-nav ms-auto">

            <a class="nav-link" href="anime">
                All Anime
            </a>

            <a class="nav-link active" href="anime?action=favorites">
                My Favorites
            </a>

            <a class="btn btn-danger ms-lg-3" href="logout">
                Logout
            </a>

        </div>
    </div>
</nav>

<div class="container py-5">

    <div class="text-center mb-5">

        <h1 class="fw-bold">❤️ My Favourite Anime</h1>

        <p class="text-muted">
            Your personal collection of favourite anime.
        </p>

    </div>

    <div class="row g-4">

        <%
        if (list != null && !list.isEmpty()) {
            for (Anime a : list) {
        %>

        <div class="col-12 col-sm-6 col-lg-4 col-xl-3">

            <div class="card anime-card shadow-sm">

                <img src="<%=a.getImageUrl() != null && !a.getImageUrl().trim().isEmpty()
                    ? a.getImageUrl()
                    : request.getContextPath() + "/images/no-image.png"%>"
                     class="card-img-top anime-image"
                     alt="<%=a.getName()%>"
                     onerror="this.onerror=null;this.src='<%=request.getContextPath()%>/images/no-image.png';">

                <div class="card-body">

                    <h5 class="card-title fw-bold">
                        <%=a.getName()%>
                    </h5>

                    <p class="text-muted">
                        <%=a.getYear()%> |
                        <%=a.getSeasons()%> Seasons
                    </p>

                    <p class="text-warning fw-bold">
                        ⭐ <%=a.getRating()%>/10
                    </p>

                    <p class="text-muted">
                        <%=a.getDescription()%>
                    </p>

                    <a href="anime?action=detail&id=<%=a.getId()%>"
                       class="btn btn-primary w-100">
                        View Details
                    </a>

                </div>

            </div>

        </div>

        <%
            }
        } else {
        %>

        <div class="col-12">

            <div class="alert alert-info text-center">

                <h5>No Favourite Anime Yet!</h5>

                <p>
                    Explore anime and add your favourites to this collection.
                </p>

                <a href="anime" class="btn btn-primary">
                    Explore Anime
                </a>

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
