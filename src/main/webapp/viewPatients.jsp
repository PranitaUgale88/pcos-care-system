<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Patients</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* Action buttons */
.action-btn {
    padding: 4px 8px;           /* smaller size */
    margin: 2px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-weight: bold;
    font-size: 0.9rem;          /* smaller text */
    transition: background 0.3s ease; /* smooth hover */
}

/* Edit button */
.edit-btn {
    background-color: #a78bfa; /* soft purple */
    color: white;
}
.edit-btn:hover {
    background-color: #7c3aed; /* darker purple on hover */
}

/* Delete button */
.delete-btn {
    background-color: #fca5a5; /* soft red/pink */
    color: white;
}
.delete-btn:hover {
    background-color: #b91c1c; /* darker red on hover */
}
    </style>
</head>
<body>

<header>
    <h1>🌸 PCOS Care & Tracking System</h1>
</header>

<nav>
    <a href="addPatient.jsp">Add Patient</a>
    <a href="ViewPatientsServlet">View Patients</a>
</nav>

<div class="container">
    <h2>All PCOS Patients</h2>

    <table border="1">
        <tr>
            <th>Name</th>
            <th>Age</th>
            <th>Weight</th>
            <th>Cycle Length</th>
            <th>Symptoms</th>
            <th>Exercise Recommendation</th>
            <th>Actions</th>
        </tr>

        <c:forEach var="p" items="${patients}">
            <tr>
                <td>${p.name}</td>
                <td>${p.age}</td>
                <td>${p.weight}</td>
                <td>${p.cycleLength}</td>
                <td>${p.symptoms}</td>
                <td>${p.exerciseRecommendation}</td>
                <td>
                    <a href="EditPatientServlet?id=${p.id}" class="action-btn edit-btn">Edit</a>
                    <a href="DeletePatientServlet?id=${p.id}" class="action-btn delete-btn" onclick="return confirm('Are you sure?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>

</body>
</html>