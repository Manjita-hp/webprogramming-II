<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Create Account | Pastel Beauty</title>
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
                max-width: 450px;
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
        </style>
    </head>

    <body>
        <div class="auth-card">
            <h1>Create Account</h1>
            <form action="${pageContext.request.contextPath}/register" method="post">

                <div class="input-group">
                    <label for="username">Full Name</label>
                    <i class="fa-regular fa-user"></i>
                    <input type="text" id="username" name="username" placeholder="Enter your full name" required>
                </div>

                <div class="input-group">
                    <label for="email">Email Address</label>
                    <i class="fa-regular fa-envelope"></i>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required>
                </div>

                <div class="input-group">
                    <label for="password">Password</label>
                    <i class="fa-solid fa-lock"></i>
                    <input type="password" id="password" name="password" placeholder="Create a password" required>
                </div>

                <div class="input-group">
                    <label for="address">Address</label>
                    <i class="fa-solid fa-map-marker-alt"></i>
                    <input type="text" id="address" name="address" placeholder="Shipping Address" required>
                </div>

                <div class="input-group">
                    <label for="phoneNumber">Phone Number</label>
                    <i class="fa-solid fa-phone"></i>
                    <input type="tel" id="phoneNumber" name="phoneNumber" placeholder="Contact Number" required>
                </div>

                <div class="input-group">
                    <label for="skinType">Skin Type</label>
                    <i class="fa-solid fa-magic"></i>
                    <select id="skinType" name="skinType" required style="width: 100%; padding: 12px 12px 12px 40px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; background: #fff; transition: all 0.3s; font-family: inherit; font-size: 0.9rem; appearance: none; -webkit-appearance: none; -moz-appearance: none; color: #333;">
                        <option value="" disabled selected>Select your skin type</option>
                        <option value="Normal">Normal</option>
                        <option value="Dry">Dry</option>
                        <option value="Oily">Oily</option>
                        <option value="Combination">Combination</option>
                        <option value="Sensitive">Sensitive</option>
                    </select>
                </div>

                <div class="input-group">
                    <label for="suggestions">Suggestions/Concerns</label>
                    <i class="fa-solid fa-comment-dots" style="top: 38px;"></i>
                    <textarea id="suggestions" name="suggestions" placeholder="Any specific skin concerns?" rows="3" style="width: 100%; padding: 12px 12px 12px 40px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; background: #fff; transition: all 0.3s; font-family: inherit; font-size: 0.9rem; resize: vertical; color: #333;"></textarea>
                </div>

                <button type="submit" class="btn-submit">Register</button>
            </form>

            <div class="auth-footer">
                Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a>
            </div>
        </div>
    </body>

    </html>