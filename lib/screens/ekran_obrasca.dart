import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../validatori.dart';

class MovieFormScreen extends StatefulWidget {
  final MovieItem? initialItem;

  const MovieFormScreen({super.key, this.initialItem});

  @override
  State<MovieFormScreen> createState() => _MovieFormScreenState();
}

class _MovieFormScreenState extends State<MovieFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _yearController;

  final _genres = const [
    'Akcija',
    'Animirani',
    'Drama',
    'Komedija',
    'Znanstvena fantastika',
  ];

  late MovieType _type;
  late String _genre;
  late double _rating;
  late bool _watched;
  late bool _favorite;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _titleController = TextEditingController(text: item?.title ?? '');
    _yearController = TextEditingController(
      text: item != null ? item.year.toString() : '',
    );
    _type = item?.type ?? MovieType.film;
    _genre = item?.genre ?? 'Drama';
    _rating = (item?.rating ?? 5).toDouble();
    _watched = item?.watched ?? false;
    _favorite = item?.favorite ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _titleController.clear();
    _yearController.clear();
    setState(() {
      _type = MovieType.film;
      _genre = 'Drama';
      _rating = 5;
      _watched = false;
      _favorite = false;
    });
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final id =
        widget.initialItem?.id ?? DateTime.now().microsecondsSinceEpoch.toString();
    final movie = MovieItem(
      id: id,
      title: _titleController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      type: _type,
      genre: _genre,
      rating: _rating.round(),
      watched: _watched,
      favorite: _favorite,
    );

    Navigator.of(context).pop(movie);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialItem != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Uredi stavku' : 'Novi film'),
        actions: [
          TextButton(
            onPressed: _clearForm,
            child: const Text('Očisti'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Naslov',
                border: OutlineInputBorder(),
              ),
              validator: Validators.validateTitle,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _yearController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Godina (1888 - 2030)',
                border: OutlineInputBorder(),
              ),
              validator: Validators.validateYear,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 16),
            const Text(
              'Vrsta',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            RadioGroup<MovieType>(
              groupValue: _type,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _type = value);
                }
              },
              child: const Column(
                children: [
                  RadioListTile<MovieType>(
                    value: MovieType.film,
                    title: Text('Film'),
                  ),
                  RadioListTile<MovieType>(
                    value: MovieType.series,
                    title: Text('Serija'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _genre,
              decoration: const InputDecoration(
                labelText: 'Žanr',
                border: OutlineInputBorder(),
              ),
              items: _genres
                  .map(
                    (genre) => DropdownMenuItem<String>(
                      value: genre,
                      child: Text(genre),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _genre = value);
                }
              },
            ),
            const SizedBox(height: 16),
            Text('Ocjena: ${_rating.round()} / 10'),
            Slider(
              value: _rating,
              min: 1,
              max: 10,
              divisions: 9,
              label: '${_rating.round()}',
              onChanged: (value) {
                setState(() => _rating = value);
              },
            ),
            CheckboxListTile(
              title: const Text('Pogledano'),
              value: _watched,
              onChanged: (value) {
                setState(() => _watched = value ?? false);
              },
            ),
            SwitchListTile(
              title: const Text('Favorit'),
              value: _favorite,
              onChanged: (value) {
                setState(() => _favorite = value);
              },
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: Text(isEditing ? 'Spremi promjene' : 'Dodaj u popis'),
            ),
          ],
        ),
      ),
    );
  }
}