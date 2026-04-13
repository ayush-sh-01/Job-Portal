<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- ========== YOUR PAGE CONTENT GOES HERE ========== -->
<div class="glis-content">
    <h1>Welcome to Glis Dashboard</h1>
    <p>This is the home page. The navbar and sidebar are included from layout.jsp.</p>
    
    <div style="margin-top: 30px; padding: 20px; background: white; border-radius: 12px;">
        <h2>Hello, Admin User!</h2>
        <p>Current Context Path: ${pageContext.request.contextPath}</p>
    </div>
</div>