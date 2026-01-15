<%@page import="java.util.List"%>
<%@page import="model.Konsultasi"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("userLogin") == null) { response.sendRedirect("login.jsp"); return; }
    User user = (User) session.getAttribute("userLogin");
    if (!"admin".equalsIgnoreCase(user.getRole())) { response.sendRedirect("dashboard"); return; }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Konsultasi Masuk - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ... COPY STYLE DARI DOKTER.JSP ... */
        :root { --primary: #0061f2; --secondary: #6900c7; --success: #00ac69; --info: #00cfd5; --warning: #f4a100; --danger: #e81500; --dark: #1e293b; --light: #f2f6fc; --sidebar-width: 280px; }
        body { font-family: 'Inter', sans-serif; background-color: var(--light); color: var(--dark); overflow-x: hidden; }
        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }
        .sidebar { width: var(--sidebar-width); height: 100vh; background: white; position: fixed; left: 0; top: 0; padding: 30px 20px; box-shadow: 0 0 30px rgba(0,0,0,0.05); z-index: 1000; }
        .sidebar-brand { font-size: 1.4rem; font-weight: 700; color: var(--primary); display: flex; align-items: center; gap: 10px; margin-bottom: 40px; padding-left: 10px; }
        .nav-link { color: #64748b; padding: 12px 15px; border-radius: 12px; margin-bottom: 5px; font-weight: 500; transition: all 0.3s; display: flex; align-items: center; gap: 12px; text-decoration: none; }
        .nav-link:hover { background-color: #f1f5f9; color: var(--primary); transform: translateX(5px); }
        .nav-link.active { background: linear-gradient(45deg, var(--primary), #4e95ff); color: white !important; box-shadow: 0 5px 15px rgba(0, 97, 242, 0.25); }
        .menu-header { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1.2px; color: #94a3b8; margin: 20px 0 10px 15px; font-weight: 600; }
        .content { margin-left: var(--sidebar-width); padding: 40px; min-height: 100vh; }
        .card-table { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; background: white; }
        .table thead th { background-color: #eef6fc; color: var(--primary); font-weight: 700; border: none; padding: 15px; text-transform: uppercase; font-size: 0.85rem; }
        .table tbody td { padding: 15px; vertical-align: middle; border-bottom: 1px solid #f1f5f9; }
        .btn { border-radius: 10px; font-weight: 600; }
        .badge { padding: 8px 12px; border-radius: 30px; font-weight: 600; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand"><i class="bi bi-hospital-fill text-primary"></i> Klinik Sehat</div>
        <ul class="nav flex-column">
            <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-grid-fill"></i> Dashboard</a></li>
            <div class="menu-header">Master Data</div>
            <li class="nav-item"><a class="nav-link" href="pasien"><i class="bi bi-people-fill"></i> Data Pasien</a></li>
            <li class="nav-item"><a class="nav-link" href="dokter"><i class="bi bi-person-badge-fill"></i> Data Dokter</a></li>
            <div class="menu-header">Layanan Klinik</div>
            <li class="nav-item"><a class="nav-link" href="jadwal"><i class="bi bi-calendar-week-fill"></i> Kelola Jadwal</a></li>
            <li class="nav-item"><a class="nav-link active" href="konsultasi"><i class="bi bi-chat-text-fill"></i> Data Konsultasi</a></li>
            <li class="nav-item"><a class="nav-link" href="booking?aksi=admin"><i class="bi bi-journal-check"></i> Approval Booking</a></li>
            <li class="nav-item mt-5"><a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
        </ul>
    </div>

    <div class="content">
        <h3 class="fw-bold mb-4">💬 Konsultasi Masuk</h3>
        
        <div class="card card-table">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">No</th>
                            <th>Tanggal</th>
                            <th>Nama Pasien</th>
                            <th>Keluhan</th>
                            <th>Status</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Konsultasi> list = (List<Konsultasi>) request.getAttribute("listKonsultasi");
                            if (list != null && !list.isEmpty()) {
                                int no = 1;
                                for (Konsultasi k : list) {
                                    boolean isDone = "Selesai".equals(k.getStatus());
                        %>
                        <tr>
                            <td class="ps-4"><%= no++ %></td>
                            <td><%= k.getTanggal() %></td>
                            <td class="fw-bold"><%= k.getNamaPasien() %></td>
                            <td><%= k.getKeluhan() %></td>
                            <td>
                                <span class="badge <%= isDone ? "bg-success" : "bg-warning text-dark" %>">
                                    <%= k.getStatus() %>
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="konsultasi?aksi=edit&id=<%= k.getIdKonsultasi() %>" class="btn btn-primary btn-sm shadow-sm">
                                    <i class="bi bi-pencil-square me-1"></i> Jawab
                                </a>
                            </td>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr><td colspan="6" class="text-center py-5 text-muted">Belum ada pesan konsultasi baru.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>