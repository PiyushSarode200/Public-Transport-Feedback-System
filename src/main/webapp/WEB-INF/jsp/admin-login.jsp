<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Portal Authentication</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            color: #f8fafc;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            overflow: hidden;
        }

        /* Ambient glowing orbs */
        .orb-1 { position: absolute; width: 400px; height: 400px; background: radial-gradient(circle, rgba(99,102,241,0.4) 0%, rgba(0,0,0,0) 70%); top: -100px; left: -100px; z-index: 0; }
        .orb-2 { position: absolute; width: 500px; height: 500px; background: radial-gradient(circle, rgba(239,68,68,0.2) 0%, rgba(0,0,0,0) 70%); bottom: -150px; right: -150px; z-index: 0; }

        .admin-card {
            background: rgba(30, 41, 59, 0.6);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 45px 40px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.5);
            z-index: 1;
            transform: translateY(0);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .admin-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 35px 60px -15px rgba(0,0,0,0.6);
        }

        .input-group-text {
            background-color: rgba(15, 23, 42, 0.5);
            border: 1px solid rgba(255,255,255,0.1);
            border-right: none;
            color: #94a3b8;
        }
        .form-control {
            background-color: rgba(15, 23, 42, 0.5);
            border: 1px solid rgba(255,255,255,0.1);
            border-left: none;
            color: white;
            border-radius: 0 8px 8px 0;
            padding-left: 0;
        }
        .form-control:focus {
            background-color: rgba(15, 23, 42, 0.8);
            color: white;
            border-color: rgba(255,255,255,0.1);
            box-shadow: none;
        }
        .input-group:focus-within .input-group-text, 
        .input-group:focus-within .form-control {
            border-color: #6366f1;
            color: white;
        }
        .form-label { color: #cbd5e1; font-weight: 500; font-size: 0.85rem; letter-spacing: 0.02em; }
        
        .btn-custom {
            background: linear-gradient(90deg, #4f46e5 0%, #7c3aed 100%);
            border: none;
            color: white;
            transition: opacity 0.2s;
        }
        .btn-custom:hover { opacity: 0.9; color: white; }
    </style>
</head>
<body>
    <div class="orb-1"></div>
    <div class="orb-2"></div>

    <div class="admin-card">
        <div class="text-center mb-5">
            <div class="d-inline-block bg-white rounded-circle p-3 mb-3 shadow-lg">
                <i class="bi bi-shield-lock-fill text-indigo" style="font-size: 2.2rem; color: #4f46e5;"></i>
            </div>
            <h3 class="fw-bold m-0" style="color: #f8fafc;">Secure Admin Access</h3>
            <small style="color: #94a3b8;">Central Management Dashboard</small>
        </div>
        
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger py-2 text-center rounded border-0 bg-danger bg-opacity-25 text-white" style="font-size: 0.9rem;">
                <i class="bi bi-exclamation-triangle-fill me-2"></i> Authentication Failed
            </div>
        </c:if>

        <form action="/admin/login" method="post">
            <div class="mb-4">
                <label class="form-label">Administrator ID</label>
                <div class="input-group">
                    <span class="input-group-text rounded-start-2"><i class="bi bi-person-fill"></i></span>
                    <input type="text" class="form-control py-2" name="username" placeholder="Enter username" required>
                </div>
            </div>
            <div class="mb-5">
                <label class="form-label">Passcode</label>
                <div class="input-group">
                    <span class="input-group-text rounded-start-2"><i class="bi bi-key-fill"></i></span>
                    <input type="password" class="form-control py-2" name="password" placeholder="Enter password" required>
                </div>
            </div>
            <button type="submit" class="btn btn-custom w-100 py-3 fw-bold rounded-3 shadow mt-2 d-flex justify-content-center align-items-center">
                Authenticate <i class="bi bi-arrow-right-short fs-4 ms-1"></i>
            </button>
        </form>
        
        <div class="text-center mt-5">
            <a href="/" class="text-decoration-none small" style="color: #64748b; transition: color 0.2s;"><i class="bi bi-house-door-fill me-1"></i> Return to Public Site</a>
        </div>
    </div>
</body>
</html>
