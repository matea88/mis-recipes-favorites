# Recipes App

Flutter апликација за рецепти со користење на [TheMealDB API](https://www.themealdb.com/api.php) (Лабораториска вежба 3 - Мобилни информациски системи).

- Почетен екран со сите категории (слика, име, краток опис) и пребарување
- Јадења од избраната категорија во grid, со пребарување во листата и преку API
- Детален рецепт: слика, име, состојки, инструкции и YouTube линк (ако постои)
- Копче во AppBar за рандом рецепт
- Омилени рецепти: копче на картичките и посебен екран, зачувани во Firebase (Firestore)
- Дневна push нотификација во 12:00 со Firebase Cloud Messaging за рандом рецепт на денот

## Структура

```
lib/
  main.dart               // MaterialApp + routes
  models/                 // MealCategory, Meal, Recipe
  services/               // ApiService, FavoritesService, NotificationService
  providers/              // FavoritesProvider
  screens/                // MyHomePage, MealsPage, DetailsPage, FavoritesPage
  widgets/                // CategoryList, CategoryCard, MealGrid, MealCard, FavoriteButton, DetailImage, DetailTitle, DetailData
```

## Firebase

Конфигурациските фајлови не се на GitHub (како и во проектот од аудиториските вежби). Се креираат со:

```
flutterfire configure --platforms=android,web
```

Во конзолата на Firebase треба:

- Authentication: вклучен Anonymous sign-in
- Firestore: правилата од `firestore.rules`
- Cloud Messaging: Web Push certificate, клучот се става во `notification_service.dart`
- Messaging: кампања која се праќа секој ден во 12:00 (frequency limit: на 1 ден)

Нотификацијата се прикажува кога апликацијата не е отворена на екранот. Во Brave треба да е вклучено "Use Google services for push messaging".

## Стартување

```
flutter pub get
flutter run -d chrome --web-port=8097
```

## Screenshots

| Категории | Пребарување категории | Јадења | Пребарување јадења |
|---|---|---|---|
| ![](screenshots/1_categories.jpg) | ![](screenshots/2_category_search.jpg) | ![](screenshots/3_meals.jpg) | ![](screenshots/4_meal_search.jpg) |

| Рецепт | Инструкции и YouTube | Рандом рецепт |
|---|---|---|
| ![](screenshots/5_recipe.jpg) | ![](screenshots/6_recipe_instructions.jpg) | ![](screenshots/7_random_recipe.jpg) |

| Омилени рецепти | Нотификација |
|---|---|
| ![](screenshots/8_favorites.jpg) | ![](screenshots/9_notification.jpg) |

| Firebase Messaging | Firestore |
|---|---|
| ![](screenshots/10_firebase_messaging.jpg) | ![](screenshots/11_firestore.jpg) |
