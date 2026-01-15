<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Cek Session
    if (session == null || session.getAttribute("userLogin") == null) { response.sendRedirect("login.jsp"); return; }
    
    // Ambil User dari Session (Data Awal)
    User user = (User) session.getAttribute("userLogin");
    
    // Ambil Data Terbaru (jika dikirim dari Controller setelah update)
    User u = (User) request.getAttribute("user");
    if (u == null) u = user; // Fallback ke session jika attribute kosong
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Profil Saya - Klinik Sehat</title>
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
        
        .card-profile { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; background: white; }
        .btn { border-radius: 10px; font-weight: 600; padding: 10px 25px; }
        .form-control, .form-select { border-radius: 10px; padding: 12px; border: 1px solid #e2e8f0; }
        .form-control:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(0, 97, 242, 0.1); }
        .avatar-circle { width: 100px; height: 100px; background: linear-gradient(135deg, #0061f2 0%, #6900c7 100%); color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 3rem; margin: 0 auto 15px; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand"><i class="bi bi-hospital-fill text-primary"></i> Klinik Sehat</div>
        <ul class="nav flex-column">
            <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-grid-fill"></i> Dashboard</a></li>
            <div class="menu-header">Layanan Saya</div>
            <li class="nav-item"><a class="nav-link active" href="profil"><i class="bi bi-person-circle"></i> Profil Saya</a></li>
            <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i> Booking Jadwal</a></li>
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
        <h3 class="fw-bold mb-4">👤 Profil Saya</h3>
        
        <% if ("sukses".equals(request.getParameter("status"))) { %>
            <div class="alert alert-success border-0 bg-success bg-opacity-10 text-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i> Data profil berhasil diperbarui!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card card-profile text-center p-5 h-100">
                    <div class="avatar-circle">
                        <i class="bi bi-person-fill"></i>
                    </div>
                    <h4 class="fw-bold mb-1"><%= u.getUsername() %></h4>
                    <p class="text-muted mb-3">Pasien Terdaftar</p>
                    <div class="d-grid gap-2">
                        <button class="btn btn-outline-primary btn-sm">Ganti Password</button>
                    </div>
                </div>
            </div>
            
            <div class="col-md-8">
                <div class="card card-profile p-4">
                    <div class="card-body">
                        <h5 class="fw-bold mb-4 text-primary"><i class="bi bi-pencil-square me-2"></i> Edit Biodata</h5>
                        
                        <form action="profil" method="POST">
                            <div class="mb-3">
                                <label class="fw-bold mb-2 text-muted small text-uppercase">Nama Lengkap</label>
                                <input type="text" name="nama" class="form-control" value="<%= u.getNamaLengkap() == null ? "" : u.getNamaLengkap() %>" required placeholder="Masukkan nama sesuai KTP">
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="fw-bold mb-2 text-muted small text-uppercase">Jenis Kelamin</label>
                                    <select name="jk" class="form-select">
                                        <option value="" disabled selected>-- Pilih --</option>
                                        <option value="Laki-laki" <%= "Laki-laki".equals(u.getJenisKelamin()) ? "selected" : "" %>>Laki-laki</option>
                                        <option value="Perempuan" <%= "Perempuan".equals(u.getJenisKelamin()) ? "selected" : "" %>>Perempuan</option>
                                    </select>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="fw-bold mb-2 text-muted small text-uppercase">No. Telepon</label>
                                    <input type="text" name="telepon" class="form-control" value="<%= u.getTelepon() == null ? "" : u.getTelepon() %>" placeholder="08xxxxxxxx">
                                </div>
                            </div>
                            
                            <div class="mb-4">
                                <label class="fw-bold mb-2 text-muted small text-uppercase">Alamat Lengkap</label>
                                <textarea name="alamat" class="form-control" rows="3" placeholder="Jl. Contoh No. 123..."><%= u.getAlamat() == null ? "" : u.getAlamat() %></textarea>
                            </div>
                            
                            <div class="d-flex justify-content-end">
                                <button type="submit" class="btn btn-primary shadow-sm px-4">
                                    <i class="bi bi-save me-2"></i> Simpan Perubahan
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>