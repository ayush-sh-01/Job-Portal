<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java_work.Employee"%>
<%
List<Employee> employees = (List<Employee>) request.getAttribute("employees");
int count = (employees != null) ? (Integer) request.getAttribute("count") : 0;
if (employees == null)
	employees = new ArrayList<>();
String selectedDept = (String) request.getAttribute("selectedDept");
if (selectedDept == null)
	selectedDept = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Glis - Candidates</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" />
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap"
	rel="stylesheet" />

<style>
:root {
	--primary: #E8733A;
	--primary-light: #FDEEE6;
	--primary-dark: #C75E27;
	--sidebar-w: 220px;
	--navbar-h: 64px;
	--bg: #F9F7F4;
	--white: #FFFFFF;
	--text-main: #1A1A2E;
	--text-muted: #9A9AB0;
	--text-section: #B0B0C0;
	--border: #ECECF0;
	--shadow: 0 2px 16px rgba(0, 0, 0, 0.07);
	--radius: 14px;
	--radius-sm: 8px;
	--font: 'Plus Jakarta Sans', sans-serif;
}

*, *::before, *::after {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: var(--font);
	background: var(--bg);
	color: var(--text-main);
	min-height: 100vh;
}

/* ── NAVBAR ── */
.glis-navbar {
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	height: var(--navbar-h);
	background: var(--white);
	border-bottom: 1px solid var(--border);
	display: flex;
	align-items: center;
	padding: 0 24px;
	gap: 16px;
	z-index: 1000;
	box-shadow: var(--shadow);
}

.navbar-brand {
	min-width: var(--sidebar-w);
}

.brand-text {
	font-size: 1.6rem;
	font-weight: 700;
	color: var(--text-main);
	letter-spacing: -1px;
}

.brand-dash {
	color: var(--primary);
}

.navbar-search {
	flex: 1;
	max-width: 420px;
}

.search-wrapper {
	position: relative;
	display: flex;
	align-items: center;
}

.search-icon {
	position: absolute;
	left: 14px;
	color: var(--text-muted);
	font-size: 0.9rem;
}

.search-input {
	width: 100%;
	padding: 9px 16px 9px 38px;
	border: 1.5px solid var(--border);
	border-radius: 40px;
	background: var(--bg);
	font-family: var(--font);
	font-size: 0.875rem;
	color: var(--text-main);
	outline: none;
	transition: border-color 0.2s;
}

.search-input:focus {
	border-color: var(--primary);
	background: var(--white);
}

.search-input::placeholder {
	color: var(--text-muted);
}

.navbar-actions {
	margin-left: auto;
	display: flex;
	align-items: center;
	gap: 8px;
}

.nav-icon-btn {
	width: 38px;
	height: 38px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 50%;
	background: var(--bg);
	border: 1.5px solid var(--border);
	cursor: pointer;
	font-size: 1rem;
	color: var(--text-main);
	transition: background 0.2s, border-color 0.2s;
}

.nav-icon-btn:hover {
	background: var(--primary-light);
	border-color: var(--primary);
	color: var(--primary);
}

.notif-dot {
	width: 8px;
	height: 8px;
	background: var(--primary);
	border-radius: 50%;
	position: absolute;
	top: 6px;
	right: 6px;
	border: 2px solid var(--white);
}

.nav-avatar {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	overflow: hidden;
	cursor: pointer;
	border: 2px solid var(--primary);
	position: relative;
}

.nav-avatar img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.avatar-status {
	width: 10px;
	height: 10px;
	background: #22C55E;
	border-radius: 50%;
	border: 2px solid var(--white);
	position: absolute;
	bottom: 0;
	right: 0;
}

.glis-dropdown {
	border: 1px solid var(--border);
	border-radius: var(--radius-sm);
	box-shadow: var(--shadow);
	font-size: 0.875rem;
	font-family: var(--font);
	min-width: 160px;
}

.glis-dropdown .dropdown-item {
	padding: 8px 16px;
	color: var(--text-main);
}

.glis-dropdown .dropdown-item:hover {
	background: var(--primary-light);
	color: var(--primary);
}

/* ── SIDEBAR ── */
.glis-sidebar {
	position: fixed;
	top: var(--navbar-h);
	left: 0;
	bottom: 0;
	width: var(--sidebar-w);
	background: var(--white);
	border-right: 1px solid var(--border);
	padding: 20px 12px;
	overflow-y: auto;
	z-index: 900;
}

.sidebar-section-label {
	font-size: 0.68rem;
	font-weight: 600;
	letter-spacing: 1.2px;
	color: var(--text-section);
	padding: 16px 12px 6px;
	text-transform: uppercase;
}

.sidebar-nav {
	list-style: none;
	padding: 0;
	margin: 0;
}

