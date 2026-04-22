<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | TransportConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(rgba(15, 23, 42, 0.7), rgba(15, 23, 42, 0.7)), 
                        url('https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?q=80&w=2000&auto=format&fit=crop') no-repeat center center;
            background-size: cover;
            color: #ffffff;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 24px;
            padding: 45px 40px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.5);
            transition: transform 0.3s ease;
        }
        .glass-card:hover { transform: translateY(-5px); }

        .input-group-text {
            background-color: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-right: none;
            color: #f8fafc;
        }
        .form-control {
            background-color: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-left: none;
            color: white;
            border-radius: 0 8px 8px 0;
        }
        .form-control::placeholder { color: rgba(255, 255, 255, 0.6); }
        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
            border-color: rgba(255, 255, 255, 0.4);
            box-shadow: none;
        }
        .input-group:focus-within .input-group-text, 
        .input-group:focus-within .form-control {
            border-color: #10b981;
            color: white;
        }
        .form-label { color: #f8fafc; font-weight: 500; font-size: 0.85rem; letter-spacing: 0.02em; }
        
        .btn-custom {
            background: linear-gradient(90deg, #059669 0%, #10b981 100%);
            border: none;
            color: white;
            transition: all 0.2s;
        }
        .btn-custom:hover { opacity: 0.9; color: white; transform: scale(1.02); }
    </style>
</head>
<body>

<div class="glass-card">
    <div class="text-center mb-5">
        <div class="d-inline-block bg-white bg-opacity-10 rounded-circle p-3 mb-3 border border-light border-opacity-25 shadow-lg">
            <i class="bi bi-person-lines-fill text-white" style="font-size: 2.2rem;"></i>
        </div>
        <h3 class="fw-bold m-0 text-white">Create Account</h3>
        <small class="text-white-50">Join us to share network feedback.</small>
    </div>
    
    <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger py-2 text-center rounded border-0 bg-danger bg-opacity-25 text-white" style="font-size: 0.85rem;">
            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${errorMsg}
        </div>
    </c:if>

    <form action="/user/signup" method="post">
        <div class="mb-4">
            <label class="form-label">Choose Passenger ID</label>
            <div class="input-group">
                <span class="input-group-text rounded-start-2"><i class="bi bi-person-plus"></i></span>
                <input type="text" class="form-control py-2 text-white" name="username" placeholder="Username" required>
            </div>
        </div>

        <div class="mb-5">
            <label class="form-label">Establish Security Key</label>
            <div class="input-group">
                <span class="input-group-text rounded-start-2"><i class="bi bi-key"></i></span>
                <input type="password" class="form-control py-2 text-white" name="password" placeholder="Password" required>
            </div>
        </div>

        <button type="submit" class="btn btn-custom w-100 py-3 fw-bold rounded-3 shadow mt-2 d-flex justify-content-center align-items-center">
            Register Account <i class="bi bi-arrow-right-short fs-4 ms-1"></i>
        </button>
    </form>
    
    <div class="text-center mt-4">
        <a href="/user/login" class="text-decoration-none small text-success fw-semibold" style="color: #6ee7b7 !important;">Already Active? Proceed to Login</a>
    </div>

    <div class="text-center mt-3">
        <a href="/" class="text-decoration-none text-white-50 small" style="transition: color 0.2s;"><i class="bi bi-arrow-left-short me-1"></i> Return to Station</a>
    </div>
</div>

</body>
</html>
