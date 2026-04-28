<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pastel Beauty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&family=Playfair+Display:wght@700;900&display=swap');

        :root {
            --pastel-pink: #fff0f5;
            --pastel-lavender: #f3e5f5;
            --pastel-dark-pink: #d81b60;
            --gold-accent: #b39ddb;
            --text-dark: #311b92;
            --text-muted: #7e57c2;
            --bg-creme: #fcfaff;
            --accent-gradient: linear-gradient(135deg, #d81b60 0%, #b39ddb 100%);
            --glass-bg: rgba(255, 255, 255, 0.94);
            --glass-border: rgba(216, 27, 96, 0.1);
            --font-header: 'Playfair Display', serif;
            --font-body: 'Outfit', sans-serif;
            --transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        body { font-family: var(--font-body); background-color: var(--bg-creme); color: var(--text-dark); overflow-x: hidden; line-height: 1.7; }
        h1, h2, h3, h4 { font-family: var(--font-header); font-weight: 700; letter-spacing: -0.02em; }
        
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        .reveal { animation: fadeInUp 1s ease-out forwards; }

        .navbar { backdrop-filter: blur(15px) saturate(180%); -webkit-backdrop-filter: blur(15px) saturate(180%); background-color: rgba(255, 255, 255, 0.8) !important; border-bottom: 1px solid var(--glass-border); padding: 1.2rem 0; transition: var(--transition); }
        .nav-link, .navbar-brand { color: var(--text-dark) !important; font-weight: 600; transition: color 0.3s ease; }
        .nav-link:hover { color: var(--pastel-dark-pink) !important; }

        .btn-premium { background: var(--accent-gradient); border: none; color: white !important; padding: 14px 40px; border-radius: 50px; font-weight: 700; letter-spacing: 0.1em; text-transform: uppercase; font-size: 0.8rem; transition: var(--transition); box-shadow: 0 6px 20px rgba(224, 122, 122, 0.2); }
        .btn-premium:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(224, 122, 122, 0.3); }

        .hero-video-container { position: relative; height: 80vh; width: 100%; overflow: hidden; display: flex; align-items: center; justify-content: center; color: white; text-align: center; }
        .hero-video-wrapper { position: absolute; top: 0; left: 0; width: 100%; height: 100%; z-index: -2; pointer-events: none; }
        .hero-video-iframe { position: absolute; top: 50%; left: 50%; width: 100vw; height: 56.25vw; min-height: 100vh; min-width: 177.77vh; transform: translate(-50%, -50%); }
        .hero-overlay { position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: linear-gradient(to bottom, rgba(43, 45, 66, 0.4), rgba(43, 45, 66, 0.8)); z-index: -1; }
        .hero-content { z-index: 1; max-width: 800px; }

        .product-card { background: var(--glass-bg); border: 1px solid var(--glass-border); border-radius: 24px; overflow: hidden; transition: var(--transition); height: 100%; }
        .product-card:hover { transform: translateY(-12px); box-shadow: 0 20px 50px rgba(126, 87, 194, 0.15); border-color: var(--pastel-dark-pink); }
        .product-card .card-img-top { height: 300px; object-fit: cover; transition: transform 0.8s ease; }
        .product-card:hover .card-img-top { transform: scale(1.08); }

        .price-tag { font-weight: 700; color: var(--pastel-dark-pink); font-size: 1.25rem; }
        
        .btn-pastel { background: var(--pastel-lavender) !important; color: var(--text-dark) !important; border: 1px solid rgba(179, 157, 219, 0.3); border-radius: 50px; padding: 12px 35px; font-weight: 700; transition: all 0.3s ease; }
        .btn-pastel:hover { transform: translateY(-2px); background: var(--pastel-pink) !important; box-shadow: 0 8px 20px rgba(179, 157, 219, 0.3); }

        .section-label { text-transform: uppercase; letter-spacing: 0.15em; font-size: 0.8rem; font-weight: 700; color: var(--pastel-dark-pink); margin-bottom: 10px; display: block; }
        .story-section { padding: 100px 0; background: white; }
        .story-image { border-radius: 20px; box-shadow: 20px 20px 0 var(--pastel-pink); transition: var(--transition); }
        
        .clean-beauty-badge { text-align: center; padding: 30px; border-radius: 15px; background: var(--pastel-pink); transition: var(--transition); height: 100%; }
        .clean-beauty-badge i { font-size: 2.5rem; color: var(--pastel-dark-pink); margin-bottom: 15px; display: block; }
        .clean-beauty-badge:hover { transform: translateY(-10px); background: white; box-shadow: 0 15px 30px rgba(0, 0, 0, 0.05); }

        .cart-toast { position: fixed; bottom: 20px; right: 20px; z-index: 1055; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home" style="color: var(--pastel-dark-pink);">Pastel Beauty</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mainNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
                    
                    <c:choose>
                        <c:when test="${not empty sessionScope.loggedInUser}">
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/product/add">Add Product</a></li>
                            <li class="nav-item"><a class="nav-link text-warning" href="${pageContext.request.contextPath}/product/reset" onclick="return confirm('Are you sure you want to delete ALL products?')">Reset Data</a></li>
                            <li class="nav-item"><a class="btn btn-outline-danger ms-lg-3 px-4 rounded-pill" href="${pageContext.request.contextPath}/user/logout">Logout</a></li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/user/login">Login</a></li>
                            <li class="nav-item"><a class="btn btn-premium ms-lg-3 px-4" href="${pageContext.request.contextPath}/user/register"><i class="bi bi-person-circle me-1"></i> Register</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <header class="hero-video-container">
        <div class="hero-video-wrapper">
            <iframe src="https://www.youtube.com/embed/LLJSfU8oD60?autoplay=1&mute=1&loop=1&playlist=LLJSfU8oD60&controls=0&showinfo=0&rel=0&iv_load_policy=3&modestbranding=1&enablejsapi=1" frameborder="0" allow="autoplay; fullscreen" class="hero-video-iframe"></iframe>
        </div>
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <div class="mb-4 reveal" style="animation-delay: 0.2s;">
                <h2 class="display-6 fw-bold mb-0" style="color: var(--pastel-pink); font-family: var(--font-header); letter-spacing: 4px; text-transform: uppercase; text-shadow: 2px 2px 10px rgba(0,0,0,0.3);">Pastel Beauty</h2>
                <div style="height: 2px; width: 60px; background: var(--accent-gradient); margin: 10px auto;"></div>
            </div>
            <h1 class="display-1 fw-bold reveal" style="animation-delay: 0.4s;">Pure Elegance.</h1>
            <p class="lead mb-4 reveal" style="animation-delay: 0.6s;">Discover the artistry of clean beauty curated for every face.</p>
        </div>
    </header>

    <section class="py-5 bg-white">
        <div class="container text-center mb-5">
            <span class="section-label">Shop The Collection</span>
            <h2 class="display-5">Exclusive Products</h2>
        </div>
        <div class="container">
            <div class="row g-4 justify-content-center">
                <c:if test="${empty products}">
                    <p class="text-center text-muted">No products available yet. Log in to add some!</p>
                </c:if>

                <c:forEach items="${products}" var="product">
                    <div class="col-md-4">
                        <div class="product-card position-relative shadow-sm">
                            <c:set var="images" value="${fn:split(product.imagePath, ',')}" />
                            <div class="overflow-hidden bg-white">
                                <c:choose>
                                    <c:when test="${fn:startsWith(images[0], 'http')}">
                                        <img src="${images[0]}" class="card-img-top w-100" alt="${product.name}">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}${images[0]}" class="card-img-top w-100" alt="${product.name}">
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <button class="btn btn-light rounded-circle position-absolute top-0 end-0 m-3 shadow-sm border-0" onclick="toggleWishlist(this)" style="z-index: 10;">
                                <i class="bi bi-heart text-danger fs-5"></i>
                            </button>

                            <c:if test="${not empty product.category}">
                                <span class="badge bg-white text-dark position-absolute top-0 start-0 m-3 shadow-sm" style="z-index: 10;">${product.category}</span>
                            </c:if>

                            <div class="card-body text-center p-4 d-flex flex-column" style="background: var(--glass-bg);">
                                <h5 class="fw-bold mb-1">${product.name}</h5>
                                <p class="text-muted small mb-2">${product.description}</p>
                                
                                <p class="price-tag mb-3">
                                    <c:choose>
                                        <c:when test="${not empty product.offerPrice && product.offerPrice > 0}">
                                            NPR ${product.offerPrice} <span class="text-muted small text-decoration-line-through">NPR ${product.price}</span>
                                        </c:when>
                                        <c:otherwise>
                                            NPR ${product.price}
                                        </c:otherwise>
                                    </c:choose>
                                </p>

                                <div class="mt-auto d-flex gap-2">
                                    <button class="btn btn-outline-dark w-100 rounded-pill fw-bold" onclick="addToCart('${fn:escapeXml(product.name)}')">Add to Cart</button>
                                    <a href="${pageContext.request.contextPath}/checkout?id=${product.id}" class="btn btn-pastel w-100 fw-bold d-flex align-items-center justify-content-center text-decoration-none">Buy Now</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="story-section bg-light">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-md-6" data-aos="fade-right">
                    <div class="position-relative">
                        <img src="https://images.unsplash.com/photo-1596462502278-27bf85033e5a?q=80&w=2071&auto=format&fit=crop" class="img-fluid story-image" alt="Brand Story">
                    </div>
                </div>
                <div class="col-md-6" data-aos="fade-left">
                    <span class="section-label">Experience the Art</span>
                    <h2 class="display-4 mb-4">Artistry Meets Innovation</h2>
                    <p class="lead text-muted mb-4">Born amidst the serene beauty of the Himalayas, our journey began with a deep-rooted love for art and beauty.</p>
                    <p class="text-muted">Today, we empower beauty in every face and every story. Pastel Beauty is a celebration of self-expression and clean artistry.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Toast for Notifications -->
    <div class="toast-container cart-toast">
        <div id="cartToast" class="toast align-items-center text-bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
            <div class="d-flex">
                <div class="toast-body fw-bold">
                    <i class="bi bi-check-circle me-2"></i> <span id="toastMsg">Added to cart!</span>
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
            </div>
        </div>
    </div>

    <script>
        AOS.init({ duration: 1000, once: true, offset: 100 });

        function addToCart(productName) {
            let cart = JSON.parse(localStorage.getItem('pastelCart')) || [];
            cart.push(productName);
            localStorage.setItem('pastelCart', JSON.stringify(cart));
            
            document.getElementById('toastMsg').innerText = productName + " added to cart!";
            const toast = new bootstrap.Toast(document.getElementById('cartToast'));
            toast.show();
        }

        function toggleWishlist(btn) {
            const icon = btn.querySelector('i');
            if(icon.classList.contains('bi-heart')) {
                icon.classList.remove('bi-heart');
                icon.classList.add('bi-heart-fill');
            } else {
                icon.classList.remove('bi-heart-fill');
                icon.classList.add('bi-heart');
            }
        }
    </script>
</body>
</html>
