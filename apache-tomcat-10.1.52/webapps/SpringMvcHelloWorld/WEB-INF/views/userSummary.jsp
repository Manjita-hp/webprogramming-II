<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard | Pastel Beauty</title>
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
                padding: 50px 40px;
                border-radius: 8px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                width: 100%;
                max-width: 500px;
                text-align: center;
            }

            .auth-card h1 {
                font-size: 1.5rem;
                text-transform: uppercase;
                letter-spacing: 2px;
                margin-bottom: 30px;
                font-weight: 600;
            }

            .success-icon {
                font-size: 3rem;
                color: #000;
                margin-bottom: 20px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                text-align: left;
                margin-bottom: 30px;
            }

            th,
            td {
                padding: 15px;
                border-bottom: 1px solid #eee;
                font-size: 0.9rem;
            }

            th {
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 1px;
                font-size: 0.75rem;
                color: #666;
                width: 40%;
            }

            .btn-submit {
                display: inline-block;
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
                text-decoration: none;
                transition: background 0.3s;
                box-sizing: border-box;
            }

            .btn-submit:hover {
                background-color: #333;
            }
        </style>
    </head>

    <body>
        <div class="auth-card">
            <% if (request.getAttribute("loginSuccess") !=null) { %>
                <div style="background-color: #d4edda; color: #155724; padding: 15px; border-radius: 4px; border: 1px solid #c3e6cb; margin-bottom: 25px; font-weight: 500; font-size: 0.95rem;">
                    ${loginSuccess}
                </div>
            <% } %>

            <i class="fa-regular fa-circle-check success-icon"></i>
            <h1>Welcome back, ${registeredUser.username}!</h1>

            <table>
                <tr>
                    <th>Name</th>
                    <td>${registeredUser.username}</td>
                </tr>
                <tr>
                    <th>Email</th>
                    <td>${registeredUser.email}</td>
                </tr>
            </table>

            <a class="btn-submit" href="${pageContext.request.contextPath}/">Back to Store</a>
        </div>
    </body>

    </html>