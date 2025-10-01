import 'dart:io';
import 'package:contact_app/app_color.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'home Screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> contacts = [];
  File? selectedImage;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void _showAddContactSheet() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();

    selectedImage = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                top: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Card(
                    color: AppColor.darkBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: GestureDetector(
                        onTap: () async {
                          final ImagePicker picker = ImagePicker();
                          final XFile? image = await picker.pickImage(
                              source: ImageSource.gallery);
                          if (image != null) {
                            setModalState(() {
                              selectedImage = File(image.path);
                            });
                          }
                        },
                        child: CircleAvatar(
                          radius: 25,
                          backgroundImage: selectedImage != null
                              ? FileImage(selectedImage!)
                              : null,
                          child: selectedImage == null
                              ? const Icon(Icons.image,
                              size: 30, color: AppColor.white)
                              : null,
                        ),
                      ),
                      title: Text(
                        nameController.text.isEmpty
                            ? "User Name"
                            : nameController.text,
                        style: const TextStyle(color: AppColor.white),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            emailController.text.isEmpty
                                ? "example@email.com"
                                : emailController.text,
                            style: const TextStyle(color: AppColor.white),
                          ),
                          Text(
                            phoneController.text.isEmpty
                                ? "200000000000"
                                : phoneController.text,
                            style: const TextStyle(color: AppColor.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: "Enter User Name",
                      filled: true,
                    ),
                    onChanged: (_) => setModalState(() {}),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      hintText: "Enter User Email",
                      filled: true,
                    ),
                    onChanged: (_) => setModalState(() {}),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      hintText: "Enter User Phone",
                      filled: true,
                    ),
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => setModalState(() {}),
                  ),
                  const SizedBox(height: 16),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.white,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      if (nameController.text.isNotEmpty &&
                          emailController.text.isNotEmpty &&
                          phoneController.text.isNotEmpty) {
                        setState(() {
                          contacts.add({
                            "name": nameController.text,
                            "email": emailController.text,
                            "phone": phoneController.text,
                            "image": selectedImage,
                          });
                        });
                        Navigator.pop(context);
                      }
                    },
                    child: const Text(
                      "Enter user",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _editContact(int index) {
    final TextEditingController nameController =
    TextEditingController(text: contacts[index]["name"]);
    final TextEditingController emailController =
    TextEditingController(text: contacts[index]["email"]);
    final TextEditingController phoneController =
    TextEditingController(text: contacts[index]["phone"]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Contact"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: "Phone"),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  contacts[index] = {
                    "name": nameController.text,
                    "email": emailController.text,
                    "phone": phoneController.text,
                    "image": contacts[index]["image"],
                  };
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.darkBlue,
      appBar: AppBar(
        backgroundColor: AppColor.darkBlue,
        elevation: 0,
        title: Image.asset(
          "assets/image/Group 6.png",
          height: 40,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: contacts.isEmpty
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/Contacts Animations/Loading Animation.json',
              width: 400,
              height: 400,
              repeat: true,
            ),
            const SizedBox(height: 10),
            const Text(
              "There is No Contacts Added Here",
              style: TextStyle(
                fontSize: 16,
                color: AppColor.white,
              ),
            ),
          ],
        )
            : ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return Card(
              color: AppColor.darkBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(
                  vertical: 6, horizontal: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: contacts[index]["image"] != null
                      ? FileImage(contacts[index]["image"])
                      : null,
                  child: contacts[index]["image"] == null
                      ? const Icon(Icons.person,
                      color: AppColor.white)
                      : null,
                ),
                title: Text(
                  contacts[index]["name"]!,
                  style: const TextStyle(color: AppColor.white),
                ),
                subtitle: Text(
                  "${contacts[index]["email"]}\n${contacts[index]["phone"]}",
                  style: const TextStyle(color: AppColor.white),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon:
                      const Icon(Icons.edit, color: Colors.green),
                      onPressed: () => _editContact(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete,
                          color: Colors.red),
                      onPressed: () {
                        setState(() {
                          contacts.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.white,
        onPressed: _showAddContactSheet,
        child: const Icon(Icons.add, color: AppColor.black),
      ),
    );
  }
}