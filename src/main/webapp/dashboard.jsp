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
    <title>Dashboard - Klinik Sehat</title>
    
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
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-calendar-plus-fill"></i>Booking Jadwal</a></li>
                <li class="nav-item"><a class="nav-link" href="konsultasi?aksi=chat"><i class="bi bi-chat-dots-fill"></i> Konsultasi Chat</a></li>
                <li class="nav-item"><a class="nav-link" href="obat"><i class="bi bi-capsule-pill"></i> Rekomendasi Obat</a></li>
                <li class="nav-item">
                    <%-- Link ini akan memanggil aksi 'list' di Controller --%>
                    <a class="nav-link" href="artikel?aksi=list">
                        <i class="bi bi-book-half"></i> Edukasi Kesehatan
                    </a>
                </li>
                <% } %>

            <%-- SIDEBAR DOKTER --%>
            <% if ("dokter".equals(role)) { %>
                <div class="menu-header">PANEL DOKTER</div>
                <li class="nav-item"><a class="nav-link" href="jadwal"><i class="bi bi-clock-fill"></i> Kelola Jadwal</a></li>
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
                <li class="nav-item"><a class="nav-link" href="booking"><i class="bi bi-clipboard-data-fill"></i> Monitoring Booking</a></li>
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
        
        <div class="d-flex justify-content-between align-items-center mb-5">
            <div>
                <h2 class="mb-1">Halo, <%= user.getUsername() %>! 👋</h2>
                <p class="text-muted mb-0">Selamat datang kembali di Panel 
                    <% if("admin".equals(role)) { %> Administrator <% } 
                       else if("dokter".equals(role)) { %> Kendali Dokter <% } 
                       else { %> Pasien <% } %>.
                </p>
            </div>
            <div class="d-none d-md-block">
                <span class="badge bg-white text-dark shadow-sm px-3 py-2 border">
                    <i class="bi bi-calendar-event me-2 text-primary"></i> 
                    <%= new java.util.Date().toString().substring(0, 10) %>
                </span>
            </div>
        </div>

        <%-- KONTEN ADMIN --%>
        <% if ("admin".equals(role)) { %>
        <div class="row g-4">
            <div class="col-xl-3 col-md-6">
                <div class="card card-stat bg-gradient-blue">
                    <div class="card-body">
                        <div class="stat-label">Total Pasien</div>
                        <div class="stat-value"><%= request.getAttribute("totalPasien") != null ? request.getAttribute("totalPasien") : "0" %></div>
                        <a href="pasien" class="stat-link">Lihat Detail <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-people-fill icon-bg"></i>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6">
                <div class="card card-stat bg-gradient-green">
                    <div class="card-body">
                        <div class="stat-label">Dokter Aktif</div>
                        <div class="stat-value"><%= request.getAttribute("totalDokter") != null ? request.getAttribute("totalDokter") : "0" %></div>
                        <a href="dokter" class="stat-link">Lihat Detail <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-person-badge-fill icon-bg"></i>
                    </div>
                </div>
            </div>
<!--            <div class="col-xl-3 col-md-6">
                <div class="card card-stat bg-gradient-orange">
                    <div class="card-body">
                        <div class="stat-label">Konsultasi Baru</div>
                        <div class="stat-value"><%= request.getAttribute("konsulPending") != null ? request.getAttribute("konsulPending") : "0" %></div>
                        <a href="konsultasi" class="stat-link">Jawab Pesan <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-chat-dots-fill icon-bg"></i>
                    </div>
                </div>
            </div>-->
            <div class="col-xl-3 col-md-6">
                <div class="card card-stat bg-gradient-purple">
                    <div class="card-body">
                        <div class="stat-label">Booking Masuk</div>
                        <div class="stat-value"><%= request.getAttribute("bookingSetuju") != null ? request.getAttribute("bookingSetuju") : "0" %></div>
                        <a href="booking?aksi=admin" class="stat-link">Cek Approval <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-journal-check icon-bg"></i>
                    </div>
                </div>
            </div>
        </div>
        <% } %>

        <%-- KONTEN DOKTER --%>
        <% if ("dokter".equals(role)) { %>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card card-stat bg-gradient-blue">
                    <div class="card-body">
                        <div class="stat-label">Booking Pasien Hari Ini</div>
                        <div class="stat-value"><%= request.getAttribute("countBooking") != null ? request.getAttribute("countBooking") : "0" %></div>
                        <a href="booking" class="stat-link">Cek Jadwal <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-calendar2-check-fill icon-bg"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card card-stat bg-gradient-green">
                    <div class="card-body">
                        <div class="stat-label">Pesan Belum Dibalas</div>
                        <div class="stat-value"><%= request.getAttribute("countChat") != null ? request.getAttribute("countChat") : "0" %></div>
                        <a href="konsultasi?aksi=chat" class="stat-link">Buka Chat <i class="bi bi-arrow-right"></i></a>
                        <i class="bi bi-chat-left-text-fill icon-bg"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card card-stat bg-gradient-purple">
                    <div class="card-body">
                        <div class="stat-label">Jadwal Praktek</div>
                        <div class="stat-value">Aktif</div>
                        <a href="jadwal" class="stat-link">Atur Jam <i class="bi bi-clock-history icon-bg"></i></a>
                        <i class="bi bi-clock-history icon-bg"></i>
                    </div>
                </div>
            </div>
        </div>
        <% } %>

        <%-- KONTEN PASIEN (USER) --%>
        <% if ("user".equals(role)) { %>
        <div class="row g-4">
            <div class="col-md-6">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-body p-4 d-flex align-items-center">
                        <div class="bg-primary bg-opacity-10 p-4 rounded-circle me-4 text-primary">
                            <i class="bi bi-calendar-check-fill fs-1"></i>
                        </div>
                        <div>
                            <h5 class="fw-bold mb-1">Jadwal Periksa</h5>
                            <p class="text-muted mb-3">Lihat riwayat booking aktif Anda.</p>
                            <a href="booking" class="btn btn-primary btn-sm rounded-pill px-4">Lihat Jadwal</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-body p-4 d-flex align-items-center">
                        <div class="bg-success bg-opacity-10 p-4 rounded-circle me-4 text-success">
                            <i class="bi bi-chat-dots-fill fs-1"></i>
                        </div>
                        <div>
                            <h5 class="fw-bold mb-1">Konsultasi</h5>
                            <p class="text-muted mb-3">Tanya jawab langsung dengan dokter.</p>
                            <a href="konsultasi" class="btn btn-success btn-sm rounded-pill px-4">Chat Dokter</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="banner-obat shadow-lg mt-5">
            <div class="row align-items-center" style="position: relative; z-index: 2;">
                <div class="col-md-8">
                    <h2 class="fw-bold mb-3">Butuh Obat Cepat? 💊</h2>
                    <p class="opacity-75 fs-5 mb-4">Gunakan fitur rekomendasi obat cerdas untuk pertolongan pertama.</p>
                    <a href="obat" class="btn btn-light text-primary fw-bold rounded-pill px-5 py-2">Cari Obat</a>
                </div>
            </div>
            <i class="bi bi-capsule position-absolute" style="right: -20px; bottom: -40px; font-size: 15rem; opacity: 0.2; transform: rotate(30deg);"></i>
        </div>
        <% } %>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>