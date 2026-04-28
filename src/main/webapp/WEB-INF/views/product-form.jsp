<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Inventory Portal - Pastel Beauty Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&family=Playfair+Display:wght@700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --pastel-pink: #fff0f5;
            --pastel-dark-pink: #d81b60;
            --text-dark: #311b92;
            --text-muted: #7e57c2;
            --bg-creme: #fcfaff;
            --accent-gradient: linear-gradient(135deg, #d81b60 0%, #b39ddb 100%);
            --glass-bg: rgba(255, 255, 255, 0.98);
            --font-header: 'Playfair Display', serif;
            --font-body: 'Outfit', sans-serif;
        }
        body {
            font-family: var(--font-body);
            background: var(--bg-creme);
            color: var(--text-dark);
            padding-bottom: 50px;
        }
        .header-section {
            background: white;
            padding: 60px 0;
            text-align: center;
            border-bottom: 1px solid rgba(216, 27, 96, 0.1);
            margin-bottom: 40px;
        }
        .portal-title {
            font-family: var(--font-header);
            font-weight: 900;
            font-size: 3rem;
            color: var(--text-dark);
        }
        .portal-subtitle {
            text-transform: uppercase;
            letter-spacing: 4px;
            font-weight: 700;
            color: var(--pastel-dark-pink);
            font-size: 0.9rem;
        }
        .form-card {
            background: white;
            border-radius: 30px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
            padding: 50px;
            border: 1px solid rgba(216, 27, 96, 0.05);
        }
        .section-header {
            font-family: var(--font-header);
            font-weight: 700;
            font-size: 1.5rem;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--pastel-pink);
            color: var(--text-dark);
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .section-header i { color: var(--pastel-dark-pink); }
        
        .form-label { font-weight: 700; font-size: 0.9rem; color: #555; margin-bottom: 8px; }
        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 18px;
            border: 1px solid #eee;
            background: #fdfdfd;
            transition: 0.3s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--pastel-dark-pink);
            box-shadow: 0 0 0 4px rgba(216, 27, 96, 0.05);
            background: white;
        }
        
        .upload-zone {
            border: 2px dashed #ead9e1;
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            background: #fffafa;
            cursor: pointer;
            transition: 0.3s;
            margin-bottom: 30px;
        }
        .upload-zone:hover { border-color: var(--pastel-dark-pink); background: #fff5f8; }
        .upload-zone i { font-size: 3rem; color: var(--pastel-dark-pink); margin-bottom: 15px; }

        .tag-checkbox {
            display: none;
        }
        .tag-label {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 50px;
            background: #f0f0f0;
            color: #666;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
            margin-right: 10px;
        }
        .tag-checkbox:checked + .tag-label {
            background: var(--pastel-dark-pink);
            color: white;
            box-shadow: 0 5px 15px rgba(216, 27, 96, 0.2);
        }

        .btn-submit {
            background: var(--accent-gradient);
            color: white;
            padding: 20px 50px;
            border-radius: 100px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 3px;
            border: none;
            width: 100%;
            margin-top: 40px;
            transition: 0.4s;
        }
        .btn-submit:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(216, 27, 96, 0.3);
        }
    </style>
</head>
<body>

<header class="header-section">
    <div class="container">
        <span class="portal-subtitle">Administration</span>
        <h1 class="portal-title">Store Inventory Portal</h1>
        <div class="mt-4">
            <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-dark rounded-pill px-4 me-2">View Storefront</a>
            <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-danger rounded-pill px-4">Log Out</a>
        </div>
    </div>
</header>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <form action="${pageContext.request.contextPath}/product/add" method="post" enctype="multipart/form-data" class="form-card">
                
                <div class="section-header">
                    <i class="bi bi-pencil-square"></i> Product Information
                </div>
                
                <div class="row g-4 mb-4">
                    <div class="col-12">
                        <label class="form-label">Product Name *</label>
                        <input type="text" class="form-control" name="name" value="Makeup Brush Set 10 Pieces" required>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label">Regular Price (NPR) *</label>
                        <input type="number" step="0.01" class="form-control" name="price" value="2500" required>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label">Offer Price (NPR)</label>
                        <input type="number" step="0.01" class="form-control" name="offerPrice" value="1999">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Category *</label>
                        <select class="form-select" name="category" required>
                            <option value="Tools" selected>Tools</option>
                            <option value="Face">Face</option>
                            <option value="Lips">Lips</option>
                            <option value="Eyes">Eyes</option>
                            <option value="Skincare">Skincare</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Stock Status *</label>
                        <select class="form-select" name="stockStatus" required>
                            <option value="In Stock" selected>In Stock</option>
                            <option value="Limited Stock">Limited Stock</option>
                            <option value="Out of Stock">Out of Stock</option>
                        </select>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Description *</label>
                    <textarea class="form-control" name="description" rows="6" required>A complete 10-piece brush set designed for everyone—from beginners to pros. Each brush is crafted with ultra-soft bristles and pastel pink handles for a flawless finish and a dreamy touch.</textarea>
                </div>

                <div class="d-flex gap-3 mb-5">
                    <div>
                        <input type="checkbox" id="isVegan" name="vegan" class="tag-checkbox" checked>
                        <label for="isVegan" class="tag-label"><i class="bi bi-leaf me-2"></i>Vegan</label>
                    </div>
                    <div>
                        <input type="checkbox" id="isNonToxic" name="nonToxic" class="tag-checkbox" checked>
                        <label for="isNonToxic" class="tag-label"><i class="bi bi-shield-check me-2"></i>Non-Toxic</label>
                    </div>
                    <div>
                        <input type="checkbox" id="isCrueltyFree" name="crueltyFree" class="tag-checkbox" checked>
                        <label for="isCrueltyFree" class="tag-label"><i class="bi bi-rabbit me-2"></i>Cruelty-Free</label>
                    </div>
                </div>

                <div class="section-header">
                    <i class="bi bi-images"></i> Product Image
                </div>
                
                <div class="upload-zone" onclick="document.getElementById('imageFiles').click()">
                    <i class="bi bi-cloud-upload"></i>
                    <h3>Upload Image</h3>
                    <p class="text-muted">Select the product photo to display on the storefront.</p>
                    <input type="file" id="imageFiles" name="imageFiles" class="d-none" multiple accept="image/*" onchange="updateFiles(this)">
                </div>
                <div id="fileList" class="text-center fw-bold text-success mb-4"></div>

                <button type="submit" class="btn-submit">
                    Publish to Storefront <i class="bi bi-send ms-2"></i>
                </button>

            </form>
        </div>
    </div>
</div>

<script>
    function updateFiles(input) {
        const fileList = document.getElementById('fileList');
        if (input.files.length > 0) {
            fileList.innerText = input.files.length + " files prepared for upload.";
        }
    }
</script>
</body>
</html>
