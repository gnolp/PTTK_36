<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: linear-gradient(135deg, #74ABE2, #5563DE);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .login-container {
        background-color: #fff;
        padding: 40px 50px;
        border-radius: 15px;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
        width: 350px;
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    h2 {
        margin-bottom: 25px;
        color: #333;
    }

    label {
        display: block;
        text-align: left;
        margin-bottom: 5px;
        font-weight: 500;
        color: #444;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px 12px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
        margin-bottom: 18px;
        box-sizing: border-box;
        transition: border-color 0.2s ease;
    }

    input:focus {
        border-color: #5563DE;
        outline: none;
    }

    button {
        width: 100%;
        background-color: #5563DE;
        color: white;
        border: none;
        padding: 10px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        cursor: pointer;
        transition: background-color 0.25s ease;
    }

    button:hover {
        background-color: #3E4ECD;
    }

    .error-message {
        color: #d93025;
        margin-bottom: 15px;
        font-weight: 500;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>
    <div class="login-container">
        <h2>Đăng nhập</h2>

        <%
        String error = (String) request.getAttribute("error");
        if (error == null || error.isEmpty()) {
            Object msg = request.getAttribute("mess");
            if (msg != null) error = msg.toString();
        }
        if (error == null || error.isEmpty()) {
            String pErr = request.getParameter("error");
            if (pErr != null) error = pErr;
        }
        if (error == null || error.isEmpty()) {
            Object sessErr = session.getAttribute("error");
            if (sessErr != null) {
                error = sessErr.toString();
                session.removeAttribute("error");
            }
        }
        %>

        <% if (error != null && !error.isEmpty()) { %>
            <div class="error-message"><%= error %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/Login" method="post">
            <input type="hidden" name="action" value="login" />

            <div>
                <label for="username">Tên đăng nhập</label>
                <input type="text" id="username" name="username" required />
            </div>

            <div>
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" required />
            </div>

            <div>
                <button type="submit">Đăng nhập</button>
            </div>
        </form>
    </div>
</body>
</html>
