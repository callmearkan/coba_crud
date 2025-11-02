import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'add_edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override 
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Recipe> recipes = [];

  void addOrEditRecipe({Recipe? recipe, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditPage(recipe: recipe),
      ),
    );

    if (result != null && result is Recipe) {
      setState(() {
        if (index == null) {
          recipes.add(result);
        } else {
          recipes[index] = result;
        }
      });
    }
  }

  void deleteRecipe(int index) {
    setState(() {
      recipes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selamat Datang')),
      body: recipes.isEmpty
          ? const Center(child: Text('Belum ada resep'))
          : ListView.builder(
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(recipe.title),
                    subtitle: Text(recipe.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                            onPressed: () => addOrEditRecipe(
                                recipe: recipe, index: index),
                            icon: const Icon(Icons.edit)),
                        IconButton(
                            onPressed: () => deleteRecipe(index),
                            icon: const Icon(Icons.delete)),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addOrEditRecipe(),
        child: const Icon(Icons.add),
      ),
    );
  }
}