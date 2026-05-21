package com.pcos.service;

public class ExerciseService {

    public static String getExerciseRecommendation(int age, double weight) {
        String exercises = "";

        if (age < 25) exercises += "Jogging 20 mins daily, ";
        else exercises += "Brisk Walking 30 mins daily, ";

        if (weight > 70) exercises += "Strength Training 3x/week, ";
        else if (weight > 60) exercises += "Yoga 4x/week, ";
        else exercises += "Stretching & Light Cardio, ";

        exercises += "Meditation 10 mins daily";

        return exercises;
    }

    public static int getDailySteps(double weight) {
        if (weight > 70) return 12000;
        else if (weight > 60) return 10000;
        else return 8000;
    }

    public static String getDietPlan(double weight, int age) {
        String foodsToEat = "Vegetables, Fruits, Whole grains, Lean protein, Nuts, Seeds";
        String foodsToAvoid = "Sugary drinks, Processed food, White bread, Fried food";

        if(weight > 70) foodsToEat += ", Oats, High fiber foods";

        return "Eat: " + foodsToEat + " | Avoid: " + foodsToAvoid;
    }

    public static double getWaterIntake(double weight) {
        return Math.round(weight * 35) / 1000.0; // in liters
    }
}