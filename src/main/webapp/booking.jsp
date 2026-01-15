<%@page import="java.util.List"%>
<%@page import="model.Booking"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Cek Session User
    if (session == null || session.getAttribute("userLogin") == null) { response.sendRedirect("login.jsp"); return; }
    User user = (User) session.getAttribute("userLogin");
    // Jika Admin coba masuk sini, lempar ke dashboard admin
    if (!"user".equalsIgnoreCase(user.getRole())) { response.sendRedirect("dashboard"); return; }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Booking Periksa - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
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
            
            <div class="menu-header">Layanan Saya</div>
            <li class="nav-item"><a class="nav-link" href="profil"><i class="bi bi-person-circle"></i> Profil Saya</a></li>
            <li class="nav-item"><a class="nav-link active" href="booking"><i class="bi bi-calendar-plus-fill"></i>Booking Jadwal</a></li>
            <li class="nav-item"><a class="nav-link" href="konsultasi"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
            <li class="nav-item"><a class="nav-link" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
            <li class="nav-item">
                    <%-- Link ini akan memanggil aksi 'list' di Controller --%>
                    <a class="nav-link" href="artikel?aksi=list">
                        <i class="bi bi-book-half"></i> Edukasi Kesehatan
                    </a>
                </li>
            
            <li class="nav-item mt-5"><a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
        </ul>
    </div>

    <div class="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold mb-0">📅 Jadwal Periksa Saya</h3>
            <a href="booking_tambah.jsp" class="btn btn-primary shadow-sm">
                <i class="bi bi-plus-lg me-2"></i> Buat Booking Baru
            </a>
        </div>
        
        <div class="card card-table">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">No</th>
                            <th>Tanggal Daftar</th>
                            <th>Dokter & Jadwal</th>
                            <th>Status</th>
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
                                    if("Ditolak".equalsIgnoreCase(st)) badgeClass = "bg-danger";
                                    if("Pending".equalsIgnoreCase(st)) badgeClass = "bg-warning text-dark";
                        %>
                        <tr>
                            <td class="ps-4"><%= no++ %></td>
                            <td><%= b.getTanggalDaftar() %></td>
                            <td>
                                <div class="fw-bold text-primary"><%= b.getNamaDokter() %></div>
                                <small class="text-muted"><%= b.getHari() %>, <%= b.getJamMulai() %> - <%= b.getJamSelesai() %></small>
                            </td>
                            <td><span class="badge <%= badgeClass %>"><%= st %></span></td>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr><td colspan="4" class="text-center py-5 text-muted">Belum ada riwayat booking. Silakan buat baru.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>