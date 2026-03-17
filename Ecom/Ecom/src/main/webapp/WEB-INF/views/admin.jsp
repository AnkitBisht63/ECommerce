<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ecom Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .table-container { max-height: 500px; overflow-y: auto; }
        .card { border-radius: 12px; }
        /* Style for the local image preview */
        #imgPreview {
            display: none;
            width: 100%;
            max-height: 200px;
            object-fit: contain;
            margin-top: 10px;
            border: 1px dashed #ccc;
            border-radius: 8px;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark mb-4 shadow-sm">
    <div class="container">
        <span class="navbar-brand mb-0 h1">Admin Panel</span>
        <a href="/products" class="btn btn-outline-light btn-sm">Exit to Shop</a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title fw-bold text-primary" id="formTitle">Add New Product</h5>
                    <hr>
                    <form action="/admin/products/save" method="post" id="productForm" enctype="multipart/form-data">
                        <input type="hidden" name="id" id="prodId">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Product Name</label>
                            <input type="text" name="name" id="prodName" class="form-control" placeholder="e.g. Wireless Mouse" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Small Description</label>
                            <textarea name="description" id="prodDesc" class="form-control" rows="2" placeholder="Brief details..."></textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Price (₹)</label>
                            <input type="number" step="0.01" name="price" id="prodPrice" class="form-control" placeholder="0.00" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Product Image</label>
                            <input type="file" name="imageFile" id="prodImg" class="form-control" accept="image/*" onchange="previewImage(this)">
                            <img id="imgPreview" src="#" alt="Preview">
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-success">Save Product</button>
                            <button type="button" onclick="resetForm()" class="btn btn-light border">Clear / New</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title fw-bold">Inventory</h5>
                    <div class="table-container">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Image</th>
                                    <th>Name</th>
                                    <th>Price</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${products}">
                                    <tr>
                                        <td>
                                            <img src="${p.imageUrl}" width="50" height="50" style="object-fit: cover; border-radius: 5px;">
                                        </td>
                                        <td>
                                            <span class="fw-bold">${p.name}</span><br>
                                            <small class="text-muted">${p.description}</small>
                                        </td>
                                        <td>₹${p.price}</td>
                                        <td class="text-center">
                                            <button class="btn btn-sm btn-outline-warning"
                                                    onclick="editProduct('${p.id}', '${p.name}', '${p.price}', '${p.description}')">
                                                Edit
                                            </button>
                                            <a href="/admin/products/delete/${p.id}"
                                               class="btn btn-sm btn-outline-danger ms-1"
                                               onclick="return confirm('Are you sure you want to delete this?')">
                                                Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Logic to show the image preview before uploading
    function previewImage(input) {
        const preview = document.getElementById('imgPreview');
        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            }
            reader.readAsDataURL(input.files[0]);
        }
    }

    function editProduct(id, name, price, desc) {
        document.getElementById('prodId').value = id;
        document.getElementById('prodName').value = name;
        document.getElementById('prodPrice').value = price;
        document.getElementById('prodDesc').value = desc;

        // Hide preview when starting an edit
        document.getElementById('imgPreview').style.display = 'none';
        document.getElementById('prodImg').value = "";

        document.getElementById('formTitle').innerText = "Update Product #" + id;
        document.getElementById('formTitle').classList.replace('text-primary', 'text-warning');
    }

    function resetForm() {
        document.getElementById('productForm').reset();
        document.getElementById('prodId').value = "";
        document.getElementById('imgPreview').style.display = 'none';
        document.getElementById('formTitle').innerText = "Add New Product";
        document.getElementById('formTitle').classList.replace('text-warning', 'text-primary');
    }
</script>

</body>
</html>