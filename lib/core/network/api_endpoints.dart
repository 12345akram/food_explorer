class ApiEndpoints {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1/';
  static const String search = 'search.php';             // s={mealName}
  static const String categories = 'categories.php';     // Categories list
  static const String filterByCategory = 'filter.php';  // c={categoryName}
  static const String mealDetails = 'lookup.php';       // i={mealId}
  static const String randomMeal = 'random.php';        // Random meal
}