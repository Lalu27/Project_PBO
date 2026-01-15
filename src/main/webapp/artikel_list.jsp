<%@page import="dao.ArtikelDAO"%>
<%@page import="model.Artikel"%>
<%@page import="java.util.List"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // 1. CEK SESSION KEAMANAN
    if (session == null || session.getAttribute("userLogin") == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    
    // Ambil Data User sesuai variabel di dashboard.jsp
    User user = (User) session.getAttribute("userLogin");
    String role = user.getRole();
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Edukasi Kesehatan - Klinik Sehat</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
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

        /* Style Kartu Artikel Spesifik agar tetap rapi */
        .article-card { 
            border: none; 
            border-radius: 20px; 
            background: white; 
            transition: all 0.3s ease; 
            overflow: hidden; 
            height: 100%; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
        }
        .article-card:hover { transform: translateY(-7px); }
        .card-img-top { height: 180px; object-fit: cover; }
        .category-badge { 
            font-size: 0.7rem; 
            text-transform: uppercase; 
            letter-spacing: 1px; 
            padding: 5px 12px; 
            border-radius: 50px; 
            background: rgba(0, 97, 242, 0.1); 
            color: var(--primary); 
            font-weight: 700; 
        }

        @media (max-width: 768px) { .sidebar { transform: translateX(-100%); } .content { margin-left: 0; } }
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
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i>Booking Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
                <li class="nav-item"><a class="nav-link" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
                <li class="nav-item"><a class="nav-link active" href="artikel?aksi=list"><i class="bi bi-book-half"></i> Edukasi Kesehatan</a></li>
            <% } %>

            <%-- SIDEBAR DOKTER --%>
            <% if ("dokter".equals(role)) { %>
                <div class="menu-header">PANEL DOKTER</div>
                <li class="nav-item"><a class="nav-link" href="jadwal"><i class="bi bi-clock-fill"></i> Kelola Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-check-fill"></i> Daftar Booking</a></li>
                <li class="nav-item"><a class="nav-link" href="artikel?aksi=tulis"><i class="bi bi-pencil-square"></i> Tulis Artikel</a></li>
                <li class="nav-item"><a class="nav-link active" href="artikel?aksi=list"><i class="bi bi-collection-play"></i> Kelola Artikel</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Chat Pasien</a></li>
            <% } %>

            <%-- SIDEBAR ADMIN --%>
            <% if ("admin".equals(role)) { %>
                <div class="menu-header">ADMINISTRATOR</div>    
                <li class="nav-item"><a class="nav-link" href="pasien"><i class="bi bi-people-fill"></i> Data Pasien</a></li>
                <li class="nav-item"><a class="nav-link" href="dokter"><i class="bi bi-people-fill"></i> Data Dokter</a></li>
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
                <li class="nav-item"><a class="nav-link active" href="artikel?aksi=list"><i class="bi bi-collection-play"></i> Kelola Artikel</a></li>
            <% } %>

            <li class="nav-item mt-5">
                <a class="nav-link text-danger" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>

    <div class="content">
        <div class="mb-5">
            <h3 class="fw-bold mb-1">📚 Edukasi Kesehatan</h3>
            <p class="text-muted mb-0">Informasi kesehatan terpercaya untuk Anda.</p>
        </div>

        <div class="row g-4">
            <%
                ArtikelDAO dao = new ArtikelDAO();
                List<Artikel> list = dao.getAll();
                if(list != null && !list.isEmpty()) {
                    for(Artikel a : list) {
                        String konten = a.getKonten();
                        String cuplikan = (konten.length() > 100) ? konten.substring(0, 100) + "..." : konten;
            %>
            <div class="col-md-6 col-lg-4">
                <div class="card article-card">
                    <img src="https://images.unsplash.com/photo-1505751172876-fa1923c5c528?auto=format&fit=crop&w=500&q=80" 
                         class="card-img-top" alt="Thumbnail">
                    <div class="card-body p-4 d-flex flex-column">
                        <div class="mb-3">
                            <span class="category-badge"><%= a.getKategori() %></span>
                        </div>
                        <h6 class="fw-bold mb-3 text-dark" style="min-height: 48px;"><%= a.getJudul() %></h6>
                        <p class="text-muted small mb-4"><%= cuplikan %></p>
                        
                        <div class="mt-auto pt-3 border-top d-flex justify-content-between align-items-center">
                            <div class="author-info">
                                <small class="text-muted d-block" style="font-size: 0.7rem;">Penulis:</small>
                                <small class="fw-bold text-dark">Dr. <%= a.getNamaPenulis() %></small>
                            </div>
                            
                            <div class="d-flex gap-1">
                                <a href="artikel?aksi=detail&id=<%= a.getIdArtikel() %>" class="btn btn-primary btn-sm rounded-pill px-3">Baca</a>
                                
                                <% if ("admin".equals(role) || user.getIdUser() == a.getIdUserDokter()) { %>
                                    <a href="artikel?aksi=hapus&id=<%= a.getIdArtikel() %>" 
                                       class="btn btn-outline-danger btn-sm rounded-circle" 
                                       onclick="return confirm('Hapus artikel ini?')"
                                       title="Hapus">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <% 
                    }
                } else { 
            %>
            <div class="col-12 text-center py-5">
                <i class="bi bi-journal-x display-1 text-muted opacity-25"></i>
                <p class="mt-3 text-muted">Belum ada artikel edukasi yang tersedia.</p>
            </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>