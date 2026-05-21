<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your PCOS Tracker</title>
    <link href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --deep-purple: #4a2c6a;
            --main-purple: #6a4c93;
            --soft-lavender: #e9d5ff;
            --white: #ffffff;
            --text-gray: #444;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--soft-lavender);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Header Section
        header {
            width: 100%;
            padding: 20px 10%;
            display: flex;
            justify-content: flex-end;
            background: transparent;
        }

        .header-login {
            background-color: var(--deep-purple);
            color: white;
            padding: 10px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: opacity 0.3s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .header-login:hover { opacity: 0.9; }  */

        /* Main Content Card */
        .main-container {
            background-color: var(--white);
            width: 90%;
            max-width: 1000px;
            margin: 20px auto;
            border-radius: 40px;
            padding: 40px 20px;
            text-align: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
        }

        .flower-img {
            width: 150px;
            margin-bottom: 20px;
        }
        
        /* Animated heading text */
.animated-text {
    font-family: 'Dancing Script', cursive;
    font-size: 5rem;
    background: linear-gradient(90deg, #6a4c93, #f3e8ff, #6a4c93);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-size: 200% auto;
    animation: shine 3s linear infinite;
}

@keyframes shine {
    0% { background-position: 200% center; }
    100% { background-position: -200% center; }
}

        h1 {
            font-family: 'Dancing Script', cursive;
            font-size: 5rem;
            color: var(--main-purple);
            margin-bottom: 30px;
        }

        .welcome-msg {
            font-size: 1.4rem;
            line-height: 1.5;
            color: var(--text-gray);
            max-width: 800px;
            margin-bottom: 40px;
        }

        .welcome-msg strong { display: block; margin-top: 10px; }

        /* Center Action Button */
        .cta-button {
            background: linear-gradient(to right, #4a2c6a, #6a4c93);
            color: white;
            border: none;
            padding: 18px 45px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 8px 20px rgba(106, 76, 147, 0.4);
            transition: transform 0.2s;
        }

        .cta-button:hover { transform: scale(1.05); }

        /* Footer */
        footer {
            margin-top: auto;
            padding: 20px;
            font-size: 0.8rem;
            color: var(--main-purple);
            opacity: 0.7;
        }
    </style>
</head>
<body>

    <!-- Header with Login Link -->
    <!--  <header>
        <a href="login.jsp" class="header-login">Log In</a>
    </header> -->

    <!-- Main Card -->
    <div class="main-container">
        <img src="Images/Flower.jpeg" alt="Floral Accent" class="flower-img">
        
        <h1 class="animated-text">Your PCOS Tracker</h1>

        <div class="welcome-msg">
            Welcome! Track your health, understand your PCOS symptoms, and get a 
            personalized exercise plan designed just for you. 
            <strong>Start your journey to wellness today.</strong>
        </div>

        <!-- CTA Button redirects to Login page -->
        <form action="login.jsp">
            <button type="submit" class="cta-button">Login to Continue</button>
        </form>
    </div>

    <footer>
        &copy; 2026 Your PCOS Tracker. All rights reserved.
    </footer>

</body>
</html>