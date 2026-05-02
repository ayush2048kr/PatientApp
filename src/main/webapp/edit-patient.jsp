<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.patient.model.Patient" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Patient – Patient Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background: #f0f4f8; }
        .navbar { background: #e67e22 !important; }
        .navbar-brand { color: #fff !important; }
        .form-card { border-radius: 14px; border: none; }
        .form-card .card-header { background: #e67e22; color: #fff; border-radius: 14px 14px 0 0; }
        .btn-update { background: #e67e22; border: none; }
        .btn-update:hover { background: #ca6f1e; }
    </style>
</head>
<body>

<%
    Patient p = (Patient) request.getAttribute("patient");
%>

<nav class="navbar shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<%= request.getContextPath() %>/patients">
            <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
        </a>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">
            <div class="card form-card shadow">
                <div class="card-header py-3">
                    <h5 class="mb-0"><i class="bi bi-pencil-square me-2"></i>Edit Patient — ID #<%= p.getId() %></h5>
                </div>
                <div class="card-body p-4">
                    <form action="<%= request.getContextPath() %>/patients" method="post">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="id"     value="<%= p.getId() %>">

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Full Name</label>
                                <input type="text" name="name" class="form-control"
                                       value="<%= p.getName() %>" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold">Age</label>
                                <input type="number" name="age" class="form-control"
                                       value="<%= p.getAge() %>" min="0" max="150" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold">Gender</label>
                                <select name="gender" class="form-select" required>
                                    <option value="Male"   <%= "Male".equals(p.getGender())   ? "selected" : "" %>>Male</option>
                                    <option value="Female" <%= "Female".equals(p.getGender()) ? "selected" : "" %>>Female</option>
                                    <option value="Other"  <%= "Other".equals(p.getGender())  ? "selected" : "" %>>Other</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Disease / Condition</label>
                                <input type="text" name="disease" class="form-control"
                                       value="<%= p.getDisease() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Attending Doctor</label>
                                <input type="text" name="doctor" class="form-control"
                                       value="<%= p.getDoctor() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Admit Date</label>
                                <input type="date" name="admit_date" class="form-control"
                                       value="<%= p.getAdmitDate() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Contact Number</label>
                                <input type="tel" name="contact" class="form-control"
                                       value="<%= p.getContact() %>"
                                       pattern="[0-9]{10}" maxlength="10" required>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="<%= request.getContextPath() %>/patients" class="btn btn-outline-secondary">
                                <i class="bi bi-x-circle me-1"></i>Cancel
                            </a>
                            <button type="submit" class="btn btn-update btn-warning text-white px-4">
                                <i class="bi bi-save me-1"></i>Update Patient
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
