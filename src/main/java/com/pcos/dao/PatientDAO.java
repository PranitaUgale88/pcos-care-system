package com.pcos.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.ArrayList;
import java.util.List;

import com.pcos.model.Patient;
import com.pcos.util.DBConnection;

public class PatientDAO {

    // INSERT PATIENT (Database UNIQUE constraint handles duplicates)
    public static boolean insertPatient(Patient p) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO patient(name, age, weight, cycle_length, symptoms) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, p.getName());
            ps.setInt(2, p.getAge());
            ps.setDouble(3, p.getWeight());
            ps.setInt(4, p.getCycleLength());
            ps.setString(5, p.getSymptoms());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

            con.close();

        } 
        // 🚫 Duplicate Entry Caught Here
        catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("Duplicate patient entry. Not inserted.");
            status = false;
        } 
        catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // GET ALL PATIENTS
    public static List<Patient> getAllPatients() {

        List<Patient> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM patient";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Patient p = new Patient(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getInt("age"),
                        rs.getDouble("weight"),
                        rs.getInt("cycle_length"),
                        rs.getString("symptoms")
                );

                list.add(p);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}