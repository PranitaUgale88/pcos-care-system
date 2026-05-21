package com.pcos.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.pcos.dao.PatientDAO;
import com.pcos.model.Patient;

@WebServlet("/ViewPatientsServlet")
public class ViewPatientsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Patient> list = PatientDAO.getAllPatients();
        request.setAttribute("patients", list);
        request.getRequestDispatcher("viewPatients.jsp").forward(request, response);
    }
}