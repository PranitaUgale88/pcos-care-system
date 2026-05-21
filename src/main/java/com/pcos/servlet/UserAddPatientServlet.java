package com.pcos.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.pcos.dao.PatientDAO;
import com.pcos.model.Patient;
import com.pcos.service.ExerciseAndDietService;

@WebServlet("/UserAddPatientServlet")
public class UserAddPatientServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String name = request.getParameter("name");
            int age = Integer.parseInt(request.getParameter("age"));
            double weight = Double.parseDouble(request.getParameter("weight"));
            int cycleLength = Integer.parseInt(request.getParameter("cycleLength"));
            String symptoms = request.getParameter("symptoms");

            // 🔹 Generate Plan
            String exercisePlan = ExerciseAndDietService.generateExercisePlan(weight, age, cycleLength);
            int dailySteps = ExerciseAndDietService.generateDailySteps(weight);
            String dietPlan = ExerciseAndDietService.generateDietPlan(weight, symptoms);
            double waterIntake = ExerciseAndDietService.generateWaterIntake(weight);

            // 🔹 Save Patient in DB
            Patient p = new Patient(name, age, weight, cycleLength, symptoms);

            boolean saved = PatientDAO.insertPatient(p);

            if (saved) {

                // Store plan in session
                HttpSession session = request.getSession();

                session.setAttribute("patientName", name);
                session.setAttribute("exercisePlan", exercisePlan);
                session.setAttribute("dailySteps", dailySteps);
                session.setAttribute("dietPlan", dietPlan);
                session.setAttribute("waterIntake", waterIntake);

                response.sendRedirect("generatedPlan.jsp");

            } else {

                request.setAttribute("errorMessage", 
                    "Patient already exists OR duplicate entry not allowed.");
                request.getRequestDispatcher("addPatient.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("addPatient.jsp")
                   .forward(request, response);
        }
    }
}