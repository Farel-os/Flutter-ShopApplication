import 'package:flutter/material.dart';
import 'package:flutter_application_1/dashboard/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Produk'),
      ),
      body: Center(
        child: Container(
          decoration: BoxDecoration(boxShadow: const [
            BoxShadow(
              color: Colors.black,
              blurRadius: 6,
              offset: Offset(3, 3),
            ),
            BoxShadow(
                color: Colors.white,
                blurRadius: 0,
                offset: Offset(2, 0),
                spreadRadius: 3),
          ], borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.all(25),
          child: SizedBox(
            width: 340,
            height: 390,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _textboxKodeProduk(),
                  const SizedBox(
                    height: 25,
                  ),
                  _textboxNamaProduk(),
                  const SizedBox(
                    height: 25,
                  ),
                  _textboxHargaProduk(),
                  const SizedBox(
                    height: 50,
                  ),
                  _tombolSimpan()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _textboxKodeProduk() {
    return const TextField(
        decoration: InputDecoration(
            labelText: "Kode Produk",
            labelStyle: TextStyle(color: Colors.lightBlue)));
  }

  _textboxNamaProduk() {
    return const TextField(
        decoration: InputDecoration(
            labelText: "Nama Produk",
            labelStyle: TextStyle(color: Colors.lightBlue)));
  }

  _textboxHargaProduk() {
    return const TextField(
        decoration: InputDecoration(
            labelText: "Harga",
            labelStyle: TextStyle(color: Colors.lightBlue)));
  }

  _tombolSimpan() {
    return Container(
      margin: const EdgeInsets.all(30),
      padding: const EdgeInsets.all(15),
      width: 10,
      child: ElevatedButton(
          onPressed: () {
            String kodeProduk = _kodeProdukTextboxController.text;
            String namaProduk = _namaProdukTextboxController.text;
            int harga = int.parse(_hargaProdukTextboxController.text);
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => ProdukDetail(
                      kodeProduk: kodeProduk,
                      namaProduk: namaProduk,
                      harga: harga,
                    )));
          },
          child: const Text(
            'Simpan',
            style: TextStyle(color: Colors.red),
          )),
    );
  }
}
