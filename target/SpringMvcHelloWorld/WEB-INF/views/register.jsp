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
        <h1>User Registration</h1>
        <form id="userForm">

            <div class="input-group">
                <label for="name">Full Name</label>
                <i class="fa-regular fa-user"></i>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>
            </div>

            <div class="input-group">
                <label for="email">Email Address</label>
                <i class="fa-regular fa-envelope"></i>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="input-group">
                <label for="address">Address</label>
                <i class="fa-solid fa-map-marker-alt"></i>
                <input type="text" id="address" name="address" placeholder="Shipping Address" required>
            </div>

            <div class="input-group">
                <label for="contact">Contact Number</label>
                <i class="fa-solid fa-phone"></i>
                <input type="tel" id="contact" name="contact" placeholder="Contact Number" required>
            </div>

            <div class="input-group">
                <label for="password">Password</label>
                <i class="fa-solid fa-lock"></i>
                <input type="password" id="password" name="password" placeholder="Create a password" required>
            </div>

            <button type="submit" class="btn-submit">Register</button>
        </form>

        <div class="auth-footer">
            Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a>
        </div>
    </div>
    
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const form = document.getElementById("userForm");
            form.addEventListener("submit", function (e) {
                e.preventDefault();
                const formData = new FormData(form);
                const user = Object.fromEntries(formData.entries());

                fetch("${pageContext.request.contextPath}/api/users", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: JSON.stringify(user)
                })
                .then(async response => {
                    // Try to parse the response as JSON (handles both success and API-defined errors)
                    let text = await response.text();
                    let data;
                    try {
                        data = JSON.parse(text);
                    } catch (e) {
                        // If it's not JSON (like a 404 HTML error page), throw a clear error message
                        throw new Error("Server returned HTTP " + response.status + ". See console for HTML text.");
                    }
                    
                    if (!response.ok) {
                        throw new Error(data.message || "Sign up failed");
                    }
                    return data;
                })
                .then(data => {
                    // Show postman like json summary
                    alert("JSON Data Received (Postman simulation):\n" + JSON.stringify(data, null, 2));
                    if (data.status === "success") {
                        // Redirect to login page
                        window.location.href = "${pageContext.request.contextPath}/login"; 
                    }
                })
                .catch(error => {
                    console.error("Error Details:", error);
                    alert("Failed to register. Reason: " + error.message);
                });
            });
        });
    </script>
</body>

</html>