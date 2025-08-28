import 'dart:io';
import 'package:ecommerce_app/Admin/controllers/product_providerT.dart';
import 'package:ecommerce_app/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

class ProductTestScreen extends StatefulWidget {
  const ProductTestScreen({super.key});
  @override
  State<ProductTestScreen> createState() => _ProductTestScreenState();
}

class _ProductTestScreenState extends State<ProductTestScreen> {
  final tCtrl = TextEditingController();
  final dCtrl = TextEditingController();
  final pCtrl = TextEditingController();
  final sCtrl = TextEditingController();

  List<XFile> images = [];
  List<String> imageLabels = []; // tracks label per image

  bool busy = false;
  String? selectedCategoryId;
  String? selectedCategoryName;

  final List<String> labelOptions = ['front', 'side', 'back'];

  Future<void> pickImages() async {
    final picked = await ImagePicker().pickMultiImage(
      imageQuality: 80,
      maxWidth: 1920,
      maxHeight: 1080,
    );
    if (picked.isNotEmpty) {
      images = picked;
      // Reset labels on new picks; default to 'front' for first image, then 'side', 'back', 'side' ...
      imageLabels = List.generate(
          images.length, (i) => labelOptions[i < labelOptions.length ? i : 1]);

      // Debug: Print file info
      for (int i = 0; i < images.length; i++) {
        final file = File(images[i].path);
        final fileSize = await file.length();
        debugPrint(
            'Image ${i + 1}: ${images[i].name}, Size: ${fileSize} bytes, Path: ${images[i].path}');
      }

    setState(() {});
    }
  }

  Future<void> pickCategoryDialog() async {
    final prov = Provider.of<ProductProvidert>(context, listen: false);
    if (prov.categories.isEmpty) {
      try {
        await prov.fetchCategories();
      } catch (e) {
        debugPrint('Failed to load categories: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load categories: $e')));
        }
        return;
      }
    }

    String? tempSelected = selectedCategoryId;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Category'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      value: tempSelected,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(),
                      ),
                      items: prov.categories
                          .map((cat) => DropdownMenuItem<String>(
                                value: cat['_id'],
                                child: Text(cat['name']),
                              ))
                          .toList(),
                      onChanged: (val) {
                        setDialogState(() {
                          tempSelected = val;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Select'),
                ),
              ],
            );
          },
        );
      },
    );

    if (tempSelected != null) {
      setState(() {
        selectedCategoryId = tempSelected;
        selectedCategoryName =
            prov.categories.firstWhere((c) => c['_id'] == tempSelected)['name'];
      });
    }
  }

  Future<void> submit() async {
    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please pick at least one image.')));
      return;
    }
    if (tCtrl.text.isEmpty ||
        dCtrl.text.isEmpty ||
        pCtrl.text.isEmpty ||
        sCtrl.text.isEmpty ||
        selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All fields are required.')));
      return;
    }

    double? price;
    int? stock;
    try {
      price = double.parse(pCtrl.text);
      stock = int.parse(sCtrl.text);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Price and Stock must be valid numbers.')));
      return;
    }

    setState(() => busy = true);

    try {
      await Provider.of<ProductProvidert>(context, listen: false).createProduct(
        title: tCtrl.text,
        description: dCtrl.text,
        price: price,
        categoryId: selectedCategoryId!,
        stock: stock,
        images: images,
        labels: imageLabels,
      );
      debugPrint('Product submission successful.');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Product created successfully.')));
      }
    } catch (e) {
      debugPrint('Error submitting product: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      images.clear();
      imageLabels.clear();
      busy = false;
      tCtrl.clear();
      dCtrl.clear();
      pCtrl.clear();
      sCtrl.clear();
      selectedCategoryId = null;
      selectedCategoryName = null;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    Provider.of<ProductProvidert>(context, listen: false).fetchProducts();
    Provider.of<ProductProvidert>(context, listen: false).fetchCategories();
  }

  @override
  Widget build(BuildContext c) {
    final prov = Provider.of<ProductProvidert>(c);
    return Scaffold(
      appBar: AppBar(title: const Text('Product Test')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          TextField(
              controller: tCtrl,
              decoration: const InputDecoration(labelText: 'Title')),
          TextField(
              controller: dCtrl,
              decoration: const InputDecoration(labelText: 'Desc')),
          TextField(
              controller: pCtrl,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number),
          TextField(
              controller: sCtrl,
              decoration: const InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number),
          GestureDetector(
            onTap: pickCategoryDialog,
            child: AbsorbPointer(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Category',
                  hintText: 'Select Category',
                  suffixIcon: const Icon(Icons.arrow_drop_down),
                ),
                controller:
                    TextEditingController(text: selectedCategoryName ?? ''),
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (images.isNotEmpty)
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
                    height: 200, // Increased height to accommodate dropdown
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return Container(
                          width: 140, // Increased width
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(File(images[index].path),
                                      height: 70,
                                      width: 120,
                                      fit: BoxFit.cover),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Select Label:',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.blue.shade300),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.blue.shade50,
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      value: imageLabels[index],
                                      icon: const Icon(Icons.arrow_drop_down,
                                          color: Colors.blue),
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
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          TextButton.icon(
              onPressed: pickImages,
              icon: const Icon(Icons.image),
              label: const Text('Pick Images')),
          const SizedBox(height: 10),
          ElevatedButton(
              onPressed: busy ? null : submit,
              child: busy
                  ? const CircularProgressIndicator()
                  : const Text('Create')),
          const Divider(),
          ...prov.products.take(20).map((p) {
            return ListTile(
            title: Text(p.title),
            subtitle: Text('\$${p.price} • stock:${p.stock}'),
            leading: p.images.isNotEmpty
                  ? Image.network(
                      '$baseUrl${p.images.first}',
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                    )
              : const Icon(Icons.image),
            );
          }),
        ]),
      ),
    );
  }
}
