<%@page import="dao.DokterDAO"%>
<%@page import="model.Dokter"%>
<%@page import="java.util.List"%>
<%@page import="model.Jadwal"%> 
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User userSesi = (User) session.getAttribute("userLogin");
    if (userSesi == null) { response.sendRedirect("index.jsp"); return; }
    String role = userSesi.getRole(); 
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Kelola Jadwal - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    <style>
        :root { 
            --primary: #0061f2; 
            --light: #f2f6fc; 
            --dark: #1e293b;
            --sidebar-width: 280px; 
        }
        body { font-family: 'Inter', sans-serif; background-color: var(--light); color: var(--dark); }
        
        /* Sidebar Styling (Sama dengan Dashboard) */
        .sidebar { 
            width: var(--sidebar-width); 
            height: 100vh; 
            background: white; 
            position: fixed; 
            left: 0; top: 0; 
            padding: 30px 20px; 
            box-shadow: 0 0 30px rgba(0,0,0,0.05); 
            z-index: 1000; 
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
            font-family: 'Poppins', sans-serif;
        }
        .nav-link { 
            color: #64748b; 
            padding: 12px 15px; 
            border-radius: 12px; 
            margin-bottom: 5px; 
            font-weight: 500;
            text-decoration: none; 
            display: flex; 
            align-items: center; 
            gap: 12px; 
            transition: all 0.3s;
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
        .content { margin-left: var(--sidebar-width); padding: 40px; min-height: 100vh; }
        .card-table { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); background: white; overflow: hidden; }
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
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i> Booking Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
                <li class="nav-item"><a class="nav-link" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
            <% } %>

            <%-- SIDEBAR DOKTER --%>
            <% if ("dokter".equals(role)) { %>
                <div class="menu-header">PANEL DOKTER</div>
                <li class="nav-item"><a class="nav-link active" href="jadwal"><i class="bi bi-clock-fill"></i> Kelola Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-check-fill"></i> Daftar Booking</a></li>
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
                <li class="nav-item"><a class="nav-link active" href="jadwal"><i class="bi bi-calendar-week-fill"></i> Kelola Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
            <% } %>

            <li class="nav-item mt-5">
                <a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>

    <div class="content">
        <%-- Notifikasi Berhasil --%>
        <% if(request.getParameter("status") != null) { %>
            <div class="alert alert-success alert-dismissible fade show rounded-4 shadow-sm border-0 mb-4" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i> Operasi Berhasil!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold">📅 Daftar Jadwal Praktek</h3>
            <button class="btn btn-primary rounded-3 px-4 shadow-sm" data-bs-toggle="modal" data-bs-target="#modalTambah">
                <i class="bi bi-plus-lg me-2"></i> Tambah Jadwal
            </button>
        </div>

        <div class="card card-table">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">No</th>
                        <th>Dokter</th>
                        <th>Hari</th>
                        <th>Jam Praktek</th>
                        <th class="text-center">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Jadwal> list = (List<Jadwal>) request.getAttribute("listJadwal");
                        if (list != null && !list.isEmpty()) {
                            int no = 1;
                            for (Jadwal j : list) {
                    %>
                    <tr>
                        <td class="ps-4"><%= no++ %></td>
                        <td>
                            <div class="fw-bold"><%= j.getNamaDokter() %></div>
                            <small class="text-muted"><%= j.getSpesialis() %></small>
                        </td>
                        <td><span class="badge bg-light text-dark border"><%= j.getHari() %></span></td>
                        <td><%= j.getJamMulai() %> - <%= j.getJamSelesai() %></td>
                        <td class="text-center">
                            <a href="jadwal?aksi=hapus&id=<%= j.getIdJadwal() %>" class="btn btn-danger btn-sm rounded-3" onclick="return confirm('Hapus jadwal?')">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr><td colspan="5" class="text-center py-5">Belum ada data jadwal.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <%-- Modal Tambah --%>
    <div class="modal fade" id="modalTambah" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0">
                <form action="jadwal" method="POST">
                    <div class="modal-header border-0">
                        <h5 class="fw-bold">Tambah Jadwal Baru</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <% if ("admin".equalsIgnoreCase(role)) { 
                            List<Dokter> docs = new DokterDAO().getAll();
                        %>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Pilih Dokter</label>
                                <select name="id_dokter" class="form-select" required>
                                    <% for(Dokter d : docs) { %>
                                        <option value="<%= d.getIdDokter() %>"><%= d.getNamaDokter() %></option>
                                    <% } %>
                                </select>
                            </div>
                        <% } %>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Hari</label>
                            <select name="hari" class="form-select" required>
                                <option>Senin</option><option>Selasa</option><option>Rabu</option>
                                <option>Kamis</option><option>Jumat</option><option>Sabtu</option><option>Minggu</option>
                            </select>
                        </div>
                        <div class="row">
                            <div class="col-6 mb-3">
                                <label class="form-label fw-bold">Jam Mulai</label>
                                <input type="time" name="jam_mulai" class="form-control" required>
                            </div>
                            <div class="col-6 mb-3">
                                <label class="form-label fw-bold">Jam Selesai</label>
                                <input type="time" name="jam_selesai" class="form-control" required>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="submit" class="btn btn-primary w-100 rounded-3">Simpan Jadwal</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>