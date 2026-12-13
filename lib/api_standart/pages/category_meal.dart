import 'package:belajar_flutter_mi2c/api_standart/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CategoryMeal extends StatefulWidget {
  const CategoryMeal({super.key});

  @override
  State<CategoryMeal> createState() => _CategoryMealState();
}

class _CategoryMealState extends State<CategoryMeal> {
  // Satu variabel untuk menampung Future dan data kategori
  late Future<CategoryModel> _dataMeal;

  // Fungsi mengambil data API
  Future<CategoryModel> _getDataMeal() async {
    try {
      final response = await http.get(
        Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php"),
      );

      // final hasil = modelCategoriesFromJson(response.body);

      return categoryModelFromJson(response.body);
    } catch (e) {
      return throw Exception('Gagal mengambil data');
    }
  }

  // Memanggil API saat halaman dibuka
  @override
  void initState() {
    super.initState();
    _dataMeal = _getDataMeal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kategori Makanan")),

      body: FutureBuilder<CategoryModel>(
        future: _dataMeal,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          // Error
          else if (snapshot.hasError) {
            return Center(child: Text("Terjadi kesalahan mengambil data"));
          }
          // Data kosong
          else if (!snapshot.hasData || snapshot.data!.categories.isEmpty) {
            return Center(child: Text("Tidak ada data kategori"));
          }
          // Menampilkan data
          else {
            final data = snapshot.data!.categories;
            return GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),

              itemCount: data.length,

              itemBuilder: (context, index) {
                Category item = data[index];

                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          child: Image.network(
                            item.strCategoryThumb,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          item.strCategory,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
