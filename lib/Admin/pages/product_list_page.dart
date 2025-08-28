import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/product_provider.dart';
import '../models/product_model.dart';
import '../../constant/constant.dart';
import 'package:image_picker/image_picker.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  String _search = '';
  bool _isDialogLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProductProvider>(context, listen: false);
      provider.fetchProducts();
      provider.fetchCategories();
    });
  }

  void _showProductDialog({Product? product, required bool isEdit}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => ProductEditScreen(
          product: product,
          isEdit: isEdit,
          provider: Provider.of<ProductProvider>(context, listen: false),
        ),
      ),
    );
  }

  void _showAddImagesDialog(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => AddImagesScreen(
          product: product,
          provider: Provider.of<ProductProvider>(context, listen: false),
        ),
      ),
    );
  }

  Color _rowColor(int index) => index % 2 == 0 ? const Color(0xFFF8FAFC) : Colors.white;

  void _showDeleteConfirmDialog(Product product) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Product'),
          content: Text('Are you sure you want to delete "${product.title}"? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                final provider = Provider.of<ProductProvider>(context, listen: false);
                final success = await provider.deleteProduct(product.slug);
                if (!mounted) return;
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(success 
                        ? 'Product deleted successfully!' 
                        : provider.error ?? 'Failed to delete product'),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Delete', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        final products = provider.products.where((p) =>
          p.title.toLowerCase().contains(_search.toLowerCase()) ||
          (p.category?.name.toLowerCase().contains(_search.toLowerCase()) ?? false)
        ).toList();
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            title: const Text(
              "Product List",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
                                  actions: [
              Tooltip(
                message: 'Add Product',
                child: GestureDetector(
                  onTap: () => _showProductDialog(isEdit: false),
                  child: Container(
                    margin: const EdgeInsets.only(right: 16),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                      ),
                                        borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF667EEA).withAlpha(77),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                                      ),
                                      child: const Icon(
                      Icons.add_box_outlined,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Search Bar
                Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(13),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (v) => setState(() => _search = v),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF64748B),
                      ),
                      hintText: "Search products by title or category...",
                      hintStyle: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 14,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                if (provider.isLoading)
                  const Center(child: CircularProgressIndicator()),
                if (provider.error != null)
                  Center(child: Text(provider.error!, style: const TextStyle(color: Colors.red))),
                if (!provider.isLoading && provider.error == null)
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(13),
                            blurRadius: 20,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
                            dataRowColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
                              if (states.contains(WidgetState.selected)) {
                                return Colors.blue.withAlpha(20);
                              }
                              return Colors.transparent;
                            }),
                            columns: const [
                              DataColumn(
                                label: Text(
                                  "Image",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "Title",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "Category",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "Price",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "Stock",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "Actions",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                            ],
                            rows: List.generate(products.length, (index) {
                              final product = products[index];
                              return DataRow(
                                color: WidgetStateProperty.all(_rowColor(index)),
                                cells: [
                                  DataCell(
                                    Image.network(
                                      (product.images.isNotEmpty && (product.images[0] is String || product.images[0]['url'] != null && product.images[0]['url'].toString().isNotEmpty))
                                          ? (product.images[0] is String
                                              ? "$baseUrlUploads${product.images[0]}"
                                              : "$baseUrlUploads${product.images[0]['url']}")
                                          : 'https://via.placeholder.com/150',
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 36, color: Colors.grey),
                                    ),
                                  ),
                                  DataCell(Text(product.title)),
                                  DataCell(Text(product.category?.name ?? '-')),
                                  DataCell(Text(product.price.toStringAsFixed(2))),
                                  DataCell(Text(product.stock.toString())),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // Edit Button
                                        Tooltip(
                                          message: 'Edit Product',
                                          child: IconButton(
                                            icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                                            onPressed: () => _showProductDialog(product: product, isEdit: true),
                                          ),
                                        ),
                                        // Add Images Button
                                        Tooltip(
                                          message: 'Add Images',
                                          child: IconButton(
                                            icon: const Icon(Icons.add_photo_alternate, color: Colors.green, size: 20),
                                            onPressed: () => _showAddImagesDialog(product),
                                          ),
                                        ),
                                        // Delete Button
                                        Tooltip(
                                          message: 'Delete Product',
                                          child: IconButton(
                                            icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                                            onPressed: () => _showDeleteConfirmDialog(product),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
                      ),
                    );
                  },
    );
  }
}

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
                          height: 120,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: imageFiles.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 16),
                            itemBuilder: (context, index) {
                              return Container(
                                width: 220,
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
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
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
                                    const SizedBox(width: 8),
                                    Expanded(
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

class AddImagesScreen extends StatefulWidget {
  final Product product;
  final ProductProvider provider;
  const AddImagesScreen({Key? key, required this.product, required this.provider}) : super(key: key);

  @override
  State<AddImagesScreen> createState() => _AddImagesScreenState();
}

class _AddImagesScreenState extends State<AddImagesScreen> {
  List<File> imageFiles = [];
  List<String> imageLabels = [];
  final List<String> labelOptions = ['front', 'side', 'back'];
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final provider = widget.provider;
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Images to ${widget.product.title}'),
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
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: imageFiles.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            return Container(
                              width: 220,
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
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                  const SizedBox(width: 8),
                                  Expanded(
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
                        : const Icon(Icons.add_photo_alternate),
                    label: const Text('Add Images'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    onPressed: isLoading
                        ? null
                        : () async {
                            if (imageFiles.isEmpty) return;
                            setState(() => isLoading = true);
                            final success = await provider.addProductImages(
                              slug: widget.product.slug,
                              imageFiles: imageFiles,
                              labels: imageLabels,
                            );
                            setState(() => isLoading = false);
                            if (success) {
                              Navigator.pop(context);
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Images added successfully!'),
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
                          },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}          