<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mvc.model.Anime, com.mvc.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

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
    <title>Edit Anime - AnimeVerse</title>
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
        .form-card {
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
        .form-control {
            background-color: #10101a;
            border: 1px solid #33334b;
            color: #f1f1f7;
        }
        .form-control:focus {
            background-color: #10101a;
            border-color: #00ff99;
            color: #f1f1f7;
            box-shadow: 0 0 0 0.2rem rgba(0, 255, 153, 0.15);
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
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/">AnimeVerse</a>
            <div class="d-flex align-items-center gap-2">
                <a href="/findAll" class="btn btn-sm btn-outline-light-custom">All Anime</a>
                <a href="/adminDashboard" class="btn btn-sm btn-outline-light-custom">Dashboard</a>
                <a href="/logout" class="btn btn-sm btn-outline-light-custom">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="form-card p-4">
                    <% if (anime == null) { %>
                        <h3 class="mb-2">Anime Record Not Found</h3>
                        <p class="muted-light mb-4">Unable to load anime details for editing.</p>
                        <a href="/findAll" class="btn btn-anime">Back to All Anime</a>
                    <% } else { %>
                        <h2 class="mb-1">Edit Anime</h2>
                        <p class="muted-light mb-4">Updating record <strong class="accent-text">#<%= anime.getId() %></strong></p>

                        <form action="/updateAnime" method="post">
                            <input type="hidden" name="id" value="<%= anime.getId() %>">

                            <div class="mb-3">
                                <label for="name" class="form-label">Anime Name</label>
                                <input type="text" id="name" name="name" class="form-control"
                                       value="<%= anime.getName() != null ? anime.getName() : "" %>" required>
                            </div>

                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label for="genre" class="form-label">Genre</label>
                                    <input type="text" id="genre" name="genre" class="form-control"
                                           value="<%= anime.getGenre() != null ? anime.getGenre() : "" %>" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="studio" class="form-label">Studio</label>
                                    <input type="text" id="studio" name="studio" class="form-control"
                                           value="<%= anime.getStudio() != null ? anime.getStudio() : "" %>" required>
                                </div>
                            </div>

                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label for="releaseDate" class="form-label">Release Date</label>
                                    <input type="text" id="releaseDate" name="releaseDate" class="form-control"
                                           value="<%= anime.getReleaseDate() != null ? anime.getReleaseDate() : "" %>">
                                </div>
                                <div class="col-md-6">
                                    <label for="rating" class="form-label">Rating</label>
                                    <input type="number" step="0.1" min="0" max="10" id="rating" name="rating"
                                           class="form-control" value="<%= anime.getRating() %>" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="posterUrl" class="form-label">Poster URL</label>
                                <input type="text" id="posterUrl" name="posterUrl" class="form-control"
                                       value="<%= anime.getPosterUrl() != null ? anime.getPosterUrl() : "" %>">
                            </div>

                            <div class="mb-4">
                                <label for="description" class="form-label">Description</label>
                                <textarea id="description" name="description" rows="4" class="form-control"><%= anime.getDescription() != null ? anime.getDescription() : "" %></textarea>
                            </div>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-anime">Update Anime</button>
                                <a href="/findAll" class="btn btn-outline-light-custom">Cancel</a>
                            </div>
                        </form>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>