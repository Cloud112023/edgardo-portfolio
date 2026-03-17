import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals_app/screens/tabs.dart';
// import 'package:meals_app/widget/main_drawer.dart';
import 'package:meals_app/provider/filters_provider.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filtersProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Filter'),
      ),

      body: Column(
        children: [
          //Gluten-Free
          SwitchListTile(
            value: activeFilters[Filter.glutenfree]!,
            onChanged: (isChecked) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.glutenfree, isChecked);
            },
            title: Text(
              'Gluen-free',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              'Only include gluten-free meals.',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Colors.white,
              ),
            ),
            thumbColor: WidgetStateProperty.all(Colors.white),
            contentPadding: EdgeInsets.only(left: 34, right: 22),
          ),

          //Lactose-free
          SwitchListTile(
            value: activeFilters[Filter.lactosefree]!,
            onChanged: (isChecked) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.lactosefree, isChecked);
            },
            title: Text(
              'Lactose Free',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              'Only include Lactose-free meals.',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Colors.white,
              ),
            ),
            thumbColor: WidgetStateProperty.all(Colors.white),
            contentPadding: EdgeInsets.only(left: 34, right: 22),
          ),

          //Vegetarian
          SwitchListTile(
            value: activeFilters[Filter.vegetarian]!,
            onChanged: (isChecked) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.vegetarian, isChecked);
            },
            title: Text(
              'Vegetarian Meal',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              'Only include Vegetarian meals.',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Colors.white,
              ),
            ),
            thumbColor: WidgetStateProperty.all(Colors.white),
            contentPadding: EdgeInsets.only(left: 34, right: 22),
          ),

          //vegan
          SwitchListTile(
            value: activeFilters[Filter.vegan]!,
            onChanged: (isChecked) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.vegan, isChecked);
            },
            title: Text(
              'Vegan Food',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              'Only include Vegan meals.',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Colors.white,
              ),
            ),
            thumbColor: WidgetStateProperty.all(Colors.white),
            contentPadding: EdgeInsets.only(left: 34, right: 22),
          ),
        ],
      ),
    );
  }
}
