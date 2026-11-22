import 'package:flutter/material.dart';

class Book {
  final int id;
  final String title;
  final String author;
  final String genre;
  final int year;
  final int pages;
  final double rating;
  final String description;
  final Color color;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.year,
    required this.pages,
    required this.rating,
    required this.description,
    required this.color,
  });
}

const List<Book> books = [
  Book(
    id: 1,
    title: 'Laskar Pelangi',
    author: 'Andrea Hirata',
    genre: 'Novel',
    year: 2005,
    pages: 529,
    rating: 4.7,
    description:
        'Kisah persahabatan sekelompok anak di Belitung yang bersekolah di '
        'sebuah sekolah sederhana dengan segala keterbatasannya. Novel ini '
        'bercerita tentang mimpi, semangat belajar, dan perjuangan melawan '
        'keadaan.',
    color: Colors.orange,
  ),
  Book(
    id: 2,
    title: 'Bumi Manusia',
    author: 'Pramoedya Ananta Toer',
    genre: 'Sejarah',
    year: 1980,
    pages: 535,
    rating: 4.8,
    description:
        'Berlatar masa kolonial Hindia Belanda, novel ini mengikuti Minke, '
        'seorang pribumi terpelajar, yang bergulat dengan cinta, keadilan, '
        'dan kebangkitan kesadaran nasional.',
    color: Colors.brown,
  ),
  Book(
    id: 3,
    title: 'Negeri 5 Menara',
    author: 'A. Fuadi',
    genre: 'Novel',
    year: 2009,
    pages: 423,
    rating: 4.5,
    description:
        'Perjalanan enam santri dari berbagai daerah di sebuah pesantren, '
        'dengan pesan kuat tentang kerja keras dan keyakinan bahwa '
        '"man jadda wajada".',
    color: Colors.teal,
  ),
  Book(
    id: 4,
    title: 'Atomic Habits',
    author: 'James Clear',
    genre: 'Pengembangan Diri',
    year: 2018,
    pages: 320,
    rating: 4.9,
    description:
        'Panduan praktis membangun kebiasaan baik dan menghilangkan '
        'kebiasaan buruk melalui perubahan-perubahan kecil yang konsisten '
        'dan terukur.',
    color: Colors.amber,
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Katalog Buku'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.view_list), text: 'ListView'),
              Tab(icon: Icon(Icons.grid_view), text: 'GridView'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            BookListView(),
            BookGridView(),
          ],
        ),
      ),
    );
  }
}

void openBookDetail(BuildContext context, Book book, String heroTag) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BookDetailPage(book: book, heroTag: heroTag),
    ),
  );
}


class BookListView extends StatelessWidget {
  const BookListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        final heroTag = 'list-cover-${book.id}';

        return Card(
          clipBehavior: Clip.antiAlias,
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () => openBookDetail(context, book, heroTag),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Hero(
                    tag: heroTag,
                    child: BookCover(
                      book: book,
                      width: 70,
                      height: 100,
                      iconSize: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 16, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(book.rating.toString()),
                            const SizedBox(width: 12),
                            Text(
                              book.genre,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class BookGridView extends StatelessWidget {
  const BookGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: books.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // jumlah kolom
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.68, // lebar : tinggi
      ),
      itemBuilder: (context, index) {
        final book = books[index];
        final heroTag = 'grid-cover-${book.id}';

        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => openBookDetail(context, book, heroTag),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Hero(
                      tag: heroTag,
                      child: BookCover(
                        book: book,
                        width: double.infinity,
                        iconSize: 48,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        book.rating.toString(),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class BookDetailPage extends StatelessWidget {
  final Book book;
  final String heroTag;

  const BookDetailPage({
    super.key,
    required this.book,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Buku')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sampul buku (animasi Hero dari list/grid)
            Center(
              child: Hero(
                tag: heroTag,
                child: BookCover(
                  book: book,
                  width: 170,
                  height: 240,
                  iconSize: 72,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Judul & penulis
            Text(
              book.title,
              style: textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'oleh ${book.author}',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            // Rating
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 6),
                Text(
                  '${book.rating} / 5.0',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Info singkat
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.category, size: 18),
                  label: Text(book.genre),
                ),
                Chip(
                  avatar: const Icon(Icons.calendar_today, size: 18),
                  label: Text('${book.year}'),
                ),
                Chip(
                  avatar: const Icon(Icons.menu_book, size: 18),
                  label: Text('${book.pages} halaman'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Deskripsi
            Text(
              'Sinopsis',
              style: textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              book.description,
              style: textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 32),

            // Tombol aksi
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Membuka "${book.title}"...')),
                  );
                },
                icon: const Icon(Icons.auto_stories),
                label: const Text('Baca Sekarang'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookCover extends StatelessWidget {
  final Book book;
  final double? width;
  final double? height;
  final double iconSize;

  const BookCover({
    super.key,
    required this.book,
    this.width,
    this.height,
    this.iconSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            book.color,
            Color.alphaBlend(Colors.black.withAlpha(90), book.color),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.menu_book_rounded,
          color: Colors.white,
          size: iconSize,
        ),
      ),
    );
  }
}