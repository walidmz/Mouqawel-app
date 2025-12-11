import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/info_panier.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';

class AjouterPanier extends StatefulWidget {
  const AjouterPanier({super.key});

  @override
  State<AjouterPanier> createState() => _AjouterPanierState();
}

class _AjouterPanierState extends State<AjouterPanier> {
  int quantity = 1; // Initialize quantity

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const InfoPanier(),
              const SizedBox(
                height: 25,
              ),
              const Customgreyline(),
              const Customgreyline(),
              Table(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                      width: 0.2, color: Colors.black), // Horizontal borders
                  top: BorderSide(width: 0.2, color: Colors.black),
                  bottom: BorderSide(width: 0.2, color: Colors.black),
                  left: BorderSide(width: 0.2, color: Colors.black),
                  right: BorderSide(width: 0.2, color: Colors.black),
                ),
                children: [
                  TableRow(
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                      ),
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 15),
                          child: Text(
                            "x",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          width: 1,
                        ),
                      ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Produit",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Etanchéité",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Prix",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  TableRow(children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Quantité",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Align(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (quantity > 1)
                                    quantity--; // Decrease quantity
                                });
                              },
                              icon: const Icon(
                                Icons.remove,
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              width: 37,
                              height: 45, // Minimum width for the text field
                              child: TextField(
                                textAlign: TextAlign.center,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  contentPadding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  hintText:
                                      quantity.toString(), // Display quantity
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  quantity++; // Increase quantity
                                });
                              },
                              icon: const Icon(
                                Icons.add,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Sous-Total",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                ],
              ),
              const Customgreyline(),
              const Customgreyline(),
              Table(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                      width: 0.2, color: Colors.black), // Horizontal borders
                  top: BorderSide(width: 0.2, color: Colors.black),
                  bottom: BorderSide(width: 0.2, color: Colors.black),
                  left: BorderSide(width: 0.2, color: Colors.black),
                  right: BorderSide(width: 0.2, color: Colors.black),
                ),
                children: [
                  TableRow(
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                      ),
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 15),
                          child: Text(
                            "x",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(
                          width: 1,
                        )
                      ]),
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                    ),
                    children: const [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "Produit",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "Abonnement Professionel",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                    ),
                    children: const [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "Prix",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "72.00 TND",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                    ),
                    children: [
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "Quantité",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    if (quantity > 1)
                                      quantity--; // Decrease quantity
                                  });
                                },
                                icon: const Icon(
                                  Icons.remove,
                                  size: 20,
                                ),
                              ),
                              SizedBox(
                                width: 37,
                                height: 45, // Minimum width for the text field
                                child: TextField(
                                  textAlign: TextAlign.center,
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    border: const OutlineInputBorder(),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    hintText:
                                        quantity.toString(), // Display quantity
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    quantity++; // Increase quantity
                                  });
                                },
                                icon: const Icon(
                                  Icons.add,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                    ),
                    children: const [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "Sous-Total",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                        child: Text(
                          "72.00 TND",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Customgreyline(),
              const Customgreyline(),
              Table(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                      width: 0.2, color: Colors.black), // Horizontal borders
                  top: BorderSide(width: 0.2, color: Colors.black),
                  bottom: BorderSide(width: 0.2, color: Colors.black),
                  left: BorderSide(width: 0.2, color: Colors.black),
                  right: BorderSide(width: 0.2, color: Colors.black),
                ),
                children: [
                  TableRow(
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                      ),
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 15),
                          child: Text(
                            "x",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          width: 1,
                        )
                      ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Produit",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Abonnement Entreprise",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Prix",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  TableRow(children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Quantité",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Align(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (quantity > 1)
                                    quantity--; // Decrease quantity
                                });
                              },
                              icon: const Icon(
                                Icons.remove,
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              width: 37,
                              height: 45, // Minimum width for the text field
                              child: TextField(
                                textAlign: TextAlign.center,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  contentPadding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  hintText:
                                      quantity.toString(), // Display quantity
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  quantity++; // Increase quantity
                                });
                              },
                              icon: const Icon(
                                Icons.add,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Sous-Total",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                ],
              ),
              const Customgreyline(),
              const Customgreyline(),
              Table(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                      width: 0.2, color: Colors.black), // Horizontal borders
                  top: BorderSide(width: 0.2, color: Colors.black),
                  bottom: BorderSide(width: 0.2, color: Colors.black),
                  left: BorderSide(width: 0.2, color: Colors.black),
                  right: BorderSide(width: 0.2, color: Colors.black),
                ),
                children: [
                  TableRow(
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                      ),
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 5.0, horizontal: 15),
                          child: Text(
                            "x",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          width: 1,
                        )
                      ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Produit",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Abonnement Corporation",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Prix",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  TableRow(children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Quantité",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Align(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (quantity > 1)
                                    quantity--; // Decrease quantity
                                });
                              },
                              icon: const Icon(
                                Icons.remove,
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              width: 37,
                              height: 45, // Minimum width for the text field
                              child: TextField(
                                textAlign: TextAlign.center,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(),
                                  contentPadding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  hintText:
                                      quantity.toString(), // Display quantity
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  quantity++; // Increase quantity
                                });
                              },
                              icon: const Icon(
                                Icons.add,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
                  const TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Sous-Total",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "72.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  iconAlignment: IconAlignment.start,
                  style: ButtonStyle(
                    backgroundColor:
                        WidgetStateProperty.all<Color>(Colors.grey[200]!),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Mettre à jour le panier",
                    style: TextStyle(color: Colors.grey[900]!),
                  ),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              const Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.attach_money,
                      size: 40,
                    ),
                    Text(
                      "Total panier",
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const CustomLine2(),
              Table(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                      width: 0.2, color: Colors.black), // Horizontal borders
                  top: BorderSide(width: 0.2, color: Colors.black),
                  bottom: BorderSide(width: 0.2, color: Colors.black),
                  left: BorderSide(width: 0.2, color: Colors.black),
                  right: BorderSide(width: 0.2, color: Colors.black),
                ),
                children: const [
                  TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Sous-Total",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "288.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "TVA :",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "288.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "Total",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
                      child: Text(
                        "288.00 TND",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ]),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor:
                        WidgetStateProperty.all<Color>(Colors.grey[200]!),
                  ),
                  onPressed: () {},
                  child: Text("Valider la commande",
                      style: TextStyle(color: Colors.grey[900]!)),
                ),
              ),
            ],
          )),
    );
  }
}
