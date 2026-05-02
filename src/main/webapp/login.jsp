<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – Patient Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background: linear-gradient(135deg, #0f4c81, #1a8fe3); min-height: 100vh;
               display: flex; align-items: center; justify-content: center; }
        .card { border: none; border-radius: 16px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); }
        .card-header { background: #0f4c81; border-radius: 16px 16px 0 0 !important;
                       color: #fff; text-align: center; padding: 2rem; }
        .card-header h3 { margin: 0; font-weight: 700; }
        .card-header p  { margin: 4px 0 0; opacity: .8; font-size: .9rem; }
        .btn-login { background: #0f4c81; border: none; font-weight: 600; letter-spacing: .5px; }
        .btn-login:hover { background: #0a3561; }
        .input-group-text { background: #e9f0fb; border-right: none; }
        .form-control { border-left: none; }
        .form-control:focus { box-shadow: none; border-color: #ced4da; }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-sm-8 col-md-6 col-lg-4">
            <div class="card">
                <div class="card-header">
                    <i class="bi bi-hospital fs-1"></i>
                    <h3>Patient Portal</h3>
                    <p>Sign in to continue</p>
                </div>
                <div class="card-body p-4">

                    <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger d-flex align-items-center" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                    <form action="<%= request.getContextPath() %>/login" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Username</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-person"></i></span>
                                <input type="text" name="username" class="form-control"
                                       placeholder="Enter username" required autofocus>
                            </div>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-semibold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                <input type="password" name="password" class="form-control"
                                       placeholder="Enter password" required>
                            </div>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-login btn-primary btn-lg">
                                <i class="bi bi-box-arrow-in-right me-1"></i> Login
                            </button>
                        </div>
                    </form>

                    <p class="text-center text-muted mt-3 small">Default: admin / admin123</p>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