.sidebar-nav .nav-item {
	margin-bottom: 2px;
}

.sidebar-nav .nav-link {
	display: flex;
	align-items: center;
	gap: 11px;
	padding: 10px 14px;
	border-radius: var(--radius-sm);
	font-size: 0.875rem;
	font-weight: 500;
	color: var(--text-muted);
	text-decoration: none;
	transition: background 0.18s, color 0.18s;
}

.sidebar-nav .nav-link:hover, .sidebar-nav .nav-link.active {
	background: var(--primary-light);
	color: var(--primary);
	font-weight: 600;
}

.nav-icon {
	font-size: 1rem;
	width: 18px;
	text-align: center;
	flex-shrink: 0;
}

/* ── MAIN ── */
.glis-content {
	margin-left: var(--sidebar-w);
	margin-top: var(--navbar-h);
	padding: 28px 30px;
	min-height: calc(100vh - var(--navbar-h));
}

.page-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 28px;
}

.page-title {
	font-size: 1.6rem;
	font-weight: 700;
}

.page-title span {
	color: var(--primary);
	font-weight: 800;
}

.header-actions {
	display: flex;
	align-items: center;
	gap: 10px;
}

/* ── BUTTONS ── */
.btn-filter-glis {
	background: var(--white);
	color: var(--text-main);
	border: 1.5px solid var(--border);
	border-radius: 8px;
	padding: 9px 16px;
	font-family: var(--font);
	font-size: 0.875rem;
	font-weight: 500;
	display: inline-flex;
	align-items: center;
	gap: 6px;
	cursor: pointer;
	transition: border-color 0.2s;
	text-decoration: none;
}

.btn-filter-glis:hover {
	border-color: var(--primary);
	color: var(--primary);
}

.btn-primary-glis {
	background: var(--primary);
	color: #fff;
	border: none;
	border-radius: 8px;
	padding: 9px 18px;
	font-family: var(--font);
	font-size: 0.875rem;
	font-weight: 600;
	display: inline-flex;
	align-items: center;
	gap: 6px;
	cursor: pointer;
	transition: background 0.2s, transform 0.1s;
	text-decoration: none;
}

.btn-primary-glis:hover {
	background: var(--primary-dark);
	color: #fff;
	transform: translateY(-1px);
}

/* ── FILTER SELECT ── */
.filter-select {
	border: 1.5px solid var(--border);
	border-radius: 8px;
	font-family: var(--font);
	font-size: 0.875rem;
	padding: 9px 14px;
	background: var(--white);
	color: var(--text-main);
	cursor: pointer;
	outline: none;
	transition: border-color 0.2s;
}

.filter-select:focus {
	border-color: var(--primary);
}

/* ── CARDS ── */
.emp-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
}

.emp-card {
	background: var(--white);
	border-radius: var(--radius);
	border: 1px solid var(--border);
	padding: 20px;
	box-shadow: var(--shadow);
	transition: transform 0.2s, box-shadow 0.2s;
}

.emp-card:hover {
	transform: translateY(-3px);
	box-shadow: 0 6px 24px rgba(0, 0, 0, 0.10);
}

.card-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 14px;
}

.card-avatar {
	width: 56px;
	height: 56px;
	border-radius: 50%;
	object-fit: cover;
	border: 2.5px solid var(--primary-light);
}

.card-menu {
	color: var(--text-muted);
	cursor: pointer;
	font-size: 1.1rem;
	letter-spacing: 2px;
}

.card-name {
	font-size: 0.975rem;
	font-weight: 700;
	color: var(--text-main);
	margin-bottom: 2px;
}

.card-role {
	font-size: 0.78rem;
	color: var(--text-muted);
	margin-bottom: 14px;
}

.card-info {
	margin-bottom: 14px;
	padding-bottom: 14px;
	border-bottom: 1px solid var(--border);
}

.info-label {
	font-size: 0.68rem;
	color: var(--text-muted);
	text-transform: uppercase;
	letter-spacing: 0.6px;
	margin-bottom: 2px;
}

.info-value {
	font-size: 0.8rem;
	font-weight: 600;
	color: var(--text-main);
}

.card-contact {
	display: flex;
	flex-direction: column;
	gap: 5px;
}

.contact-row {
	display: flex;
	align-items: center;
	gap: 7px;
	font-size: 0.78rem;
	color: var(--text-muted);
}

.contact-row i {
	color: var(--primary);
	font-size: 0.85rem;
}

/* ── EMPTY STATE ── */
.empty-state {
	text-align: center;
	padding: 80px 20px;
	color: var(--text-muted);
}

.empty-state i {
	font-size: 3rem;
	margin-bottom: 12px;
	display: block;
}

/* ── MODAL ── */
.modal-content {
	border-radius: var(--radius);
	border: none;
	font-family: var(--font);
}

