<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User userLogin = (User) session.getAttribute("userLogin");
    if (userLogin == null || !"dokter".equals(userLogin.getRole())) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Editor Artikel - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=Inter:wght@400;500&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #0061f2;
            --primary-soft: #eef4ff;
            --success: #00ac69;
            --dark: #1e293b;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: #f2f5f9;
            color: var(--dark);
        }

        h1, h2, h3, .fw-bold { font-family: 'Plus Jakarta Sans', sans-serif; }

        /* Modern Top Bar */
        .top-editor-bar {
            background: white;
            padding: 15px 0;
            border-bottom: 1px solid #e2e8f0;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        /* Card Enhancements */
        .card-editor {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.04);
            overflow: hidden;
        }

        .editor-header {
            background: linear-gradient(45deg, var(--primary), #4e95ff);
            padding: 40px;
            color: white;
        }

        /* Input Styling */
        .form-label {
            font-weight: 600;
            font-size: 0.9rem;
            color: #475569;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-control-custom {
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 15px;
            font-size: 1rem;
            transition: all 0.2s;
            background: #fff;
        }

        .form-control-custom:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(0, 97, 242, 0.1);
            outline: none;
        }

        .title-input {
            font-size: 1.5rem;
            font-weight: 700;
            border: none;
            border-bottom: 2px solid #f1f5f9;
            border-radius: 0;
            padding: 10px 0;
            background: transparent;
        }

        .title-input:focus {
            border-bottom-color: var(--primary);
            box-shadow: none;
        }

        /* Sidebar Guide */
        .guide-box {
            background: white;
            border-radius: 20px;
            padding: 25px;
            position: sticky;
            top: 100px;
        }

        .guide-item {
            display: flex;
            gap: 12px;
            margin-bottom: 15px;
            font-size: 0.85rem;
        }

        .guide-item i { color: var(--success); }

        .btn-publish {
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 12px 25px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
        }

        .btn-publish:hover {
            background: #004ec2;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 97, 242, 0.3);
            color: white;
        }

        .char-counter {
            font-size: 0.75rem;
            color: #94a3b8;
            text-align: right;
            margin-top: 5px;
        }
    </style>
</head>
<body>

    <div class="top-editor-bar mb-4">
        <div class="container d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <a href="dashboard" class="btn btn-light rounded-circle"><i class="bi bi-arrow-left"></i></a>
                <span class="fw-bold">Kembali ke Dashboard</span>
            </div>
            <div class="d-flex gap-2">
                <span class="badge bg-light text-dark py-2 px-3 border"><i class="bi bi-eye me-2"></i> Mode Editor</span>
            </div>
        </div>
    </div>

    <div class="container pb-5">
        <div class="row">
            <div class="col-lg-8">
                <form action="artikel" method="POST">
                    <input type="hidden" name="aksi" value="tambah">
                    
                    <div class="card card-editor mb-4">
                        <div class="editor-header">
                            <h2 class="mb-0">Tulis Edukasi</h2>
                            <p class="opacity-75 mb-0">Bagikan pengetahuan medis Anda untuk pasien Klinik Sehat.</p>
                        </div>
                        <div class="card-body p-4 p-md-5">
                            
                            <div class="mb-5">
                                <label class="form-label text-primary">JUDUL ARTIKEL</label>
                                <input type="text" name="judul" class="form-control-custom title-input w-100" 
                                       placeholder="Tulis judul yang menarik di sini..." required>
                            </div>

                            <div class="row mb-4">
                                <div class="col-md-6">
                                    <label class="form-label"><i class="bi bi-tag"></i> KATEGORI</label>
                                    <select name="kategori" class="form-select form-control-custom">
                                        <option value="Tips Sehat">Tips Sehat</option>
                                        <option value="Info Penyakit">Info Penyakit</option>
                                        <option value="Gaya Hidup">Gaya Hidup</option>
                                        <option value="Gizi & Diet">Gizi & Diet</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label"><i class="bi bi-clock"></i> ESTIMASI BACA</label>
                                    <input type="text" class="form-control-custom w-100" placeholder="Contoh: 5 Menit" disabled value="Otomatis">
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label"><i class="bi bi-textarea-t"></i> KONTEN ARTIKEL</label>
                                <textarea name="konten" id="editor-area" class="form-control-custom w-100" rows="15" 
                                          placeholder="Mulailah menulis edukasi Anda..." required></textarea>
                                <div class="char-counter">Karakter: <span id="char-count">0</span></div>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-5">
                                <button type="button" class="btn btn-light fw-bold px-4" style="border-radius: 12px;">
                                    <i class="bi bi-save me-2"></i> Simpan Draft
                                </button>
                                <button type="submit" class="btn btn-publish">
                                    Publish Sekarang <i class="bi bi-arrow-right"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>

            <div class="col-lg-4">
                <div class="guide-box shadow-sm">
                    <h5 class="fw-bold mb-4">Tips Menulis</h5>
                    
                    <div class="guide-item">
                        <i class="bi bi-check-circle-fill"></i>
                        <div>
                            <strong>Judul Menarik:</strong> Gunakan judul yang membuat pasien penasaran namun tetap akurat.
                        </div>
                    </div>

                    <div class="guide-item">
                        <i class="bi bi-check-circle-fill"></i>
                        <div>
                            <strong>Bahasa Awam:</strong> Hindari istilah medis yang terlalu rumit tanpa penjelasan.
                        </div>
                    </div>

                    <div class="guide-item">
                        <i class="bi bi-check-circle-fill"></i>
                        <div>
                            <strong>Struktur:</strong> Gunakan paragraf yang singkat agar mudah dibaca di ponsel.
                        </div>
                    </div>

                    <div class="mt-4 p-3 rounded-4 bg-light border">
                        <small class="text-muted d-block mb-2">Penulis:</small>
                        <div class="d-flex align-items-center gap-3">
                            <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                                <i class="bi bi-person-fill"></i>
                            </div>
                            <span class="fw-bold"><%= userLogin.getUsername() %></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Karakter Counter sederhana
        const textarea = document.getElementById('editor-area');
        const charCount = document.getElementById('char-count');

        textarea.addEventListener('input', () => {
            charCount.textContent = textarea.value.length;
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>