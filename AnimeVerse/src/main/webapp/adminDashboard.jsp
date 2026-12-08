<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="com.mvc.model.User" %>
		<% User loggedInUser=(User) session.getAttribute("loggedInUser"); if (loggedInUser==null ||
			!"ADMIN".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath() + "/login" );
			return; } %>
			<!DOCTYPE html>
			<html lang="en">

			<head>
				<meta charset="UTF-8">
				<meta name="viewport" content="width=device-width, initial-scale=1.0">
				<title>Admin Dashboard - AnimeVerse</title>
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

					.dashboard-card {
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

					.stat-label {
						color: #b8b8d0;
						font-size: 0.9rem;
					}

					.stat-value {
						font-size: 1.75rem;
						font-weight: 700;
						color: #00ff99;
					}
				</style>
			</head>

			<body>

				<!-- NAVBAR -->
				<nav class="navbar navbar-expand-lg navbar-dark mb-4">
					<div class="container">
						<a class="navbar-brand" href="/">AnimeVerse</a>
						<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
							data-bs-target="#adminNav" aria-controls="adminNav" aria-expanded="false"
							aria-label="Toggle navigation">
							<span class="navbar-toggler-icon"></span>
						</button>

						<div class="collapse navbar-collapse" id="adminNav">
							<ul class="navbar-nav me-auto mb-2 mb-lg-0">
								<li class="nav-item">
									<a class="nav-link active" href="/adminDashboard">Dashboard</a>
								</li>
								<li class="nav-item">
									<a class="nav-link" href="/findAll">All Anime</a>
								</li>
								<li class="nav-item">
									<a class="nav-link" href="/viewUsers">Users</a>
								</li>
								<li class="nav-item">
									<a class="nav-link" href="/">Home</a>
								</li>
							</ul>

							<div class="d-flex align-items-center gap-3">
								<span class="small text-light">
									Admin: <strong class="accent-text">
										<%= loggedInUser.getName() %>
									</strong>
								</span>
								<a href="/logout" class="btn btn-sm btn-outline-light-custom">Logout</a>
							</div>
						</div>
					</div>
				</nav>

				<!-- MAIN CONTENT -->
				<div class="container pb-5">
					<div class="dashboard-card p-4 mb-4">
						<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
							<div>
								<h2 class="mb-1">Admin Control Center</h2>
								<p class="mb-0 muted-light">
									Welcome back, <span class="accent-text">
										<%= loggedInUser.getName() %>
									</span> (<%= loggedInUser.getEmail() %>) — Role: <span class="badge bg-success">
											<%= loggedInUser.getRole() %>
										</span>
								</p>
							</div>
							<div class="d-flex flex-wrap gap-2">
								<a href="addanime.jsp" class="btn btn-anime">Add Anime</a>
								<a href="/findAll" class="btn btn-anime">Manage Anime</a>
								<a href="/viewUsers" class="btn btn-outline-light-custom">View Users</a>
								<a href="/logout" class="btn btn-outline-light-custom">Logout</a>
							</div>
						</div>
					</div>

					<!-- SUMMARY CARDS -->
					<div class="row g-4 mb-4">
						<div class="col-md-4">
							<div class="dashboard-card p-4 h-100">
								<div class="stat-label">Anime Catalog</div>
								<div class="stat-value mt-1">CRUD</div>
								<p class="small muted-light mt-2 mb-3">Add, view, edit, search, and delete anime
									records in MySQL.</p>
								<a href="/findAll" class="btn btn-sm btn-anime">Open Anime List</a>
							</div>
						</div>

						<div class="col-md-4">
							<div class="dashboard-card p-4 h-100">
								<div class="stat-label">Registered Users</div>
								<div class="stat-value mt-1">ADMIN / USER</div>
								<p class="small muted-light mt-2 mb-3">View registered accounts and roles across
									AnimeVerse.</p>
								<a href="/viewUsers" class="btn btn-sm btn-anime">View Users</a>
							</div>
						</div>

						<div class="col-md-4">
							<div class="dashboard-card p-4 h-100">
								<div class="stat-label">Session Status</div>
								<div class="stat-value mt-1">Active</div>
								<p class="small muted-light mt-2 mb-3">Authenticated via HttpSession on port 2222.
								</p>
								<a href="/logout" class="btn btn-sm btn-outline-light-custom">Sign Out</a>
							</div>
						</div>
					</div>

					<!-- QUICK ACTIONS -->
					<div class="dashboard-card p-4">
						<h5 class="mb-3 accent-text">Quick Actions</h5>
						<div class="d-flex flex-wrap gap-2">
							<a href="addanime.jsp" class="btn btn-anime">Add Anime</a>
							<a href="/findAll" class="btn btn-anime">View All Anime</a>
							<a href="/viewUsers" class="btn btn-outline-light-custom">View All Users</a>
							<a href="/" class="btn btn-outline-light-custom">View Public Homepage</a>
							<a href="/logout" class="btn btn-outline-light-custom">Logout</a>
						</div>
					</div>
				</div>

				<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
			</body>

			</html>