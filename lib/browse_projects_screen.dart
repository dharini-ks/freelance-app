import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Project {
  final String title;
  final String description;
  final List<String> skills;
  final String averageBid;
  final String bids;
  final String durationText;
  final Color durationColor;
  final DateTime lastDateToApply;
  final DateTime createdAt; // for recents sorting

  Project({
    required this.title,
    required this.description,
    required this.skills,
    required this.averageBid,
    required this.bids,
    required this.durationText,
    required this.durationColor,
    required this.lastDateToApply,
    required this.createdAt,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    String daysLeftText = '';
    Color color = Colors.grey;

    DateTime deadline = DateTime.tryParse(json['lastDateToApply'] ?? '') ?? DateTime.now();
    DateTime createdAt = DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now();

    try {
      final today = DateTime.now();
      final diff = deadline.difference(today).inDays;

      if (diff < 0) {
        daysLeftText = 'Closed';
        color = Colors.grey;
      } else if (diff == 0) {
        daysLeftText = 'Last day to apply';
        color = Colors.red;
      } else {
        daysLeftText = '$diff day${diff > 1 ? 's' : ''} left';
        if (diff <= 1) {
          color = Colors.red;
        } else if (diff <= 3) {
          color = Colors.orange;
        } else {
          color = Colors.green;
        }
      }
    } catch (e) {
      daysLeftText = 'closed';
      color = Colors.grey;
    }

    return Project(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      skills: (json['skills'] as String?)?.split(' ') ?? [],
      averageBid: "\$${json['price'] ?? '0'} / hr",
      bids: '10',
      durationText: daysLeftText,
      durationColor: color,
      lastDateToApply: deadline,
      createdAt: createdAt,
    );
  }
}

class ProjectBrowseDrawerScreen extends StatefulWidget {
  const ProjectBrowseDrawerScreen({super.key});

  @override
  State<ProjectBrowseDrawerScreen> createState() =>
      _ProjectBrowseDrawerScreenState();
}

class _ProjectBrowseDrawerScreenState extends State<ProjectBrowseDrawerScreen> {
  List<Project> _projects = [];
  int? selectedIndex;
  String searchQuery = '';
  String selectedSort = 'Recents';

  @override
  void initState() {
    super.initState();
    _fetchJobPosts();
  }

  Future<void> _fetchJobPosts() async {
    try {
      final response =
          await http.get(Uri.parse('http://192.168.0.106:5000/get_jobs'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _projects = data.map((job) => Project.fromJson(job)).toList();
        });
      } else {
        print("Failed to load projects: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching projects: $e");
    }
  }

  List<Project> getSortedAndFilteredProjects() {
    List<Project> filtered = _projects
        .where((p) => p.title.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    if (selectedSort == 'Recents') {
      filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else if (selectedSort == 'Last Date to Apply') {
      filtered.sort((a, b) => a.lastDateToApply.compareTo(b.lastDateToApply));
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    List<Project> displayProjects = getSortedAndFilteredProjects();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Browse Projects"),
        backgroundColor: Colors.blueGrey.shade900,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text("My recent searches", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("projects"),
            const Divider(),
            const SizedBox(height: 10),
            const Text("Filter by:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text("Budget", style: TextStyle(fontWeight: FontWeight.w600)),
            const CheckboxListTile(
              title: Text("Fixed Price Projects"),
              value: false,
              onChanged: null,
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
            ),
            const Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(labelText: "min"))),
                SizedBox(width: 10),
                Expanded(child: TextField(decoration: InputDecoration(labelText: "max"))),
              ],
            ),
            const SizedBox(height: 10),
            const CheckboxListTile(
              title: Text("Hourly Projects"),
              value: false,
              onChanged: null,
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
            ),
            const Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(labelText: "min"))),
                SizedBox(width: 10),
                Expanded(child: TextField(decoration: InputDecoration(labelText: "max"))),
              ],
            ),
            const SizedBox(height: 20),
            const Text("All Durations", style: TextStyle(fontWeight: FontWeight.w600)),
            DropdownButton<String>(
              value: 'All',
              items: [
                DropdownMenuItem(value: 'All', child: Text("All Durations")),
              ],
              onChanged: null,
            ),
            const CheckboxListTile(
              title: Text("Contests"),
              value: false,
              onChanged: null,
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search projects...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Sort by:", style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButton<String>(
                  value: selectedSort,
                  items: const [
                    DropdownMenuItem(value: 'Recents', child: Text("Recents")),
                    DropdownMenuItem(value: 'Last Date to Apply', child: Text("Last Date to Apply")),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedSort = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _projects.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: displayProjects.length,
                    itemBuilder: (context, index) {
                      final p = displayProjects[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = selectedIndex == index ? null : index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(color: Colors.grey)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 4,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(p.title,
                                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    Text(
                                      p.durationText,
                                      style: TextStyle(
                                        color: p.durationColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      p.description,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      children: p.skills
                                          .map((tag) => Text(
                                                tag,
                                                style: TextStyle(
                                                  color: Colors.blue.shade700,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ))
                                          .toList(),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(p.averageBid,
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                    const Text("Avg Bid"),
                                    const SizedBox(height: 4),
                                    Text("${p.bids} bids"),
                                    if (selectedIndex == index) ...[
                                      const SizedBox(height: 8),
                                      ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color.fromARGB(255, 153, 197, 224)),
                                        child: const Text("Bid now"),
                                      ),
                                    ],
                                  ],
                                ),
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
