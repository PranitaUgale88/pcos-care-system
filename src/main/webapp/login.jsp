<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Your PCOS Tracker</title>
    <link href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --deep-purple: #4a2c6a;
            --main-purple: #6a4c93;
            --soft-lavender: #f3e8ff;
            --white: #ffffff;
            --text-gray: #666;
            --input-bg: #f9f7fd;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #e9d5ff;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-card {
            background-color: var(--white);
            width: 100%;
            max-width: 450px;
            padding: 50px 40px;
            border-radius: 40px;
            box-shadow: 0 20px 40px rgba(74, 44, 106, 0.1);
            text-align: center;
        }

        .brand-title {
            font-family: 'Dancing Script', cursive;
            font-size: 2.5rem;
            color: var(--main-purple);
            margin-bottom: 10px;
        }

        h2 { font-size: 1.2rem; color: var(--text-gray); font-weight: 400; margin-bottom: 30px; }

        .form-group { text-align: left; margin-bottom: 20px; }

        label {
            display: block;
            font-size: 0.9rem;
            color: var(--deep-purple);
            margin-bottom: 8px;
            font-weight: 600;
            margin-left: 5px;
        }

        input {
            width: 100%;
            padding: 15px 20px;
            border-radius: 15px;
            border: 2px solid var(--soft-lavender);
            background-color: var(--input-bg);
            font-family: 'Poppins', sans-serif;
            font-size: 1rem;
            transition: all 0.3s ease;
            outline: none;
        }

        input:focus {
            border-color: var(--main-purple);
            background-color: #fff;
            box-shadow: 0 0 10px rgba(106, 76, 147, 0.1);
        }

        .login-submit {
            width: 100%;
            background: linear-gradient(to right, #4a2c6a, #6a4c93);
            color: white;
            border: none;
            padding: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            cursor: pointer;
            margin-top: 10px;
            box-shadow: 0 8px 20px rgba(106, 76, 147, 0.3);
            transition: transform 0.2s;
        }

        .login-submit:hover {
            transform: translateY(-2px);
            opacity: 0.95;
        }

        .extra-links {
            margin-top: 25px;
            font-size: 0.85rem;
            color: var(--text-gray);
        }

        .extra-links a {
            color: var(--main-purple);
            text-decoration: none;
            font-weight: 600;
        }

        .extra-links a:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="brand-title">Your PCOS Tracker</div>
        <h2>Welcome back!</h2>

        <!-- Form now posts to LoginServlet -->
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required>
            </div>

            <button type="submit" class="login-submit">Login</button>
        </form>

        <div class="extra-links">
            <p>Don't have an account? <a href="#">Sign Up</a></p>
            <p style="margin-top: 10px;"><a href="#">Forgot Password?</a></p>
        </div>
    </div>

</body>
</html>