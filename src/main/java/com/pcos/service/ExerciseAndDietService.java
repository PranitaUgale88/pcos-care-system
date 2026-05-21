package com.pcos.service;

public class ExerciseAndDietService {

    // Generate exercises based on weight and age
    public static String generateExercisePlan(double weight, int age, int cycleLength) {
        String plan = "";

        if(age < 25) plan += "Jogging 20 mins daily, ";
        else plan += "Brisk walking 30 mins daily, ";

        if(weight > 70) plan += "Strength training 3x/week, ";
        else if(weight > 60) plan += "Yoga 4x/week, ";
        else plan += "Light cardio & stretching, ";

        if(cycleLength > 35) plan += "Meditation 10 mins daily for stress management";
        else plan += "Meditation 5 mins daily";

        return plan;
    }

    // Steps recommendation
    public static int generateDailySteps(double weight) {
        if(weight > 70) return 12000;
        else if(weight > 60) return 10000;
        else return 8000;
    }

    // Diet plan based on weight and symptoms
    public static String generateDietPlan(double weight, String symptoms) {
        String plan = "Eat: Vegetables, Fruits, Whole grains, Lean protein, Nuts, Seeds. ";
        plan += "Avoid: Sugary drinks, Fried food, Processed snacks. ";

        if(weight > 70) plan += "Include: Oats, High fiber foods. ";
        if(symptoms.toLowerCase().contains("acne")) plan += "Include: Green tea, Zinc-rich foods. ";
        if(symptoms.toLowerCase().contains("weight gain")) plan += "Include: Protein shakes, Reduce carbs. ";

        return plan;
    }

    // Water intake in liters
    public static double generateWaterIntake(double weight) {
        return Math.round(weight * 35) / 1000.0; // e.g., 60kg -> 2.1 liters
    }
}