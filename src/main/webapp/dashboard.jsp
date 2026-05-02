<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.patient.model.Patient" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard – Patient Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background: #f0f4f8; }
        .navbar { background: #0f4c81 !important; }
        .navbar-brand, .nav-link { color: #fff !important; }
        .stat-card { border-left: 5px solid #0f4c81; border-radius: 10px; }
        .table-card { border-radius: 12px; overflow: hidden; }
        .table thead { background: #0f4c81; color: #fff; }
        .badge-male   { background: #0d6efd; }
        .badge-female { background: #d63384; }
        .btn-sm { border-radius: 6px; }
        .search-box input { border-radius: 8px 0 0 8px; }
        .search-box button { border-radius: 0 8px 8px 0; }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg shadow-sm">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold fs-5" href="#">
            <i class="bi bi-hospital me-2"></i>Patient Management System
        </a>
        <div class="d-flex align-items-center gap-3">
            <span class="text-white-50 small">
                <i class="bi bi-person-circle me-1"></i>
                Welcome, <strong class="text-white"><%= session.getAttribute("loggedUser") %></strong>
            </span>
            <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-light btn-sm">
                <i class="bi bi-box-arrow-right me-1"></i>Logout
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid px-4 py-4">

    <!-- Flash message -->
    <% if (session.getAttribute("msg") != null) { %>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i><%= session.getAttribute("msg") %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% session.removeAttribute("msg"); %>
    <% } %>

    <!-- Stats row -->
    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-lg-3">
            <div class="card stat-card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-0 small">Total Patients</p>
                        <h3 class="fw-bold mb-0">${patients.size()}</h3>
                    </div>
                    <i class="bi bi-people-fill fs-1 text-primary opacity-25"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Table Card -->
    <div class="card table-card shadow-sm">
        <div class="card-header bg-white py-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
            <h5 class="mb-0 fw-semibold"><i class="bi bi-table me-2 text-primary"></i>Patient Records</h5>
            <div class="d-flex gap-2 flex-wrap">
                <!-- Search -->
                <form action="<%= request.getContextPath() %>/patients" method="get" class="d-flex search-box">
                    <input type="hidden" name="action" value="search">
                    <input type="text" name="keyword" class="form-control form-control-sm"
                           placeholder="Search name / disease / doctor"
                           value="${keyword}" style="min-width:220px">
                    <button type="submit" class="btn btn-primary btn-sm px-3">
                        <i class="bi bi-search"></i>
                    </button>
                </form>
                <!-- Clear search -->
                <c:if test="${not empty keyword}">
                    <a href="<%= request.getContextPath() %>/patients" class="btn btn-outline-secondary btn-sm">
                        <i class="bi bi-x-circle me-1"></i>Clear
                    </a>
                </c:if>
                <!-- Add button -->
                <a href="<%= request.getContextPath() %>/patients?action=add" class="btn btn-success btn-sm">
                    <i class="bi bi-plus-circle me-1"></i>Add Patient
                </a>
            </div>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Age</th>
                            <th>Gender</th>
                            <th>Disease</th>
                            <th>Doctor</th>
                            <th>Admit Date</th>
                            <th>Contact</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty patients}">
                                <tr>
                                    <td colspan="9" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                        No patients found.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="p" items="${patients}" varStatus="s">
                                    <tr>
                                        <td><span class="text-muted small">${s.index + 1}</span></td>
                                        <td class="fw-semibold">${p.name}</td>
                                        <td>${p.age}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${p.gender == 'Male'}">
                                                    <span class="badge badge-male">${p.gender}</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-female">${p.gender}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${p.disease}</td>
                                        <td>${p.doctor}</td>
                                        <td>${p.admitDate}</td>
                                        <td>${p.contact}</td>
                                        <td class="text-center">
                                            <a href="<%= request.getContextPath() %>/patients?action=edit&id=${p.id}"
                                               class="btn btn-warning btn-sm me-1">
                                                <i class="bi bi-pencil-fill"></i>
                                            </a>
                                            <a href="<%= request.getContextPath() %>/patients?action=delete&id=${p.id}"
                                               class="btn btn-danger btn-sm"
                                               onclick="return confirm('Delete this patient?')">
                                                <i class="bi bi-trash-fill"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
