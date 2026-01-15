<%@page import="java.util.List"%>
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
    <title>Data Pasien - Klinik Sehat</title>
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

        .card-stat {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden;
            background: white;
            transition: transform 0.3s;
            position: relative;
        }
        
        .card-stat:hover { transform: translateY(-5px); }
        
        .bg-gradient-blue { background: linear-gradient(135deg, #0061f2 0%, #6900c7 100%); }
        .bg-gradient-green { background: linear-gradient(135deg, #00ac69 0%, #00cfd5 100%); }
        .bg-gradient-orange { background: linear-gradient(135deg, #f4a100 0%, #e81500 100%); }
        .bg-gradient-purple { background: linear-gradient(135deg, #6900c7 0%, #ac25f4 100%); }
        
        .icon-bg { position: absolute; right: -10px; bottom: -10px; font-size: 5rem; opacity: 0.15; transform: rotate(-10deg); z-index: 1; }
        .stat-value { font-size: 2.5rem; font-weight: 700; margin-bottom: 5px; line-height: 1; color: white; position: relative; z-index: 2;}
        .stat-label { color: white; opacity: 0.9; position: relative; z-index: 2; }
        .stat-link { color: white; text-decoration: none; font-size: 0.85rem; background: rgba(255,255,255,0.2); padding: 5px 12px; border-radius: 20px; display: inline-block; margin-top: 10px; position: relative; z-index: 2; }
        
        .banner-obat { background: linear-gradient(135deg, #00c6ff 0%, #0072ff 100%); border-radius: 20px; padding: 40px; color: white; position: relative; overflow: hidden; margin-top: 30px; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand">
            <i class="bi bi-hospital-fill text-primary"></i> Klinik Sehat
        </div>

        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link active" href="dashboard"><i class="bi bi-grid-fill"></i> Dashboard</a>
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
                <li class="nav-item"><a class="nav-link" href="dokter"><i class="bi bi-people-fill"></i> Data Dokter</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
            <% } %>

            <li class="nav-item mt-5">
                <a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>

    <div class="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold mb-0">👥 Data Pasien Terdaftar</h3>
            <span class="badge bg-primary bg-opacity-10 text-primary px-3 py-2">Halaman Admin</span>
        </div>
        
        <div class="card card-table">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">No</th>
                            <th>Username</th>
                            <th>Nama Lengkap</th>
                            <th>Status</th>
                            <th>L/P</th>
                            <th>Telepon</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            // Mengambil data dari Controller
                            List<User> list = (List<User>) request.getAttribute("listPasien");
                            if (list != null && !list.isEmpty()) {
                                int no = 1;
                                for (User u : list) {
                        %>
                        <tr>
                            <td class="ps-4"><%= no++ %></td>
                            <td class="fw-bold text-primary"><%= u.getUsername() %></td>
                            <td><%= u.getNamaLengkap() == null ? "-" : u.getNamaLengkap() %></td>
                            <td>
                                <% if ("Pasien Lama".equals(u.getStatusPasien())) { %>
                                    <span class="badge bg-success bg-opacity-10 text-success">Aktif</span>
                                <% } else { %>
                                    <span class="badge bg-secondary bg-opacity-10 text-secondary">Baru</span>
                                <% } %>
                            </td>
                            <td><%= u.getJenisKelamin() == null ? "-" : u.getJenisKelamin() %></td>
                            <td><%= u.getTelepon() == null ? "-" : u.getTelepon() %></td>
                            <td class="text-center">
                                <button class="btn btn-warning btn-sm text-white shadow-sm" data-bs-toggle="modal" data-bs-target="#editModal<%= u.getIdUser() %>"><i class="bi bi-pencil-square"></i></button>
                                <a href="pasien?aksi=hapus&id=<%= u.getIdUser() %>" class="btn btn-danger btn-sm shadow-sm" onclick="return confirm('Hapus data pasien ini?')"><i class="bi bi-trash"></i></a>
                            </td>
                        </tr>
                        
                        <div class="modal fade" id="editModal<%= u.getIdUser() %>" tabindex="-1">
                            <div class="modal-dialog">
                                <div class="modal-content border-0 shadow">
                                    <div class="modal-header bg-primary text-white">
                                        <h5 class="modal-title fw-bold">Edit Pasien</h5>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                    </div>
                                    <form action="pasien" method="POST">
                                        <input type="hidden" name="aksi" value="update">
                                        <input type="hidden" name="id" value="<%= u.getIdUser() %>">
                                        <div class="modal-body">
                                            <div class="mb-3">
                                                <label class="form-label fw-bold">Username</label>
                                                <input type="text" class="form-control" value="<%= u.getUsername() %>" disabled>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold">Nama Lengkap</label>
                                                <input type="text" name="nama" class="form-control" value="<%= u.getNamaLengkap() == null ? "" : u.getNamaLengkap() %>">
                                            </div>
                                            <div class="row">
                                                <div class="col-6 mb-3">
                                                    <label class="form-label fw-bold">Jenis Kelamin</label>
                                                    <select name="jk" class="form-select">
                                                        <option value="Laki-laki" <%= "Laki-laki".equals(u.getJenisKelamin()) ? "selected" : "" %>>Laki-laki</option>
                                                        <option value="Perempuan" <%= "Perempuan".equals(u.getJenisKelamin()) ? "selected" : "" %>>Perempuan</option>
                                                    </select>
                                                </div>
                                                <div class="col-6 mb-3">
                                                    <label class="form-label fw-bold">Telepon</label>
                                                    <input type="text" name="telepon" class="form-control" value="<%= u.getTelepon() == null ? "" : u.getTelepon() %>">
                                                </div>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold">Alamat</label>
                                                <textarea name="alamat" class="form-control" rows="2"><%= u.getAlamat() == null ? "" : u.getAlamat() %></textarea>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Batal</button>
                                            <button type="submit" class="btn btn-primary">Simpan</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        
                        <% 
                                }
                            } else { 
                        %>
                        <tr><td colspan="7" class="text-center py-5 text-muted">Belum ada data pasien.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>