class FormData {
  static String sex = "male";        // male / female
  static int age = 19;
  static double heightCm = 175.0;
  static double weightKg = 55.5;
  static String activity = "moderate"; // light / moderate / active
  static List<String> allergies = [];
  static List<String> conditions = [];
  static String goal = "maintain";    // lose / gain / maintain / healthy

  static void reset() {
    sex = "male";
    age = 19;
    heightCm = 175.0;
    weightKg = 55.5;
    activity = "moderate";
    allergies = [];
    conditions = [];
    goal = "maintain";
  }
}
