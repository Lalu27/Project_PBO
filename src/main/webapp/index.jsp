<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%@page import="dao.ArtikelDAO"%>
<%@page import="model.Artikel"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Klinik Sehat - Pelayanan Terbaik</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #0d6efd;
            --primary-dark: #0b5ed7;
            --success: #198754;
        }

        body { 
            scroll-behavior: smooth; 
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }

        h1, h2, h3, h4, h5, .navbar-brand { font-family: 'Poppins', sans-serif; }
        
        /* NAVBAR */
        .navbar { transition: all 0.3s ease; padding: 15px 0; }
        .navbar.scrolled { background-color: var(--primary) !important; box-shadow: 0 4px 12px rgba(0,0,0,0.1); padding: 10px 0; }
        .nav-link { color: rgba(255,255,255,0.8) !important; font-weight: 500; margin-left: 15px; }
        .nav-link:hover, .nav-link.active { color: #fff !important; }

        /* HERO */
        .hero { background: linear-gradient(135deg, var(--primary), var(--primary-dark)); color: white; padding: 160px 0 100px; }
        .hero img { max-width: 100%; border-radius: 24px; box-shadow: 0 20px 40px rgba(0,0,0,0.2); }

        /* SECTION */
        section { padding: 80px 0; }

        /* PREMIUM MODAL STYLE */
        .modal-content {
            border: none;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            backdrop-filter: blur(10px);
            background-color: rgba(255, 255, 255, 0.98);
        }

        .modal-header { border-bottom: none; padding: 35px 35px 10px; }
        .modal-body { padding: 10px 35px 35px; }
        
        .form-control-lg {
            border-radius: 12px;
            font-size: 0.95rem;
            border: 2px solid #f1f5f9;
            padding: 12px 15px;
            background-color: #f8fafc;
            transition: all 0.3s ease;
        }

        .form-control-lg:focus {
            background-color: #fff;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(13, 110, 253, 0.1);
        }

        .btn-submit {
            border-radius: 12px;
            padding: 14px;
            font-weight: 700;
            border: none;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .input-group-text {
            border: 2px solid #f1f5f9;
            border-right: none;
            background-color: #f8fafc;
            border-radius: 12px 0 0 12px;
        }

        .input-group .form-control { border-left: none; }
        /* ABOUT US / TEAM STYLE */
            .team-card {
                border: none;
                border-radius: 20px;
                transition: all 0.3s ease;
                background: #fff;
            }

            .team-card:hover {
                transform: translateY(-10px);
            }

            .team-img-wrapper {
                width: 120px;
                height: 120px;
                margin: 0 auto 20px;
                border-radius: 50%;
                overflow: hidden;
                border: 4px solid var(--light);
            }

            .team-img-wrapper img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }
    </style>
</head>

<body data-bs-spy="scroll" data-bs-target="#mainNav" data-bs-offset="100">

<nav class="navbar navbar-expand-lg navbar-dark fixed-top bg-transparent" id="mainNav">
    <div class="container">
        <a class="navbar-brand fw-bold fs-4" href="#">🏥 Klinik Sehat</a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="#home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#about">About Us</a></li>
                <li class="nav-item"><a class="nav-link" href="#galeri">Galeri</a></li>
                <li class="nav-item"><a class="nav-link" href="#fitur">Layanan</a></li>
                <li class="nav-item"><a class="nav-link active" href="#artikel">Edukasi</a></li>
            </ul>
            <div class="ms-lg-4 d-flex gap-2">
                <%
                    User u = (User) session.getAttribute("userLogin");
                    if (u == null) {
                %>
                    <button class="btn btn-light btn-sm fw-bold text-primary px-3 rounded-pill" data-bs-toggle="modal" data-bs-target="#loginModal">Login</button>
                    <button class="btn btn-outline-light btn-sm fw-bold px-3 rounded-pill" data-bs-toggle="modal" data-bs-target="#registerModal">Register</button>
                <% } else { %>
                    <div class="dropdown">
                        <button class="btn btn-light btn-sm fw-bold text-primary px-3 rounded-pill dropdown-toggle" type="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i> <%= u.getUsername() %>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end border-0 shadow mt-2">
                            <li><a class="dropdown-item" href="dashboard"><i class="bi bi-grid-1x2 me-2"></i> Dashboard</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="logout"><i class="bi bi-box-arrow-right me-2"></i> Logout</a></li>
                        </ul>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</nav>

<section id="home" class="hero">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6" data-aos="fade-right">
                <span class="badge bg-light text-primary mb-3 px-3 py-2 rounded-pill fw-bold">Kesehatan Anda, Prioritas Kami</span>
                <h1 class="fw-bold display-4 mb-3">Solusi Kesehatan Terpercaya & Modern</h1>
                <p class="lead mb-4 opacity-75">Konsultasi dokter online, booking jadwal pemeriksaan, dan informasi obat dalam satu aplikasi pintar.</p>
                <% if (u == null) { %>
                    <button class="btn btn-light btn-lg text-primary fw-bold px-4 rounded-3 shadow-sm" data-bs-toggle="modal" data-bs-target="#loginModal">Mulai Konsultasi</button>
                <% } else { %>
                    <a href="dashboard" class="btn btn-light btn-lg text-primary fw-bold px-4 rounded-3 shadow-sm">Masuk Dashboard</a>
                <% } %>
            </div>
            <div class="col-md-6 text-center" data-aos="fade-left">
                <img src="https://img.freepik.com/free-vector/doctor-character-background_1270-84.jpg" alt="Dokter">
            </div>
        </div>
    </div>
</section>

<section id="fitur" class="bg-light">
    <div class="container text-center">
        <h6 class="text-primary fw-bold text-uppercase" style="letter-spacing: 2px;">Layanan Kami</h6>
        <h2 class="fw-bold mb-5">Fasilitas Unggulan</h2>
        <div class="row g-4">
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                <div class="card border-0 shadow-sm p-4 h-100 rounded-4">
                    <div class="mb-3 text-primary"><i class="bi bi-chat-dots fs-1"></i></div>
                    <h5 class="fw-bold">Konsultasi Online</h5>
                    <p class="text-muted small">Chat langsung dengan dokter umum dan spesialis kapan saja.</p>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
                <div class="card border-0 shadow-sm p-4 h-100 rounded-4">
                    <div class="mb-3 text-success"><i class="bi bi-calendar-check fs-1"></i></div>
                    <h5 class="fw-bold">Booking Jadwal</h5>
                    <p class="text-muted small">Daftar antrian periksa tanpa perlu antre lama di klinik.</p>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="300">
                <div class="card border-0 shadow-sm p-4 h-100 rounded-4">
                    <div class="mb-3 text-danger"><i class="bi bi-capsule fs-1"></i></div>
                    <h5 class="fw-bold">Rekomendasi Obat</h5>
                    <p class="text-muted small">Saran obat yang tepat berdasarkan keluhan kesehatan Anda.</p>
                </div>
            </div>
        </div>
    </div>
</section>
<section id="about" class="bg-white">
    <div class="container">
        <div class="text-center mb-5" data-aos="fade-up">
            <h6 class="text-primary fw-bold text-uppercase" style="letter-spacing: 2px;">Tentang Kami</h6>
            <h2 class="fw-bold">Tim Pengembang Klinik Sehat</h2>
            <p class="text-muted mx-auto" style="max-width: 600px;">Kami adalah kelompok mahasiswa yang berdedikasi untuk mengintegrasikan teknologi ke dalam layanan kesehatan masyarakat.</p>
        </div>

        <div class="row g-4 justify-content-center">
            <div class="col-md-3 col-sm-6" data-aos="fade-up" data-aos-delay="100">
                <div class="card team-card shadow-sm p-4 text-center">
                    <div class="team-img-wrapper shadow-sm">
                        <img src="https://ui-avatars.com/api/?name=Nama+Anggota+1&background=0d6efd&color=fff&size=128" alt="Foto Anggota">
                    </div>
                    <h5 class="fw-bold mb-1">Nama Anggota 1</h5>
                    <p class="text-primary small fw-bold mb-2">Project Manager</p>
                    <p class="text-muted small">Mengkoordinasi seluruh tahapan pengembangan aplikasi.</p>
                </div>
            </div>

            <div class="col-md-3 col-sm-6" data-aos="fade-up" data-aos-delay="200">
                <div class="card team-card shadow-sm p-4 text-center">
                    <div class="team-img-wrapper shadow-sm">
                        <img src="https://ui-avatars.com/api/?name=Nama+Anggota+2&background=198754&color=fff&size=128" alt="Foto Anggota">
                    </div>
                    <h5 class="fw-bold mb-1">Nama Anggota 2</h5>
                    <p class="text-primary small fw-bold mb-2">Backend Developer</p>
                    <p class="text-muted small">Membangun arsitektur server, database, dan logika aplikasi.</p>
                </div>
            </div>

            <div class="col-md-3 col-sm-6" data-aos="fade-up" data-aos-delay="300">
                <div class="card team-card shadow-sm p-4 text-center">
                    <div class="team-img-wrapper shadow-sm">
                        <img src="image/me.jpg" class="d-block w-100" alt="Foto Anggota">
                    </div>
                    <h5 class="fw-bold mb-1">Nama Anggota 3</h5>
                    <p class="text-primary small fw-bold mb-2">Frontend Developer</p>
                    <p class="text-muted small">Merancang antarmuka pengguna agar responsif dan modern.</p>
                </div>
            </div>

            <div class="col-md-3 col-sm-6" data-aos="fade-up" data-aos-delay="400">
                <div class="card team-card shadow-sm p-4 text-center">
                    <div class="team-img-wrapper shadow-sm">
                        <img src="https://ui-avatars.com/api/?name=Nama+Anggota+4&background=e81500&color=fff&size=128" alt="Foto Anggota">
                    </div>
                    <h5 class="fw-bold mb-1">Nama Anggota 4</h5>
                    <p class="text-primary small fw-bold mb-2">UI/UX Designer</p>
                    <p class="text-muted small">Melakukan riset pengguna dan membuat desain visual aplikasi.</p>
                </div>
            </div>
        </div>
    </div>
</section>
<%
    // Mengambil data artikel terbaru melalui DAO
    ArtikelDAO artDAO = new ArtikelDAO();
    List<Artikel> daftarArtikel = artDAO.getAll(); // Kita ambil semua artikel terbaru
%>
<section id="artikel" class="bg-light">
    <div class="container">
        <div class="text-center mb-5" data-aos="fade-up">
            <h6 class="text-primary fw-bold text-uppercase" style="letter-spacing: 2px;">Edukasi Kesehatan</h6>
            <h2 class="fw-bold">Artikel Terbaru dari Dokter Kami</h2>
            <p class="text-muted">Dapatkan tips dan informasi kesehatan terpercaya langsung dari ahlinya.</p>
        </div>

        <div class="row g-4">
            <% if (daftarArtikel != null && !daftarArtikel.isEmpty()) { 
                for (Artikel art : daftarArtikel) { %>
                <div class="col-md-4" data-aos="zoom-in">
                    <div class="card border-0 shadow-sm h-100 rounded-4 overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1576091160550-2173dba999ef?auto=format&fit=crop&w=500&q=80" 
                             class="card-img-top" style="height: 200px; object-fit: cover;">
                        
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span class="badge bg-primary bg-opacity-10 text-primary px-3 py-2 rounded-pill small fw-bold">
                                    <%= art.getKategori() %>
                                </span>
                                <small class="text-muted"><%= art.getTanggalPublikasi() %></small>
                            </div>
                            
                            <%-- Di dalam looping artikel di index.jsp --%>
                            <h5 class="fw-bold mb-3">
                                <a href="artikel?aksi=detail&id=<%= art.getIdArtikel() %>" class="text-decoration-none text-dark">
                                    <%= art.getJudul() %>
                                </a>
                            </h5>
                            ...
                            <a href="artikel?aksi=detail&id=<%= art.getIdArtikel() %>" class="btn btn-outline-primary btn-sm rounded-pill">
                                Baca Selengkapnya
                            </a>
                            
                            <p class="text-muted small mb-4">
                                <%= art.getKonten().length() > 100 ? art.getKonten().substring(0, 100) + "..." : art.getKonten() %>
                            </p>
                            
                            <div class="d-flex align-items-center mt-auto pt-3 border-top">
                                <i class="bi bi-person-circle text-primary me-2"></i>
                                <small class="fw-bold"><%= art.getNamaPenulis() %></small>
                            </div>
                        </div>
                    </div>
                </div>
            <% } 
            } else { %>
                <div class="text-center py-5">
                    <p class="text-muted">Belum ada artikel kesehatan yang diterbitkan.</p>
                </div>
            <% } %>
        </div>
    </div>
</section>            
<section id="galeri" class="bg-white">
    <div class="container">
        <div class="text-center mb-5">
            <h6 class="text-primary fw-bold">Dokumentasi</h6>
            <h2 class="fw-bold">Galeri Klinik</h2>
        </div>
        <div class="row g-3">
            <div class="col-md-4" data-aos="zoom-in">
                <img src="https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d" class="img-fluid rounded-3 w-100" style="height:250px; object-fit:cover;">
            </div>
            <div class="col-md-4" data-aos="zoom-in" data-aos-delay="100">
                <img src="https://images.unsplash.com/photo-1505751172876-fa1923c5c528" class="img-fluid rounded-3 w-100" style="height:250px; object-fit:cover;">
            </div>
            <div class="col-md-4" data-aos="zoom-in" data-aos-delay="200">
                <img src="https://images.unsplash.com/photo-1516549655169-df83a063b36c" class="img-fluid rounded-3 w-100" style="height:250px; object-fit:cover;">
            </div>
        </div>
    </div>
</section>

<footer class="bg-dark text-white text-center py-4">
    <p class="mb-0 small opacity-50">&copy; 2026 Klinik Sehat. Dibuat dengan ❤️ untuk kesehatan Indonesia.</p>
</footer>

<div class="modal fade" id="loginModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header d-flex flex-column align-items-center">
                <div class="bg-primary bg-opacity-10 p-3 rounded-circle mb-3">
                    <i class="bi bi-shield-lock-fill text-primary fs-2"></i>
                </div>
                <h4 class="modal-title fw-bold text-dark">Selamat Datang</h4>
                <p class="text-muted small">Silakan masuk ke akun Anda</p>
            </div>
            
            <form action="login" method="post">
                <div class="modal-body">
                    <% if("failed".equals(request.getParameter("auth"))) { %>
                        <div class="alert alert-danger border-0 rounded-3 d-flex align-items-center mb-4">
                            <i class="bi bi-exclamation-circle-fill me-2"></i>
                            <small>Username atau Password salah!</small>
                        </div>
                    <% } %>
                    
                    <div class="mb-4">
                        <label class="form-label fw-semibold small text-uppercase" style="letter-spacing: 1px;">Username</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person text-muted"></i></span>
                            <input type="text" name="username" class="form-control form-control-lg" required placeholder="Username">
                        </div>
                    </div>
                    
                    <div class="mb-4">
                        <label class="form-label fw-semibold small text-uppercase" style="letter-spacing: 1px;">Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-lock text-muted"></i></span>
                            <input type="password" name="password" class="form-control form-control-lg" required placeholder="••••••••">
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary w-100 btn-submit shadow-sm text-white mb-3">
                        Masuk Sekarang <i class="bi bi-arrow-right-short ms-1"></i>
                    </button>
                    
                    <div class="text-center">
                        <span class="text-muted small">Belum punya akun?</span>
                        <a href="#" class="text-primary fw-bold small text-decoration-none" data-bs-dismiss="modal" data-bs-toggle="modal" data-bs-target="#registerModal">Daftar Sekarang</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="registerModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header d-flex flex-column align-items-center">
                <div class="bg-success bg-opacity-10 p-3 rounded-circle mb-3">
                    <i class="bi bi-person-plus-fill text-success fs-2"></i>
                </div>
                <h4 class="modal-title fw-bold text-dark">Daftar Akun</h4>
                <p class="text-muted small">Bergabunglah bersama kami</p>
            </div>
            
            <form action="register" method="post">
                <div class="modal-body">
                    <div class="alert alert-info border-0 rounded-3 py-2 mb-4">
                        <small><i class="bi bi-info-circle-fill me-1"></i> Pendaftaran otomatis sebagai <b>Pasien</b>.</small>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold small text-uppercase">Username Baru</label>
                        <input type="text" name="username" class="form-control form-control-lg" required placeholder="Pilih username unik">
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold small text-uppercase">Password</label>
                        <input type="password" name="password" class="form-control form-control-lg" required placeholder="Minimal 6 karakter">
                    </div>
                    
                    <button type="submit" class="btn btn-success w-100 btn-submit text-white mb-3 shadow-sm">
                        Daftar Gratis <i class="bi bi-person-check ms-1"></i>
                    </button>
                    
                    <div class="text-center">
                        <span class="text-muted small">Sudah punya akun?</span>
                        <a href="#" class="text-success fw-bold small text-decoration-none" data-bs-dismiss="modal" data-bs-toggle="modal" data-bs-target="#loginModal">Masuk Disini</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>

<script>
    AOS.init({ duration: 800, once: true });
    
    // Navbar Scroll Effect
    window.addEventListener("scroll", function() {
        if (window.scrollY > 50) {
            document.querySelector('.navbar').classList.add('scrolled');
        } else {
            document.querySelector('.navbar').classList.remove('scrolled');
        }
    });

    // Auto-open login modal if auth failed
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('auth') === 'failed') {
        window.onload = function() {
            var loginModal = new bootstrap.Modal(document.getElementById('loginModal'));
            loginModal.show();
        };
    }
</script>

<% 
    String status = request.getParameter("status");
    if ("registered".equals(status)) {
%>
    <script>
        window.onload = function() {
            alert("✅ Registrasi Berhasil! Silakan Login.");
            var loginModal = new bootstrap.Modal(document.getElementById('loginModal'));
            loginModal.show();
        };
    </script>
<% } else if ("gagal".equals(status)) { %>
    <script>alert("❌ Registrasi Gagal! Username mungkin sudah digunakan.");</script>
<% } %>

</body>
</html>