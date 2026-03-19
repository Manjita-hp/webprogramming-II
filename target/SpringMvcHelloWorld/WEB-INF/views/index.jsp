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
</head>

<body>
    <div class="card">
        <h1>Spring MVC Hello World</h1>

        <!-- Display the greeting from the Model -->
        <p class="greeting">${greeting}</p>

        <p class="info">
            Try: <a href="${pageContext.request.contextPath}/hello?name=Abiral">/hello?name=Abiral</a>
        </p>
    </div>
</body>
</html>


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
                            href="register.html">Sign Up</a></li>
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
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR 2,200</p>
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
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR 750</p>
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
                            <p class="price-tag mb-3" style="color: var(--pastel-dark-pink); font-weight: 700;">NPR 1,250</p>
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