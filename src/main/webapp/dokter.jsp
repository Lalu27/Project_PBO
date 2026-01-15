<%@page import="java.util.List"%>
<%@page import="model.Dokter"%> 
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Cek Session
    if (session == null || session.getAttribute("userLogin") == null) {
        response.sendRedirect("login"); return;
    }
    User user = (User) session.getAttribute("userLogin");
    String role = user.getRole();
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Data Dokter - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #0061f2;
            --secondary: #6900c7;
            --success: #00ac69;
            --info: #00cfd5;
            --warning: #f4a100;
            --danger: #e81500;
            --dark: #1e293b;
            --light: #f2f6fc;
            --sidebar-width: 280px;
        }

        html { overflow-y: scroll; }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            overflow-x: hidden;
            min-height: 100vh;
        }

        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }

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

        /* DESAIN TABEL PREMIUM */
        .card-table {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03);
            overflow: hidden;
            background: white;
        }

        .table thead th {
            background-color: #f8fafc;
            color: #64748b;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 15px 20px;
            border: none;
        }

        .table tbody td {
            padding: 15px 20px;
            vertical-align: middle;
            border-bottom: 1px solid #f1f5f9;
        }

        /* AVATAR SYSTEM */
        .avatar-doc {
            width: 40px;
            height: 40px;
            background: rgba(105, 0, 199, 0.1);
            color: var(--secondary);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 0.9rem;
        }

        /* SPECIALIST BADGE */
        .badge-soft-info { 
            background: rgba(0, 207, 213, 0.1); 
            color: #008a8e; 
            padding: 6px 12px; 
            border-radius: 8px; 
            font-weight: 600; 
            font-size: 0.75rem; 
            display: inline-block;
        }

        .btn-action {
            width: 32px;
            height: 32px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            transition: all 0.2s;
            border: 1px solid #e2e8f0;
            background: white;
        }

        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }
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

            <%-- SIDEBAR PASIEN (USER) --%>
            <% if ("user".equals(role)) { %>
                <div class="menu-header">LAYANAN SAYA</div>
                <li class="nav-item"><a class="nav-link" href="profil"><i class="bi bi-person-circle"></i> Profil Saya</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i> Booking Periksa</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
            <% } %>

            <%-- SIDEBAR DOKTER --%>
            <% if ("dokter".equals(role)) { %>
                <div class="menu-header">PANEL DOKTER</div>
                <li class="nav-item"><a class="nav-link" href="jadwal"><i class="bi bi-clock-fill"></i> Kelola Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-check-fill"></i> Daftar Booking</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Chat Pasien</a></li>
            <% } %>

            <%-- SIDEBAR ADMIN --%>
            <% if ("admin".equals(role)) { %>
                <div class="menu-header">ADMINISTRATOR</div>
                <li class="nav-item"><a class="nav-link" href="pasien"><i class="bi bi-people-fill"></i> Data Pasien</a></li>
                <li class="nav-item"><a class="nav-link active" href="dokter"><i class="bi bi-people-fill"></i> Data Dokter</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
                <li class="nav-item">
                    <a class="nav-link" href="artikel?aksi=list">
                        <i class="bi bi-collection-play"></i> Kelola Artikel
                    </a>
                </li>
            <% } %>

            <li class="nav-item mt-auto pt-5">
                <a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>

    <div class="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold mb-0 text-dark">👨‍⚕️ Manajemen Tenaga Medis</h3>
                <p class="text-muted small mb-0">Kelola daftar dokter dan spesialisasi Klinik Sehat.</p>
            </div>
            <button class="btn btn-primary rounded-pill px-4 shadow-sm fw-bold" data-bs-toggle="modal" data-bs-target="#tambahModal">
                <i class="bi bi-plus-lg me-2"></i> Tambah Dokter
            </button>
        </div>
        
        <div class="card card-table">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th class="ps-4">No</th>
                                <th>Informasi Dokter</th>
                                <th>Bidang Spesialis</th>
                                <th>Kontak Utama</th>
                                <th class="text-center">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Dokter> list = (List<Dokter>) request.getAttribute("listDokter");
                                if (list != null && !list.isEmpty()) {
                                    int no = 1;
                                    for (Dokter d : list) {
                            %>
                            <tr>
                                <td class="ps-4 text-muted small"><%= no++ %></td>
                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="avatar-doc shadow-sm">Dr</div>
                                        <div>
                                            <div class="fw-bold text-dark"><%= d.getNamaDokter() %></div>
                                            <small class="text-muted">DocID: #DOC-0<%= d.getIdDokter() %></small>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="badge-soft-info text-uppercase"><%= d.getSpesialis() %></span></td>
                                <td><div class="fw-bold small text-dark"><i class="bi bi-whatsapp text-success me-1"></i><%= d.getTelepon() == null || d.getTelepon().isEmpty() ? "-" : d.getTelepon() %></div></td>
                                <td class="text-center">
                                    <div class="d-flex justify-content-center gap-2">
                                        <button class="btn-action text-warning" data-bs-toggle="modal" data-bs-target="#editModal<%= d.getIdDokter() %>" title="Edit"><i class="bi bi-pencil-square"></i></button>
                                        <a href="dokter?aksi=hapus&id=<%= d.getIdDokter() %>" class="btn-action text-danger" onclick="return confirm('Hapus data dokter ini?')" title="Hapus"><i class="bi bi-trash"></i></a>
                                    </div>
                                </td>
                            </tr>
                            <% 
                                    }
                                } else { 
                            %>
                            <tr><td colspan="5" class="text-center py-5 text-muted small">Belum ada data dokter terdaftar.</td></tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="tambahModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg" style="border-radius: 24px;">
                <div class="modal-header bg-primary text-white border-0 py-3 px-4" style="border-radius: 24px 24px 0 0;">
                    <h5 class="modal-title fw-bold fs-6"><i class="bi bi-person-plus-fill me-2"></i>Tambah Dokter Baru</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="dokter" method="POST">
                    <input type="hidden" name="aksi" value="tambah">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Nama Lengkap Dokter</label>
                            <input type="text" name="nama" class="form-control py-2" placeholder="Contoh: Dr. Budi Santoso" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Spesialisasi</label>
                            <input type="text" name="spesialis" class="form-control py-2" placeholder="Contoh: Spesialis Anak" required>
                        </div>
                        <div class="mb-0">
                            <label class="form-label small fw-bold text-muted">Nomor Telepon</label>
                            <input type="text" name="telepon" class="form-control py-2" placeholder="08...">
                        </div>
                    </div>
                    <div class="modal-footer border-0 p-4 pt-0">
                        <button type="button" class="btn btn-light px-4" data-bs-dismiss="modal" style="border-radius: 12px;">Batal</button>
                        <button type="submit" class="btn btn-primary px-4 shadow-sm" style="border-radius: 12px;">Simpan Data</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>