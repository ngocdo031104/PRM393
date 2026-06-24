import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'item_model.dart';

class Lab92Screen extends StatefulWidget {
  @override
  _Lab92ScreenState createState() => _Lab92ScreenState();
}

class _Lab92ScreenState extends State<Lab92Screen> {
  List<Item> _items = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<File> _getFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/local_items.json');
  }

  Future<void> _loadData() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        final String jsonString = await file.readAsString();
        final List<dynamic> jsonResponse = jsonDecode(jsonString);
        setState(() {
          _items = jsonResponse.map((data) => Item.fromJson(data)).toList();
        });
      }
    } catch (e) {
      print("Error loading local JSON: $e");
    }
  }

  Future<void> _saveData() async {
    try {
      final file = await _getFile();
      final String jsonString = jsonEncode(_items.map((item) => item.toJson()).toList());
      await file.writeAsString(jsonString);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Data saved to local storage!')),
        );
      }
    } catch (e) {
      print("Error saving local JSON: $e");
    }
  }

  void _addItem() {
    if (_nameController.text.isNotEmpty && _priceController.text.isNotEmpty) {
      setState(() {
        _items.add(Item(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameController.text,
          description: "Locally added item",
          price: double.tryParse(_priceController.text) ?? 0.0,
        ));
        _nameController.clear();
        _priceController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lab 9.2: Storage JSON')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: 'Item Name'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _priceController,
                    decoration: InputDecoration(labelText: 'Price'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: _addItem,
                )
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _saveData,
            child: Text('Save to Local Storage'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('Price: \$${item.price.toStringAsFixed(2)}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
