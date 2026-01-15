<%@page import="model.Artikel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
    Artikel a = (Artikel) request.getAttribute("artikel"); 
    if (a == null) { response.sendRedirect("artikel?aksi=list"); return; }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title><%= a.getJudul() %> - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Inter', sans-serif; color: #334155; line-height: 1.8; background-color: #fff; }
        h1, h2, h3 { font-family: 'Poppins', sans-serif; color: #0f172a; }
        
        /* Hero Section untuk Artikel */
        .article-hero {
            padding: 60px 0;
            background-color: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            margin-bottom: 50px;
        }

        .category-badge {
            display: inline-block;
            padding: 6px 16px;
            background: rgba(13, 110, 253, 0.1);
            color: #0d6efd;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.85rem;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .article-meta {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-top: 25px;
        }

        .author-img {
            width: 45px;
            height: 45px;
            background: #0d6efd;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .main-content {
            font-size: 1.15rem;
            color: #475569;
            text-align: justify;
        }

        .article-banner {
            width: 100%;
            height: 400px;
            object-fit: cover;
            border-radius: 24px;
            margin-bottom: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .share-box {
            background: #f8fafc;
            border-radius: 16px;
            padding: 20px;
            margin-top: 50px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-light bg-white border-bottom sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold text-primary" href="index.jsp">🏥 Klinik Sehat</a>
            <a href="artikel?aksi=list" class="btn btn-outline-primary btn-sm rounded-pill px-3">
                <i class="bi bi-arrow-left me-1"></i> Kembali ke Edukasi
            </a>
        </div>
    </nav>

    <header class="article-hero">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-9">
                    <span class="category-badge"><%= a.getKategori() %></span>
                    <h1 class="display-4 fw-bold mb-3"><%= a.getJudul() %></h1>
                    
                    <div class="article-meta">
                        <div class="author-img">
                            <i class="bi bi-person-fill"></i>
                        </div>
                        <div>
                            <div class="fw-bold text-dark">Dr. <%= a.getNamaPenulis() %></div>
                            <small class="text-muted">Ditinjau secara medis • <%= a.getTanggalPublikasi() %></small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <main class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <img src="https://images.unsplash.com/photo-1576091160550-2173dba999ef?auto=format&fit=crop&w=1200&q=80" 
                     class="article-banner" alt="Banner Artikel">

                <div class="main-content">
                    <%= a.getKonten().replace("\n", "<br><br>") %>
                </div>

                <div class="share-box">
                    <span class="fw-bold">Bantu orang lain dengan berbagi artikel ini:</span>
                    <div class="d-flex gap-2">
                        <button class="btn btn-primary rounded-circle"><i class="bi bi-facebook"></i></button>
                        <button class="btn btn-info text-white rounded-circle"><i class="bi bi-twitter-x"></i></button>
                        <button class="btn btn-success rounded-circle"><i class="bi bi-whatsapp"></i></button>
                    </div>
                </div>

                <div class="mt-5 mb-5 p-4 border-start border-4 border-primary bg-light rounded-2">
                    <small class="text-muted d-block mb-1">Peringatan:</small>
                    <p class="small mb-0">Informasi ini bersifat edukasi dan bukan pengganti saran medis profesional. Selalu konsultasikan keluhan Anda langsung kepada dokter kami melalui fitur chat.</p>
                </div>
            </div>
        </div>
    </main>

    <footer class="py-5 bg-dark text-white text-center">
        <p class="mb-0 opacity-50">&copy; 2026 Klinik Sehat. Hak Cipta Dilindungi.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>