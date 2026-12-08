<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="java.util.List, java.util.ArrayList, com.mvc.model.User" %>
		<% User loggedInUser=(User) session.getAttribute("loggedInUser"); if (loggedInUser==null ||
			!"ADMIN".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath() + "/login" );
			return; } List<User> userList = new ArrayList<>();
				Object rawList = request.getAttribute("userList");
				if (rawList instanceof List
				<?>) {
        for (Object item : (List<?>) rawList) {
				if (item instanceof User) {
				userList.add((User) item);
				}
				}
				}
				%>
				<!DOCTYPE html>
				<html lang="en">

				<head>
					<meta charset="UTF-8">
					<meta name="viewport" content="width=device-width, initial-scale=1.0">
					<title>Registered Users - AnimeVerse</title>
					<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
						rel="stylesheet">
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
					</style>
				</head>

				<body>

					<!-- NAVBAR -->
					<nav class="navbar navbar-expand-lg navbar-dark mb-4">
						<div class="container">
							<a class="navbar-brand" href="/">AnimeVerse</a>
							<div class="d-flex align-items-center gap-2">
								<a href="/adminDashboard" class="btn btn-sm btn-outline-light-custom">Dashboard</a>
								<a href="/findAll" class="btn btn-sm btn-outline-light-custom">All Anime</a>
								<a href="/logout" class="btn btn-sm btn-outline-light-custom">Logout</a>
							</div>
						</div>
					</nav>

					<!-- MAIN CONTENT -->
					<div class="container pb-5">
						<div class="panel-card p-4 mb-4">
							<div
								class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
								<div>
									<h2 class="mb-1">Registered Users</h2>
									<p class="mb-0 muted-light">
										Showing <strong class="accent-text">
											<%= userList.size() %>
										</strong> user account(s) from MySQL.
									</p>
								</div>
								<div class="d-flex gap-2">
									<a href="/adminDashboard" class="btn btn-outline-light-custom">Back to Admin
										Dashboard</a>
								</div>
							</div>
						</div>

						<div class="panel-card p-3 p-md-4">
							<div class="table-responsive">
								<table class="table table-dark-custom table-striped table-hover align-middle mb-0">
									<thead>
										<tr>
											<th class="text-white">ID</th>
											<th class="text-white">Name</th>
											<th class="text-white">Email</th>
											<th class="text-white">Role</th>
										</tr>
									</thead>
									<tbody>
										<% if (userList.isEmpty()) { %>
											<tr>
												<td colspan="4" class="text-center py-4 muted-light">
													No users found in the database.
												</td>
											</tr>
											<% } else { for (User u : userList) { %>
												<tr>
													<td>
														<%= u.getId() %>
													</td>
													<td><strong>
															<%= u.getName() %>
														</strong></td>
													<td>
														<%= u.getEmail() %>
													</td>
													<td>
														<% if ("ADMIN".equals(u.getRole())) { %>
															<span class="badge bg-success text-white">
																<%= u.getRole() %>
															</span>
															<% } else { %>
																<span class="badge bg-secondary text-white">
																	<%= u.getRole() %>
																</span>
																<% } %>
													</td>
												</tr>
												<% } } %>
									</tbody>
								</table>
							</div>
						</div>
					</div>

					<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
				</body>

				</html>