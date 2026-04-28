<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Success! ${product.name} - Pastel Beauty</title>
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
            overflow-x: hidden;
        }
        .main-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .success-header {
            background: #d1e7dd;
            color: #0f5132;
            padding: 15px;
            border-radius: 15px;
            text-align: center;
            font-weight: 700;
            margin-bottom: 30px;
            border: 1px solid #badbcc;
        }
        .product-stage {
            background: white;
            border-radius: 30px;
            overflow: hidden;
            box-shadow: 0 30px 60px rgba(0,0,0,0.05);
            display: flex;
            flex-wrap: wrap;
        }
        .image-side {
            flex: 1;
            min-width: 450px;
            background: #fdfafd;
            padding: 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }
        .main-image-container {
            width: 100%;
            height: 500px;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }
        .main-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .thumb-gallery {
            display: flex;
            gap: 15px;
            overflow-x: auto;
            padding: 10px 0;
            width: 100%;
            justify-content: center;
        }
        .thumb-img {
            width: 70px;
            height: 70px;
            border-radius: 10px;
            object-fit: cover;
            cursor: pointer;
            border: 2px solid transparent;
        }
        .thumb-img:hover { border-color: var(--pastel-dark-pink); }

        .detail-side {
            flex: 1.2;
            min-width: 450px;
            padding: 60px 50px;
        }
        .product-category {
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 3px;
            color: var(--pastel-dark-pink);
            font-size: 0.85rem;
            margin-bottom: 10px;
            display: block;
        }
        .product-title {
            font-family: var(--font-header);
            font-size: 3.5rem;
            font-weight: 900;
            line-height: 1.1;
            margin-bottom: 20px;
        }
        .price-tag {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .old-price { text-decoration: line-through; color: #ccc; font-size: 1.5rem; }
        
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-bottom: 40px;
        }
        .feature-item {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 600;
        }
        .feature-icon {
            width: 35px;
            height: 35px;
            background: var(--pastel-pink);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--pastel-dark-pink);
        }

        .btn-premium {
            background: var(--accent-gradient);
            color: white;
            padding: 18px 40px;
            border-radius: 50px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            border: none;
            width: 100%;
            transition: 0.3s;
            text-decoration: none;
            display: block;
            text-align: center;
            margin-top: 40px;
        }
        .btn-premium:hover { transform: translateY(-4px); box-shadow: 0 15px 30px rgba(216, 27, 96, 0.3); color: white; }

        @media (max-width: 992px) {
            .product-stage { flex-direction: column; }
        }
    </style>
</head>
<body>

<div class="main-container">
    <div class="success-header">
        <i class="bi bi-check-circle-fill me-2"></i> Product successfully published and live!
    </div>

    <div class="product-stage">
        <div class="image-side">
            <c:set var="images" value="${fn:split(product.imagePath, ',')}" />
            <div class="main-image-container">
                <c:choose>
                    <c:when test="${fn:startsWith(images[0], 'http')}">
                        <img src="${images[0]}" id="activeImg" class="main-image" alt="${product.name}">
                    </c:when>
                    <c:otherwise>
                        <img src="${pageContext.request.contextPath}${images[0]}" id="activeImg" class="main-image" alt="${product.name}">
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="thumb-gallery">
                <c:forEach items="${images}" var="img">
                    <img src="${pageContext.request.contextPath}${img}" class="thumb-img" onclick="document.getElementById('activeImg').src=this.src">
                </c:forEach>
            </div>
        </div>

        <div class="detail-side">
            <span class="product-category">${product.category}</span>
            <h1 class="product-title">${product.name}</h1>
            
            <div class="price-tag">
                <c:choose>
                    <c:when test="${not empty product.offerPrice && product.offerPrice > 0}">
                        NPR ${product.offerPrice}
                        <span class="old-price">NPR ${product.price}</span>
                    </c:when>
                    <c:otherwise>
                        NPR ${product.price}
                    </c:otherwise>
                </c:choose>
            </div>

            <p class="lead text-muted mb-5">${product.description}</p>

            <div class="feature-grid">
                <div class="feature-item">
                    <div class="feature-icon"><i class="bi bi-palette"></i></div>
                    <div>
                        <small class="text-muted d-block">Shades</small>
                        <span>${not empty product.shadeVariants ? product.shadeVariants : 'Universal'}</span>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon"><i class="bi bi-rulers"></i></div>
                    <div>
                        <small class="text-muted d-block">Size</small>
                        <span>${not empty product.sizeOptions ? product.sizeOptions : 'Standard'}</span>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon"><i class="bi bi-person-heart"></i></div>
                    <div>
                        <small class="text-muted d-block">Skin Type</small>
                        <span>${not empty product.skinType ? product.skinType : 'All Skin Types'}</span>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon"><i class="bi bi-box-seam"></i></div>
                    <div>
                        <small class="text-muted d-block">Status</small>
                        <span>${product.stockStatus}</span>
                    </div>
                </div>
            </div>

            <a href="${pageContext.request.contextPath}/home" class="btn-premium">
                <i class="bi bi-house-door me-2"></i> Back to Home
            </a>
        </div>
    </div>
</div>

</body>
</html>
