
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class AddJobPostScreen extends StatefulWidget {
  const AddJobPostScreen({super.key});

  @override
  State<AddJobPostScreen> createState() => _AddJobPostScreenState();
}

class _AddJobPostScreenState extends State<AddJobPostScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _deliveryController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _freelancersController = TextEditingController();
  final _skillsController = TextEditingController();
  final _durationController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();
  final _lastDateToApplyController = TextEditingController();
  final _clientNameController = TextEditingController();
  final _contactController = TextEditingController();

  String? _selectedCategory, _selectedSubcategory, _experienceLevel, _location, _budgetType;
  List<String> _ipfsHashes = [];
  bool _isUploading = false;
  bool _isSubmitting = false;

  final List<String> categories = ['Design', 'Development', 'Writing', 'Marketing', 'Business'];
  final List<String> subcategories = ['Mobile UI Design', 'Frontend Web Dev', 'Backend Dev', 'Content Writing', 'SEO Writing', 'Graphic Design'];
  final List<String> experienceLevels = ['Beginner', 'Intermediate', 'Expert'];
  final List<String> locationTypes = ['Remote', 'On-site', 'Hybrid'];
  final List<String> budgetTypes = ['Fixed Price', 'Hourly'];

  Future<void> _pickAndUpload() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result?.files.isEmpty == true) return;

    setState(() {
      _isUploading = true;
      _ipfsHashes.clear();
    });

    for (final file in result!.files) {
      final hash = await _uploadToPinata(File(file.path!));
      if (hash != null) {
        _ipfsHashes.add(hash);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload ${file.name}')),
        );
      }
    }

    setState(() => _isUploading = false);
  }

  Future<String?> _uploadToPinata(File file) async {
    final uri = Uri.parse('https://api.pinata.cloud/pinning/pinFileToIPFS');
    final req = http.MultipartRequest('POST', uri)
      ..headers.addAll({
        'pinata_api_key': 'aee62f542f0f213cb0c7',
        'pinata_secret_api_key': 'e571e5fd32dcc3e32058b80027f3228c20cb5f3777e8ae09741ad477cc4deace'
      })
      ..files.add(await http.MultipartFile.fromPath('file', file.path));

    try {
      final resp = await req.send();
      final body = await http.Response.fromStream(resp);
      if (resp.statusCode == 200) {
        return jsonDecode(body.body)['IpfsHash'];
      } else {
        print('Pinata upload failed: ${body.body}');
        return null;
      }
    } catch (e) {
      print('Error uploading to Pinata: $e');
      return null;
    }
  }

  Future<void> _selectDate(TextEditingController controller) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      controller.text = picked.toIso8601String().split('T').first;
    }
  }

  Future<void> submitJobPost() async {
    if (_ipfsHashes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload at least one attachment')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final Map<String, dynamic> data = {
      'title': _titleController.text,
      'description': _descriptionController.text,
      'price': _priceController.text,
      'category': _selectedCategory,
      'subcategory': _selectedSubcategory,
      'experienceLevel': _experienceLevel,
      'location': _location,
      'budgetType': _budgetType,
      'deliveryTime': _deliveryController.text,
      'freelancersNeeded': _freelancersController.text,
      'skills': _skillsController.text,
      'duration': _durationController.text,
      'startDate': _startDateController.text,
      'endDate': _endDateController.text,
      'lastDateToApply': _lastDateToApplyController.text, 
      'clientName': _clientNameController.text,
      'contact': _contactController.text,
      'ipfsHashes': _ipfsHashes,
    };

    try {
      final response = await http.post(
        Uri.parse('http://192.168.0.106:5000/submit_job'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Success'),
            content: const Text('Job post submitted successfully!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      } else {
        print('Backend error: ${response.body}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to submit: ${response.reasonPhrase}')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('An error occurred while submitting.')),
      );
    }

    setState(() => _isSubmitting = false);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _deliveryController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _freelancersController.dispose();
    _skillsController.dispose();
    _durationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _lastDateToApplyController.dispose(); 
    _clientNameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Job Post'),
        backgroundColor: const Color(0xFFFF5F6D),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField('Job Title', controller: _titleController),
              _buildDropdown('Choose a Category', categories, (v) => setState(() => _selectedCategory = v), _selectedCategory),
              _buildDropdown('Choose a Subcategory', subcategories, (v) => setState(() => _selectedSubcategory = v), _selectedSubcategory),
              _buildTextField('Delivery Time', controller: _deliveryController),
              _buildTextField('Service Price', controller: _priceController, keyboardType: TextInputType.number),
              _buildTextField('Describe the Service', controller: _descriptionController, maxLines: 4),
              _buildDropdown('Experience Level', experienceLevels, (v) => setState(() => _experienceLevel = v), _experienceLevel),
              _buildTextField('Number of Freelancers Needed', controller: _freelancersController),
              _buildDropdown('Location Preference', locationTypes, (v) => setState(() => _location = v), _location),
              _buildTextField('Skills Required', controller: _skillsController),
              _buildTextField('Job Duration', controller: _durationController),
              _buildDropdown('Budget Type', budgetTypes, (v) => setState(() => _budgetType = v), _budgetType),

              
              GestureDetector(
                onTap: () => _selectDate(_startDateController),
                child: AbsorbPointer(child: _buildTextField('Start Date', controller: _startDateController)),
              ),

              
              GestureDetector(
                onTap: () => _selectDate(_endDateController),
                child: AbsorbPointer(child: _buildTextField('End Date / Deadline', controller: _endDateController)),
              ),

              
              GestureDetector(
                onTap: () => _selectDate(_lastDateToApplyController),
                child: AbsorbPointer(child: _buildTextField('Last Date to Apply', controller: _lastDateToApplyController)),
              ),

              _buildTextField('Client Name / Company (Optional)', controller: _clientNameController, isOptional: true),
              _buildTextField('Contact Email or Chat Option (Optional)', controller: _contactController, isOptional: true),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                icon: const Icon(Icons.attach_file),
                label: const Text('Attach Files (to IPFS via Pinata)'),
                onPressed: _isUploading ? null : _pickAndUpload,
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 226, 114, 123)),
              ),

              if (_isUploading) ...[
                const SizedBox(height: 12),
                const CircularProgressIndicator(),
              ],

              if (_ipfsHashes.isNotEmpty) ...[
                const SizedBox(height: 20),
                const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Uploaded IPFS Hashes:', style: TextStyle(fontWeight: FontWeight.bold))),
                ..._ipfsHashes.map((h) => ListTile(
                      leading: const Icon(Icons.link),
                      title: SelectableText(h),
                      subtitle: GestureDetector(
                        child: Text('https://gateway.pinata.cloud/ipfs/$h', style: const TextStyle(color: Colors.blue)),
                        onTap: () => launchUrl(Uri.parse('https://gateway.pinata.cloud/ipfs/$h')),
                      ),
                    )),
              ],

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            submitJobPost();
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5F6D),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Yes, Post My Job', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label,
      {required TextEditingController controller,
      TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      bool isOptional = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: (v) {
          if (!isOptional && (v?.isEmpty ?? true)) return 'Please enter $label';
          if (label.toLowerCase().contains('email') && v != null && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
            return 'Enter a valid email';
          }
          if (keyboardType == TextInputType.number && v != null && double.tryParse(v) == null) {
            return 'Enter a valid number';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> options, ValueChanged<String?> onChanged, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: value,
        items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
        onChanged: onChanged,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: (v) => (v == null) ? 'Please select $label' : null,
      ),
    );
  }
}
