import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'item_model.dart';

class Lab93Screen extends StatefulWidget {
  @override
  _Lab93ScreenState createState() => _Lab93ScreenState();
}

class _Lab93ScreenState extends State<Lab93Screen> {
  List<Item> _allItems = [];
  List<Item> _filteredItems = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_filterItems);
  }

  Future<File> _getFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/crud_db.json');
  }

  Future<void> _loadData() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        final String jsonString = await file.readAsString();
        final List<dynamic> jsonResponse = jsonDecode(jsonString);
        setState(() {
          _allItems = jsonResponse.map((data) => Item.fromJson(data)).toList();
          _filteredItems = List.from(_allItems);
        });
      }
    } catch (e) {
      print("Error loading CRUD DB: $e");
    }
  }

  Future<void> _saveData() async {
    try {
      final file = await _getFile();
      final String jsonString = jsonEncode(_allItems.map((item) => item.toJson()).toList());
      await file.writeAsString(jsonString);
    } catch (e) {
      print("Error saving CRUD DB: $e");
    }
  }

  void _filterItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems = _allItems.where((item) {
        return item.name.toLowerCase().contains(query) ||
               item.description.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _showItemDialog([Item? item]) {
    final _nameController = TextEditingController(text: item?.name ?? '');
    final _descController = TextEditingController(text: item?.description ?? '');
    final _priceController = TextEditingController(text: item?.price.toString() ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item == null ? 'Add Item' : 'Edit Item'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: _descController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: _priceController,
                  decoration: InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = _nameController.text;
                final desc = _descController.text;
                final price = double.tryParse(_priceController.text) ?? 0.0;

                if (name.isNotEmpty) {
                  setState(() {
                    if (item == null) {
                      _allItems.add(Item(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: name,
                        description: desc,
                        price: price,
                      ));
                    } else {
                      item.name = name;
                      item.description = desc;
                      item.price = price;
                    }
                    _filterItems();
                  });
                  _saveData();
                  Navigator.pop(context);
                }
              },
              child: Text('Save'),
            )
          ],
        );
      },
    );
  }

  void _deleteItem(Item item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete Item'),
          content: Text('Are you sure you want to delete ${item.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _allItems.remove(item);
                  _filterItems();
                });
                _saveData();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('Delete', style: TextStyle(color: Colors.white)),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lab 9.3: CRUD Mini DB')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredItems.length,
              itemBuilder: (context, index) {
                final item = _filteredItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('${item.description} - \$${item.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showItemDialog(item),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteItem(item),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showItemDialog(),
        child: Icon(Icons.add),
      ),
    );
  }
}
