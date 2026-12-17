import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../widgets/prikaz_stavke.dart';
import 'ekran_obrasca.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  final List<MovieItem> _items = [
    const MovieItem(
      id: '1',
      title: 'Dina: Drugi dio',
      year: 2024,
      type: MovieType.film,
      genre: 'Znanstvena fantastika',
      rating: 9,
      watched: true,
      favorite: true,
    ),
    const MovieItem(
      id: '2',
      title: 'Černobil',
      year: 2019,
      type: MovieType.series,
      genre: 'Drama',
      rating: 10,
      watched: true,
      favorite: true,
    ),
    const MovieItem(
      id: '3',
      title: 'Spider-Man: Put bez povratka',
      year: 2021,
      type: MovieType.film,
      genre: 'Akcija',
      rating: 8,
      watched: false,
      favorite: false,
    ),
  ];

  Future<void> _openAddForm() async {
    final result = await Navigator.of(context).push<MovieItem>(
      MaterialPageRoute(builder: (_) => const MovieFormScreen()),
    );

    if (result != null) {
      setState(() {
        _items.insert(0, result);
      });
    }
  }

  Future<void> _openEditForm(MovieItem item) async {
    final result = await Navigator.of(context).push<MovieItem>(
      MaterialPageRoute(builder: (_) => MovieFormScreen(initialItem: item)),
    );

    if (result != null) {
      setState(() {
        final index = _items.indexWhere((element) => element.id == result.id);
        if (index != -1) {
          _items[index] = result;
        }
      });
    }
  }

  void _toggleWatched(String id) {
    setState(() {
      final index = _items.indexWhere((element) => element.id == id);
      if (index != -1) {
        final current = _items[index];
        _items[index] = current.copyWith(watched: !current.watched);
      }
    });
  }

  void _deleteItem(String id) {
    final index = _items.indexWhere((element) => element.id == id);
    if (index == -1) return;

    final removedItem = _items[index];
    final removedIndex = index;

    setState(() {
      _items.removeAt(removedIndex);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Obrisano: "${removedItem.title}"'),
        action: SnackBarAction(
          label: 'Poništi',
          onPressed: () {
            setState(() {
              final insertAt = removedIndex.clamp(0, _items.length);
              _items.insert(insertAt, removedItem);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final watchedCount = _items.where((item) => item.watched).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filmoteka'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Text(
              'Pogledano: $watchedCount / ${_items.length}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: _items.isEmpty
                ? const Center(
                    child: Text('Popis je prazan. Dodaj novi film ili seriju.'),
                  )
                : ListView.builder(
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      return MovieItemTile(
                        item: item,
                        onToggleWatched: () => _toggleWatched(item.id),
                        onEdit: () => _openEditForm(item),
                        onDelete: () => _deleteItem(item.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddForm,
        icon: const Icon(Icons.add),
        label: const Text('Nova stavka'),
      ),
    );
  }
}