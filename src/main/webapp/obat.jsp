<%@page import="java.util.List"%>
<%@page import="model.Obat"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // 1. CEK SESSION KEAMANAN
    if (session == null || session.getAttribute("userLogin") == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    
    // Ambil Data User Login
    User user = (User) session.getAttribute("userLogin");
    
    // 2. AMBIL DATA DARI CONTROLLER
    // Data ini dikirim oleh ObatController.java
    List<Obat> listObat = (List<Obat>) request.getAttribute("listObat");
    String keyword = (String) request.getAttribute("keyword"); // Kata kunci pencarian
    
    // Fallback jika null (misal akses langsung tanpa controller, meski harusnya dicegah)
    if (keyword == null) keyword = "";
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Rekomendasi Obat - Klinik Sehat</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary: #0061f2; --secondary: #6900c7; --success: #00ac69; --info: #00cfd5; --warning: #f4a100; --danger: #e81500; --dark: #1e293b; --light: #f2f6fc; --sidebar-width: 280px; }
        
        /* KUNCI AGAR LAYOUT TIDAK GESER */
        html { overflow-y: scroll; }
        
        body { font-family: 'Inter', sans-serif; background-color: var(--light); color: var(--dark); overflow-x: hidden; }
        h1, h2, h3, h4, h5, h6 { font-family: 'Poppins', sans-serif; font-weight: 600; }
        
        /* SIDEBAR */
        .sidebar { width: var(--sidebar-width); height: 100vh; background: white; position: fixed; left: 0; top: 0; padding: 30px 20px; box-shadow: 0 0 30px rgba(0,0,0,0.05); z-index: 1000; }
        .sidebar-brand { font-size: 1.4rem; font-weight: 700; color: var(--primary); display: flex; align-items: center; gap: 10px; margin-bottom: 40px; padding-left: 10px; }
        .nav-link { color: #64748b; padding: 12px 15px; border-radius: 12px; margin-bottom: 5px; font-weight: 500; transition: all 0.3s; display: flex; align-items: center; gap: 12px; text-decoration: none; }
        .nav-link:hover { background-color: #f1f5f9; color: var(--primary); transform: translateX(5px); }
        .nav-link.active { background: linear-gradient(45deg, var(--primary), #4e95ff); color: white !important; box-shadow: 0 5px 15px rgba(0, 97, 242, 0.25); }
        .menu-header { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1.2px; color: #94a3b8; margin: 20px 0 10px 15px; font-weight: 600; }
        
        /* KONTEN UTAMA */
        .content { margin-left: var(--sidebar-width); padding: 40px; min-height: 100vh; }
        
        /* ELEMEN PENCARIAN */
        .search-box { background: white; border-radius: 50px; padding: 12px 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: 1px solid #eef2f6; transition: 0.3s; }
        .search-box:focus-within { box-shadow: 0 15px 40px rgba(0, 97, 242, 0.1); border-color: var(--primary); }
        .search-input { border: none; outline: none; width: 100%; font-size: 1rem; color: var(--dark); margin-left: 10px; }
        
        /* KARTU OBAT */
        .card-obat { border: none; border-radius: 20px; background: white; transition: transform 0.3s, box-shadow 0.3s; height: 100%; position: relative; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.03); }
        .card-obat:hover { transform: translateY(-7px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); }
        .obat-icon-wrapper { width: 70px; height: 70px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 15px; font-size: 2rem; }
        .btn-detail { border-radius: 50px; font-weight: 600; padding: 8px 0; }
        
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
            <li class="nav-item"><a class="nav-link" href="konsultasi"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
            <li class="nav-item"><a class="nav-link active" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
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
        
        <div class="row mb-5 align-items-center">
            <div class="col-md-5">
                <h3 class="fw-bold mb-1">💊 Rekomendasi Obat</h3>
                <p class="text-muted mb-0">Temukan solusi cepat untuk keluhan kesehatan Anda.</p>
            </div>
            <div class="col-md-7">
                <form action="obat" method="GET" class="search-box d-flex align-items-center">
                    <i class="bi bi-search text-muted fs-5"></i>
                    <input type="text" name="cari" class="search-input" placeholder="Cari nama obat, kegunaan, atau gejala..." value="<%= keyword %>" autocomplete="off">
                    <% if (!keyword.isEmpty()) { %>
                        <a href="obat" class="btn-close ms-2" title="Reset Pencarian"></a>
                    <% } else { %>
                        <button type="submit" class="btn btn-primary rounded-pill px-4 btn-sm ms-2">Cari</button>
                    <% } %>
                </form>
            </div>
        </div>

        <% if (!keyword.isEmpty()) { %>
            <div class="alert alert-light border shadow-sm mb-4">
                <i class="bi bi-info-circle me-2 text-primary"></i>
                Menampilkan hasil pencarian untuk: <span class="fw-bold text-dark">"<%= keyword %>"</span>
                <% if (listObat != null) { %> (<%= listObat.size() %> obat ditemukan) <% } %>
            </div>
        <% } %>

        <div class="row g-4">
            <% 
                if (listObat != null && !listObat.isEmpty()) {
                    // Array Warna untuk Variasi Tampilan
                    String[] warnaList = {"primary", "success", "warning", "danger", "info", "secondary"};
                    
                    int index = 0; // Untuk memilih warna
                    for (Obat o : listObat) {
                        // Pilih warna secara bergantian berdasarkan urutan
                        String warna = warnaList[index % warnaList.length];
                        index++;
                        
                        // Tentukan Icon berdasarkan nama/kegunaan
                        String iconClass = "bi-capsule"; // Default
                        String textCheck = (o.getNamaObat() + o.getKegunaan()).toLowerCase();
                        
                        if (textCheck.contains("sirup") || textCheck.contains("cair") || textCheck.contains("tetes")) {
                            iconClass = "bi-droplet-fill";
                        } else if (textCheck.contains("salep") || textCheck.contains("krim") || textCheck.contains("luka")) {
                            iconClass = "bi-bandaid-fill";
                        } else if (textCheck.contains("mata")) {
                            iconClass = "bi-eye-fill";
                        }
                        
                        // Ambil 1 Gejala Utama untuk dijadikan Badge (Label)
                        String gejalaUtama = "Umum";
                        if (o.getGejalaTerkait() != null && !o.getGejalaTerkait().isEmpty()) {
                            // Ambil kata pertama sebelum koma
                            gejalaUtama = o.getGejalaTerkait().split(",")[0].trim();
                            // Kapitalisasi huruf pertama
                            gejalaUtama = gejalaUtama.substring(0, 1).toUpperCase() + gejalaUtama.substring(1);
                        }
            %>
            
            <div class="col-md-4 col-lg-3">
                <div class="card card-obat p-4 text-center">
                    <div class="obat-icon-wrapper bg-<%= warna %> bg-opacity-10 text-<%= warna %>">
                        <i class="<%= iconClass %>"></i>
                    </div>
                    
                    <h6 class="fw-bold mb-2 text-dark"><%= o.getNamaObat() %></h6>
                    
                    <span class="badge bg-<%= warna %> bg-opacity-10 text-<%= warna %> mb-3 rounded-pill">
                        <%= gejalaUtama %>
                    </span>
                    
                    <p class="text-muted small mb-4" style="min-height: 40px; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;" title="<%= o.getKegunaan() %>">
                        <%= o.getKegunaan() %>
                    </p>
                    
                    <button type="button" class="btn btn-outline-<%= warna %> btn-sm w-100 btn-detail">
                        Lihat Detail
                    </button>
                </div>
            </div>
            
            <% 
                    }
                } else { 
            %>
            
            <div class="col-12 text-center py-5">
                <div class="bg-light d-inline-block p-4 rounded-circle mb-3">
                    <i class="bi bi-search display-4 text-secondary opacity-50"></i>
                </div>
                <h5 class="text-secondary fw-bold">Obat tidak ditemukan</h5>
                <p class="text-muted">Maaf, kami tidak menemukan obat dengan kata kunci tersebut.</p>
                <a href="obat" class="btn btn-primary rounded-pill px-4 mt-2 shadow-sm">
                    <i class="bi bi-arrow-clockwise me-2"></i> Tampilkan Semua Obat
                </a>
            </div>
            
            <% } %>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>