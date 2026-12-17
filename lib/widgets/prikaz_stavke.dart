import 'package:flutter/material.dart';

import '../models/movie.dart';

class MovieItemTile extends StatelessWidget {
  final MovieItem item;
  final VoidCallback onToggleWatched;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MovieItemTile({
    super.key,
    required this.item,
    required this.onToggleWatched,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final typeLabel = item.type == MovieType.film ? 'Film' : 'Serija';

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Theme.of(context).colorScheme.errorContainer,
        child: Icon(
          Icons.delete_outline,
          color: Theme.of(context).colorScheme.onErrorContainer,
        ),
      ),
      child: GestureDetector(
        onDoubleTap: onToggleWatched,
        onLongPress: onEdit,
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: Checkbox(
              value: item.watched,
              onChanged: (_) => onToggleWatched(),
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      decoration: item.watched
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                if (item.favorite)
                  const Icon(Icons.favorite, color: Colors.red, size: 18),
              ],
            ),
            subtitle: Text(
              '$typeLabel • ${item.year} • ${item.genre} • Ocjena: ${item.rating}/10',
            ),
            trailing: IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Uredi',
              onPressed: onEdit,
            ),
            onTap: onToggleWatched,
          ),
        ),
      ),
    );
  }
}