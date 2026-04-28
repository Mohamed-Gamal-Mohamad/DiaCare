import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/article_cubit.dart';
import '../../data/models/add_article_request_model.dart';
import '../../../auth/presentation/widgets/custom_text_field.dart';

class AddArticleScreen extends StatefulWidget {
  const AddArticleScreen({super.key});

  @override
  State<AddArticleScreen> createState() => _AddArticleScreenState();
}

class _AddArticleScreenState extends State<AddArticleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _categoryController = TextEditingController();
  final _imageUrlController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _categoryController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final request = AddArticleRequestModel(
        title: _titleController.text,
        content: _contentController.text,
        category: _categoryController.text,
        imageUrl: _imageUrlController.text,
        publishDate: DateTime.now().toIso8601String(),
        id: 0,
      );
      context.read<ArticleCubit>().addArticle(request);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Article'),
        centerTitle: true,
      ),
      body: BlocConsumer<ArticleCubit, ArticleState>(
        listener: (context, state) {
          if (state is AddArticleSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Article added successfully!')),
            );
            // Refresh the articles list
            context.read<ArticleCubit>().fetchArticles();
            Navigator.pop(context);
          } else if (state is ArticleFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextField(
                    hintText: 'Title',
                    prefixIcon: Icons.title,
                    controller: _titleController,
                    validator: (value) => value!.isEmpty ? 'Enter title' : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    hintText: 'Category',
                    prefixIcon: Icons.category,
                    controller: _categoryController,
                    validator: (value) => value!.isEmpty ? 'Enter category' : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    hintText: 'Image URL',
                    prefixIcon: Icons.image,
                    controller: _imageUrlController,
                    validator: (value) => value!.isEmpty ? 'Enter image URL' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _contentController,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: 'Content',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(bottom: 100.0),
                        child: Icon(Icons.description),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) => value!.isEmpty ? 'Enter content' : null,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: state is AddArticleLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: state is AddArticleLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'ADD ARTICLE',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
