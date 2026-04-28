<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Pastel Beauty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&family=Playfair+Display:wght@700;900&display=swap" rel="stylesheet">
    <style>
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
            --font-header: 'Playfair Display', serif;
            --font-body: 'Outfit', sans-serif;
            --transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }
        body {
            font-family: var(--font-body);
            background: linear-gradient(135deg, #fff0f0 0%, #fdf5e6 50%, #fff0f0 100%);
            color: var(--text-dark);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .auth-card {
            background: var(--glass-bg);
            border-radius: 30px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 550px;
            padding: 3rem;
            border: 1px solid rgba(216, 27, 96, 0.1);
        }
        h2 {
            font-family: var(--font-header);
            font-weight: 700;
            color: var(--pastel-dark-pink);
            margin-bottom: 2rem;
            text-align: center;
        }
        .form-floating>.form-control:focus {
            border-color: var(--pastel-dark-pink);
            box-shadow: 0 0 0 0.25rem rgba(216, 27, 96, 0.1);
        }
        .btn-premium {
            background: var(--accent-gradient);
            color: white;
            padding: 14px;
            border-radius: 50px;
            font-weight: 700;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            border: none;
            width: 100%;
            transition: var(--transition);
        }
        .btn-premium:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(216, 27, 96, 0.3);
        }
        .btn-google {
            background: white;
            color: #444;
            border: 1px solid #ddd;
            padding: 12px;
            border-radius: 50px;
            font-weight: 600;
            width: 100%;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: var(--transition);
        }
        .btn-google:hover {
            background: #f8f9fa;
            border-color: #ccc;
        }
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 1.5rem 0;
            color: var(--text-muted);
        }
        .divider::before, .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #ddd;
        }
        .divider:not(:empty)::before { margin-right: .5em; }
        .divider:not(:empty)::after { margin-left: .5em; }
    </style>
</head>
<body>
    <div class="auth-card">
        <h2>Join Pastel Beauty</h2>
        
        <button class="btn-google">
            <img src="https://www.svgrepo.com/show/475656/google-color.svg" width="20" alt="Google">
            Continue with Google
        </button>

        <div class="divider">or sign up with email</div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger rounded-pill text-center py-2 small fw-bold mb-4" style="background: #fff5f5; color: #d81b60; border: 1px solid #ffebeb;">
                <i class="bi bi-exclamation-circle me-2"></i> ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/register" method="post">
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="username" name="username" placeholder="Name" required>
                        <label for="username">Full Name *</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating mb-3">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                        <label for="email">Email Address *</label>
                    </div>
                </div>
            </div>

            <div class="form-floating mb-3">
                <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                <label for="password">Password *</label>
            </div>

            <div class="row g-3">
                <div class="col-md-6">
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="contact" name="contact" placeholder="Phone">
                        <label for="contact">Phone Number</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="address" name="address" placeholder="Address">
                        <label for="address">Shipping Address</label>
                    </div>
                </div>
            </div>

            <p class="text-muted small mb-2 mt-2 fw-bold">Beauty Profile (Optional)</p>
            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="form-floating">
                        <select class="form-select" id="skinType" name="skinType">
                            <option value="">Select Type</option>
                            <option value="Dry">Dry</option>
                            <option value="Oily">Oily</option>
                            <option value="Combination">Combination</option>
                            <option value="Normal">Normal</option>
                            <option value="Sensitive">Sensitive</option>
                        </select>
                        <label for="skinType">Skin Type</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <select class="form-select" id="skinTone" name="skinTone">
                            <option value="">Select Tone</option>
                            <option value="Fair">Fair</option>
                            <option value="Light">Light</option>
                            <option value="Medium">Medium</option>
                            <option value="Tan">Tan</option>
                            <option value="Deep">Deep</option>
                        </select>
                        <label for="skinTone">Skin Tone</label>
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-premium">Create Account</button>
        </form>
        <p class="text-center mt-4 mb-0">Already have an account? <a href="${pageContext.request.contextPath}/user/login" style="color: var(--pastel-dark-pink); font-weight: bold; text-decoration: none;">Log In</a></p>
    </div>
</body>
</html>