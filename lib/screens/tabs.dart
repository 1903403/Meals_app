import 'package:flutter/material.dart';
import 'package:meals_2/models/meal.dart';
import 'package:meals_2/screens/categories.dart';
import 'package:meals_2/screens/filters.dart';
import 'package:meals_2/screens/meals.dart';
import 'package:meals_2/widgets/main_drawer.dart';
// import 'package:meals_2/providers/meals_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_2/providers/favorites_provider.dart';
import 'package:meals_2/providers/filters_provider.dart';

const kInitialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegetarian: false,
  Filters.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  List<Meal> favoriteMeals = [];

  // void _showInfoMessage(String message) {
  //   ScaffoldMessenger.of(context).clearSnackBars();
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(message),
  //     ),
  //   );
  // }

  // void _selectFavorite(Meal meal) {
  //   final isExisting = favoriteMeals.contains(meal);
  //   if (isExisting) {
  //     setState(() {
  //       favoriteMeals.remove(meal);
  //       _showInfoMessage("Meal is no longer a favorite");
  //     });
  //   } else {
  //     setState(() {
  //       favoriteMeals.add(meal);
  //       _showInfoMessage("Marked as favorite");
  //     });
  //   }
  // }

  int _selectedPageIndex = 0;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }
  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == "filters") {
      await Navigator.of(context).push<Map<Filters, bool>>(
        MaterialPageRoute(
          builder: (ctx) => const FiltersScreen(),
        ),
      );
      
    }
  }

  @override
  Widget build(BuildContext context) {
    // final meals = ref.watch(mealsProvider);
    // final activeFilters = ref.watch(filtersProvider);// to listen and rebuild tabs screen if a filter is altered 
    //so that it doesn't use the settings of a former filter for the present one
    
    List<Meal> availableMeals = ref.watch(filteredMealsProvider);
    String activePageTitle = "Categories";
    Widget activePage = CategoriesScreen(
      // onToggleFavorite: _selectFavorite,
      availableMeals: availableMeals,
    );
    final favorites = ref.watch(favoritesMealsProvider);
    if (_selectedPageIndex == 1) {
      activePageTitle = "Your Favorites";
      activePage = MealsScreen(
        meals: favorites,
        // onToggleFavorite: _selectFavorite,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(
        onSelectScreen: _setScreen,
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(
                Icons.set_meal,
              ),
              label: "Categories"),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.star,
              ),
              label: "Favorites"),
        ],
      ),
      body: activePage,
    );
  }
}
