<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Patient – Patient Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background: #f0f4f8; }
        .navbar { background: #0f4c81 !important; }
        .navbar-brand { color: #fff !important; }
        .form-card { border-radius: 14px; border: none; }
        .form-card .card-header { background: #0f4c81; color: #fff; border-radius: 14px 14px 0 0; }
        .btn-save { background: #0f4c81; border: none; }
        .btn-save:hover { background: #0a3561; }
    </style>
</head>
<body>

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
                    <h5 class="mb-0"><i class="bi bi-person-plus-fill me-2"></i>Add New Patient</h5>
                </div>
                <div class="card-body p-4">
                    <form action="<%= request.getContextPath() %>/patients" method="post">
                        <input type="hidden" name="action" value="add">

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Full Name <span class="text-danger">*</span></label>
                                <input type="text" name="name" class="form-control" placeholder="e.g. Ravi Sharma" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold">Age <span class="text-danger">*</span></label>
                                <input type="number" name="age" class="form-control" min="0" max="150" placeholder="e.g. 35" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label fw-semibold">Gender <span class="text-danger">*</span></label>
                                <select name="gender" class="form-select" required>
                                    <option value="" disabled selected>Select</option>
                                    <option value="Male">Male</option>
                                    <option value="Female">Female</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Disease / Condition <span class="text-danger">*</span></label>
                                <input type="text" name="disease" class="form-control" placeholder="e.g. Diabetes" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Attending Doctor <span class="text-danger">*</span></label>
                                <input type="text" name="doctor" class="form-control" placeholder="e.g. Dr. Mehta" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Admit Date <span class="text-danger">*</span></label>
                                <input type="date" name="admit_date" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Contact Number <span class="text-danger">*</span></label>
                                <input type="tel" name="contact" class="form-control"
                                       pattern="[0-9]{10}" maxlength="10" placeholder="10-digit number" required>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="<%= request.getContextPath() %>/patients" class="btn btn-outline-secondary">
                                <i class="bi bi-x-circle me-1"></i>Cancel
                            </a>
                            <button type="submit" class="btn btn-save btn-primary px-4">
                                <i class="bi bi-check-circle me-1"></i>Save Patient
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
