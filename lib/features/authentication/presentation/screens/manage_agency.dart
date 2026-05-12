import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tpa/core/services/agency_service.dart';
import 'package:tpa/core/utils/media_picker.dart';
import 'package:tpa/features/authentication/data/models/agency_model.dart';


class ManageAgenciesScreen extends StatefulWidget {
  const ManageAgenciesScreen({super.key});

  @override
  State<ManageAgenciesScreen> createState() =>
      _ManageAgenciesScreenState();
}

class _ManageAgenciesScreenState extends State<ManageAgenciesScreen> {
  final AgencyService service = AgencyService();

  List<AgencyModel> allAgencies = [];
  List<AgencyModel> filteredAgencies = [];

  final TextEditingController searchController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAgencies();
  }

  /// =========================
  /// LOAD DATA
  /// =========================
  Future<void> loadAgencies() async {
    final data = await service.getAgencies();

    setState(() {
      allAgencies = data;
      filteredAgencies = data;
      loading = false;
    });
  }

  /// =========================
  /// FILTER
  /// =========================
  void filter(String query) {
    final q = query.toLowerCase();

    final results = allAgencies.where((a) {
      return a.name.toLowerCase().contains(q) ||
          a!.location.toLowerCase().contains(q) ||
          a.services.toLowerCase().contains(q);
    }).toList();

    setState(() => filteredAgencies = results);
  }

  /// =========================
  /// ADD / EDIT DIALOG
  /// =========================
  void openAddEditDialog({AgencyModel? agency}) {
    final nameController = TextEditingController(text: agency?.name);
    final locationController = TextEditingController(text: agency?.location);
    final descriptionController =
        TextEditingController(text: agency?.description);
    final servicesController =
        TextEditingController(text: agency?.services);
    final phoneController = TextEditingController(text: agency?.phone);
    final whatsappController = TextEditingController(text: agency?.whatsapp);
    final websiteController = TextEditingController(text: agency?.website);

    File? selectedImage;

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text(
                agency == null ? "Add Travel Agency" : "Edit Travel Agency",
              ),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration:
                          const InputDecoration(labelText: "Agency Name"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: locationController,
                      decoration:
                          const InputDecoration(labelText: "Location"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration:
                          const InputDecoration(labelText: "Description"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: servicesController,
                      decoration: const InputDecoration(
                        labelText: "Services (comma separated)",
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: phoneController,
                      decoration:
                          const InputDecoration(labelText: "Phone Number"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: whatsappController,
                      decoration:
                          const InputDecoration(labelText: "WhatsApp Number"),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: websiteController,
                      decoration:
                          const InputDecoration(labelText: "Website (optional)"),
                    ),

                    const SizedBox(height: 15),

                    /// IMAGE PICKER
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image),
                      label: const Text("Upload Image"),
                      onPressed: () async {
                        selectedImage = await MediaPicker.pickImage();
                        setStateDialog(() {});
                      },
                    ),

                    const SizedBox(height: 10),

                    /// IMAGE PREVIEW
                    if (selectedImage != null)
                      Image.file(selectedImage!, height: 120)
                    else if (agency != null &&
                        agency.imagePath.isNotEmpty)
                      Image.file(File(agency.imagePath), height: 120),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () async {
                    final newAgency = AgencyModel(
                      id: agency?.id,
                      name: nameController.text.trim(),
                      location: locationController.text.trim(),
                      description: descriptionController.text.trim(),
                      services: servicesController.text.trim(),
                      imagePath:
                          selectedImage?.path ??
                          agency?.imagePath ??
                          "",
                      phone: phoneController.text.trim(),
                      whatsapp: whatsappController.text.trim(),
                      website: websiteController.text.trim(),
                    );

                    if (agency == null) {
                      await service.addAgency(newAgency);
                    } else {
                      await service.updateAgency(newAgency);
                    }

                    Navigator.pop(context);
                    loadAgencies();
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// =========================
  /// DELETE
  /// =========================
  Future<void> deleteAgency(int id) async {
    await service.deleteAgency(id);
    loadAgencies();
  }

  /// =========================
  /// UI
  /// =========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Travel Agencies")),

      floatingActionButton: FloatingActionButton(
        onPressed: () => openAddEditDialog(),
        child: const Icon(Icons.add),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// 🔍 SEARCH BAR
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: searchController,
                    onChanged: filter,
                    decoration: InputDecoration(
                      hintText: "Search agencies...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: searchController.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();
                                filter("");
                              },
                            ),
                    ),
                  ),
                ),

                /// LIST
                Expanded(
                  child: filteredAgencies.isEmpty
                      ? const Center(child: Text("No agencies found"))
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredAgencies.length,
                          itemBuilder: (context, index) {
                            final a = filteredAgencies[index];

                            return Card(
                              color: Colors.white10,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: ListTile(
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: a.imagePath.isNotEmpty
                                      ? Image.file(
                                          File(a.imagePath),
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        )
                                      : Container(
                                          width: 50,
                                          height: 50,
                                          color: Colors.grey[800],
                                          child: const Icon(Icons.business),
                                        ),
                                ),
                                title: Text(a.name),
                                subtitle: Text(a.location),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit),
                                      onPressed: () =>
                                          openAddEditDialog(agency: a),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () =>
                                          deleteAgency(a.id!),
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
    );
  }
}