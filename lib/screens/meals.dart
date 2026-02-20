import 'package:flutter/material.dart';
import 'package:meals_2/models/meal.dart';
import 'package:meals_2/screens/meal_details.dart';
import 'package:meals_2/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, this.title, required this.meals,});
  final String? title;
  final List<Meal> meals;
  // final void Function(Meal meal) onToggleFavorite;

  void _showDetails(BuildContext context, Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MealDetailsScreen(
          // onToggleFavorite: onToggleFavorite,
          meal: meal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Uh oh ... nothing here!",
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            "Try selecting a different category",
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
        ],
      ),
    );
    if (meals.isNotEmpty) {
      mainContent = ListView.builder(
        itemBuilder: (ctx, index) => MealItem(
          onSelectMeal: () {
            _showDetails(context, meals[index]);
          },
          meal: meals[index],
        ),
        itemCount: meals.length,
      );
    }

    if (title == null) {
      return mainContent;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: mainContent,
    );
  }
}

//The callback function has to be of the same type with the parameter it is passed to to enable it to be passed as 
//a pointer 