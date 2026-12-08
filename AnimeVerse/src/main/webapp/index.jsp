
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>AnimeVerse | Home</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        :root {
            --background: #10101a;
            --surface: #191927;
            --accent: #00ff99;
            --accent-hover: #00cc7a;
            --border: #33334b;
            --muted: #b8b8c7;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            background: var(--background);
            color: white;
            font-family: Arial, sans-serif;
        }

        /* Navbar */
        .navbar {
            background: var(--surface);
        }

        .navbar-brand {
            color: var(--accent) !important;
            font-size: 26px;
            font-weight: bold;
        }

        .nav-link {
            color: white !important;
            margin: 0 8px;
        }

        .nav-link:hover {
            color: var(--accent) !important;
        }

        /* Buttons */
        .btn-anime {
            background: var(--accent);
            color: #10101a;
            font-weight: bold;
            padding: 12px 22px;
            border: none;
            border-radius: 8px;
        }

        .btn-anime:hover {
            background: var(--accent-hover);
            color: black;
        }

        .btn-login {
            border: 1px solid var(--accent);
            color: var(--accent);
            font-weight: bold;
            padding: 10px 22px;
            border-radius: 8px;
        }

        .btn-login:hover {
            background: var(--accent);
            color: #10101a;
        }

        /* Hero */
        .hero {
            background: linear-gradient(120deg, #191933, #40145c);
            padding: 100px 20px;
            text-align: center;
        }

        .hero h1 {
            font-size: 48px;
            font-weight: bold;
        }

        .highlight {
            color: var(--accent);
        }

        /* Search and Filter */
        #animeSearch,
        #genreFilter {
            background: var(--surface);
            color: white;
            border: 1px solid var(--accent);
            border-radius: 10px;
            padding: 13px;
        }

        #animeSearch::placeholder {
            color: #aaa;
        }

        #genreFilter option {
            background: var(--surface);
            color: white;
        }

        /* Anime Cards */
        .anime-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            overflow: hidden;
            height: 100%;
            transition: 0.3s;
        }

        .anime-card:hover {
            transform: translateY(-8px);
            border-color: var(--accent);
            box-shadow: 0 5px 20px rgba(0, 255, 153, 0.15);
        }

        .anime-card img {
            width: 100%;
            height: 320px;
            object-fit: cover;
        }

        .anime-card .card-body {
            padding: 18px;
            display: flex;
            flex-direction: column;
        }

        .card-title {
            color: var(--accent);
            font-weight: bold;
        }

        .card-text {
            color: var(--muted);
        }

        .rating {
            color: #ffc107;
            margin-bottom: 18px;
        }

        .btn-details {
            background: var(--accent);
            color: var(--background);
            font-weight: bold;
            border: none;
            margin-top: auto;
        }

        .btn-details:hover {
            background: var(--accent-hover);
        }

        #noResults {
            display: none;
            color: #ffc107;
            padding: 20px;
        }

        /* About */
        #about {
            border-top: 1px solid var(--border);
        }

        footer {
            background: var(--surface);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero {
                padding: 70px 15px;
            }

            .hero h1 {
                font-size: 34px;
            }

            .anime-card img {
                height: 280px;
            }
        }

        @media (max-width: 576px) {
            .anime-card img {
                height: 250px;
            }
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark">

        <div class="container">

            <a class="navbar-brand" href="/">AnimeVerse</a>

            <button class="navbar-toggler"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#menu"
                    aria-controls="menu"
                    aria-expanded="false"
                    aria-label="Toggle navigation">

                <span class="navbar-toggler-icon"></span>

            </button>

            <div class="collapse navbar-collapse" id="menu">

                <ul class="navbar-nav mx-auto">

                    <li class="nav-item">
                        <a class="nav-link" href="/">Home</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#anime">Anime List</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>

                </ul>

                <!-- LOGIN AND REGISTER -->
                <div class="d-flex gap-2 mt-3 mt-lg-0">

                    <a href="login.jsp" class="btn btn-login">
                        Login
                    </a>

                    <a href="register.jsp" class="btn btn-anime">
                        Register
                    </a>

                </div>

            </div>

        </div>

    </nav>

    <!-- HERO SECTION -->
    <section class="hero">

        <div class="container">

            <h1>
                Welcome to
                <span class="highlight">AnimeVerse</span>
            </h1>

            <p class="lead mt-3">
                Discover your favourite anime and explore new adventures.
            </p>

            <a href="#anime" class="btn btn-anime mt-3">
                Explore Anime
            </a>

        </div>

    </section>

    <!-- ANIME SECTION -->
    <section class="container py-5" id="anime">

        <h2 class="highlight text-center mb-4">
            Popular Anime
        </h2>

        <p class="text-center mb-5">
            Explore the world's most popular anime series.
        </p>

        <!-- SEARCH AND FILTER -->
        <div class="row g-3 mb-4">

            <div class="col-md-8">

                <input type="search"
                       id="animeSearch"
                       class="form-control"
                       placeholder="Search by anime name or genre...">

            </div>

            <div class="col-md-4">

                <select id="genreFilter" class="form-select">

                    <option value="all">All Genres</option>
                    <option value="action">Action</option>
                    <option value="adventure">Adventure</option>
                    <option value="drama">Drama</option>
                    <option value="fantasy">Fantasy</option>
                    <option value="fighting">Fighting</option>
                    <option value="ninja">Ninja</option>
                    <option value="supernatural">Supernatural</option>

                </select>

            </div>

        </div>

        <p id="noResults" class="text-center">
            No anime found! Try another search or genre.
        </p>

        <!-- ANIME CARDS -->
        <div class="row g-4" id="animeContainer">

            <!-- ONE PIECE -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="adventure action">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=ONE+PIECE"
                         alt="One Piece poster">

                    <div class="card-body">

                        <h4 class="card-title">One Piece</h4>

                        <p class="card-text">
                            Adventure | Action
                        </p>

                        <p class="rating">⭐ 9.5/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

            <!-- NARUTO -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="action ninja">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=NARUTO"
                         alt="Naruto poster">

                    <div class="card-body">

                        <h4 class="card-title">Naruto</h4>

                        <p class="card-text">
                            Action | Ninja
                        </p>

                        <p class="rating">⭐ 9.0/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

            <!-- ATTACK ON TITAN -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="drama action">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=ATTACK+ON+TITAN"
                         alt="Attack on Titan poster">

                    <div class="card-body">

                        <h4 class="card-title">Attack on Titan</h4>

                        <p class="card-text">
                            Drama | Action
                        </p>

                        <p class="rating">⭐ 9.1/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

            <!-- DEMON SLAYER -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="fantasy action">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=DEMON+SLAYER"
                         alt="Demon Slayer poster">

                    <div class="card-body">

                        <h4 class="card-title">Demon Slayer</h4>

                        <p class="card-text">
                            Fantasy | Action
                        </p>

                        <p class="rating">⭐ 9.2/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

            <!-- JUJUTSU KAISEN -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="supernatural action">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=JUJUTSU+KAISEN"
                         alt="Jujutsu Kaisen poster">

                    <div class="card-body">

                        <h4 class="card-title">Jujutsu Kaisen</h4>

                        <p class="card-text">
                            Supernatural | Action
                        </p>

                        <p class="rating">⭐ 8.9/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

            <!-- DRAGON BALL -->
            <div class="col-lg-4 col-md-6 anime-item"
                 data-genres="adventure fighting">

                <div class="anime-card">

                    <img src="https://placehold.co/400x500/191927/00ffaa?text=DRAGON+BALL"
                         alt="Dragon Ball poster">

                    <div class="card-body">

                        <h4 class="card-title">Dragon Ball</h4>

                        <p class="card-text">
                            Adventure | Fighting
                        </p>

                        <p class="rating">⭐ 9.0/10</p>

                        <a href="/findAll" class="btn btn-details w-100">
                            View Details
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </section>

    <!-- ABOUT SECTION -->
    <section class="container py-5" id="about">

        <h2 class="highlight">
            About AnimeVerse
        </h2>

        <p>
            AnimeVerse is your destination to explore anime.
            Discover popular anime, explore different genres
            and find your next favourite series.
        </p>

    </section>

    <!-- FOOTER -->
    <footer class="text-center py-4">

        <p class="mb-0">
            &copy; 2026 AnimeVerse | All Rights Reserved
        </p>

    </footer>

    <!-- BOOTSTRAP JAVASCRIPT -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

    <!-- SEARCH AND GENRE FILTER -->
    <script>

        document.addEventListener("DOMContentLoaded", function () {

            const searchInput =
                document.getElementById("animeSearch");

            const genreFilter =
                document.getElementById("genreFilter");

            const animeItems =
                document.querySelectorAll(".anime-item");

            const noResults =
                document.getElementById("noResults");

            function filterAnime() {

                const searchValue =
                    searchInput.value.toLowerCase().trim();

                const selectedGenre =
                    genreFilter.value.toLowerCase();

                let visibleCount = 0;

                animeItems.forEach(function (item) {

                    const animeName =
                        item.querySelector(".card-title")
                            .textContent.toLowerCase();

                    const animeDetails =
                        item.querySelector(".card-text")
                            .textContent.toLowerCase();

                    const genres =
                        (item.dataset.genres || "").split(/\s+/);

                    const matchesSearch =
                        animeName.includes(searchValue) ||
                        animeDetails.includes(searchValue);

                    const matchesGenre =
                        selectedGenre === "all" ||
                        genres.includes(selectedGenre);

                    const isVisible =
                        matchesSearch && matchesGenre;

                    item.style.display =
                        isVisible ? "" : "none";

                    if (isVisible) {
                        visibleCount++;
                    }

                });

                noResults.style.display =
                    visibleCount === 0 ? "block" : "none";

            }

            searchInput.addEventListener("input", filterAnime);

            genreFilter.addEventListener("change", filterAnime);

        });

    </script>

</body>
</html>
