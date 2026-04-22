<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Submit Feedback | TransportConnect</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
            <style>
                body {
                    font-family: 'Inter', sans-serif;
                    background-color: #f8fafc;
                    color: #1e293b;
                }

                .navbar-custom {
                    background: rgba(255, 255, 255, 0.85);
                    backdrop-filter: blur(12px);
                    -webkit-backdrop-filter: blur(12px);
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
                    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                }

                .page-header {
                    background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
                    color: white;
                    padding: 100px 0 80px 0;
                    margin-bottom: -60px;
                    position: relative;
                    overflow: hidden;
                }

                .page-header::after {
                    content: '';
                    position: absolute;
                    width: 300px;
                    height: 300px;
                    background: rgba(99, 102, 241, 0.4);
                    border-radius: 50%;
                    bottom: -150px;
                    right: -50px;
                    filter: blur(60px);
                }

                .form-card {
                    background: rgba(255, 255, 255, 0.95);
                    backdrop-filter: blur(20px);
                    border-radius: 24px;
                    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
                    border: 1px solid rgba(255, 255, 255, 0.2);
                    position: relative;
                    z-index: 10;
                }

                .form-label {
                    font-weight: 600;
                    color: #475569;
                    font-size: 0.85rem;
                    letter-spacing: 0.05em;
                    text-transform: uppercase;
                    margin-bottom: 8px;
                }

                .input-group-text {
                    background-color: #f1f5f9;
                    border: 1px solid #e2e8f0;
                    border-right: none;
                    color: #64748b;
                }

                .form-control,
                .form-select {
                    background-color: #f1f5f9;
                    border: 1px solid #e2e8f0;
                    border-radius: 10px;
                    padding: 12px 15px;
                    color: #334155;
                    transition: all 0.2s;
                }

                .form-control:not(:first-child),
                .form-select:not(:first-child) {
                    border-left: none;
                }

                .form-control:focus,
                .form-select:focus {
                    background-color: #ffffff;
                    border-color: #3b82f6;
                    box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
                }

                .input-group:focus-within .input-group-text,
                .input-group:focus-within .form-control {
                    background-color: #ffffff;
                    border-color: #3b82f6;
                    color: #0f172a;
                }

                .btn-submit {
                    background: linear-gradient(135deg, #2563eb 0%, #4f46e5 100%);
                    border: none;
                    border-radius: 50px;
                    font-weight: 600;
                    letter-spacing: 0.05em;
                    transition: all 0.3s ease;
                }

                .btn-submit:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 15px 30px rgba(37, 99, 235, 0.3);
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-custom py-3 fixed-top">
                <div class="container d-flex justify-content-between align-items-center">
                    <a class="navbar-brand fw-bold text-primary d-flex align-items-center" href="/">
                        <i class="bi bi-train-freight-front-fill me-2 text-primary fs-4"></i> Transit<span
                            class="text-dark">Connect</span>
                    </a>
                    <div class="d-flex align-items-center">
                        <span class="me-3 fw-bold text-secondary small d-none d-md-block"><i
                                class="bi bi-radar me-1 text-success"></i></span>
                        <form action="/user/logout" method="post" class="m-0">
                            <button type="submit"
                                class="btn btn-outline-danger btn-sm rounded-pill fw-bold px-4 hover-shadow"><i
                                    class="bi bi-power me-1"></i> Logout </button>
                        </form>
                    </div>
                </div>
            </nav>

            <div class="page-header text-center">
                <div class="container position-relative z-index-10">
                    <h1 class="fw-bold m-0 text-white" style="letter-spacing: -0.03em;">Passenger Feedback Form</h1>
                    <p class="text-white-50 mt-2">Share your daily commute experience to help us improve transport
                        services.</p>
                </div>
            </div>

            <div class="container pb-5">
                <div class="row justify-content-center">
                    <div class="col-lg-8 col-xl-7">
                        <div class="card form-card p-4 p-md-5 mt-4 text-start">
                            <div class="card-body p-0">

                                <c:if test="${not empty successMsg}">
                                    <div
                                        class="alert alert-success d-flex align-items-center p-3 rounded-4 mb-4 border-0 bg-success bg-opacity-10 text-success fw-semibold">
                                        <i class="bi bi-check-circle-fill me-3 fs-4"></i>
                                        <div>${successMsg}</div>
                                    </div>
                                </c:if>
                                <c:if test="${not empty errorMsg}">
                                    <div
                                        class="alert alert-danger d-flex align-items-center p-3 rounded-4 mb-4 border-0 bg-danger bg-opacity-10 text-danger fw-semibold">
                                        <i class="bi bi-exclamation-triangle-fill me-3 fs-4"></i>
                                        <div>${errorMsg}</div>
                                    </div>
                                </c:if>

                                <form action="/feedback" method="post">

                                    <!-- Transport Number -->
                                    <div class="mb-4">
                                        <label class="form-label text-dark">Transport Number <span
                                                class="text-muted small text-lowercase">(Numeric Only)</span></label>
                                        <div class="input-group shadow-sm">
                                            <span
                                                class="input-group-text rounded-start-3 bg-primary bg-opacity-10 text-primary border-primary border-opacity-25"><i
                                                    class="bi bi-hash fs-5"></i></span>
                                            <input type="number" class="form-control border-primary border-opacity-25"
                                                name="transportNumber" id="transportNumberInput"
                                                placeholder="Enter numeric ID (e.g., 151)"
                                                required>
                                        </div>
                                        <small id="numberPreview" class="form-text text-primary fw-bold mt-1 d-block" style="min-height: 20px;">Live Preview: </small>
                                    </div>

                                    <div class="row g-4 mb-4">
                                        <!-- Transport Mode -->
                                        <div class="col-md-6">
                                            <label class="form-label text-primary">Transport Type</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-car-front-fill"></i></span>
                                                <select class="form-select" name="transportType" id="transportTypeInput" required>
                                                    <option value="" disabled selected>Select from list...</option>
                                                    <option value="Bus">Bus</option>
                                                    <option value="Train">Train</option>
                                                    <option value="Metro">Metro</option>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Issue Type -->
                                        <div class="col-md-6">
                                            <label class="form-label text-danger">Issue Type</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-shield-exclamation"></i></span>
                                                <select class="form-select" name="issueType" required>
                                                    <option value="" disabled selected>Identify irregularity...</option>
                                                    <option value="None">None (Perfect Condition)</option>
                                                    <option value="Delay">Delay</option>
                                                    <option value="Cleanliness Issue">Cleanliness Issue</option>
                                                    <option value="Staff Behavior">Staff Behavior</option>
                                                    <option value="Overcrowding">Overcrowding</option>
                                                    <option value="Safety Concern">Safety Concern</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row g-4 mb-4">
                                        <!-- Cleanliness Rating -->
                                        <div class="col-md-6">
                                            <label class="form-label text-info">Cleanliness Rating</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-stars"></i></span>
                                                <select class="form-select" name="cleanliness" required>
                                                    <option value="" disabled selected>Rate conditions...</option>
                                                    <option value="5">5 - Pristine</option>
                                                    <option value="4">4 - Very Good</option>
                                                    <option value="3">3 - Acceptable</option>
                                                    <option value="2">2 - Needs Attention</option>
                                                    <option value="1">1 - Severe Disrepair</option>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Punctuality Rating -->
                                        <div class="col-md-6">
                                            <label class="form-label text-success">Punctuality Score</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-clock-fill"></i></span>
                                                <select class="form-select" name="punctuality" required>
                                                    <option value="" disabled selected>Rate timing...</option>
                                                    <option value="5">5 - Exactly On Time</option>
                                                    <option value="4">4 - Minor Delay</option>
                                                    <option value="3">3 - Acceptable Delay</option>
                                                    <option value="2">2 - Late</option>
                                                    <option value="1">1 - Extremely Late</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row g-4 mb-4">
                                        <!-- Travel Time -->
                                        <div class="col-md-6">
                                            <label class="form-label text-warning text-darken">Time Window</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-brightness-high-fill"></i></span>
                                                <select class="form-select" name="travelTime" required>
                                                    <option value="" disabled selected>Select window...</option>
                                                    <option value="Morning">Morning</option>
                                                    <option value="Afternoon">Afternoon</option>
                                                    <option value="Evening">Evening</option>
                                                    <option value="Night">Night</option>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Location -->
                                        <div class="col-md-6">
                                            <label class="form-label text-primary">GPS Location / Route</label>
                                            <div class="input-group">
                                                <span class="input-group-text rounded-start-3"><i
                                                        class="bi bi-geo-alt-fill"></i></span>
                                                <input type="text" class="form-control" name="location"
                                                    placeholder="Enter station or transit route" required>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Additional Comments -->
                                    <div class="mb-5">
                                        <label class="form-label text-secondary"> Description </label>
                                        <textarea class="form-control rounded-4 p-3" name="comment" rows="4"
                                            placeholder="Provide detailed feedback about your transit experience or note any specific issues..."
                                            required></textarea>
                                    </div>

                                    <button type="submit"
                                        class="btn btn-primary btn-lg w-100 py-3 text-uppercase btn-submit"><i
                                            class="bi bi-send-fill me-2"></i> Submit Feedback </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Core Scripts -->
            <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
            <script>
                $(document).ready(function () {
                    function updatePreview() {
                        var type = $('#transportTypeInput').val();
                        var num = $('#transportNumberInput').val();
                        var prefix = "";

                        if (type === "Bus") prefix = "B-";
                        else if (type === "Metro") prefix = "M-";
                        else if (type === "Train") prefix = "T-";

                        if (num) {
                            $('#numberPreview').html('Live Preview: <span class="badge bg-primary fs-6 px-3 py-2 ms-2">' + prefix + num + '</span>');
                        } else {
                            $('#numberPreview').html('Live Preview: ');
                        }
                    }

                    $('#transportTypeInput, #transportNumberInput').on('input change', updatePreview);
                });
            </script>
        </body>

        </html>