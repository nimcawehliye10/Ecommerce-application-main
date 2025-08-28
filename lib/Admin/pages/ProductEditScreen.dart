import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../controllers/product_provider.dart';
import '../models/product_model.dart';

class ProductEditScreen extends StatefulWidget {
  final Product? product;
  final bool isEdit;
  final ProductProvider provider;
  const ProductEditScreen({Key? key, this.product, required this.isEdit, required this.provider}) : super(key: key);

  @override
  State<ProductEditScreen> createState() => _ProductEditScreenState();
}

class _ProductEditScreenState extends State<ProductEditScreen> {
  final formKey = GlobalKey<FormState>();
  late String title;
  late String description;
  late String price;
  late String stock;
  Category? selectedCategory;
  List<File> imageFiles = [];
  List<String> imageLabels = [];
  final List<String> labelOptions = ['front', 'side', 'back'];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    title = widget.product?.title ?? '';
    description = widget.product?.description ?? '';
    price = widget.product != null ? widget.product!.price.toString() : '';
    stock = widget.product != null ? widget.product!.stock.toString() : '';
    selectedCategory = widget.product?.category;
  }

  @override
  Widget build(BuildContext context) {
    final provider = widget.provider;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Product' : 'Add Product'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imageFiles.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Selected Images & Labels:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 170,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: imageFiles.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 16),
                            itemBuilder: (context, index) {
                              return Container(
                                width: 120,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.13),
                                      spreadRadius: 1,
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.file(
                                            imageFiles[index],
                                            height: 80,
                                            width: 100,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                          top: 2,
                                          right: 2,
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                imageFiles.removeAt(index);
                                                imageLabels.removeAt(index);
                                              });
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.8),
                                                shape: BoxShape.circle,
                                              ),
                                              padding: const EdgeInsets.all(2),
                                              child: const Icon(Icons.close, size: 16, color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.blue.shade300),
                                        borderRadius: BorderRadius.circular(8),
                                        color: Colors.blue.shade50,
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          isExpanded: true,
                                          value: imageLabels[index],
                                          icon: const Icon(Icons.arrow_drop_down, color: Colors.blue),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                          dropdownColor: Colors.white,
                                          items: labelOptions
                                              .map((label) => DropdownMenuItem(
                                                    value: label,
                                                    child: Text(
                                                      label.toUpperCase(),
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ))
                                              .toList(),
                                          onChanged: (val) {
                                            if (val != null) {
                                              setState(() {
                                                imageLabels[index] = val;
                                              });
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Image ${index + 1}',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                TextButton.icon(
                  onPressed: isLoading
                      ? null
                      : () async {
                          final picked = await ImagePicker().pickMultiImage();
                          if (picked.isNotEmpty) {
                            setState(() {
                              imageFiles.addAll(picked.map((x) => File(x.path)));
                              imageLabels.addAll(List.generate(picked.length, (i) => labelOptions[i < labelOptions.length ? i : 1]));
                            });
                          }
                        },
                  icon: const Icon(Icons.add),
                  label: const Text('Add another image'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  initialValue: title,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    prefixIcon: Icon(Icons.title),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  onSaved: (v) => title = v ?? '',
                ),
                const SizedBox(height: 14),
                TextFormField(
                  initialValue: description,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    prefixIcon: Icon(Icons.description_outlined),
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                  onSaved: (v) => description = v ?? '',
                ),
                const SizedBox(height: 14),
                TextFormField(
                  initialValue: price,
                  decoration: const InputDecoration(
                    labelText: 'Price',
                    prefixIcon: Icon(Icons.attach_money),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  onSaved: (v) => price = v ?? '',
                ),
                const SizedBox(height: 14),
                TextFormField(
                  initialValue: stock,
                  decoration: const InputDecoration(
                    labelText: 'Stock',
                    prefixIcon: Icon(Icons.inventory_2_outlined),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  onSaved: (v) => stock = v ?? '',
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<Category>(
                  value: selectedCategory,
                  items: provider.categories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat.name),
                          ))
                      .toList(),
                  onChanged: (cat) => setState(() => selectedCategory = cat),
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.category_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v == null ? 'Required' : null,
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: isLoading ? null : () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      icon: isLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : Icon(widget.isEdit ? Icons.save_outlined : Icons.add_box_outlined),
                      label: Text(widget.isEdit ? 'Update' : 'Add'),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (formKey.currentState?.validate() ?? false) {
                                formKey.currentState?.save();
                                setState(() => isLoading = true);
                                bool success;
                                if (widget.isEdit && widget.product != null) {
                                  success = await provider.updateProduct(
                                    slug: widget.product!.slug,
                                    title: title,
                                    description: description,
                                    price: double.tryParse(price) ?? 0,
                                    categoryId: selectedCategory?.id,
                                    stock: int.tryParse(stock) ?? 0,
                                    imageFiles: imageFiles.isNotEmpty ? imageFiles : null,
                                    labels: imageFiles.isNotEmpty ? imageLabels : null,
                                  );
                                } else {
                                  success = await provider.createProduct(
                                    title: title,
                                    description: description,
                                    price: double.tryParse(price) ?? 0,
                                    categoryId: selectedCategory?.id ?? '',
                                    stock: int.tryParse(stock) ?? 0,
                                    imageFiles: imageFiles,
                                    labels: imageLabels,
                                  );
                                }
                                setState(() => isLoading = false);
                                if (success) {
                                  Navigator.pop(context);
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(widget.isEdit ? 'Product updated successfully!' : 'Product created successfully!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  }
                                } else {
                                  if (mounted && provider.error != null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(provider.error!),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                }
                              }
                            },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 