<%@page import="java.util.List"%>
<%@page import="model.Booking"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // 1. Proteksi Halaman
    User userSesi = (User) session.getAttribute("userLogin");
    if (userSesi == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    
    // Pastikan hanya admin atau dokter yang bisa masuk ke halaman ini
    String role = userSesi.getRole();
    if (!"admin".equalsIgnoreCase(role) && !"dokter".equalsIgnoreCase(role)) { 
        response.sendRedirect("dashboard"); 
        return; 
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Kelola Booking - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #0061f2;
            --secondary: #6900c7;
            --dark: #1e293b;
            --light: #f2f6fc;
            --sidebar-width: 280px;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            overflow-x: hidden;
            min-height: 100vh;
        }

        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }

        /* SIDEBAR STYLING (Identik dengan Dashboard) */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            background: white;
            position: fixed;
            left: 0; top: 0;
            padding: 30px 20px;
            box-shadow: 0 0 30px rgba(0,0,0,0.05);
            z-index: 1000;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }

        .sidebar-brand {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 40px;
            padding-left: 10px;
        }

        .nav-link {
            color: #64748b;
            padding: 12px 15px;
            border-radius: 12px;
            margin-bottom: 5px;
            font-weight: 500;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .nav-link:hover {
            background-color: #f1f5f9;
            color: var(--primary);
            transform: translateX(5px);
        }

        .nav-link.active {
            background: linear-gradient(45deg, var(--primary), #4e95ff);
            color: white !important;
            box-shadow: 0 5px 15px rgba(0, 97, 242, 0.25);
        }

        .menu-header {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            color: #94a3b8;
            margin: 20px 0 10px 15px;
            font-weight: 600;
        }

        .content {
            margin-left: var(--sidebar-width);
            padding: 40px;
            min-height: 100vh;
        }

        .card-table {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden;
            background: white;
        }

        .table thead th {
            background-color: #f8fafc;
            color: var(--primary);
            font-weight: 700;
            border: none;
            padding: 15px;
            text-transform: uppercase;
            font-size: 0.8rem;
        }
        
        .badge { padding: 8px 12px; border-radius: 30px; font-weight: 600; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand">
            <i class="bi bi-hospital-fill text-primary"></i> Klinik Sehat
        </div>

        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="dashboard"><i class="bi bi-grid-fill"></i> Dashboard</a>
            </li>

            <%-- SIDEBAR DOKTER --%>
            <% if ("dokter".equals(role)) { %>
                <div class="menu-header">PANEL DOKTER</div>
                <li class="nav-item"><a class="nav-link" href="jadwal"><i class="bi bi-clock-fill"></i> Kelola Jadwal</a></li>
                <li class="nav-item"><a class="nav-link active" href="booking"><i class="bi bi-calendar-check-fill"></i> Daftar Booking</a></li>
                <li class="nav-item">
                    <a class="nav-link" href="artikel?aksi=tulis">
                        <i class="bi bi-pencil-square"></i> Tulis Artikel
                    </a>
                </li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Chat Pasien</a></li>
            <% } %>

            <%-- SIDEBAR ADMIN --%>
            <% if ("admin".equals(role)) { %>
                <div class="menu-header">ADMINISTRATOR</div>
                <li class="nav-item"><a class="nav-link" href="pasien"><i class="bi bi-people-fill"></i> Data Pasien</a></li>
                <li class="nav-item"><a class="nav-link" href="dokter"><i class="bi bi-people-fill"></i> Data Dokter</a></li>
                <li class="nav-item"><a class="nav-link active" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
                <li class="nav-item">
                    <a class="nav-link" href="artikel?aksi=list">
                        <i class="bi bi-collection-play"></i> Kelola Artikel
                    </a>
                </li>
            <% } %>

            <li class="nav-item mt-5">
                <a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>

    <div class="content">
        <h3 class="fw-bold mb-4 text-dark">
            <%= "dokter".equalsIgnoreCase(role) ? "✅ Approval Booking Pasien" : "📊 Monitoring Booking Klinik" %>
        </h3>
        
        <div class="card card-table">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">No</th>
                            <th>Nama Pasien</th>
                            <th>Dokter & Jadwal</th>
                            <th>Tanggal Daftar</th>
                            <th>Status</th>
                            <% if ("dokter".equalsIgnoreCase(role)) { %>
                                <th class="text-center">Aksi</th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Booking> list = (List<Booking>) request.getAttribute("listBooking");
                            if (list != null && !list.isEmpty()) {
                                int no = 1;
                                for (Booking b : list) {
                                    String st = b.getStatus();
                                    String badgeClass = "bg-secondary";
                                    if("Disetujui".equalsIgnoreCase(st)) badgeClass = "bg-success";
                                    else if("Ditolak".equalsIgnoreCase(st)) badgeClass = "bg-danger";
                                    else badgeClass = "bg-warning text-dark";
                        %>
                        <tr>
                            <td class="ps-4"><%= no++ %></td>
                            <td class="fw-bold"><%= b.getNamaPasien() %></td>
                            <td>
                                <div class="fw-bold text-primary"><%= b.getNamaDokter() %></div>
                                <small class="text-muted"><%= b.getHari() %>, <%= b.getJamMulai() %> - <%= b.getJamSelesai() %></small>
                            </td>
                            <td><%= b.getTanggalDaftar() %></td>
                            <td><span class="badge <%= badgeClass %>"><%= st %></span></td>
                            
                            <% if ("dokter".equalsIgnoreCase(role)) { %>
                                <td class="text-center">
                                    <% if("Menunggu".equalsIgnoreCase(st) || "Pending".equalsIgnoreCase(st)) { %>
                                        <a href="booking?aksi=approve&id=<%= b.getIdBooking() %>" class="btn btn-success btn-sm" onclick="return confirm('Setujui booking ini?')">
                                            <i class="bi bi-check-lg"></i>
                                        </a>
                                        <a href="booking?aksi=reject&id=<%= b.getIdBooking() %>" class="btn btn-danger btn-sm ms-1" onclick="return confirm('Tolak booking ini?')">
                                            <i class="bi bi-x-lg"></i>
                                        </a>
                                    <% } else { %>
                                        <span class="text-muted small fst-italic">Selesai</span>
                                    <% } %>

                                    <a href="booking?aksi=delete&id=<%= b.getIdBooking() %>" class="btn btn-outline-secondary btn-sm ms-1" onclick="return confirm('Hapus riwayat booking ini?')">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </td>
                            <% } %>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr><td colspan="<%= "dokter".equalsIgnoreCase(role) ? "6" : "5" %>" class="text-center py-5 text-muted">Belum ada data booking.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>