<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login | Pastel Beauty</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600&display=swap');

            body {
                font-family: 'Montserrat', sans-serif;
                background-color: #fafafa;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
                color: #333;
            }

            .auth-card {
                background: #fff;
                padding: 40px;
                border-radius: 8px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                width: 100%;
                max-width: 400px;
            }

            .auth-card h1 {
                font-size: 1.5rem;
                text-transform: uppercase;
                letter-spacing: 2px;
                text-align: center;
                margin-bottom: 30px;
                font-weight: 600;
            }

            .input-group {
                position: relative;
                margin-bottom: 20px;
            }

            .input-group label {
                display: block;
                font-size: 0.75rem;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 8px;
                font-weight: 500;
            }

            .input-group i {
                position: absolute;
                left: 15px;
                top: 38px;
                color: #999;
            }

            .input-group input {
                width: 100%;
                padding: 12px 12px 12px 40px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-family: inherit;
                font-size: 0.9rem;
                box-sizing: border-box;
                transition: all 0.3s;
            }

            .input-group input:focus {
                outline: none;
                border-color: #000;
            }

            .btn-submit {
                width: 100%;
                padding: 14px;
                background-color: #000;
                color: #fff;
                border: none;
                border-radius: 4px;
                font-size: 0.9rem;
                text-transform: uppercase;
                letter-spacing: 2px;
                font-weight: 600;
                cursor: pointer;
                margin-top: 10px;
                transition: background 0.3s;
            }

            .btn-submit:hover {
                background-color: #333;
            }

            .auth-footer {
                text-align: center;
                margin-top: 20px;
                font-size: 0.85rem;
            }

            .auth-footer a {
                color: #000;
                font-weight: 600;
                text-decoration: none;
            }

            .error {
                color: #d8000c;
                background-color: #ffe6e6;
                padding: 10px;
                font-size: 0.85rem;
                margin-bottom: 20px;
                border-radius: 4px;
                border: 1px solid #d8000c;
            }
        </style>
    </head>

    <body>
        <div class="auth-card">
            <h1>Sign In</h1>

            <% if(request.getAttribute("error") !=null) { %>
                <div class="error"><i class="fa-solid fa-circle-exclamation" style="margin-right: 8px;"></i>${error}
                </div>
                <% } %>

                <% if (request.getAttribute("successMessage") !=null) { %>
                    <div class="error-msg" style="background-color: #d4edda; color: #155724; border-color: #c3e6cb;">
                        ${successMessage}
                    </div>
                <% } %>

                    <form action="${pageContext.request.contextPath}/login" method="post">

                        <div class="input-group">
                            <label for="email">Email Address</label>
                            <i class="fa-regular fa-envelope"></i>
                            <input type="email" id="email" name="email" placeholder="Enter your email" required>
                        </div>

                        <div class="input-group">
                            <label for="password">Password</label>
                            <i class="fa-solid fa-lock"></i>
                            <input type="password" id="password" name="password" placeholder="Enter your password"
                                required>
                        </div>

                        <button type="submit" class="btn-submit">Login</button>
                    </form>

                    <div class="auth-footer">
                        Don't have an account? <a href="${pageContext.request.contextPath}/register">Register</a>
                    </div>
        </div>
    </body>

    </html>