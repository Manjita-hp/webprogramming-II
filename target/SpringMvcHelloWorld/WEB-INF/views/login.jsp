<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Pastel Beauty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&family=Playfair+Display:wght@700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --pastel-pink: #fff0f5;
            --pastel-dark-pink: #d81b60;
            --text-dark: #311b92;
            --text-muted: #7e57c2;
            --accent-gradient: linear-gradient(135deg, #d81b60 0%, #b39ddb 100%);
            --glass-bg: rgba(255, 255, 255, 0.94);
            --font-header: 'Playfair Display', serif;
            --font-body: 'Outfit', sans-serif;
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
            max-width: 450px;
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
            margin-top: 1rem;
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
        <h2>Welcome Back</h2>

        <button class="btn-google">
            <img src="https://www.svgrepo.com/show/475656/google-color.svg" width="20" alt="Google">
            Log in with Google
        </button>

        <div class="divider">or log in with email</div>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger p-2 text-center" role="alert">
                ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/login" method="post">
            <div class="form-floating mb-3">
                <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                <label for="email">Email Address</label>
            </div>

            <div class="form-floating mb-3">
                <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                <label for="password">Password</label>
            </div>

            <button type="submit" class="btn-premium">Sign In</button>
        </form>
        <p class="text-center mt-4 mb-0">New to Pastel Beauty? <a href="${pageContext.request.contextPath}/user/register" style="color: var(--pastel-dark-pink); font-weight: bold; text-decoration: none;">Create an account</a></p>
    </div>
</body>
</html>