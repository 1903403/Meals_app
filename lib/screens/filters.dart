import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_2/widgets/switch_list_tile_item.dart';
import 'package:meals_2/providers/filters_provider.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({
    super.key,
  });
  
  // var _glutenFreeFilterSet = false;
  // var _lactoseFreeFilterSet = false;
  // var _vegetarianFilterSet = false;
  // var _veganFilterSet = false;

  // @override
  // void initState() {
  //   super.initState();
  //   final activeFilters = ref.read(filtersProvider);
  //   _glutenFreeFilterSet = activeFilters[Filters.glutenFree]!;
  //   _lactoseFreeFilterSet = activeFilters[Filters.lactoseFree]!;
  //   _vegetarianFilterSet = activeFilters[Filters.vegetarian]!;
  //   _veganFilterSet = activeFilters[Filters.vegan]!;
  // }
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filtersProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Filters"),
      ),
      // body: PopScope(
      //   canPop: false,
      //   onPopInvokedWithResult: (bool didPop, dynamic result) {
      //     if (didPop) return;
      //     ref.read(filtersProvider.notifier).setFilters({
      //       Filters.glutenFree: _glutenFreeFilterSet,
      //       Filters.lactoseFree: _lactoseFreeFilterSet,
      //       Filters.vegetarian: _vegetarianFilterSet,
      //       Filters.vegan: _veganFilterSet,
      //     });
      //     Navigator.of(context).pop();
      //   },
      body: Column(
        children: [
          SwitchListTileItem(
            title: "Gluten-Free",
            subtitle: "Only include gluten-free meals",
            value: activeFilters[Filters.glutenFree]!,
            onChanged: (isChecked) {
              ref.read(filtersProvider.notifier).setFilter(Filters.glutenFree, isChecked);
              // setState(() {
              //   _glutenFreeFilterSet = isChecked;
              //   print(
              //       "Gluten-Free filter set to: $_glutenFreeFilterSet"); // Debug print
              // });
            },
          ),
          SwitchListTileItem(
            title: "Lactose-Free",
            subtitle: "Only include lactose-free meals",
            value: activeFilters[Filters.lactoseFree]!,
            onChanged: (isChecked) {
              ref.read(filtersProvider.notifier).setFilter(Filters.lactoseFree, isChecked);
              // setState(() {
              //   _glutenFreeFilterSet = isChecked;
              //   print(
              //       "Gluten-Free filter set to: $_glutenFreeFilterSet"); // Debug print
              // });
            },
          ),
          SwitchListTileItem(
            title: "Vegetarian",
            subtitle: "Only include vegetarian meals",
             value: activeFilters[Filters.vegetarian]!,
            onChanged: (isChecked) {
              ref.read(filtersProvider.notifier).setFilter(Filters.vegetarian, isChecked);
              // setState(() {
              //   _glutenFreeFilterSet = isChecked;
              //   print(
              //       "Gluten-Free filter set to: $_glutenFreeFilterSet"); // Debug print
              // });
            },
          ),
          SwitchListTileItem(
            title: "Vegan",
            subtitle: "Only include vegan meals",
             value: activeFilters[Filters.vegan]!,
            onChanged: (isChecked) {
              ref.read(filtersProvider.notifier).setFilter(Filters.vegan, isChecked);
              // setState(() {
              //   _glutenFreeFilterSet = isChecked;
              //   print(
              //       "Gluten-Free filter set to: $_glutenFreeFilterSet"); // Debug print
              // });
            },
          ),
        ],
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:meals_2/widgets/switch_list_tile_item.dart';

// class FiltersScreen extends StatefulWidget {
//   const FiltersScreen({super.key});

//   @override
//   State<FiltersScreen> createState() {
//     return _FiltersScreenState();
//   }
// }

// class _FiltersScreenState extends State<FiltersScreen> {
//   var _glutenFreeFilterSet = false;
//   var _lactoseFreeFilterSet = false;
//   var _vegetarianFilterSet = false;
//   var _veganFilterSet = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Your Filters"),
//       ),
//       // drawer: MainDrawer(
//       //   onSelectScreen: (identifier) {
//       //     Navigator.of(context).pop();
//       //     if (identifier == "meals") {
//       //       Navigator.of(context).pushReplacement(
//       //         MaterialPageRoute(
//       //           builder: (ctx) => const TabsScreen(),
//       //         ),
//       //       );
//       //     }
//       //   },
//       // ),
//       body: Column(
//         children: [
//           SwitchListTileItem(
//             title: "Gluten-Free",
//             subtitle: "only include gluten-free meals",
//             value: _glutenFreeFilterSet,
//             onChanged: (isChecked) {},
//           ),
//           SwitchListTile(
//             value: _lactoseFreeFilterSet,
//             onChanged: (isChecked) {
//               setState(() {
//                 _lactoseFreeFilterSet = isChecked;
//               });
//             },
//             title: Text(
//               "Lactose-Free",
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             subtitle: Text(
//               "Only include lactose-free meals",
//               style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             activeColor: Theme.of(context).colorScheme.tertiary,
//           ),
//           SwitchListTile(
//             value: _vegetarianFilterSet,
//             onChanged: (isChecked) {
//               setState(() {
//                 _vegetarianFilterSet = isChecked;
//               });
//             },
//             title: Text(
//               "Vegetarian-Free",
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             subtitle: Text(
//               "Only include vegetarian-free meals",
//               style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             activeColor: Theme.of(context).colorScheme.tertiary,
//           ),
//           SwitchListTile(
//             value: _veganFilterSet,
//             onChanged: (isChecked) {
//               setState(() {
//                 _veganFilterSet = isChecked;
//               });
//             },
//             title: Text(
//               "Vegan-Free",
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             subtitle: Text(
//               "Only include vegan-free meals",
//               style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             activeColor: Theme.of(context).colorScheme.tertiary,
//           ),
//         ],
//       ),
//     );
//   }
// }
