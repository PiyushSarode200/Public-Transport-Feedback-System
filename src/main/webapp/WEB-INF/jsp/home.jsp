<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Public Transport Feedback System</title>
        <!-- Use Bootstrap 5 & Inter Font -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <style>
            body {
                font-family: 'Inter', sans-serif;
                background: linear-gradient(135deg, rgba(15, 23, 42, 0.85) 0%, rgba(30, 58, 138, 0.85) 100%),
                    url('https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?q=80&w=2000&auto=format&fit=crop') no-repeat center center;
                background-attachment: fixed;
                background-size: cover;
                color: #1e293b;
                min-height: 100vh;
            }

            /* Precision Navigation Bar */
            .navbar-custom {
                position: fixed;
                width: 100%;
                top: 0;
                z-index: 1000;
                transition: transform 0.4s ease, background-color 0.4s ease, backdrop-filter 0.4s ease, padding 0.4s ease, box-shadow 0.4s ease;
            }

            .navbar-custom.transparent-top {
                background-color: transparent !important;
                backdrop-filter: none;
                -webkit-backdrop-filter: none;
                box-shadow: none;
                border-bottom: 1px solid transparent;
            }

            .navbar-custom.scrolled {
                background-color: rgba(255, 255, 255, 0.85) !important;
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                border-bottom: 1px solid rgba(255, 255, 255, 0.3);
                padding-top: 10px !important;
                padding-bottom: 10px !important;
            }

            .navbar-brand {
                font-weight: 800;
                font-size: 1.4rem;
                letter-spacing: -0.02em;
            }

            .btn-pill {
                border-radius: 50px;
                padding: 8px 24px;
                font-weight: 600;
                transition: all 0.2s;
            }

            /* Immersive Hero Section */
            .hero-section {
                color: white;
                padding: 180px 0 120px 0;
                position: relative;
                overflow: hidden;
            }

            /* Decorative Background Orbs */
            .hero-section::before {
                content: '';
                position: absolute;
                width: 400px;
                height: 400px;
                background: rgba(56, 189, 248, 0.3);
                border-radius: 50%;
                top: -100px;
                right: -100px;
                filter: blur(80px);
            }

            .hero-title {
                font-weight: 800;
                letter-spacing: -0.03em;
                text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            }

            .hero-subtitle {
                font-size: 1.2rem;
                color: #cbd5e1;
                font-weight: 300;
                max-width: 700px;
                margin: 0 auto;
                letter-spacing: 0.01em;
            }

            .btn-hero {
                border-radius: 50px;
                padding: 14px 38px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.05em;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                position: relative;
                z-index: 2;
            }

            .btn-hero:hover {
                transform: translateY(-3px) scale(1.02);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
            }

            /* Floating Feature Cards (Glassmorphism) */
            .feature-card {
                border: 1px solid rgba(255, 255, 255, 0.2) !important;
                border-radius: 24px;
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
                transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                background: rgba(255, 255, 255, 0.1) !important;
                backdrop-filter: blur(20px);
                -webkit-backdrop-filter: blur(20px);
                height: 100%;
                color: #ffffff;
            }

            .feature-card:hover {
                transform: translateY(-15px) scale(1.02);
                box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
                border-color: rgba(255, 255, 255, 0.5) !important;
                background: rgba(255, 255, 255, 0.2) !important;
            }

            .feature-icon-wrapper {
                width: 80px;
                height: 80px;
                border-radius: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 25px auto;
                background: linear-gradient(135deg, #e0f2fe 0%, #bae6fd 100%);
                box-shadow: 0 8px 16px rgba(186, 230, 253, 0.5);
                transform: rotate(-5deg);
                transition: transform 0.3s ease;
            }

            .feature-card:hover .feature-icon-wrapper {
                transform: rotate(0deg) scale(1.1);
            }

            .feature-icon {
                font-size: 2.2rem;
                color: #0ea5e9;
            }
        </style>
    </head>

    <body>

        <!-- Precision Navigation Bar -->
        <nav id="mainNav" class="navbar navbar-expand-lg navbar-light navbar-custom transparent-top py-3">
            <div class="container d-flex justify-content-between align-items-center">
                <a class="navbar-brand d-flex align-items-center" href="/">
                    <i class="bi bi-train-freight-front-fill me-2 fs-3 text-primary" id="navIcon"></i>
                    <span id="navText1" class="text-white">Transit</span><span id="navText2" class="text-white opacity-75">Connect</span>
                </a>
                <div class="d-flex align-items-center gap-3">
                    <a href="/admin/login" id="navBtn" class="btn btn-outline-light btn-pill fw-bold shadow-sm"><i
                            class="bi bi-shield-lock-fill me-1"></i> Admin Portal</a>
                </div>
            </div>
        </nav>

        <!-- Immersive Hero -->
        <section class="hero-section text-center">
            <div class="container position-relative z-index-2">

                <h1 class="display-3 hero-title mb-4">Improve Your <span class="text-info">Transit Experience.</span>
                </h1>
                <p class="hero-subtitle mb-5">Share your real-time feedback with our transport administration to help us
                    maintain cleanliness, ensure punctuality, and resolve overcrowding across your daily commutes.</p>

                <div class="d-flex justify-content-center flex-wrap gap-4 mt-4">
                    <a href="/user/login" class="btn btn-light text-primary btn-hero shadow-lg"><i
                            class="bi bi-box-arrow-in-right me-2 fs-5"></i> Passenger Portal</a>
                    <a href="/user/signup" class="btn btn-outline-light btn-hero border-2"><i
                            class="bi bi-person-plus-fill me-2 fs-5"></i> Join Network</a>
                </div>
            </div>
        </section>

        <!-- Structural Features Module -->
        <section class="container" style="margin-top: -60px; position:relative; z-index:3; margin-bottom: 100px;">
            <div class="row g-4 text-center">

                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card p-5">
                        <div class="card-body p-0">
                            <div class="feature-icon-wrapper">
                                <i class="bi bi-megaphone-fill feature-icon"></i>
                            </div>
                            <h4 class="fw-bold text-white pt-3">Real-Time Issue Reporting</h4>
                            <p class="text-white-50 mt-3" style="font-size: 0.95rem; line-height: 1.6;">Submit instant
                                feedback on transit conditions, staff behavior, and delays directly from your mobile
                                device.</p>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="card feature-card p-5">
                        <div class="card-body p-0">
                            <div class="feature-icon-wrapper"
                                style="background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);">
                                <i class="bi bi-shield-check feature-icon" style="color: #10b981;"></i>
                            </div>
                            <h4 class="fw-bold text-white pt-3">Direct Admin Action</h4>
                            <p class="text-white-50 mt-3" style="font-size: 0.95rem; line-height: 1.6;">Your feedback is
                                routed directly to specialized transport officials equipped to deploy fixes and track
                                resolutions.</p>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4 col-md-12">
                    <div class="card feature-card p-5">
                        <div class="card-body p-0">
                            <div class="feature-icon-wrapper"
                                style="background: linear-gradient(135deg, #ede9fe 0%, #ddd6fe 100%);">
                                <i class="bi bi-person-check-fill feature-icon" style="color: #8b5cf6;"></i>
                            </div>
                            <h4 class="fw-bold text-white pt-3">Secure Passenger Profile</h4>
                            <p class="text-white-50 mt-3" style="font-size: 0.95rem; line-height: 1.6;">Create an encrypted
                                account safely to submit feedback and help shape the future of our transport network.
                            </p>
                        </div>
                    </div>
                </div>

            </div>
        </section>

        <!-- Scroll Logic Module -->
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                const navbar = document.getElementById("mainNav");
                const navText1 = document.getElementById("navText1");
                const navText2 = document.getElementById("navText2");
                const navBtn = document.getElementById("navBtn");
                let lastScrollTop = 0;
                
                window.addEventListener("scroll", function() {
                    let scrollTop = window.pageYOffset || document.documentElement.scrollTop;
                    
                    // Manage the visual transparency states
                    if (scrollTop > 50) {
                        navbar.classList.add("scrolled");
                        navbar.classList.remove("transparent-top");
                        navText1.classList.replace("text-white", "text-primary");
                        navText2.classList.replace("text-white", "text-dark");
                        navText2.classList.remove("opacity-75");
                        navBtn.classList.replace("btn-outline-light", "btn-dark");
                    } else {
                        navbar.classList.add("transparent-top");
                        navbar.classList.remove("scrolled");
                        navText1.classList.replace("text-primary", "text-white");
                        navText2.classList.replace("text-dark", "text-white");
                        navText2.classList.add("opacity-75");
                        navBtn.classList.replace("btn-dark", "btn-outline-light");
                    }

                    // Auto-hide behavior
                    if (scrollTop > lastScrollTop && scrollTop > 150) {
                        // Scrolling DOWN -> Slide Up to hide
                        navbar.style.transform = "translateY(-100%)";
                    } else {
                        // Scrolling UP -> Slide Down back into view
                        navbar.style.transform = "translateY(0)";
                    }
                    
                    lastScrollTop = scrollTop;
                });
            });
        </script>
    </body>

    </html>