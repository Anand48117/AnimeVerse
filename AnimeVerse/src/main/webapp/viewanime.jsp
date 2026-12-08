<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.ArrayList, com.mvc.model.Anime, com.mvc.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    boolean isAdmin = (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole()));

    List<Anime> animeList = new ArrayList<>();
    Object rawList = request.getAttribute("animeList");
    if (rawList == null) {
        rawList = request.getAttribute("list");
    }
    if (rawList == null) {
        rawList = request.getAttribute("animes");
    }

    if (rawList instanceof List<?>) {
        for (Object item : (List<?>) rawList) {
            if (item instanceof Anime) {
                animeList.add((Anime) item);
            }
        }
    } else if (rawList instanceof Anime) {
        animeList.add((Anime) rawList);
    }

    Object singleAnime = request.getAttribute("anime");
    if (animeList.isEmpty() && singleAnime instanceof Anime) {
        animeList.add((Anime) singleAnime);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Anime - AnimeVerse</title>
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
        .panel-card {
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
        .table-dark-custom {
            --bs-table-bg: #191927;
            --bs-table-striped-bg: #1f1f30;
            --bs-table-hover-bg: #25253a;
            --bs-table-border-color: #33334b;
            --bs-table-color: #f1f1f7;
            color: #f1f1f7;
        }
        .table-dark-custom th,
        .table-dark-custom td {
            color: #f1f1f7;
            border-color: #33334b;
        }
        .poster-thumb {
            width: 52px;
            height: 72px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #33334b;
            background-color: #10101a;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/">AnimeVerse</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#viewAnimeNav"
                    aria-controls="viewAnimeNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="viewAnimeNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="/findAll">All Anime</a>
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
        <div class="panel-card p-4 mb-4">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
                <div>
                    <h2 class="mb-1">Anime Catalog</h2>
                    <p class="mb-0 muted-light">
                        Showing <strong class="accent-text"><%= animeList.size() %></strong> anime record(s) from MySQL.
                    </p>
                </div>
                <div class="d-flex flex-wrap gap-2">
                    <% if (isAdmin) { %>
                        <a href="/adminDashboard" class="btn btn-outline-light-custom">Back to Admin Dashboard</a>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- ANIME TABLE -->
        <div class="panel-card p-3 p-md-4">
            <div class="table-responsive">
                <table class="table table-dark-custom table-striped table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th class="text-white">ID</th>
                            <th class="text-white">Poster</th>
                            <th class="text-white">Name</th>
                            <th class="text-white">Genre</th>
                            <th class="text-white">Studio</th>
                            <th class="text-white">Release Date</th>
                            <th class="text-white">Rating</th>
                            <th class="text-white">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (animeList.isEmpty()) { %>
                            <tr>
                                <td colspan="8" class="text-center py-4 muted-light">
                                    No anime records found in the database yet.
                                </td>
                            </tr>
                        <% } else {
                            for (Anime anime : animeList) {
                        %>
                            <tr>
                                <td><%= anime.getId() %></td>
                                <td>
                                    <% if (anime.getPosterUrl() != null && !anime.getPosterUrl().trim().isEmpty()) { %>
                                        <img src="<%= anime.getPosterUrl() %>" alt="<%= anime.getName() %>" class="poster-thumb">
                                    <% } else { %>
                                        <div class="poster-thumb d-flex align-items-center justify-content-center small muted-light">N/A</div>
                                    <% } %>
                                </td>
                                <td><strong><%= anime.getName() %></strong></td>
                                <td><span class="badge bg-secondary text-white"><%= anime.getGenre() %></span></td>
                                <td><%= anime.getStudio() %></td>
                                <td><%= anime.getReleaseDate() %></td>
                                <td><span class="accent-text fw-semibold"><%= anime.getRating() %></span></td>
                                <td>
                                    <div class="d-flex flex-wrap gap-1">
                                        <a href="/viewAnime?id=<%= anime.getId() %>" class="btn btn-sm btn-outline-light-custom">Details</a>
                                        <% if (isAdmin) { %>
                                            <a href="/editAnime?id=<%= anime.getId() %>" class="btn btn-sm btn-anime">Edit</a>
                                            <a href="/delete?id=<%= anime.getId() %>"
                                               class="btn btn-sm btn-danger"
                                               onclick="return confirm('Delete <%= anime.getName() %>?');">Delete</a>
                                        <% } %>
                                    </div>
                                </td>
                            </tr>
                        <%
                            }
                        } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>