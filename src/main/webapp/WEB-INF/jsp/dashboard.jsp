<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Admin Dashboard</title>
                <!-- Use Bootstrap 5 & Inter Font -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <!-- DataTables CSS for Export Buttons -->
                <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
                <link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.4.1/css/buttons.bootstrap5.min.css">
                <!-- Bootstrap Icons -->
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
                <style>
                    body {
                        font-family: 'Inter', sans-serif;
                        background-color: #f1f5f9;
                        color: #0f172a;
                    }

                    /* Full-Width Layout Updates */
                    .main-container {
                        width: 100%;
                        min-height: 100vh;
                        padding-bottom: 3rem;
                    }

                    .top-navbar {
                        background: linear-gradient(90deg, #0f172a 0%, #1e293b 100%);
                        width: 100%;
                        z-index: 1020;
                        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                    }

                    .dashboard-content {
                        padding: 2rem 3rem;
                        max-width: 1800px;
                        margin: 0 auto;
                    }

                    .dashboard-header h3 {
                        font-size: 1.75rem;
                        font-weight: 800;
                        color: #1e293b;
                        letter-spacing: -0.03em;
                    }

                    .stat-card {
                        border-radius: 16px;
                        border: 1px solid #e2e8f0;
                        background: #ffffff;
                        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
                        transition: all 0.3s ease;
                        position: relative;
                        overflow: hidden;
                    }

                    .stat-card:hover {
                        transform: translateY(-5px);
                        box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1);
                    }

                    .stat-card h6 {
                        font-size: 0.8rem;
                        font-weight: 600;
                        color: #64748b;
                        margin-bottom: 4px;
                    }

                    .stat-card h2 {
                        font-weight: 700;
                        letter-spacing: -0.02em;
                        color: #0f172a;
                        margin: 0;
                    }

                    /* Premium Table Design */
                    .table-card {
                        border-radius: 16px;
                        border: 1px solid #e2e8f0;
                        box-shadow: 0 10px 40px -10px rgba(0, 0, 0, 0.05);
                        background: #ffffff;
                    }

                    .table-responsive {
                        max-height: 70vh;
                        overflow-y: auto;
                        overflow-x: hidden;
                    }

                    .table {
                        margin-bottom: 0;
                        table-layout: fixed;
                        width: 100%;
                    }

                    .table thead th {
                        position: sticky;
                        top: 0;
                        z-index: 10;
                        background-color: #f8fafc;
                        color: #64748b;
                        font-weight: 700;
                        text-transform: uppercase;
                        font-size: 0.73rem;
                        letter-spacing: 0.05em;
                        padding: 14px 10px;
                        border-bottom: 2px solid #e2e8f0;
                    }

                    .table tbody td {
                        vertical-align: middle;
                        color: #334155;
                        font-size: 0.85rem;
                        font-weight: 500;
                        padding: 14px 10px;
                        border-bottom: 1px solid #f1f5f9;
                        overflow: hidden;
                        text-overflow: ellipsis;
                    }

                    /* Strict Column Widths to remove Horizontal Scroll */
                    .table th:nth-child(1),
                    .table td:nth-child(1) {
                        width: 4%;
                    }

                    /* ID */
                    .table th:nth-child(2),
                    .table td:nth-child(2) {
                        width: 7%;
                    }

                    /* T-ID */
                    .table th:nth-child(3),
                    .table td:nth-child(3) {
                        width: 8%;
                    }

                    /* T-Type */
                    .table th:nth-child(4),
                    .table td:nth-child(4) {
                        width: 6%;
                    }

                    /* U-ID */
                    .table th:nth-child(5),
                    .table td:nth-child(5) {
                        width: 8%;
                    }

                    /* Clean */
                    .table th:nth-child(6),
                    .table td:nth-child(6) {
                        width: 8%;
                    }

                    /* Punct */
                    .table th:nth-child(7),
                    .table td:nth-child(7) {
                        width: 20%;
                    }

                    /* Comment Wrapping */
                    .table th:nth-child(8),
                    .table td:nth-child(8) {
                        width: 8%;
                    }

                    /* Issue */
                    .table th:nth-child(9),
                    .table td:nth-child(9) {
                        width: 6%;
                    }

                    /* Loc */
                    .table th:nth-child(10),
                    .table td:nth-child(10) {
                        width: 7%;
                    }

                    /* Time */
                    .table th:nth-child(11),
                    .table td:nth-child(11) {
                        width: 8%;
                    }

                    /* Status */
                    .table th:nth-child(12),
                    .table td:nth-child(12) {
                        width: 10%;
                    }

                    /* Date */

                    .table tbody tr {
                        transition: all 0.2s;
                    }

                    .table tbody tr:hover {
                        background-color: #f8fafc;
                        transform: scale(1.001);
                        box-shadow: inset 0 0 0 9999px rgba(241, 245, 249, 0.4);
                    }

                    /* Status Badges */
                    .badge {
                        font-weight: 600;
                        padding: 6px 12px;
                        font-size: 0.75rem;
                        letter-spacing: 0.03em;
                        border-radius: 50px;
                        text-align: center;
                        display: inline-block;
                    }

                    /* DataTables Custom Overrides */
                    div.dataTables_wrapper div.dataTables_info {
                        font-size: 0.85rem;
                        color: #64748b;
                        font-weight: 500;
                        padding-top: 1rem;
                    }

                    div.dataTables_paginate {
                        padding-top: 1rem;
                    }

                    .dt-buttons .btn {
                        border-radius: 8px;
                        font-size: 0.8rem;
                        font-weight: 600;
                        padding: 8px 18px;
                        margin-right: 8px;
                        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
                        transition: all 0.2s;
                    }

                    .dt-buttons .btn:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 6px 10px -2px rgba(0, 0, 0, 0.1);
                    }
                </style>
            </head>

            <body>
                <div class="main-container bg-light">

                    <!-- Top Navbar -->
                    <nav
                        class="navbar top-navbar px-4 py-3 sticky-top cursor-pointer d-flex justify-content-between align-items-center">
                        <div class="d-flex align-items-center">
                            <!-- Hamburger Menu for Left Sidebar -->
                            <button class="btn btn-outline-light me-3 shadow-sm rounded-3 py-1 px-2" type="button"
                                data-bs-toggle="offcanvas" data-bs-target="#adminSidebar">
                                <i class="bi bi-list fs-4"></i>
                            </button>
                            <div class="bg-white bg-opacity-25 p-2 rounded-3 me-3 d-none d-sm-block">
                                <i class="bi bi-shield-lock-fill text-white" style="font-size: 1.25rem;"></i>
                            </div>
                            <span class="text-white fw-bold text-uppercase d-none d-sm-inline"
                                style="letter-spacing: 1px; font-size: 0.95rem;">Admin Portal</span>
                        </div>
                    </nav>

                    <!-- Offcanvas Sidebar (Toggleable Left Menu) -->
                    <div class="offcanvas offcanvas-start text-white" tabindex="-1" id="adminSidebar"
                        style="width: 280px; background: #0f172a; box-shadow: 5px 0 30px rgba(0,0,0,0.5);">
                        <div class="offcanvas-header border-bottom border-secondary border-opacity-25 p-4">
                            <h5 class="offcanvas-title fw-bold text-uppercase" style="letter-spacing: 0.1em;"><i
                                    class="bi bi-shield-lock-fill text-primary me-2"></i> Admin Portal</h5>
                            <button type="button" class="btn-close btn-close-white shadow-none"
                                data-bs-dismiss="offcanvas" aria-label="Close"></button>
                        </div>
                        <div class="offcanvas-body d-flex flex-column p-4">
                            <ul class="nav flex-column mb-auto gap-2">
                                <li class="nav-item">
                                    <a href="/admin/dashboard"
                                        class="nav-link text-white bg-primary bg-opacity-25 border border-primary border-opacity-25 rounded-3 fw-semibold px-3 py-3 transition-all"><i
                                            class="bi bi-speedometer2 me-3"></i> Dashboard Overview</a>
                                </li>
                            </ul>
                            <div class="mt-auto border-top border-secondary border-opacity-25 pt-4">
                                <form action="/admin/logout" method="post" class="m-0">
                                    <button type="submit"
                                        class="btn btn-outline-danger w-100 rounded-3 fw-bold py-3 shadow-sm border-opacity-50"><i
                                            class="bi bi-power me-2"></i> SIGN OUT</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- Full-Width Main Content -->
                    <div class="dashboard-content">
                        <div class="dashboard-header pb-2 mb-4 d-flex justify-content-between align-items-end">
                            <h3 class="fw-bold m-0 text-dark" style="letter-spacing: -0.02em;">Dashboard Overview</h3>
                        </div>

                        <!-- Analytics Metric Row -->
                        <div class="row g-4 mb-5">

                            <div class="col-xl-3 col-md-6">
                                <div class="card stat-card h-100">
                                    <div class="card-body p-4 d-flex align-items-center">
                                        <div class="bg-primary bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center shadow-sm me-3"
                                            style="width: 55px; height: 55px; flex-shrink: 0;">
                                            <i class="bi bi-chat-left-text-fill text-primary"
                                                style="font-size: 1.4rem;"></i>
                                        </div>
                                        <div>
                                            <h6 class="text-muted text-uppercase"
                                                style="font-size: 0.75rem; letter-spacing: 0.05em;">Total Feedback</h6>
                                            <h2>${totalFeedback}</h2>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xl-3 col-md-6">
                                <div class="card stat-card h-100">
                                    <div class="card-body p-4 d-flex align-items-center">
                                        <div class="bg-success bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center shadow-sm me-3"
                                            style="width: 55px; height: 55px; flex-shrink: 0;">
                                            <i class="bi bi-check-circle-fill text-success"
                                                style="font-size: 1.4rem;"></i>
                                        </div>
                                        <div>
                                            <h6 class="text-muted text-uppercase"
                                                style="font-size: 0.75rem; letter-spacing: 0.05em;">Completed Feedback
                                            </h6>
                                            <h2>${completed}</h2>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-3 col-md-6">
                                <div class="card stat-card h-100">
                                    <div class="card-body p-4 d-flex align-items-center">
                                        <div class="bg-warning bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center shadow-sm me-3"
                                            style="width: 55px; height: 55px; flex-shrink: 0;">
                                            <i class="bi bi-hourglass-split text-warning"
                                                style="font-size: 1.4rem;"></i>
                                        </div>
                                        <div>
                                            <h6 class="text-muted text-uppercase"
                                                style="font-size: 0.75rem; letter-spacing: 0.05em;">Pending Feedback
                                            </h6>
                                            <h2>${notCompleted}</h2>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-3 col-md-6">
                                <div class="card stat-card h-100">
                                    <div class="card-body p-4 d-flex align-items-center">
                                        <div class="bg-info bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center shadow-sm me-3"
                                            style="width: 55px; height: 55px; flex-shrink: 0;">
                                            <i class="bi bi-star-fill text-info" style="font-size: 1.4rem;"></i>
                                        </div>
                                        <div>
                                            <h6 class="text-muted text-uppercase"
                                                style="font-size: 0.75rem; letter-spacing: 0.05em;">Average Rating</h6>
                                            <h2>${avgRating}<span class="text-muted opacity-50 ms-1"
                                                    style="font-size: 1rem; font-weight: 500;">/5</span></h2>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Database Array Card -->
                        <div class="table-card overflow-hidden mb-5 p-4 pt-4">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h4 class="fw-bold m-0" style="color: #1e293b; letter-spacing: -0.01em;">Recent Feedback
                                    Activity</h4>
                                <div class="d-flex align-items-center">
                                    <span class="text-secondary fw-semibold me-2"
                                        style="font-size: 0.85rem;">FILTER:</span>
                                    <select id="statusFilter"
                                        class="form-select shadow-sm font-monospace rounded-pill bg-light border-0 px-3"
                                        style="font-size: 0.85rem; width: 160px; outline: none; box-shadow: inset 0 0 0 1px #e2e8f0 !important;">
                                        <option value="">All Feedback</option>
                                        <option value="COMPLETED">Completed</option>
                                        <option value="PENDING">Pending</option>
                                        <option value="NOT_COMPLETED">Not Completed</option>
                                    </select>
                                </div>
                            </div>
                            <div class="">
                                <div class="table-responsive">
                                    <table id="feedbackTable" class="table align-middle w-100">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Transport ID</th>
                                                <th>Transport Type</th>
                                                <th>User ID</th>
                                                <th>Cleanliness</th>
                                                <th>Punctuality</th>
                                                <th>Comment</th>
                                                <th>Issue Type</th>
                                                <th>Location</th>
                                                <th>Travel Time</th>
                                                <th>Status</th>
                                                <th>Submitted At</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${feedbackList}">
                                                <tr>
                                                    <td class="fw-bold">${item.id}</td>
                                                    <td class="fw-semibold text-secondary">${item.transport.id}</td>
                                                    <td><span
                                                            class="badge bg-secondary text-white">${item.transport.transportType}</span>
                                                    </td>
                                                    <td>${empty item.user ? 'Guest' : item.user.id}</td>
                                                    <td><span class="badge bg-info text-dark">${item.cleanliness}</span>
                                                    </td>
                                                    <td><span class="badge bg-primary">${item.punctuality}</span></td>
                                                    <td style="max-width: 250px; white-space: normal; word-wrap: break-word;"
                                                        title="${item.comment}">
                                                        ${item.comment}
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${item.issueType.equalsIgnoreCase('None')}">
                                                                <span
                                                                    class="badge bg-success rounded-pill px-3 shadow-sm"><i
                                                                        class="bi bi-check-circle me-1"></i>
                                                                    Clean</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span
                                                                    class="badge bg-danger rounded-pill px-2 shadow-sm"><i
                                                                        class="bi bi-exclamation-triangle me-1"></i>
                                                                    ${item.issueType}</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td><span class="text-secondary fw-semibold"><i
                                                                class="bi bi-geo-alt-fill me-1"></i>
                                                            ${item.location}</span>
                                                    </td>
                                                    <td>${item.travelTime}</td>
                                                    <td data-search="${item.status}">
                                                        <c:choose>
                                                            <c:when test="${item.status == 'COMPLETED'}">
                                                                <span
                                                                    class="badge bg-success shadow-sm px-3 py-2 w-100"><i
                                                                        class="bi bi-check2-all me-1"></i>
                                                                    COMPLETED</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <form action="/admin/feedback/status" method="post"
                                                                    class="m-0">
                                                                    <input type="hidden" name="feedbackId"
                                                                        value="${item.id}" />
                                                                    <select name="status"
                                                                        class="form-select form-select-sm shadow-sm ${item.status == 'NOT_COMPLETED' ? 'bg-danger text-white' : 'bg-warning text-dark'}"
                                                                        onchange="this.form.submit()"
                                                                        style="font-weight: 600;">
                                                                        <option value="PENDING" ${item.status=='PENDING'
                                                                            ? 'selected' : '' }
                                                                            class="bg-white text-dark">
                                                                            PENDING</option>
                                                                        <option value="COMPLETED"
                                                                            class="bg-white text-dark">COMPLETED
                                                                        </option>
                                                                        <option value="NOT_COMPLETED"
                                                                            ${item.status=='NOT_COMPLETED' ? 'selected'
                                                                            : '' } class="bg-white text-dark">
                                                                            NOT_COMPLETED
                                                                        </option>
                                                                    </select>
                                                                </form>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="font-monospace text-muted small"
                                                        style="white-space: nowrap;">
                                                        ${fn:replace(fn:substring(item.submittedAt.toString(), 0, 19),
                                                        'T', ' ')}
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
                </div>

                <!-- Core Scripts -->
                <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

                <!-- DataTables & Export Buttons -->
                <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
                <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
                <script src="https://cdn.datatables.net/buttons/2.4.1/js/dataTables.buttons.min.js"></script>
                <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.bootstrap5.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
                <script src="https://cdn.datatables.net/buttons/2.4.1/js/buttons.html5.min.js"></script>

                <script>
                    $(document).ready(function () {
                        // Disable default error alerts from DT
                        $.fn.dataTable.ext.errMode = 'none';

                        var currentFilter = localStorage.getItem('dashboard_status_filter') || '';
                        if (currentFilter) {
                            $('#statusFilter').val(currentFilter);
                        }

                        // Silent AJAX Background Sync (Mimics WebSockets natively)
                        function initDataTable() {
                            var table = $('#feedbackTable').DataTable({
                                lengthChange: false,
                                pageLength: 15,
                                dom: '<"top"B>rt<"bottom d-flex justify-content-between"ip><"clear">',
                                buttons: [
                                    { extend: 'excel', text: '<i class="bi bi-file-earmark-excel-fill me-1"></i> Excel', className: 'btn btn-outline-success mb-3' },
                                    {
                                        extend: 'pdfHtml5',
                                        text: '<i class="bi bi-file-earmark-pdf-fill me-1"></i> PDF',
                                        className: 'btn btn-outline-danger mb-3',
                                        orientation: 'landscape',
                                        pageSize: 'A4',
                                        exportOptions: {
                                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11],
                                            format: {
                                                body: function (data, row, column, node) {
                                                    if (column === 10) {
                                                        var $select = $(node).find('select');
                                                        if ($select.length > 0) return $select.find('option:selected').text().trim();
                                                        return $(node).text().trim();
                                                    }
                                                    return $(node).text().trim();
                                                }
                                            }
                                        },
                                        customize: function (doc) {
                                            doc.defaultStyle.fontSize = 8;
                                            doc.styles.tableHeader.fontSize = 9;
                                            doc.styles.tableHeader.alignment = 'left';
                                            doc.content[1].table.widths = ['auto', 'auto', 'auto', 'auto', 'auto', '*', 'auto', 'auto', 'auto', 'auto', 'auto', 'auto'];
                                        }
                                    },
                                    { extend: 'csv', text: '<i class="bi bi-filetype-csv me-1"></i> CSV', className: 'btn btn-outline-primary mb-3' }
                                ],
                                order: [[0, "desc"]],
                                initComplete: function () {
                                    if (currentFilter) {
                                        this.api().column(10).search(currentFilter ? '^' + currentFilter + '$' : '', true, false).draw();
                                    }
                                }
                            });
                            table.buttons().container().appendTo('#feedbackTable_wrapper .col-md-6:eq(0)');
                            return table;
                        }

                        var dtInstance = initDataTable();

                        // Custom Filter Bind
                        $('#statusFilter').on('change', function () {
                            var val = $.fn.dataTable.util.escapeRegex($(this).val());
                            localStorage.setItem('dashboard_status_filter', $(this).val());
                            currentFilter = $(this).val();
                            dtInstance.column(10).search(val ? '^' + val + '$' : '', true, false).draw();
                        });

                        // AJAX Silent Polling (Simulated Live Data)
                        setInterval(function () {
                            // If a dropdown in the table currently has focus, pause sync to not interrupt admin input
                            if ($('select:focus').length > 0 || $('.dt-button:active').length > 0) return;

                            $.ajax({
                                url: window.location.href,
                                cache: false,
                                success: function (responseHtml) {
                                    var $parsed = $(responseHtml);

                                    // Pulse the badge to show activity
                                    $('#syncBadge').fadeOut(200).fadeIn(200);

                                    // Soft-update Stat Cards
                                    var newStats = $parsed.find('.row.g-4').first();
                                    if (newStats.length) {
                                        $('.row.g-4').html(newStats.html());
                                    }

                                    // Soft-update DataTables
                                    var currentScroll = $('.table-responsive').scrollTop();
                                    var currentPage = dtInstance.page();

                                    // Destroy old and replace HTML mapping
                                    dtInstance.destroy();
                                    $('#feedbackTable').html($parsed.find('#feedbackTable').html());

                                    // Reconstruct
                                    dtInstance = initDataTable();
                                    dtInstance.page(currentPage).draw('page');
                                    $('.table-responsive').scrollTop(currentScroll);
                                }
                            });
                        }, 8000);
                    });
                </script>
            </body>

            </html>