<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
String currentPage = request.getServletPath();
%>


<aside class="glis-sidebar">


	<ul class="sidebar-nav">
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/dashboard"
			class="nav-link <%= currentPage.contains("dashboard") ? "active" : "" %>">
				<i class="bi bi-grid-fill nav-icon"></i> <span>Dashboard</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/inbox"
			class="nav-link <%= currentPage.contains("inbox") ? "active" : "" %>">
				<i class="bi bi-envelope nav-icon"></i> <span>Inbox</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/calendar"
			class="nav-link <%= currentPage.contains("calendar") ? "active" : "" %>">
				<i class="bi bi-calendar-check nav-icon"></i> <span>Calendar
					& Todos</span>
		</a></li>
	</ul>

	<div class="sidebar-section-label">RECRUITMENT</div>
	<ul class="sidebar-nav">
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/jobs"
			class="nav-link <%= currentPage.contains("jobs") ? "active" : "" %>">
				<i class="bi bi-briefcase nav-icon"></i> <span>Jobs</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/candidates"
			class="nav-link <%= currentPage.contains("candidates") ? "active" : "" %>">
				<i class="bi bi-people nav-icon"></i> <span>Candidates</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/referrals"
			class="nav-link <%= currentPage.contains("referrals") ? "active" : "" %>">
				<i class="bi bi-share nav-icon"></i> <span>My Referrals</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/career-site"
			class="nav-link <%= currentPage.contains("career") ? "active" : "" %>">
				<i class="bi bi-globe nav-icon"></i> <span>Career Site</span>
		</a></li>
	</ul>


	<div class="sidebar-section-label">ORGANIZATION</div>
	<ul class="sidebar-nav">
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/career-site-org"
			class="nav-link active-org <%= currentPage.contains("career-site-org") ? "active" : "" %>">
				<i class="bi bi-person-circle nav-icon"></i> <span>Career
					Site</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/structure"
			class="nav-link <%= currentPage.contains("structure") ? "active" : "" %>">
				<i class="bi bi-diagram-3 nav-icon"></i> <span>Structure</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/report"
			class="nav-link <%= currentPage.contains("report") ? "active" : "" %>">
				<i class="bi bi-bar-chart nav-icon"></i> <span>Report</span>
		</a></li>
		<li class="nav-item"><a
			href="${pageContext.request.contextPath}/setting"
			class="nav-link <%= currentPage.contains("setting") ? "active" : "" %>">
				<i class="bi bi-gear nav-icon"></i> <span>Setting</span>
		</a></li>
	</ul>

</aside>

