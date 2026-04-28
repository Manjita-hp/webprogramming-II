<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${product.name} - Pastel Beauty</title>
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
            transition: transform 0.5s ease;
        }
        .main-image:hover { transform: scale(1.05); }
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
            transition: 0.3s;
        }
        .thumb-img.active, .thumb-img:hover { border-color: var(--pastel-dark-pink); transform: translateY(-3px); }

        .detail-side {
            flex: 1.2;
            min-width: 450px;
            padding: 60px 50px;
        }
        .breadcrumb { font-size: 0.9rem; color: var(--text-muted); margin-bottom: 20px; }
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
        .rating-row { display: flex; align-items: center; gap: 10px; margin-bottom: 25px; }
        .stars { color: #ffc107; font-size: 1.1rem; }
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
            font-size: 0.95rem;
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

        .accordion-button:not(.collapsed) {
            background-color: var(--pastel-pink);
            color: var(--text-dark);
        }
        .accordion-button:focus { border-color: var(--pastel-dark-pink); box-shadow: none; }

        .action-card {
            background: var(--bg-creme);
            border-radius: 20px;
            padding: 30px;
            border: 1px solid rgba(216, 27, 96, 0.1);
            margin-top: 40px;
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
            font-size: 1.1rem;
        }
        .btn-premium:hover { transform: translateY(-4px); box-shadow: 0 15px 30px rgba(216, 27, 96, 0.3); }

        .letter-spacing-2 { letter-spacing: 2px; }

        @media (max-width: 992px) {
            .product-stage { flex-direction: column; }
            .image-side, .detail-side { min-width: 100%; }
        }
    </style>
</head>
<body>

<nav class="navbar navbar-light bg-transparent py-4">
    <div class="container">
        <a href="${pageContext.request.contextPath}/home" class="btn btn-link text-decoration-none text-dark fw-bold">
            <i class="bi bi-arrow-left me-2"></i> Back to Collection
        </a>
    </div>
</nav>

<div class="main-container">
    <div class="product-stage">
        <!-- Left Side: Visuals -->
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
                <c:forEach items="${images}" var="img" varStatus="status">
                    <img src="${pageContext.request.contextPath}${img}" 
                         class="thumb-img ${status.first ? 'active' : ''}" 
                         onclick="changeMainImage(this)">
                </c:forEach>
            </div>

            <div class="mt-5 w-100 d-flex justify-content-center gap-4">
                <c:if test="${product.nonToxic}">
                    <div class="text-center">
                        <div class="feature-icon mx-auto mb-2"><i class="bi bi-shield-check"></i></div>
                        <small class="fw-bold">Non-Toxic</small>
                    </div>
                </c:if>
                <c:if test="${product.vegan}">
                    <div class="text-center">
                        <div class="feature-icon mx-auto mb-2"><i class="bi bi-leaf"></i></div>
                        <small class="fw-bold">Vegan</small>
                    </div>
                </c:if>
                <c:if test="${product.crueltyFree}">
                    <div class="text-center">
                        <div class="feature-icon mx-auto mb-2"><i class="bi bi-rabbit"></i></div>
                        <small class="fw-bold">Cruelty Free</small>
                    </div>
                </c:if>
            </div>
        </div>

        <!-- Right Side: Content -->
        <div class="detail-side">
            <span class="product-category">${product.category}</span>
            <h1 class="product-title">${product.name}</h1>
            
            <div class="rating-row">
                <div class="stars">
                    <i class="bi bi-star-fill"></i>
                    <i class="bi bi-star-fill"></i>
                    <i class="bi bi-star-fill"></i>
                    <i class="bi bi-star-fill"></i>
                    <i class="bi bi-star-half"></i>
                </div>
                <span class="text-muted fw-bold">(4.5/5 • 120 Reviews)</span>
            </div>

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

            <div class="mb-5">
                <span class="text-muted text-uppercase fw-bold letter-spacing-2 small d-block mb-2">The Story</span>
                <p class="lead" style="font-family: var(--font-body); font-weight: 300; line-height: 1.8; color: #555;">${product.description}</p>
            </div>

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

            <!-- Accordion Details -->
            <div class="accordion accordion-flush" id="productDetails">
                <c:if test="${not empty product.highlights}">
                    <div class="accordion-item bg-transparent">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#highlights">
                                Product Highlights
                            </button>
                        </h2>
                        <div id="highlights" class="accordion-collapse collapse" data-bs-parent="#productDetails">
                            <div class="accordion-body text-muted">${product.highlights}</div>
                        </div>
                    </div>
                </c:if>
                
                <c:if test="${not empty product.howToUse}">
                    <div class="accordion-item bg-transparent">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#howToUse">
                                How to Use
                            </button>
                        </h2>
                        <div id="howToUse" class="accordion-collapse collapse" data-bs-parent="#productDetails">
                            <div class="accordion-body text-muted">${product.howToUse}</div>
                        </div>
                    </div>
                </c:if>

                <c:if test="${not empty product.ingredients}">
                    <div class="accordion-item bg-transparent">
                        <h2 class="accordion-header">
                            <button class="accordion-button collapsed fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#ingredients">
                                Ingredients
                            </button>
                        </h2>
                        <div id="ingredients" class="accordion-collapse collapse" data-bs-parent="#productDetails">
                            <div class="accordion-body text-muted small">${product.ingredients}</div>
                        </div>
                    </div>
                </c:if>
            </div>

            <!-- Purchase Area -->
            <div class="action-card">
                <div class="d-flex justify-content-between mb-3 fw-bold fs-5">
                    <span>Order Total</span>
                    <span>NPR ${not empty product.offerPrice && product.offerPrice > 0 ? product.offerPrice + 150 : product.price + 150} <small class="text-muted" style="font-size: 0.7rem;">(incl. shipping)</small></span>
                </div>
                <button class="btn-premium" onclick="confirmPurchase()">
                    Confirm & Purchase <i class="bi bi-bag-check ms-2"></i>
                </button>
                <div class="text-center mt-3">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg" height="20" class="me-3 opacity-50">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/5/5e/Visa_Inc._logo.svg" height="15" class="me-3 opacity-50">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/2/2a/Mastercard-logo.svg" height="20" class="opacity-50">
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function changeMainImage(thumb) {
        document.getElementById('activeImg').src = thumb.src;
        document.querySelectorAll('.thumb-img').forEach(t => t.classList.remove('active'));
        thumb.classList.add('active');
    }

    function confirmPurchase() {
        const btn = event.target;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Processing...';
        btn.disabled = true;
        setTimeout(() => {
            alert('Congratulations! Your order for ${product.name} has been placed.');
            window.location.href = '${pageContext.request.contextPath}/home';
        }, 2000);
    }
</script>
</body>
</html>
