<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Candidate</title>
    
    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    
    <style>
        body {
            background: #F9F7F4;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
        .card {
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
        }
        .form-label {
            font-weight: 500;
            color: #1A1A2E;
        }
        .btn-primary-glis {
            background: #E8733A;
            border: none;
            padding: 10px 24px;
            font-weight: 600;
        }
        .btn-primary-glis:hover {
            background: #C75E27;
        }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-semibold">Add New Candidate</h2>
                <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-light">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>
            </div>

            <div class="card">
                <div class="card-body p-4">
                <form id="addCandidateForm" method="post" action="AddCandidate">
                        
                        <div class="row">
                            <!-- Full Name -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Full Name <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="name" required>
                            </div>
                            
                            <!-- Position -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Position</label>
                                <input type="text" class="form-control" name="position" placeholder="Enter Your Position...">
                            </div>
                        </div>

                        <div class="row">
                            <!-- Department -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Department <span class="text-danger">*</span></label>
                                <select class="form-select" name="department" required>
                                    <option value="">Select Department</option>
                                    <option value="Design Team">Design Team</option>
                                    <option value="Marketing">Marketing</option>
                                    <option value="SEO">SEO</option>
                                    <option value="Product Design">Product Design</option>
                                    <option value="UI/UX Design">UI/UX Design</option>
                                    <option value="Data Visual">Data Visual</option>
                                </select>
                            </div>
                            
                          
                        </div>

                        <div class="row">
                            <!-- Email -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" class="form-control" name="email" placeholder="Enter Email..">
                            </div>
                            
                            <!-- Phone -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phone Number</label>
                                <input type="tel" class="form-control" name="phone">
                            </div>
                        </div>

                        <!-- Profile Picture -->
                     <!--   <div class="mb-4">
                            <label class="form-label">Profile Picture</label>
                            <input type="file" class="form-control" name="profileImage" accept="image/*">
                        </div> -->

                        <div class="d-flex justify-content-end gap-3 mt-4">
                            <a href="layout.jsp" 
                               class="btn btn-light px-4">Cancel</a>
                            <button type="submit" class="btn btn-primary-glis">
                                <i class="bi bi-plus-lg"></i> Add Candidate
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>