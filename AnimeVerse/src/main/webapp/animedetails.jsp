<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mvc.model.Anime, com.mvc.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    boolean isAdmin = (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole()));

    Anime anime = null;
    Object rawAnime = request.getAttribute("anime");
    if (rawAnime instanceof Anime) {
        anime = (Anime) rawAnime;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= (anime != null && anime.getName() != null) ? anime.getName() + " - AnimeVerse" : "Anime Details - AnimeVerse" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #10101a;
            color: #f1f1f7;
            min-height: 100vh;
        }
        .navbar {
            background-color: #191927;
            border-bottom: 1px solid #33334b;
        }
        .navbar-brand {
            color: #00ff99 !important;
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .detail-card {
            background-color: #191927;
            border: 1px solid #33334b;
            border-radius: 12px;
        }
        .accent-text {
            color: #00ff99;
        }
        .muted-light {
            color: #b8b8d0;
        }
        .btn-anime {
            background-color: #00ff99;
            color: #10101a;
            font-weight: 600;
            border: none;
        }
        .btn-anime:hover {
            background-color: #00cc7a;
            color: #10101a;
        }
        .btn-outline-light-custom {
            border: 1px solid #33334b;
            color: #f1f1f7;
        }
        .btn-outline-light-custom:hover {
            border-color: #00ff99;
            color: #00ff99;
        }
        .poster-img {
            width: 100%;
            max-height: 440px;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid #33334b;
            background-color: #10101a;
        }
        .meta-label {
            color: #a3a3be;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/">AnimeVerse</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#detailsNav"
                    aria-controls="detailsNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="detailsNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/findAll">All Anime</a>
                    </li>
                    <% if (isAdmin) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="/adminDashboard">Admin Dashboard</a>
                        </li>
                    <% } else if (loggedInUser != null) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="/userDashboard">User Dashboard</a>
                        </li>
                    <% } %>
                </ul>

                <div class="d-flex align-items-center gap-2">
                    <% if (loggedInUser != null) { %>
                        <span class="small text-light me-2">
                            <strong class="accent-text"><%= loggedInUser.getName() %></strong>
                        </span>
                        <a href="/logout" class="btn btn-sm btn-outline-light-custom">Logout</a>
                    <% } else { %>
                        <a href="login.jsp" class="btn btn-sm btn-outline-light-custom">Login</a>
                        <a href="register.jsp" class="btn btn-sm btn-anime">Register</a>
                    <% } %>
                </div>
            </div>
        </div>
    </nav>

    <!-- MAIN CONTENT -->
    <div class="container pb-5">
        <% if (anime == null) { %>
            <div class="detail-card p-4 text-center">
                <h3 class="mb-2">Anime Not Found</h3>
                <p class="muted-light mb-4">The requested anime record could not be loaded.</p>
                <a href="/findAll" class="btn btn-anime">Back to All Anime</a>
            </div>
        <% } else { %>
            <div class="detail-card p-4">
                <div class="row g-4 align-items-start">
                    <div class="col-md-4">
                        <% if (anime.getPosterUrl() != null && !anime.getPosterUrl().trim().isEmpty()) { %>
                            <img src="<%= anime.getPosterUrl() %>" alt="<%= anime.getName() %>" class="poster-img">
                        <% } else { %>
                            <div class="poster-img d-flex align-items-center justify-content-center muted-light">
                                No Poster Available
                            </div>
                        <% } %>
                    </div>

                    <div class="col-md-8">
                        <div class="d-flex flex-wrap justify-content-between align-items-start gap-2 mb-3">
                            <div>
                                <span class="badge bg-secondary text-white mb-2"><%= anime.getGenre() %></span>
                                <h2 class="mb-0"><%= anime.getName() %></h2>
                            </div>
                            <div class="text-end">
                                <div class="meta-label">Rating</div>
                                <div class="fs-4 fw-bold accent-text"><%= anime.getRating() %> / 10</div>
                            </div>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-sm-6">
                                <div class="meta-label">Studio</div>
                                <div class="fw-semibold"><%= anime.getStudio() %></div>
                            </div>
                            <div class="col-sm-6">
                                <div class="meta-label">Release Date</div>
                                <div class="fw-semibold"><%= anime.getReleaseDate() %></div>
                            </div>
                        </div>

                        <div class="mb-4">
                            <div class="meta-label mb-1">Synopsis / Description</div>
                            <p class="muted-light mb-0" style="line-height: 1.65;">
                                <%= (anime.getDescription() != null && !anime.getDescription().trim().isEmpty())
                                        ? anime.getDescription()
                                        : "No description available for this anime." %>
                            </p>
                        </div>

                        <div class="d-flex flex-wrap gap-2">
                            <a href="/findAll" class="btn btn-outline-light-custom">Back to All Anime</a>
                            <% if (isAdmin) { %>
                                <a href="/editAnime?id=<%= anime.getId() %>" class="btn btn-anime">Edit Anime</a>
                                <a href="/delete?id=<%= anime.getId() %>"
                                   class="btn btn-danger"
                                   onclick="return confirm('Delete <%= anime.getName() %>?');">Delete Anime</a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>