.modal-header {
	border-bottom: 1px solid var(--border);
	padding: 20px 24px;
}

.modal-title {
	font-weight: 700;
	font-size: 1.05rem;
}

.modal-body {
	padding: 24px;
}

.modal-footer {
	border-top: 1px solid var(--border);
	padding: 16px 24px;
}

.form-label {
	font-size: 0.825rem;
	font-weight: 600;
	color: var(--text-main);
	margin-bottom: 5px;
}

.form-control, .form-select {
	border: 1.5px solid var(--border);
	border-radius: var(--radius-sm);
	font-family: var(--font);
	font-size: 0.875rem;
	padding: 9px 12px;
}

.form-control:focus, .form-select:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(232, 115, 58, 0.1);
}
</style>
</head>
<body>

	<%-- ── NAVBAR ── --%>
	<nav class="glis-navbar">
		<div class="navbar-brand">
			<span class="brand-text">JOBS<span class="brand-dash">-</span></span>
		</div>
		<div class="navbar-search">
			<div class="search-wrapper">
				<i class="bi bi-search search-icon"></i> <input type="text"
					class="search-input" placeholder="Search employee, jobs..."
					id="searchInput" />
			</div>
		</div>
		<div class="navbar-actions">
			<div class="nav-icon-btn position-relative">
				<i class="bi bi-bell"></i> <span class="notif-dot"></span>
			</div>
			<div class="nav-icon-btn">
				<i class="bi bi-grid-3x3-gap"></i>
			</div>
			<div class="nav-avatar" data-bs-toggle="dropdown"
				aria-expanded="false">
				<img
					src="https://ui-avatars.com/api/?name=Admin+User&background=E8733A&color=fff&size=80"
					alt="User" /> <span class="avatar-status"></span>
			</div>
			<ul class="dropdown-menu dropdown-menu-end glis-dropdown">
				<li><a class="dropdown-item" href="#"><i
						class="bi bi-person me-2"></i>Profile</a></li>
				<li><a class="dropdown-item" href="#"><i
						class="bi bi-gear me-2"></i>Settings</a></li>
				<li><hr class="dropdown-divider"></li>
				<li><a class="dropdown-item text-danger"
					href="${pageContext.request.contextPath}/logout"> <i
						class="bi bi-box-arrow-right me-2"></i>Logout
				</a></li>
			</ul>
		</div>
	</nav>

	<%-- ── SIDEBAR ── --%>
	<aside class="glis-sidebar">
		<ul class="sidebar-nav">
			<li class="nav-item"><a
				href="${pageContext.request.contextPath}/dashboard" class="nav-link">
					<i class="bi bi-grid nav-icon"></i> Dashboard
			</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-inbox nav-icon"></i> Inbox</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-calendar3 nav-icon"></i> Calendar & Todos</a></li>
		</ul>

		<div class="sidebar-section-label">Recruitment</div>
		<ul class="sidebar-nav">
			<li class="nav-item"><a href="${pageContext.request.contextPath}/ShowJobs" class="nav-link"><i
					class="bi bi-briefcase nav-icon"></i> Jobs</a></li>
			<li class="nav-item"><a
				href="${pageContext.request.contextPath}/candidates"
				class="nav-link active"> <i class="bi bi-people nav-icon"></i>
					Candidates
			</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-share nav-icon"></i> My Referrals</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-globe nav-icon"></i> Career Site</a></li>
		</ul>

		<div class="sidebar-section-label">Organization</div>
		<ul class="sidebar-nav">
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-building nav-icon"></i> Structure</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-bar-chart nav-icon"></i> Report</a></li>
			<li class="nav-item"><a href="#" class="nav-link"><i
					class="bi bi-gear nav-icon"></i> Setting</a></li>
		</ul>
	</aside>

	<%-- ── MAIN CONTENT ── --%>
	<main class="glis-content">

		<%-- Page Header --%>
		<div class="page-header">
			<h1 class="page-title">
				<span><%=count%></span> Employee<%=count != 1 ? "s" : ""%>
			</h1>
			<div class="header-actions">

				<%-- ── JAVA FILTER — Department Dropdown ── --%>
				<form action="${pageContext.request.contextPath}/candidates"
					method="get" class="d-flex align-items-center gap-2 mb-0">
					<select name="dept" class="filter-select"
						onchange="this.form.submit()">
						<option value="">All Departments</option>
						<option value="Design Team"
							<%=selectedDept.equals("Design Team") ? "selected" : ""%>>Design
							Team</option>
						<option value="Marketing"
							<%=selectedDept.equals("Marketing") ? "selected" : ""%>>Marketing</option>
						<option value="SEO"
							<%=selectedDept.equals("SEO") ? "selected" : ""%>>SEO</option>
						<option value="Data Visual"
							<%=selectedDept.equals("Data Visual") ? "selected" : ""%>>Data
							Visual</option>
						<option value="Product Design"
							<%=selectedDept.equals("Product Design") ? "selected" : ""%>>Product
							Design</option>
						<option value="UI/UX Design"
							<%=selectedDept.equals("UI/UX Design") ? "selected" : ""%>>UI/UX
							Design</option>
					</select>
					<%
					if (!selectedDept.isEmpty()) {
					%>
					<a href="${pageContext.request.contextPath}/candidates"
						class="btn-filter-glis"> <i class="bi bi-x"></i> Clear
					</a>
					<%
					}
					%>
				</form>

				<%-- Add Candidate Button --%>
				<button class="btn-primary-glis" data-bs-toggle="modal"
					data-bs-target="#addCandidateModal">
					<i class="bi bi-plus-lg"></i> Add Employee
				</button>
			</div>
		</div>

		<%-- Employee Cards --%>
		<%
		if (employees.isEmpty()) {
		%>
		<div class="empty-state">
			<i class="bi bi-people"></i>
			<p>
				No employees found. <strong>Add a Candidate</strong> to get started!
			</p>
		</div>
		<%
		} else {
		%>
		<div class="emp-grid" id="empGrid">
			<%
			for (Employee emp : employees) {
				String avatar = "https://ui-avatars.com/api/?name=" + emp.getName().replace(" ", "+")
				+ "&background=E8733A&color=fff&size=80";
			%>
			<div class="emp-card" data-name="<%=emp.getName().toLowerCase()%>">

				<div class="card-top">
					<img class="card-avatar" src="<%=avatar%>"
						alt="<%=emp.getName()%>" /> <span class="card-menu">•••</span>
				</div>

				<div class="card-name"><%=emp.getName()%></div>
				<div class="card-role"><%=emp.getRole() != null ? emp.getRole() : "—"%></div>

				<%-- Department Only (hireDate removed) --%>
				<div class="card-info">
					<div class="info-label">Department</div>
					<div class="info-value">
						<%=emp.getDepartmentName() != null ? emp.getDepartmentName() : "—"%>
					</div>
				</div>

				<div class="card-contact">
					<div class="contact-row">
						<i class="bi bi-envelope"></i>
						<%=emp.getEmail() != null ? emp.getEmail() : "—"%>
					</div>
					<div class="contact-row">
						<i class="bi bi-telephone"></i>
						<%=emp.getPhone() != null ? emp.getPhone() : "—"%>
					</div>
				</div>

			</div>
			<%
			}
			%>
		</div>
		<%
		}
		%>

	</main>

	<%-- ── ADD CANDIDATE MODAL ── --%>
	<div class="modal fade" id="addCandidateModal" tabindex="-1"
		aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">
						<i class="bi bi-person-plus me-2" style="color: var(--primary)"></i>Add
						New Candidate
					</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
				</div>
				<form action="${pageContext.request.contextPath}/candidates"
					method="post">
					<div class="modal-body">
						<div class="row g-3">
							<div class="col-12">
								<label class="form-label">Full Name *</label> <input type="text"
									name="name" class="form-control"
									placeholder="e.g. Bessie Cooper" required />
							</div>
							<div class="col-md-6">
								<label class="form-label">Email *</label> <input type="email"
									name="email" class="form-control"
									placeholder="email@example.com" required />
							</div>
							<div class="col-md-6">
								<label class="form-label">Phone</label> <input type="text"
									name="phone" class="form-control" placeholder="(229) 555-0109" />
							</div>
							<div class="col-md-6">
								<label class="form-label">Role</label> <input type="text"
									name="role" class="form-control"
									placeholder="e.g. Project Manager" />
							</div>
							<div class="col-md-6">
								<label class="form-label">Department *</label> <select
									name="department" class="form-select" required>
									<option value="">Select Department</option>
									<option value="Design Team">Design Team</option>
									<option value="Marketing">Marketing</option>
									<option value="SEO">SEO</option>
									<option value="Data Visual">Data Visual</option>
									<option value="Product Design">Product Design</option>
									<option value="UI/UX Design">UI/UX Design</option>
								</select>
							</div>
						</div>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn-filter-glis"
							data-bs-dismiss="modal">Cancel</button>
						<button type="submit" class="btn-primary-glis">
							<i class="bi bi-plus-lg"></i> Add Candidate
						</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<%-- ── LIVE SEARCH (naam se) ── --%>
	<script> 
    document.getElementById('searchInput').addEventListener('input', function () {
        const query = this.value.toLowerCase();
        document.querySelectorAll('.emp-card').forEach(card => {
            card.style.display = card.getAttribute('data-name').includes(query) ? 'block' : 'none';
        });
    });
</script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>