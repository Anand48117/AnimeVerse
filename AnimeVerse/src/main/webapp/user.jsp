
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List,com.model.Anime,com.model.User"%>

<%
if (session.getAttribute("role") == null ||
    !"USER".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}

User current = (User) session.getAttribute("user");
List<Anime> list = (List<Anime>) request.getAttribute("animes");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Anime Catalogue - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .navbar {
            background-color: #171923;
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
            width: 100%;
            object-fit: cover;
        }

        .anime-description {
            height: 70px;
            overflow: hidden;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="anime">
            ANIME WORLD
        </a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarMenu">

            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link active" href="anime">
                        All Anime
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="anime?action=favorites">
                        My Favorites
                    </a>
                </li>

                <li class="nav-item">
                    <span class="nav-link text-info">
                        Welcome, <%=current.getName()%>
                    </span>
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

    <div class="text-center mb-5">

        <h1 class="fw-bold">Explore Anime</h1>

        <p class="text-muted">
            Discover your next favourite anime adventure.
        </p>

    </div>

    <div class="row g-4">

        <%
        if (list != null && !list.isEmpty()) {

            for (Anime a : list) {
        %>

        <div class="col-12 col-sm-6 col-lg-4 col-xl-3">

            <div class="card anime-card shadow-sm">

                <img class="anime-image card-img-top"
                     src="<%=a.getImageUrl() != null && !a.getImageUrl().trim().isEmpty()
                         ? a.getImageUrl()
                         : request.getContextPath() + "/images/no-image.png"%>"
                     alt="<%=a.getName()%>"
                     onerror="this.onerror=null;this.src='<%=request.getContextPath()%>/images/no-image.png';">

                <div class="card-body">

                    <h5 class="card-title fw-bold">
                        <%=a.getName()%>
                    </h5>

                    <p class="text-muted mb-2">
                        Year: <%=a.getYear()%>
                    </p>

                    <p class="text-muted mb-2">
                        Seasons: <%=a.getSeasons()%>
                    </p>

                    <p class="text-warning fw-bold">
                        ⭐ <%=a.getRating()%>/10
                    </p>

                    <p class="anime-description">
                        <%=a.getDescription()%>
                    </p>

                    <a href="anime?action=detail&id=<%=a.getId()%>"
                       class="btn btn-primary w-100 mb-2">
                        View Details
                    </a>

                    <form action="anime" method="post">

                        <input type="hidden" name="action"
                               value="favorite">

                        <input type="hidden" name="animeId"
                               value="<%=a.getId()%>">

                        <button type="submit"
                                class="btn btn-outline-danger w-100">
                            ❤️ Add to Favorites
                        </button>

                    </form>

                </div>

            </div>

        </div>

        <%
            }
        } else {
        %>

        <div class="col-12">
            <div class="alert alert-info text-center">
                No anime available right now.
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
