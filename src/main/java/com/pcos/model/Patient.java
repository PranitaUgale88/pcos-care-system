package com.pcos.model;

public class Patient {

    private int id;
    private String name;
    private int age;
    private double weight;
    private int cycleLength;
    private String symptoms;

    // Constructor including id
    public Patient(int id, String name, int age, double weight, int cycleLength, String symptoms) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.weight = weight;
        this.cycleLength = cycleLength;
        this.symptoms = symptoms;
    }

    // Constructor without id (for inserting new patient)
    public Patient(String name, int age, double weight, int cycleLength, String symptoms) {
        this.name = name;
        this.age = age;
        this.weight = weight;
        this.cycleLength = cycleLength;
        this.symptoms = symptoms;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }

    public int getCycleLength() { return cycleLength; }
    public void setCycleLength(int cycleLength) { this.cycleLength = cycleLength; }

    public String getSymptoms() { return symptoms; }
    public void setSymptoms(String symptoms) { this.symptoms = symptoms; }
}