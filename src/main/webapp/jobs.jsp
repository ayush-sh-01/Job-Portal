<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java_work.job" %>
<%
List<java_work.job> jobs = (List<java_work.job>) request.getAttribute("jobs");
    int count = jobs != null ? jobs.size() : 0;
    if (jobs == null) jobs = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Job Portal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>

    <style>
        :root {
            --primary: #E8733A; --primary-light: #FDEEE6; --primary-dark: #C75E27;
            --sidebar-w: 220px; --navbar-h: 64px; --bg: #F9F7F4; --white: #FFFFFF;
            --text-main: #1A1A2E; --text-muted: #9A9AB0; --text-section: #B0B0C0;
            --border: #ECECF0; --shadow: 0 2px 16px rgba(0,0,0,0.07);
            --radius: 14px; --radius-sm: 8px; --font: 'Plus Jakarta Sans', sans-serif;
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: var(--font); background: var(--bg); color: var(--text-main); min-height: 100vh; }

        /* Navbar */
        .glis-navbar {
            position: fixed; top: 0; left: 0; right: 0; height: var(--navbar-h);
            background: var(--white); border-bottom: 1px solid var(--border);
            display: flex; align-items: center; padding: 0 24px; gap: 16px;
            z-index: 1000; box-shadow: var(--shadow);
        }
        .navbar-brand { min-width: var(--sidebar-w); }
        .brand-text { font-size: 1.6rem; font-weight: 700; color: var(--text-main); letter-spacing: -1px; }
        .brand-dash { color: var(--primary); }
        .navbar-search { flex: 1; max-width: 420px; }
        .search-wrapper { position: relative; display: flex; align-items: center; }
        .search-icon { position: absolute; left: 14px; color: var(--text-muted); font-size: 0.9rem; }
        .search-input {
            width: 100%; padding: 9px 16px 9px 38px; border: 1.5px solid var(--border);
            border-radius: 40px; background: var(--bg); font-family: var(--font);
            font-size: 0.875rem; color: var(--text-main); outline: none;
        }
        .search-input:focus { border-color: var(--primary); background: var(--white); }
        .search-input::placeholder { color: var(--text-muted); }
        .navbar-actions { margin-left: auto; display: flex; align-items: center; gap: 8px; }
        .nav-icon-btn {
            width: 38px; height: 38px; display: flex; align-items: center; justify-content: center;
            border-radius: 50%; background: var(--bg); border: 1.5px solid var(--border);
            cursor: pointer; font-size: 1rem; color: var(--text-main);
        }
        .nav-icon-btn:hover { background: var(--primary-light); border-color: var(--primary); color: var(--primary); }
        .notif-dot {
            width: 8px; height: 8px; background: var(--primary); border-radius: 50%;
            position: absolute; top: 6px; right: 6px; border: 2px solid var(--white);
        }
        .nav-avatar {
            width: 38px; height: 38px; border-radius: 50%; overflow: hidden;
            cursor: pointer; border: 2px solid var(--primary); position: relative;
        }
        .nav-avatar img { width: 100%; height: 100%; object-fit: cover; }
        .avatar-status {
            width: 10px; height: 10px; background: #22C55E; border-radius: 50%;
            border: 2px solid var(--white); position: absolute; bottom: 0; right: 0;
        }
        .glis-dropdown {
            border: 1px solid var(--border); border-radius: var(--radius-sm);
            box-shadow: var(--shadow); font-size: 0.875rem; font-family: var(--font); min-width: 160px;
        }
        .glis-dropdown .dropdown-item { padding: 8px 16px; color: var(--text-main); }
        .glis-dropdown .dropdown-item:hover { background: var(--primary-light); color: var(--primary); }

        /* Sidebar */
        .glis-sidebar {
            position: fixed; top: var(--navbar-h); left: 0; bottom: 0;
            width: var(--sidebar-w); background: var(--white);
            border-right: 1px solid var(--border); padding: 20px 12px;
            overflow-y: auto; z-index: 900;
        }
        .sidebar-section-label {
            font-size: 0.68rem; font-weight: 600; letter-spacing: 1.2px;
            color: var(--text-section); padding: 16px 12px 6px; text-transform: uppercase;
        }
        .sidebar-nav { list-style: none; padding: 0; margin: 0; }
        .sidebar-nav .nav-item { margin-bottom: 2px; }
        .sidebar-nav .nav-link {
            display: flex; align-items: center; gap: 11px; padding: 10px 14px;
            border-radius: var(--radius-sm); font-size: 0.875rem; font-weight: 500;
            color: var(--text-muted); text-decoration: none; transition: background 0.18s, color 0.18s;
        }
        .sidebar-nav .nav-link:hover,
        .sidebar-nav .nav-link.active { background: var(--primary-light); color: var(--primary); font-weight: 600; }
        .nav-icon { font-size: 1rem; width: 18px; text-align: center; flex-shrink: 0; }

        /* Content */
        .glis-content {
            margin-left: var(--sidebar-w); margin-top: var(--navbar-h);
            padding: 28px 30px; min-height: calc(100vh - var(--navbar-h));
        }

        /* Page Header */
        .page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 28px; }
        .page-title { font-size: 1.6rem; font-weight: 700; }
        .page-title span { color: var(--primary); font-weight: 800; }
        .header-actions { display: flex; align-items: center; gap: 10px; }

        /* Buttons */
        .btn-filter-glis {
            background: var(--white); color: var(--text-main); border: 1.5px solid var(--border);
            border-radius: 8px; padding: 9px 16px; font-family: var(--font); font-size: 0.875rem;
            font-weight: 500; display: inline-flex; align-items: center; gap: 6px;
            cursor: pointer; transition: border-color 0.2s; text-decoration: none;
        }
        .btn-filter-glis:hover { border-color: var(--primary); color: var(--primary); }
        .btn-primary-glis {
            background: var(--primary); color: #fff; border: none; border-radius: 8px;
            padding: 9px 18px; font-family: var(--font); font-size: 0.875rem; font-weight: 600;
            display: inline-flex; align-items: center; gap: 6px; cursor: pointer;
            transition: background 0.2s, transform 0.1s; text-decoration: none;
        }
        .btn-primary-glis:hover { background: var(--primary-dark); color: #fff; transform: translateY(-1px); }

        /* Jobs Grid */
        .jobs-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; }

        /* Job Card */
        .job-card {
            background: var(--white); border-radius: var(--radius); border: 1px solid var(--border);
            padding: 22px; box-shadow: var(--shadow); transition: transform 0.2s, box-shadow 0.2s;
            display: flex; flex-direction: column; gap: 14px;
        }
        .job-card:hover { transform: translateY(-3px); box-shadow: 0 6px 24px rgba(0,0,0,0.10); }

        .job-card-top { display: flex; align-items: flex-start; justify-content: space-between; }
        .job-icon-box {
            width: 46px; height: 46px; border-radius: 10px; background: var(--primary-light);
            display: flex; align-items: center; justify-content: center;
            font-size: 1.3rem; color: var(--primary);
        }
        .btn-delete {
            background: none; border: none; cursor: pointer; color: var(--text-muted);
            font-size: 1rem; padding: 4px; border-radius: 6px; transition: background 0.15s, color 0.15s;
        }
        .btn-delete:hover { background: #FEE2E2; color: #DC2626; }

        .job-title { font-size: 1rem; font-weight: 700; color: var(--text-main); margin-bottom: 2px; }
        .job-dept  { font-size: 0.78rem; color: var(--text-muted); }

        .job-tags { display: flex; flex-wrap: wrap; gap: 6px; }
        .tag { padding: 3px 10px; border-radius: 20px; font-size: 0.72rem; font-weight: 600; background: var(--bg); border: 1px solid var(--border); color: var(--text-muted); }
        .tag-open     { background: #D1FAE5; color: #065F46; border-color: #A7F3D0; }
        .tag-closed   { background: #FEE2E2; color: #991B1B; border-color: #FECACA; }
        .tag-paused   { background: #FEF3C7; color: #92400E; border-color: #FDE68A; }
        .tag-full     { background: var(--primary-light); color: var(--primary); border-color: #F9CDB5; }
        .tag-part     { background: #EDE9FE; color: #5B21B6; border-color: #DDD6FE; }
        .tag-contract { background: #E0F2FE; color: #0369A1; border-color: #BAE6FD; }
        .tag-intern   { background: #FCE7F3; color: #9D174D; border-color: #FBCFE8; }

        .job-location {
            display: flex; align-items: center; gap: 6px; font-size: 0.8rem; color: var(--text-muted);
            padding-top: 10px; border-top: 1px solid var(--border);
        }
        .job-location i { color: var(--primary); }
        .job-date { font-size: 0.72rem; color: var(--text-muted); margin-left: auto; }

        .empty-state { text-align: center; padding: 80px 20px; color: var(--text-muted); }
        .empty-state i { font-size: 3rem; margin-bottom: 12px; display: block; }

        /* Modal */
        .modal-content { border-radius: var(--radius); border: none; font-family: var(--font); }
        .modal-header { border-bottom: 1px solid var(--border); padding: 20px 24px; }
        .modal-title { font-weight: 700; font-size: 1.05rem; }
        .modal-body { padding: 24px; }
        .modal-footer { border-top: 1px solid var(--border); padding: 16px 24px; }
        .form-label { font-size: 0.825rem; font-weight: 600; color: var(--text-main); margin-bottom: 5px; }
        .form-control, .form-select {
            border: 1.5px solid var(--border); border-radius: var(--radius-sm);
            font-family: var(--font); font-size: 0.875rem; padding: 9px 12px;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary); box-shadow: 0 0 0 3px rgba(232,115,58,0.1);
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>
<%@ include file="sidebar.jsp" %>

<main class="glis-content">

    <!-- Page Header -->
    <div class="page-header">
        <h1 class="page-title"><span><%= count %></span> Job<%= count != 1 ? "s" : "" %></h1>
        <div class="header-actions">
            <button class="btn-filter-glis">
                <i class="bi bi-funnel"></i> Filter
            </button>
            <button class="btn-primary-glis" data-bs-toggle="modal" data-bs-target="#addJobModal">
                <i class="bi bi-plus-lg"></i> Add Job
            </button>
        </div>
    </div>

    <!-- Jobs Grid -->
    <% if (jobs.isEmpty()) { %>
        <div class="empty-state">
            <i class="bi bi-briefcase"></i>
            <p>No jobs yet. Click <strong>Add Job</strong> to post one!</p>
        </div>
    <% } else { %>
        <div class="jobs-grid">
            <% for (job job : jobs) {
                String statusClass = "tag-open";
                if ("closed".equals(job.getStatus()))  statusClass = "tag-closed";
                if ("paused".equals(job.getStatus()))  statusClass = "tag-paused";

                String typeClass = "tag-full";
                if ("part-time".equals(job.getJobType()))  typeClass = "tag-part";
                if ("contract".equals(job.getJobType()))   typeClass = "tag-contract";
                if ("internship".equals(job.getJobType())) typeClass = "tag-intern";
            %>
            <div class="job-card">

                <!-- Top: Icon + Delete -->
                <div class="job-card-top">
                    <div class="job-icon-box">
                        <i class="bi bi-briefcase-fill"></i>
                    </div>
                    <!-- DELETE → posts to DeleteJob servlet with job id -->
                    <a href="${pageContext.request.contextPath}/DeleteJob?id=<%= job.getId() %>"
                       class="btn-delete"
                       onclick="return confirm('Delete this job?')">
                        <i class="bi bi-trash3"></i>
                    </a>
                </div>

                <!-- Title + Department -->
                <div>
                    <div class="job-title"><%= job.getTitle() %></div>
                  
                </div>

                <!-- Status + Type Tags -->
                <div class="job-tags">
                    <span class="tag <%= statusClass %>">
                        <%= job.getStatus() != null ? job.getStatus().toUpperCase() : "OPEN" %>
                    </span>
                    <span class="tag <%= typeClass %>">
                        <%= job.getJobType() != null ? job.getJobType().replace("-"," ").toUpperCase() : "—" %>
                    </span>
                </div>

                <!-- Location + Date -->
                <div class="job-location">
                    <i class="bi bi-geo-alt-fill"></i>
                    <%= job.getLocation() != null ? job.getLocation() : "Remote" %>
                    <span class="job-date">
                        <i class="bi bi-calendar3 me-1"></i>
                     
                    </span>
                </div>

            </div>
            <% } %>
        </div>
    <% } %>

</main>

<!-- ADD JOB MODAL -->
<div class="modal fade" id="addJobModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="bi bi-briefcase-fill me-2" style="color:var(--primary)"></i>Post New Job
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- form posts to AddJob servlet (same pattern as AddCandidate) -->
            <form action="${pageContext.request.contextPath}/AddJob" method="post">
                <div class="modal-body">
                    <div class="row g-3">

                        <div class="col-12">
                            <label class="form-label">Job Title *</label>
                            <input type="text" name="title" class="form-control"
                                   placeholder="e.g. Senior UI Designer" required/>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Department *</label>
                            <select name="department" class="form-select" required>
                                <option value="">Select Department</option>
                                <option value="1">Design Team</option>
                                <option value="2">Marketing</option>
                                <option value="3">SEO</option>
                                <option value="4">Data Visual</option>
                                <option value="5">Product Design</option>
                                <option value="6">UI/UX Design</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" class="form-control"
                                   placeholder="e.g. Remote, Indore"/>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Job Type</label>
                            <select name="jobType" class="form-select">
                                <option value="full-time">Full Time</option>
                                <option value="part-time">Part Time</option>
                                <option value="contract">Contract</option>
                                <option value="internship">Internship</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select">
                                <option value="open">Open</option>
                                <option value="paused">Paused</option>
                                <option value="closed">Closed</option>
                            </select>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Posted Date</label>
                            <input type="date" name="postedDate" class="form-control"/>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn-filter-glis" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn-primary-glis">
                        <i class="bi bi-plus-lg"></i> Post Job
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>