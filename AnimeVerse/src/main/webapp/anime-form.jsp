
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Anime"%>

<%
if (session.getAttribute("role") == null ||
    !"ADMIN".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}

Anime a = (Anime) request.getAttribute("anime");
boolean edit = a != null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Anime Form - Anime World</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }

        .navbar {
            background: #171923;
        }

        .form-card {
            max-width: 700px;
            margin: 40px auto;
            border-radius: 15px;
        }

        .image-preview {
            width: 150px;
            height: 200px;
            object-fit: cover;
            border-radius: 10px;
            margin-top: 10px;
            display: <%=edit && a.getImageUrl() != null && !a.getImageUrl().trim().isEmpty() ? "block" : "none"%>;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="getAllAnimes">
            ANIME WORLD - ADMIN
        </a>

        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="getAllAnimes">Manage Anime</a>
            <a class="nav-link" href="users">View Users</a>
            <a class="btn btn-danger ms-lg-3" href="logout">Logout</a>
        </div>

    </div>
</nav>

<div class="container">

    <div class="card form-card shadow border-0">

        <div class="card-body p-4 p-md-5">

            <h2 class="fw-bold text-center mb-4">
                <%=edit ? "Update Anime" : "Add Anime"%>
            </h2>

            <form action="<%=edit ? "updateAnime" : "addAnime"%>"
                  method="post">

                <% if (edit) { %>

                    <input type="hidden" name="id"
                           value="<%=a.getId()%>">

                <% } %>

                <div class="mb-3">

                    <label class="form-label fw-semibold">
                        Anime Name
                    </label>

                    <input type="text"
                           name="name"
                           class="form-control"
                           value="<%=edit ? a.getName() : ""%>"
                           placeholder="Enter anime name"
                           required>

                </div>

                <div class="row">

                    <div class="col-md-6 mb-3">

                        <label class="form-label fw-semibold">
                            Release Year
                        </label>

                        <input type="number"
                               name="year"
                               class="form-control"
                               min="1900"
                               max="2100"
                               value="<%=edit ? a.getYear() : ""%>"
                               required>

                    </div>

                    <div class="col-md-6 mb-3">

                        <label class="form-label fw-semibold">
                            Number of Seasons
                        </label>

                        <input type="number"
                               name="seasons"
                               class="form-control"
                               min="1"
                               value="<%=edit ? a.getSeasons() : ""%>"
                               required>

                    </div>

                </div>

                <div class="mb-3">

                    <label class="form-label fw-semibold">
                        Description
                    </label>

                    <textarea name="description"
                              class="form-control"
                              rows="5"
                              placeholder="Enter anime description"
                              required><%=edit ? a.getDescription() : ""%></textarea>

                </div>

                <div class="mb-3">

                    <label class="form-label fw-semibold">
                        Anime Image URL
                    </label>

                    <input type="url"
                           name="imageUrl"
                           id="imageUrl"
                           class="form-control"
                           placeholder="https://example.com/anime.jpg"
                           value="<%=edit && a.getImageUrl() != null ? a.getImageUrl() : ""%>"
                           required>

                    <img id="imagePreview"
                         class="image-preview"
                         src="<%=edit && a.getImageUrl() != null ? a.getImageUrl() : ""%>"
                         alt="Anime Preview"
                         onerror="this.style.display='none';">

                </div>

                <div class="mb-4">

                    <label class="form-label fw-semibold">
                        Rating (0 to 10)
                    </label>

                    <input type="number"
                           name="rating"
                           class="form-control"
                           min="0"
                           max="10"
                           step="0.1"
                           value="<%=edit ? a.getRating() : ""%>"
                           required>

                </div>

                <div class="d-flex gap-2">

                    <button type="submit"
                            class="btn btn-primary flex-fill">
                        <%=edit ? "Update Anime" : "Save Anime"%>
                    </button>

                    <a href="getAllAnimes"
                       class="btn btn-secondary flex-fill">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<script>

    const imageInput = document.getElementById("imageUrl");
    const imagePreview = document.getElementById("imagePreview");

    imageInput.addEventListener("input", function() {

        const url = this.value.trim();

        if (url) {
            imagePreview.src = url;
            imagePreview.style.display = "block";
        } else {
            imagePreview.style.display = "none";
        }

    });

</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
