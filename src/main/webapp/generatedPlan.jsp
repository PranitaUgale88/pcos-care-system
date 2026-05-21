<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Generated Plan | Your PCOS Tracker</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>

body {
    font-family: 'Poppins', sans-serif;
    margin: 0;
    padding: 0;

    /* SAME BACKGROUND IMAGE */
    background-image: url('Images/Last BG.jpeg');  /* <-- change to your correct file name */
    background-size: cover;
    background-position: center;
    background-attachment: fixed;

    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* GLASS CONTAINER */
.container {
    width: 90%;
    max-width: 850px;
    padding: 35px;
    border-radius: 25px;

    background: rgba(255, 255, 255, 0.45);
    backdrop-filter: blur(15px);
    -webkit-backdrop-filter: blur(15px);

    box-shadow: 0 10px 40px rgba(0,0,0,0.25);
    animation: fadeIn 0.8s ease-in-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

h2 {
    color: #4a2c6a;
    text-align: center;
    margin-bottom: 30px;
    font-weight: 600;
}

.plan-section {
    margin-bottom: 25px;
}

.plan-section h3 {
    color: #6a4c93;
    margin-bottom: 10px;
}

.plan-section p {
    background: rgba(243, 232, 255, 0.7);
    padding: 15px;
    border-radius: 15px;
    line-height: 1.6;
    box-shadow: 0 4px 10px rgba(106, 76, 147, 0.1);
    transition: transform 0.3s ease;
}

.plan-section p:hover {
    transform: scale(1.02);
}

</style>
</head>

<body>

<div class="container">
    <h2>Personalized Plan for ${sessionScope.patientName}</h2>

    <div class="plan-section">
        <h3>Exercise Plan</h3>
        <p>${sessionScope.exercisePlan}</p>
    </div>

    <div class="plan-section">
        <h3>Daily Steps</h3>
        <p>${sessionScope.dailySteps} steps/day</p>
    </div>

    <div class="plan-section">
        <h3>Diet Plan</h3>
        <p>${sessionScope.dietPlan}</p>
    </div>

    <div class="plan-section">
        <h3>Water Intake</h3>
        <p>${sessionScope.waterIntake} liters/day</p>
    </div>
</div>

</body>
</html>