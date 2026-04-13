<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<nav class="glis-navbar">
    <div class="navbar-brand">
        <span class="brand-text">JOB<span class="brand-dash">-</span></span>
    </div>

    <div class="navbar-search">
        <div class="search-wrapper">
            <i class="bi bi-search search-icon"></i>
            <input type="text" class="search-input" placeholder="Search employee, jobs..." />
        </div>
    </div>

    <div class="navbar-actions">
        <!-- Notification Bell -->
        <div class="nav-icon-btn position-relative">
            <i class="bi bi-bell"></i>
            <span class="notif-dot"></span>
        </div>

        <!-- Settings / Grid -->
        <div class="nav-icon-btn">
            <i class="bi bi-grid-3x3-gap"></i>
        </div>

        <!-- User Avatar -->
        <div class="nav-avatar" data-bs-toggle="dropdown" aria-expanded="false">
            <img src="https://ui-avatars.com/api/?name=Admin+User&background=E8733A&color=fff&size=80" alt="User" />
            <span class="avatar-status"></span>
        </div>

        <!-- Dropdown Menu -->
        <ul class="dropdown-menu dropdown-menu-end glis-dropdown">
            <li><a class="dropdown-item" href="#"><i class="bi bi-person me-2"></i>Profile</a></li>
            <li><a class="dropdown-item" href="#"><i class="bi bi-gear me-2"></i>Settings</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
        </ul>
    </div>
</nav>
