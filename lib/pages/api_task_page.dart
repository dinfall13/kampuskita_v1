import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../services/task_api_service.dart';

class ApiTaskPage extends StatefulWidget {
  const ApiTaskPage({super.key});

  @override
  State<ApiTaskPage> createState() => _ApiTaskPageState();
}

class _ApiTaskPageState extends State<ApiTaskPage> {
  late Future<List<TaskItem>> futureTasks;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    futureTasks = TaskApiService().fetchTasks();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reloadData() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      futureTasks = TaskApiService().fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data API - KampusKita v1.1'),
        actions: [
          IconButton(
            onPressed: _reloadData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      body: FutureBuilder<List<TaskItem>>(
        future: futureTasks,
        builder: (context, snapshot) {
          // 1. Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Memuat data dari API...'),
                ],
              ),
            );
          }

          // 2. Error state
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    const Text(
                      'Data gagal dimuat. Periksa koneksi internet Anda.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _reloadData,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          // 3. Empty state
          final allTasks = snapshot.data ?? [];
          if (allTasks.isEmpty) {
            return const Center(
              child: Text('Belum ada data tersedia.'),
            );
          }

          // Filter pencarian
          final filteredTasks = _searchQuery.isEmpty
              ? allTasks
              : allTasks.where((task) {
                  final titleMatch =
                      task.title.toLowerCase().contains(_searchQuery);
                  final descMatch =
                      task.description.toLowerCase().contains(_searchQuery);
                  return titleMatch || descMatch;
                }).toList();

          // 4. Data state + Search + Tidak ditemukan
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari tugas atau status...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            tooltip: 'Hapus pencarian',
                            onPressed: () {
                              _searchController.clear();
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: filteredTasks.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.search_off,
                                size: 48,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Data untuk "${_searchController.text}" tidak ditemukan.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 15),
                              ),
                              const SizedBox(height: 16),
                              OutlinedButton.icon(
                                onPressed: () {
                                  _searchController.clear();
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset Pencarian'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: filteredTasks.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final task = filteredTasks[index];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(child: Text('${task.id}')),
                              title: Text(task.title),
                              subtitle: Text(task.description),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}