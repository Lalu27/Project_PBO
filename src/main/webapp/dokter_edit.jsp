<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Dokter" %>

<%
    Dokter d = (Dokter) request.getAttribute("dokter");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Dokter</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="dokter">🏥 Klinik Sehat</a>
    </div>
</nav>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="mb-0 fw-bold">
                        <i class="bi bi-pencil-square"></i> Edit Dokter
                    </h5>
                </div>

                <div class="card-body">
                    <form action="dokter" method="post">
                        <input type="hidden" name="aksi" value="update">
                        <input type="hidden" name="id" value="<%= d.getIdDokter() %>">

                        <div class="mb-3">
                            <label class="form-label">Nama Dokter</label>
                            <input type="text" name="nama"
                                   class="form-control"
                                   value="<%= d.getNamaDokter() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Spesialis</label>
                            <input type="text" name="spesialis"
                                   class="form-control"
                                   value="<%= d.getSpesialis() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">No Telepon</label>
                            <input type="text" name="telepon"
                                   class="form-control"
                                   value="<%= d.getTelepon() %>" required>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="dokter" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Kembali
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-save"></i> Update
                            </button>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
