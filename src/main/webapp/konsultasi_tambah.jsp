<%@page import="java.util.List"%>
<%@page import="model.Dokter"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("userLogin") == null) { response.sendRedirect("login.jsp"); return; }
    List<Dokter> listDokter = (List<Dokter>) request.getAttribute("listDokter");
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Pilih Dokter - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary: #0061f2; --secondary: #6900c7; --success: #00ac69; --light: #f2f6fc; --dark: #1e293b; --sidebar-width: 280px; }
        body { font-family: 'Inter', sans-serif; background-color: var(--light); color: var(--dark); overflow-x: hidden; }
        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }
        
        .sidebar { width: var(--sidebar-width); height: 100vh; background: white; position: fixed; left: 0; top: 0; padding: 30px 20px; box-shadow: 0 0 30px rgba(0,0,0,0.05); z-index: 1000; }
        .sidebar-brand { font-size: 1.4rem; font-weight: 700; color: var(--primary); display: flex; align-items: center; gap: 10px; margin-bottom: 40px; padding-left: 10px; }
        .nav-link { color: #64748b; padding: 12px 15px; border-radius: 12px; margin-bottom: 5px; font-weight: 500; transition: all 0.3s; display: flex; align-items: center; gap: 12px; text-decoration: none; }
        .nav-link:hover { background-color: #f1f5f9; color: var(--primary); transform: translateX(5px); }
        .nav-link.active { background: linear-gradient(45deg, var(--primary), #4e95ff); color: white !important; box-shadow: 0 5px 15px rgba(0, 97, 242, 0.25); }
        .menu-header { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1.2px; color: #94a3b8; margin: 20px 0 10px 15px; font-weight: 600; }
        .content { margin-left: var(--sidebar-width); padding: 40px; min-height: 100vh; }
        
        .card-doctor { border: none; border-radius: 20px; background: white; transition: transform 0.3s, box-shadow 0.3s; position: relative; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.03); }
        .card-doctor:hover { transform: translateY(-7px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); }
        .doc-avatar { width: 80px; height: 80px; background: linear-gradient(135deg, #eef2f6 0%, #ffffff 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2.5rem; color: var(--primary); margin: 0 auto 15px; border: 3px solid #f8fafc; }
        .online-badge { position: absolute; top: 20px; right: 20px; background: #dcfce7; color: #166534; font-size: 0.75rem; padding: 5px 12px; border-radius: 20px; font-weight: 600; }
        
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
            <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i> Booking Periksa</a></li>
            <li class="nav-item"><a class="nav-link active" href="konsultasi"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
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
        <div class="d-flex justify-content-between align-items-end mb-5">
            <div>
                <h3 class="fw-bold mb-1">👨‍⚕️ Pilih Dokter</h3>
                <p class="text-muted mb-0">Klik chat untuk langsung terhubung dengan dokter.</p>
            </div>
            <a href="konsultasi?aksi=chat" class="btn btn-outline-secondary rounded-pill px-4">
                <i class="bi bi-inbox-fill me-2"></i> Lihat Inbox
            </a>
        </div>

        <div class="row g-4">
            <% 
                if (listDokter != null && !listDokter.isEmpty()) {
                    for (Dokter d : listDokter) {
            %>
            <div class="col-md-6 col-lg-4">
                <div class="card card-doctor p-4 text-center">
                    <span class="online-badge"><i class="bi bi-circle-fill" style="font-size: 8px; vertical-align: middle; margin-right: 5px;"></i> Tersedia</span>
                    
                    <div class="doc-avatar shadow-sm">
                        <i class="bi bi-person-fill"></i>
                    </div>
                    
                    <h5 class="fw-bold mb-1 text-dark"><%= d.getNamaDokter() %></h5>
                    <p class="text-primary small mb-3 fw-bold text-uppercase"><%= d.getSpesialis() %></p>
                    
                    <hr class="border-light my-3">
                    
                    <button type="button" class="btn btn-primary w-100 rounded-pill shadow-sm" 
                            onclick="langsungChat('<%= d.getIdDokter() %>')">
                        <i class="bi bi-chat-text-fill me-2"></i> Chat Sekarang
                    </button>
                </div>
            </div>
            <% 
                    }
                } else { 
            %>
            <div class="col-12 text-center py-5 text-muted">Tidak ada data dokter tersedia.</div>
            <% } %>
        </div>
    </div>

    <form id="formChatOtomatis" action="konsultasi" method="POST" style="display: none;">
        <input type="hidden" name="aksi" value="tambah">
        <input type="hidden" name="idDokter" id="inputDokterId">
        <input type="hidden" name="tanggal" id="inputTanggal">
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function langsungChat(idDokter) {
            // 1. Isi ID Dokter ke Form Tersembunyi
            document.getElementById('inputDokterId').value = idDokter;
            
            // 2. Isi Tanggal Hari Ini (YYYY-MM-DD)
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('inputTanggal').value = today;
            
            // 3. Submit Form Langsung
            document.getElementById('formChatOtomatis').submit();
        }
    </script>
</body>
</html>