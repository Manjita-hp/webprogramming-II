<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Pastel Beauty</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&family=Playfair+Display:wght@700;900&display=swap');

        :root {
          /* Lavender & Soft Pink Dream Palette */
          --pastel-pink: #fff0f5;
          /* Lavender Blush */
          --pastel-lavender: #f3e5f5;
          /* Soft Lavender */
          --pastel-dark-pink: #d81b60;
          /* Deep Pinkish Lavender */
          --gold-accent: #b39ddb;
          /* Muted Purple Gold */
          --gold-light: #fdfbff;
          --text-dark: #311b92;
          /* Deep Indigo shadow */
          --text-muted: #7e57c2;
          --bg-creme: #fcfaff;
          --bg-gradient: linear-gradient(135deg, #f3e5f5 0%, #fff0f5 100%);
          --accent-gradient: linear-gradient(135deg, #d81b60 0%, #b39ddb 100%);
          --premium-shadow: 0 10px 40px rgba(126, 87, 194, 0.1);
        
          --glass-bg: rgba(255, 255, 255, 0.94);
          --glass-border: rgba(216, 27, 96, 0.1);
        
          --font-header: 'Playfair Display', serif;
          --font-body: 'Outfit', sans-serif;
          --transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        /* --- Reveal Animation --- */
        @keyframes fadeInUp {
          from {
            opacity: 0;
            transform: translateY(30px);
          }
        
          to {
            opacity: 1;
            transform: translateY(0);
          }
        }
        
        .reveal {
          animation: fadeInUp 1s ease-out forwards;
        }
        
        body {
          font-family: var(--font-body);
          background-color: var(--bg-creme);
          color: var(--text-dark);
          overflow-x: hidden;
          line-height: 1.7;
        }
        
        h1,
        h2,
        h3,
        h4,
        .premium-header {
          font-family: var(--font-header);
          font-weight: 700;
          letter-spacing: -0.02em;
        }
        
        /* Colorful Vibrant Background for Auth */
        .auth-centered-container {
          min-height: 100vh;
          display: flex;
          align-items: center;
          justify-content: center;
          padding: 2rem;
          background: linear-gradient(135deg, #fff0f0 0%, #fdf5e6 50%, #fff0f0 100%);
          position: relative;
          overflow: hidden;
        }
        
        .auth-centered-container::before {
          content: '';
          position: absolute;
          width: 150%;
          height: 150%;
          background: radial-gradient(circle, rgba(255, 143, 163, 0.15) 0%, transparent 70%);
          top: -25%;
          left: -25%;
          animation: rotate 25s linear infinite;
        }
        
        @keyframes rotate {
          from {
            transform: rotate(0deg);
          }
        
          to {
            transform: rotate(360deg);
          }
        }
        
        .auth-floating-card {
          background: white;
          border-radius: 30px;
          box-shadow: 0 20px 50px rgba(0, 0, 0, 0.08);
          width: 100%;
          max-width: 500px;
          overflow: hidden;
          border: 1px solid rgba(197, 160, 89, 0.1);
          animation: floatUp 0.8s ease-out;
        }
        
        @keyframes floatUp {
          from {
            opacity: 0;
            transform: translateY(30px);
          }
        
          to {
            opacity: 1;
            transform: translateY(0);
          }
        }
        
        .btn-premium {
          background: var(--accent-gradient);
          border: none;
          color: white !important;
          padding: 14px 40px;
          border-radius: 50px;
          font-weight: 700;
          letter-spacing: 0.1em;
          text-transform: uppercase;
          font-size: 0.8rem;
          transition: var(--transition);
          box-shadow: 0 6px 20px rgba(224, 122, 122, 0.2);
          position: relative;
          overflow: hidden;
          z-index: 1;
        }
        
        .btn-premium::before {
          content: '';
          position: absolute;
          top: 0;
          left: -100%;
          width: 100%;
          height: 100%;
          background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
          transition: 0.5s;
          z-index: -1;
        }
        
        .btn-premium:hover::before {
          left: 100%;
        }
        
        .btn-premium:hover {
          transform: translateY(-4px);
          box-shadow: 0 12px 30px rgba(224, 122, 122, 0.3);
        }
        
        .form-floating>.form-control:focus {
          border-color: var(--pastel-dark-pink);
          box-shadow: 0 0 0 0.25rem rgba(224, 122, 122, 0.1);
        }
        
        .navbar {
          backdrop-filter: blur(15px) saturate(180%);
          -webkit-backdrop-filter: blur(15px) saturate(180%);
          background-color: rgba(255, 255, 255, 0.8) !important;
          border-bottom: 1px solid var(--glass-border);
          padding: 1.2rem 0;
          transition: var(--transition);
        }
        
        .nav-link,
        .navbar-brand {
          color: var(--text-dark) !important;
          font-weight: 600;
          transition: color 0.3s ease;
        }
        
        .nav-link:hover {
          color: var(--pastel-dark-pink) !important;
        }
        
        /* Ensure Signup button on navbar is visible */
        .navbar .btn-premium {
          color: white !important;
          display: inline-block;
          margin-top: 5px;
          margin-bottom: 5px;
        }
        
        /* Hero Video Styles */
        .hero-video-container {
          position: relative;
          height: 80vh;
          width: 100%;
          overflow: hidden;
          display: flex;
          align-items: center;
          justify-content: center;
          color: white;
          text-align: center;
        }
        
        .hero-video-wrapper {
          position: absolute;
          top: 0;
          left: 0;
          width: 100%;
          height: 100%;
          z-index: -2;
          pointer-events: none;
        }
        
        .hero-video-iframe {
          position: absolute;
          top: 50%;
          left: 50%;
          width: 100vw;
          height: 56.25vw;
          /* 16:9 Aspect Ratio */
          min-height: 100vh;
          min-width: 177.77vh;
          /* 16:9 Aspect Ratio */
          transform: translate(-50%, -50%);
        }
        
        .hero-video {
          /* Legacy local video support */
          position: absolute;
          top: 50%;
          left: 50%;
          min-width: 100%;
          min-height: 100%;
          width: auto;
          height: auto;
          z-index: -2;
          transform: translate(-50%, -50%);
          object-fit: cover;
        }
        
        .hero-overlay {
          position: absolute;
          top: 0;
          left: 0;
          width: 100%;
          height: 100%;
          background: rgba(0, 0, 0, 0.4);
          z-index: -1;
        }
        
        .hero-content {
          z-index: 1;
          max-width: 800px;
        }
        
        .hero-content h1 {
          font-size: clamp(3rem, 8vw, 5rem);
          font-weight: 900;
          margin-bottom: 1rem;
          text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
        }
        
        /* Glassmorphism Card */
        .glass-card {
          background: var(--glass-bg);
          backdrop-filter: blur(15px);
          border: 1px solid var(--glass-border);
          border-radius: 24px;
          box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
          padding: 3rem;
          transition: transform 0.3s ease;
        }
        
        .product-card {
          background: var(--glass-bg);
          border: 1px solid var(--glass-border);
          border-radius: 24px;
          overflow: hidden;
          transition: var(--transition);
          height: 100%;
        }
        
        .product-card:hover {
          transform: translateY(-12px);
          box-shadow: 0 20px 50px rgba(126, 87, 194, 0.15);
          border-color: var(--pastel-dark-pink);
        }
        
        .product-card .card-img-top {
          transition: transform 0.8s ease;
        }
        
        .product-card:hover .card-img-top {
          transform: scale(1.08);
        }
        
        .card {
          border: none;
          border-radius: 20px;
          overflow: hidden;
          transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        
        .card:hover {
          transform: translateY(-10px);
          box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }
        
        .card-img-top {
          height: 350px;
          object-fit: contain;
          background-color: #fff;
          padding: 0.5rem;
        }
        
        .price-tag {
          font-weight: 700;
          color: var(--pastel-dark-pink);
          font-size: 1.25rem;
        }
        
        .btn-pastel {
          background: var(--pastel-lavender) !important;
          color: var(--text-dark) !important;
          border: 1px solid rgba(179, 157, 219, 0.3);
          border-radius: 50px;
          padding: 12px 35px;
          font-weight: 700;
          letter-spacing: 0.5px;
          transition: all 0.3s ease;
          box-shadow: 0 4px 10px rgba(179, 157, 219, 0.2);
        }
        
        .btn-pastel:hover {
          transform: translateY(-2px);
          background: var(--pastel-pink) !important;
          box-shadow: 0 8px 20px rgba(179, 157, 219, 0.3);
        }
        
        .site-footer {
          padding: 4rem 1rem;
          background: #f8f9fa;
          border-top: 1px solid #eee;
        }
        
        /* Back Button */
        .back-btn {
          display: inline-flex;
          align-items: center;
          gap: 8px;
          color: var(--text-dark);
          text-decoration: none;
          font-weight: 600;
          margin-bottom: 2rem;
          transition: color 0.3s;
        }
        
        .back-btn:hover {
          color: var(--pastel-dark-pink);
        }
        
        /* E-commerce Specifics (Amazon-inspired) */
        .product-rating {
          color: #ffa41c;
          font-size: 1.1rem;
          margin-bottom: 0.5rem;
        }
        
        .rating-count {
          color: #007185;
          font-size: 0.9rem;
          margin-left: 5px;
        }
        
        .stock-badge {
          color: #007600;
          font-weight: 700;
          font-size: 1.1rem;
          margin-bottom: 1rem;
        }
        
        .feature-list {
          list-style: none;
          padding: 0;
          margin: 1.5rem 0;
        }
        
        .feature-list li {
          position: relative;
          padding-left: 25px;
          margin-bottom: 0.8rem;
          color: var(--text-dark);
          font-size: 0.95rem;
        }
        
        .feature-list li::before {
          content: "✓";
          position: absolute;
          left: 0;
          color: #007600;
          font-weight: 900;
        }
        
        .product-image-container {
          background: white;
          padding: 2rem;
          border-radius: 8px;
          box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
          height: 100%;
          display: flex;
          align-items: center;
          justify-content: center;
        }
        
        .buy-box {
          border: 1px solid #ddd;
          border-radius: 8px;
          padding: 1.5rem;
          background: #fff;
        }
        
        .delivery-text {
          font-size: 0.85rem;
          color: var(--text-muted);
          margin-bottom: 1rem;
        }
        
        .delivery-text b {
          color: var(--text-dark);
        }
        
        /* About Us & Story Sections */
        .story-section {
          padding: 100px 0;
          background: white;
        }
        
        .story-image {
          border-radius: 20px;
          box-shadow: 20px 20px 0 var(--pastel-pink);
          transition: var(--transition);
        }
        
        .story-image:hover {
          transform: translate(-10px, -10px);
          box-shadow: 30px 30px 0 var(--pastel-dark-pink);
        }
        
        .clean-beauty-badge {
          text-align: center;
          padding: 30px;
          border-radius: 15px;
          background: var(--pastel-pink);
          transition: var(--transition);
          height: 100%;
        }
        
        .clean-beauty-badge i {
          font-size: 2.5rem;
          color: var(--pastel-dark-pink);
          margin-bottom: 15px;
          display: block;
        }
        
        .clean-beauty-badge:hover {
          transform: translateY(-10px);
          background: white;
          box-shadow: 0 15px 30px rgba(0, 0, 0, 0.05);
        }
        
        .section-label {
          text-transform: uppercase;
          letter-spacing: 0.15em;
          font-size: 0.8rem;
          font-weight: 700;
          color: var(--pastel-dark-pink);
          margin-bottom: 10px;
          display: block;
        }
        
        /* Global Navigation Polishing */
        .back-btn {
          text-decoration: none;
          font-weight: 600;
          color: var(--text-muted);
          transition: var(--transition);
          display: inline-flex;
          align-items: center;
          gap: 8px;
          position: relative;
          z-index: 1050;
          /* Super high to ensure clickability */
        }
        
        .back-btn:hover {
          color: var(--pastel-dark-pink);
          transform: translateX(-5px);
        }
        
        .trust-badge {
          display: inline-flex;
          align-items: center;
          gap: 5px;
          font-size: 0.8rem;
          color: #555;
          background: #f0f2f2;
          padding: 4px 10px;
          border-radius: 4px;
          margin-right: 10px;
        }
    </style>
</head>

<body>

    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.html" style="color: var(--pastel-dark-pink);">Pastel Beauty</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mainNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="categoryDropdown" role="button"
                            data-bs-toggle="dropdown">Categories</a>
                        <ul class="dropdown-menu border-0 shadow-sm rounded-4 mt-2">
                            <li><a class="dropdown-item" href="page1.html">Tools</a></li>
                            <li><a class="dropdown-item" href="page2.html">Face</a></li>
                            <li><a class="dropdown-item" href="page3.html">Lips</a></li>
                            <li><a class="dropdown-item" href="page4.html">Eyes</a></li>
                        </ul>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>
                    <li class="nav-item"><a class="btn btn-premium btn-signup-nav ms-lg-3 px-4"
                            href="${pageContext.request.contextPath}/user/register"><i class="bi bi-person-circle me-1"></i> Register</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <header class="hero-video-container">
        <!-- Premium YouTube Hero Video -->
        <div class="hero-video-wrapper">
            <iframe
                src="https://www.youtube.com/embed/LLJSfU8oD60?autoplay=1&mute=1&loop=1&playlist=LLJSfU8oD60&controls=0&showinfo=0&rel=0&iv_load_policy=3&modestbranding=1&enablejsapi=1"
                frameborder="0" allow="autoplay; fullscreen" class="hero-video-iframe">
            </iframe>
        </div>
        <div class="hero-overlay"
            style="background: linear-gradient(to bottom, rgba(43, 45, 66, 0.4), rgba(43, 45, 66, 0.8));">
        </div>
        <div class="hero-content">
            <div class="mb-4 reveal" style="animation-delay: 0.2s;">
                <h2 class="display-6 fw-bold mb-0"
                    style="color: var(--pastel-pink); font-family: var(--font-header); letter-spacing: 4px; text-transform: uppercase; text-shadow: 2px 2px 10px rgba(0,0,0,0.3);">
                    Pastel Beauty</h2>
                <div style="height: 2px; width: 60px; background: var(--accent-gradient); margin: 10px auto;"></div>
            </div>
            <h1 class="display-1 fw-bold reveal" style="animation-delay: 0.4s;">Pure Elegance.</h1>
            <p class="lead mb-4 reveal" style="animation-delay: 0.6s;">Discover the artistry of clean beauty curated for
                every face.</p>
            <div class="d-flex gap-3 justify-content-center reveal" style="animation-delay: 0.8s;">
                <a href="page2.html" class="btn btn-premium btn-lg px-5">Shop Our Beauty</a>
            </div>
        </div>
    </header>

    <!-- Most Selling Products Section -->
    <section class="py-5 bg-white">
        <div class="container text-center mb-5">
            <span class="section-label">Best Sellers</span>
            <h2 class="display-5">Most Selling Products</h2>
        </div>
        <div class="container">
            <div class="row g-4 justify-content-center">

                <div class="col-md-4">
                    <div class="card h-100 shadow-sm border-0 rounded-4 overflow-hidden product-card">
                        <img src="image6.png" class="card-img-top" alt="Artisan Brush Set">
                        <div class="card-body text-center p-4">
                            <span class="badge bg-light text-dark mb-2">Tools</span>
                            <h5 class="fw-bold">Artisan Brush Set</h5>
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR
                                2,200</p>
                            <a href="page1.html" class="btn btn-pastel w-100">Shop Tools</a>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card h-100 shadow-sm border-0 rounded-4 overflow-hidden product-card">
                        <img src="page7.png" class="card-img-top" alt="Velvet Rose Lipstick">
                        <div class="card-body text-center p-4">
                            <span class="badge bg-light text-dark mb-2">Lips</span>
                            <h5 class="fw-bold">Velvet Rose Lipstick</h5>
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR 750
                            </p>
                            <a href="page3.html" class="btn btn-pastel w-100">Shop Lips</a>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card h-100 shadow-sm border-0 rounded-4 overflow-hidden product-card">
                        <img src="image1.png" class="card-img-top" alt="Radiant Blush">
                        <div class="card-body text-center p-4">
                            <span class="badge bg-light text-dark mb-2">Face</span>
                            <h5 class="fw-bold">Radiant Silk Blush</h5>
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR
                                1,250</p>
                            <a href="page2.html" class="btn btn-pastel w-100">Shop Face</a>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- Brand Story Section -->
    <section class="story-section bg-light">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-md-6" data-aos="fade-right">
                    <div class="position-relative">
                        <img src="founderimage.png" class="img-fluid story-image" alt="Founder Story">
                        <div class="position-absolute bottom-0 end-0 p-4 bg-white rounded-4 shadow-lg m-3 d-none d-md-block"
                            style="max-width: 200px;">
                            <p class="small fw-bold mb-1">Founder's Vision</p>
                            <p class="very-small text-muted mb-0">"Beauty is an art form that begins with you."</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6" data-aos="fade-left">
                    <span class="section-label">Experience the Art</span>
                    <h2 class="display-4 mb-4">Artistry Meets Innovation</h2>
                    <p class="lead text-muted mb-4">Born amidst the serene beauty of the Himalayas, our journey began
                        with a deep-rooted love for art and beauty. With over 13 years of experience in global
                        fashion capitals, we bring world-class vision to every product.
                    </p>
                    <p class="text-muted">Today, we empower beauty in every face and every story. Pastel Beauty is a
                        celebration of self-expression and clean artistry.</p>
                    <a href="contact.html" class="btn btn-premium mt-4 px-5">Contact Us</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Clean Beauty Promise -->
    <section class="py-5 bg-white">
        <div class="container text-center mb-5">
            <span class="section-label">Trust in Quality</span>
            <h2 class="display-5">The Clean Beauty Promise</h2>
        </div>
        <div class="container">
            <div class="row g-4">
                <div class="col-6 col-md-3">
                    <div class="clean-beauty-badge">
                        <i class="bi bi-shield-lock"></i>
                        <h5>Paraben-Free</h5>
                        <p class="small text-muted mb-0">Pure and focused</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="clean-beauty-badge">
                        <i class="bi bi-flower1"></i>
                        <h5>Vegan</h5>
                        <p class="small text-muted mb-0">Plant-powered</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="clean-beauty-badge">
                        <i class="bi bi-suit-heart"></i>
                        <h5>Cruelty-Free</h5>
                        <p class="small text-muted mb-0">Kind to all</p>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="clean-beauty-badge">
                        <i class="bi bi-gem"></i>
                        <h5>Premium</h5>
                        <p class="small text-muted mb-0">Gold standard</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="bg-light py-5 mt-5">
        <div class="container">
            <div class="glass-card text-center py-5">
                <h2 class="mb-3">Join Our Newsletter</h2>
                <p class="text-muted mb-4">Get the latest trends and exclusive offers delivered to your inbox.</p>
                <div class="row justify-content-center">
                    <div class="col-md-6">
                        <div class="input-group mb-3">
                            <input type="email" class="form-control py-3 px-4" placeholder="Your Email Address">
                            <button class="btn btn-pastel px-4" type="button">Subscribe</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <footer class="site-footer">
        <div class="container text-center">
            <h3 class="mb-4">Pastel Beauty</h3>
            <div class="d-flex justify-content-center gap-4 mb-4">
                <a href="#" class="text-dark fs-4"><i class="bi bi-instagram"></i></a>
                <a href="#" class="text-dark fs-4"><i class="bi bi-facebook"></i></a>
                <a href="#" class="text-dark fs-4"><i class="bi bi-pinterest"></i></a>
            </div>
            <p class="text-muted mb-0">&copy; 2026 Pastel Beauty. All rights reserved.</p>
        </div>
    </footer>

    <script>
        AOS.init({
            duration: 1000,
            once: true,
            offset: 100
        });
    </script>
</body>

</html>