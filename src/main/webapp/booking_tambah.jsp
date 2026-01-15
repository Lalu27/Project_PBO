<%@page import="java.util.List"%>
<%@page import="model.Jadwal"%>
<%@page import="model.User"%>
<%@page import="dao.JadwalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    JadwalDAO jDao = new JadwalDAO();
    List<Jadwal> listJadwal = jDao.getAll(); // Ambil semua jadwal dari database
%>
<%
    User userSession = (User) session.getAttribute("userLogin");
    if (userSession == null || !"user".equalsIgnoreCase(userSession.getRole())) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Buat Booking Baru - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary: #0061f2; --secondary: #6900c7; --success: #00ac69; --info: #00cfd5; --warning: #f4a100; --danger: #e81500; --dark: #1e293b; --light: #f2f6fc; --sidebar-width: 280px; }
        html { overflow-y: scroll; }
        body { font-family: 'Inter', sans-serif; background-color: var(--light); color: var(--dark); overflow-x: hidden; }
        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }
        
        .sidebar { width: var(--sidebar-width); height: 100vh; background: white; position: fixed; left: 0; top: 0; padding: 30px 20px; box-shadow: 0 0 30px rgba(0,0,0,0.05); z-index: 1000; }
        .sidebar-brand { font-size: 1.4rem; font-weight: 700; color: var(--primary); display: flex; align-items: center; gap: 10px; margin-bottom: 40px; padding-left: 10px; }
        .nav-link { color: #64748b; padding: 12px 15px; border-radius: 12px; margin-bottom: 5px; font-weight: 500; transition: all 0.3s; display: flex; align-items: center; gap: 12px; text-decoration: none; }
        .nav-link:hover { background-color: #f1f5f9; color: var(--primary); transform: translateX(5px); }
        .nav-link.active { background: linear-gradient(45deg, var(--primary), #4e95ff); color: white !important; box-shadow: 0 5px 15px rgba(0, 97, 242, 0.25); }
        .menu-header { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1.2px; color: #94a3b8; margin: 20px 0 10px 15px; font-weight: 600; }
        .content { margin-left: var(--sidebar-width); padding: 40px; min-height: 100vh; }
        
        .card-form { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; background: white; }
        .form-select { border-radius: 10px; padding: 12px; border: 1px solid #e2e8f0; }
        
        @media (max-width: 768px) { .sidebar { transform: translateX(-100%); } .content { margin-left: 0; } }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand"><i class="bi bi-hospital-fill text-primary"></i> Klinik Sehat</div>
        <ul class="nav flex-column">
            <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-grid-fill"></i> Dashboard</a></li>
            <div class="menu-header">Layanan Saya</div>
            <li class="nav-item"><a class="nav-link" href="profil"><i class="bi bi-person-circle"></i> Profil Saya</a></li>
            <li class="nav-item"><a class="nav-link active" href="booking"><i class="bi bi-calendar-plus-fill"></i> Booking Periksa</a></li>
            <li class="nav-item"><a class="nav-link" href="konsultasi"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
            <li class="nav-item"><a class="nav-link" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
            <li class="nav-item mt-5"><a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
        </ul>
    </div>

    <div class="content">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <h3 class="fw-bold mb-4">📅 Buat Booking Baru</h3>
                
                <div class="card card-form">
                    <div class="card-header bg-white border-bottom p-4">
                        <h5 class="mb-0 fw-bold text-primary"><i class="bi bi-journal-plus me-2"></i> Pilih Jadwal Dokter</h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="booking" method="POST">
                            <div class="mb-4">
                                <label class="form-label fw-bold text-muted small text-uppercase">Pilih Dokter & Waktu</label>
                                <select name="id_jadwal" class="form-select" required> <option value="" disabled selected>-- Pilih Jadwal Tersedia --</option>
                                    <% 
                                        if (listJadwal != null) {
                                            for (Jadwal j : listJadwal) {
                                    %>
                                        <option value="<%= j.getIdJadwal() %>">
                                            <%= j.getNamaDokter() %> [<%= j.getSpesialis() %>] — <%= j.getHari() %>, <%= j.getJamMulai() %>-<%= j.getJamSelesai() %>
                                        </option>
                                    <% 
                                            }
                                        } 
                                    %>
                                </select>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-muted small text-uppercase">Tanggal Rencana Kunjungan</label>
                                <input type="date" name="tanggal_daftar" class="form-control" required style="border-radius: 10px; padding: 12px;">
                                <div class="form-text text-info"><i class="bi bi-info-circle me-1"></i> Sesuaikan dengan hari praktek dokter yang dipilih.</div>
                            </div>

                            <hr class="my-4">

                            <div class="d-flex justify-content-end gap-2">
                                <a href="booking" class="btn btn-light border px-4 rounded-pill">Batal</a>
                                <button type="submit" class="btn btn-primary px-5 rounded-pill shadow-sm fw-bold">
                                    <i class="bi bi-check-circle-fill me-2"></i> Konfirmasi Booking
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