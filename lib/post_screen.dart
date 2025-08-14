import 'package:flutter/material.dart';
import 'post_job.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class JobPostScreen extends StatefulWidget {
  const JobPostScreen({super.key});

  @override
  State<JobPostScreen> createState() => _JobPostScreenState();
}

class _JobPostScreenState extends State<JobPostScreen> {
  int _selectedIndex = 2;
  List<Map<String, dynamic>> _jobPosts = [];

  @override
  void initState() {
    super.initState();
    _fetchJobPosts();
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    if (index != 2) Navigator.pop(context);
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr);
    if (date == null) return '';
    return '${date.day}/${date.month}/${date.year}';
  }

  Color _getStatusColor(String status) {
    return status == 'Hired' ? Colors.green : Colors.orange;
  }

  Future<void> _fetchJobPosts() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.0.106:5000/get_jobs'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _jobPosts = List<Map<String, dynamic>>.from(data);
        });
      } else {
        print("Failed to load jobs: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching jobs: $e");
    }
  }

  Future<void> _submitJob(Map<String, dynamic> result) async {
    final response = await http.post(
      Uri.parse('http://192.168.0.106:5000/submit_job'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        ...result,
        'datePosted': DateTime.now().toString(),
        'status': 'Pending',
      }),
    );
    if (response.statusCode == 200) {
      _fetchJobPosts();
    } else {
      print("Failed to submit job: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9FAFB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Job Post',
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Job Post (${_jobPosts.length})',
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 16),
            Expanded(
              child: _jobPosts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/empty_service.png', height: 180),
                          const SizedBox(height: 16),
                          const Text('No job posts found',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _jobPosts.length,
                      itemBuilder: (context, index) {
                        final job = _jobPosts[index];
                        return Container(
  margin: const EdgeInsets.only(bottom: 16),
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: const Color(0xFFFFF0F0),
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job['title'] ?? '',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(job['clientName'] ?? '',
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black54)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(_formatDate(job['datePosted']),
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(job['status'] ?? 'Pending')
                      .withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(job['status'] ?? 'Pending',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _getStatusColor(job['status'] ?? 'Pending'),
                    )),
              ),
            ],
          ),
        ],
      ),
      const SizedBox(height: 8),
      Text(job['description'] ?? '',
          style: const TextStyle(fontSize: 14, color: Colors.black54)),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('₹${job['price'] ?? '0'}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Row(
            children: [
              if (job['category'] != null)
                Row(
                  children: [
                    const Icon(Icons.category, size: 16, color: Colors.black54),
                    const SizedBox(width: 4),
                    Text(job['category'],
                        style: const TextStyle(fontSize: 13, color: Colors.black54)),
                  ],
                ),
              const SizedBox(width: 16),
              if (job['location'] != null)
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.black54),
                    const SizedBox(width: 4),
                    Text(job['location'],
                        style: const TextStyle(fontSize: 13, color: Colors.black54)),
                  ],
                ),
            ],
          ),
        ],
      ),
    ],
  ),
);

                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddJobPostScreen()),
            );
            if (result != null && result is Map<String, dynamic>) {
              await _submitJob(result);
            }
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add, size: 30),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0, left: 20.0, right: 20.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            height: 70,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white70,
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Category"),
                BottomNavigationBarItem(icon: Icon(Icons.edit_document), label: "Post"),
                BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Save"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
