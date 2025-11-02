import 'package:flutter/material.dart';
import '../models/recipe.dart';

class AddEditPage extends StatefulWidget {
  final Recipe? recipe;

  const AddEditPage({super.key, this.recipe});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final ingredientsController = TextEditingController();
  final stepsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.recipe != null) {
      titleController.text = widget.recipe!.title;
      descriptionController.text = widget.recipe!.description;
      ingredientsController.text = widget.recipe!.ingredients;
      stepsController.text = widget.recipe!.steps;
    }
  }

  void saveRecipe() {
    final newRecipe = Recipe(
      title: titleController.text,
      description: descriptionController.text,
      ingredients: ingredientsController.text,
      steps: stepsController.text,
    );
    Navigator.pop(context, newRecipe);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.recipe == null ? 'Tambah Resep' : 'Edit Resep')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Judul'),
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
              ),
              TextField(
                controller: ingredientsController,
                decoration: const InputDecoration(labelText: 'Bahan-bahan'),
              ),
              TextField(
                controller: stepsController,
                decoration: const InputDecoration(labelText: 'Cara Masak'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveRecipe,
                child: const Text('Simpan'),
              )
            ],
          ),
        ),
      ),
    );
  }
}