# Healthy Meal Recommendation Mobile Application

## Project Description
This project is a Flutter mobile application that recommends healthy meals based on user information.  
The user enters personal details (sex, age, height, weight), lifestyle information (activity level), and health restrictions (allergies and conditions).  
The application sends the data to a FastAPI backend which calculates the daily nutritional needs (TDEE and macronutrients) and returns suitable meal recommendations from a dataset.

---

## Main Features
- User login screen with simple local validation.
- Step-by-step data collection screens:
    - Sex
    - Age
    - Height
    - Weight
    - Activity level
    - Allergies
    - Health conditions
    - Goal
- Daily needs calculation using backend API:
    - Calories (TDEE)
    - Protein, Carbs, and Fat
- Recommended meals list displayed in the results screen.
- Meal images loaded locally using meal ID:
    - `assets/meals/{id}.jpg`
- Local storage using SQLite (sqflite):
    - Saves user profile information.
    - Saves last generated result.
- Offline mode:
    - If the API is unavailable, the last saved result is loaded from SQLite.

---

## Technologies Used
- Flutter (Dart) – Mobile application development.
- FastAPI (Python) – Backend API and recommendation logic.
- SQLite (sqflite) – Local data storage.
- Excel Dataset – Meal dataset used for recommendations.

---

## Project Structure
```txt
lib/
  app/
    routes.dart
    theme.dart
  services/
    api_service.dart
    db_service.dart
  state/
    form_data.dart
  ui/
    pages/
    widgets/
assets/
  meals/
  icons/
"# meal_application1" 
