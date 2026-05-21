<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About PCOS | Your PCOS Tracker</title>

<link href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
:root {
    --deep-purple: #4a2c6a;
    --main-purple: #6a4c93;
    --white: #ffffff;
    --text-gray: #444;
}

/* BODY */
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(to right, #f9f7fd, #efe6ff);
    margin: 0;
    padding: 0;
}

/* HEADER */
header {
    background-color: var(--white);
    padding: 20px 5%;
    text-align: center;
    box-shadow: 0 3px 15px rgba(0,0,0,0.05);
}

.brand-title {
    font-family: 'Dancing Script', cursive;
    font-size: 2.3rem;
    color: var(--main-purple);
    text-decoration: none;
}

/* FULL WIDTH CONTAINER */
.container {
    width: 95%;
    max-width: 1400px;
    margin: 40px auto;
}

/* CARD STYLE */
.section-card {
    display: flex;
    align-items: center;
    background: var(--white);
    padding: 40px;
    border-radius: 25px;
    margin-bottom: 40px;
    box-shadow: 0 15px 35px rgba(106, 76, 147, 0.08);
    border-left: 8px solid var(--main-purple);
    gap: 40px;
    transition: all 0.4s ease;
    animation: fadeInUp 0.8s ease forwards;
}

.section-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 20px 40px rgba(106, 76, 147, 0.15);
}

/* ALTERNATE IMAGE POSITION */
.section-card:nth-child(even) {
    flex-direction: row-reverse;
}

/* IMAGE */
.section-card img {
    width: 35%;
    max-width: 350px;
    border-radius: 20px;
    object-fit: cover;
}

/* TEXT */
.section-card .text {
    flex: 1;
}

/* HEADINGS */
h2 {
    color: var(--deep-purple);
    font-size: 1.8rem;
    margin-bottom: 15px;
    position: relative;
}

h2::after {
    content: '';
    width: 60px;
    height: 3px;
    background: var(--main-purple);
    display: block;
    margin-top: 8px;
    border-radius: 5px;
}

/* LIST */
ul {
    list-style: none;
    padding-left: 0;
}

ul li {
    margin-bottom: 10px;
    padding-left: 25px;
    position: relative;
}

ul li::before {
    content: "✔";
    position: absolute;
    left: 0;
    color: var(--main-purple);
    font-weight: bold;
}

/* HARMFUL CARD */
.harmful-box {
    border-left-color: #d9534f;
    background-color: #fff5f5;
}

/* CTA */
.cta-container {
    text-align: center;
    margin: 60px 0;
}

.healing-btn {
    background: linear-gradient(135deg, #4a2c6a, #6a4c93);
    color: white;
    border: none;
    padding: 18px 50px;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    box-shadow: 0 10px 25px rgba(106, 76, 147, 0.3);
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-block;
}

.healing-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 15px 35px rgba(106, 76, 147, 0.4);
}

/* ANIMATION */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .section-card {
        flex-direction: column !important;
        text-align: center;
    }

    .section-card img {
        width: 80%;
    }
}
</style>
</head>

<body>

<header>
    <a href="index.jsp" class="brand-title">Your PCOS Tracker</a>
</header>

<div class="container">

    <div class="section-card">
        <img src="Images/PCOS Illustration.jpg" alt="PCOS Illustration">
        <div class="text">
            <h2>What is PCOS?</h2>
            <p>
                <strong>Polycystic Ovary Syndrome (PCOS)</strong> is a hormonal disorder common among individuals of reproductive age. It affects how the ovaries work, often leading to irregular periods, excess androgen (male hormone) levels, and the growth of small follicles (cysts) on the ovaries.
            </p>
        </div>
    </div>

    <div class="section-card">
        <img src="Images/Symptoms.jpg" alt="Symptoms">
        <div class="text">
            <h2>Common Symptoms</h2>
            <ul>
                <li><strong>Irregular Periods:</strong> Infrequent, prolonged, or absent menstrual cycles.</li> 
                <li><strong>Excess Androgen:</strong> Physical signs like excess facial/body hair (hirsutism) or severe acne.</li> 
                <li><strong>Weight Challenges:</strong> Difficulty losing weight or sudden weight gain, especially around the abdomen.</li> 
                <li><strong>Thinning Hair:</strong> Scalp hair loss or female-pattern baldness.</li> 
                <li><strong>Skin Changes:</strong> Darkening of skin in creases (acanthosis nigricans).</li>
            </ul>
        </div>
    </div>

    <div class="section-card harmful-box">
        <img src="Images/Health Risk.jpg" alt="Risks">
        <div class="text">
            <h2 style="color:#a94442;">Long-term Health Risks</h2>
            <ul>
                <li><strong>Infertility:</strong> Difficulty conceiving.</li> 
                <li><strong>Metabolic Syndrome:</strong> Higher risk of Type 2 Diabetes & hypertension.</li> 
                <li><strong>Sleep Apnea:</strong> Interrupted breathing during sleep.</li>
                 <li><strong>Mental Health:</strong> Higher rates of depression, anxiety, eating disorders.</li> 
                 <li><strong>Endometrial Cancer:</strong> Due to infrequent ovulation & thickened uterine lining.</li>
            </ul>
        </div>
    </div>

    <div class="cta-container">
        <a href="addPatient.jsp" class="healing-btn">Start Your Healing Journey</a>
    </div>

</div>

</body>
</html>