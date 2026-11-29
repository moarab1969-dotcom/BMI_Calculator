# Flutter BMI Calculator App

A clean and responsive Flutter application for calculating Body Mass Index (BMI) and categorizing health status based on user inputs.

## Key Features & Concepts Covered
* **Interactive User Inputs:** Custom gender selection cards with active state highlighting, height slider adjustment, and increment/decrement controls for weight and age.
* **Responsive UI Layout:** Built using `Expanded`, `Row`, `Column`, and `bottomNavigationBar` to adapt smoothly across different mobile screen sizes.
* **Multi-Screen Navigation & Data Passing:** Passing calculated BMI values between input and result screens using screen constructors and `Navigator.push`.
* **Accurate Health Categorization:** Computes BMI using $\text{weight} / \text{height}^2$ and displays formatted results (`toStringAsFixed(1)`) alongside health status feedback.

## Tech Stack
* **Framework:** Flutter & Dart
* **Architecture & UI:** Stateful & Stateless Widgets, Material Design
