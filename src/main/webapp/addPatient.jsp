<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Patient | PCOS Tracker</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 20px;

        /* BACKGROUND IMAGE */
        background: url('Images/PCOS Log.jpeg') no-repeat center center/cover;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* GLASS CONTAINER */
    .container {
        width: 100%;
        max-width: 500px;
        padding: 30px 25px;
        border-radius: 20px;

        background: rgba(255, 255, 255, 0.65); /* transparent white */
        backdrop-filter: blur(12px);
        -webkit-backdrop-filter: blur(12px);

        box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        transition: transform 0.3s ease;
    }

    .container:hover {
        transform: translateY(-5px);
    }

    h2 {
        text-align: center;
        color: #4a2c6a;
        margin-bottom: 20px;
        font-weight: 600;
    }

    input, select, textarea {
        width: 100%;
        padding: 12px 10px;
        margin: 12px 0;
        border-radius: 10px;
        border: 1px solid rgba(0,0,0,0.1);
        font-size: 1rem;
        background: rgba(255,255,255,0.8);
        transition: all 0.3s;
    }

    input:focus, textarea:focus {
        border-color: #6a4c93;
        outline: none;
        box-shadow: 0 0 8px rgba(106,76,147,0.3);
        background: white;
    }

    textarea {
        resize: none;
        min-height: 80px;
    }

    button {
        background: linear-gradient(135deg, #6a4c93, #4a2c6a);
        color: white;
        padding: 12px;
        border: none;
        border-radius: 30px;
        cursor: pointer;
        font-weight: 600;
        width: 100%;
        font-size: 1rem;
        transition: transform 0.2s, box-shadow 0.2s;
    }

    button:hover {
        transform: scale(1.03);
        box-shadow: 0 8px 20px rgba(106,76,147,0.4);
    }

    .error {
        color: red;
        margin-bottom: 10px;
        text-align: center;
        font-weight: 500;
    }

    .slider-container {
        margin: 12px 0;
    }

    .slider-value {
        text-align: right;
        font-size: 0.9rem;
        color: #555;
        margin-top: -8px;
        margin-bottom: 12px;
    }

</style>

<script>
    function updateWeightValue(val) {
        document.getElementById('weightDisplay').innerText = val + ' kg';
    }
</script>

</head>

<body>

<div class="container">
    <h2>Add Patient Details</h2>

    <% String errorMessage = (String) request.getAttribute("errorMessage");
       if(errorMessage != null) { %>
        <div class="error"><%= errorMessage %></div>
    <% } %>

    <form action="UserAddPatientServlet" method="post">
        <input type="text" name="name" placeholder="Name" required>

        <input type="number" name="age" placeholder="Age" min="10" max="80" required>

        <div class="slider-container">
            <label>Weight (kg):</label>
            <input type="range" name="weight" min="30" max="120" step="0.1" value="60"
                   oninput="updateWeightValue(this.value)">
            <div class="slider-value" id="weightDisplay">60 kg</div>
        </div>

        <input type="number" name="cycleLength" placeholder="Cycle Length (days)" min="20" max="60" required>

        <textarea name="symptoms" placeholder="Symptoms" required></textarea>

        <button type="submit">Submit & Generate Plan</button>
    </form>
</div>

</body>
</html>