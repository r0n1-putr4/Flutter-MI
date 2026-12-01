import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Buku", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        actions: [
            IconButton(
              onPressed: () {
                // context.push('/article-edit', extra: widget._dataArticle);
              },
              icon: Icon(Icons.edit, color: Colors.white),
            ),
            IconButton(
              onPressed: (){},
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Image(
              image: NetworkImage(
                "https://cdn.gramedia.com/uploads/items/Pemrograman_Android_Dengan_Flutter_Edisi_2.jpg",
              webHtmlElementStrategy: WebHtmlElementStrategy.prefer
              ),
              width: double.infinity,
              height: 190,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 15),
            Text(
              "Judul Buku Flutter",
              style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Harga : Rp. 150000",style: TextStyle(color: Colors.red),),
                SizedBox(width: 15),
                Text("Stok : 10",style: TextStyle(color: Colors.blue),),

                SizedBox(width: 10),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(textAlign: TextAlign.justify,"Buku ini berisi teknik-teknik yang diperlukan untuk membuat aplikasi Android menggunakan Flutter, salah satu framework atau Software Development Kit SDK untuk pengembangan aplikasi mobile yang dapat berjalan di sistem operasi iOS dan Android. Meskipun Flutter dapat digunakan untuk membuat aplikasi untuk iOS, namun buku ini hanya membahas tentang penggunaan Flutter untuk Android."),
            ),
          ],
        ),
      ),
    );
  }
}
