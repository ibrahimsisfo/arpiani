import 'package:material_ui/material_ui.dart';

void main() => runApp(const NovelDramaApp());

const Color ink = Color(0xFF211B2D);
const Color plum = Color(0xFF7652A5);
const Color rose = Color(0xFFE98B9B);
const Color paper = Color(0xFFFFF9F7);

class Novel {
  final String title, author, genre, description, cover;
  final double rating;
  final int chapters;
  const Novel({
    required this.title, required this.author, required this.genre,
    required this.description, required this.cover, required this.rating,
    required this.chapters,
  });
}

const novels = <Novel>[
  Novel(
    title: 'Senja yang Tertinggal', author: 'Alya Maheswari',
    genre: 'Romansa • Drama', rating: 4.9, chapters: 32,
    cover: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900',
    description: 'Di kota kecil yang selalu diselimuti hujan, Kirana kembali bertemu seseorang dari masa lalunya. Ada janji yang belum selesai, luka yang belum sembuh, dan perasaan yang ternyata masih tinggal.',
  ),
  Novel(
    title: 'Sebelum Kita Asing', author: 'Nara Putri',
    genre: 'Drama • Keluarga', rating: 4.8, chapters: 28,
    cover: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=900',
    description: 'Dua sahabat tumbuh bersama, sampai sebuah rahasia keluarga mengubah cara mereka memandang satu sama lain. Mampukah mereka mempertahankan hubungan yang telah dibangun bertahun-tahun?',
  ),
  Novel(
    title: 'Hujan di Bulan Juni', author: 'R. Adinata',
    genre: 'Romansa • Kehidupan', rating: 4.7, chapters: 41,
    cover: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
    description: 'Pertemuan sederhana di halte bus membawa dua orang asing pada perjalanan panjang tentang kehilangan, keberanian, dan kesempatan kedua.',
  ),
  Novel(
    title: 'Ruang untuk Pulang', author: 'Dinda Laras',
    genre: 'Drama • Inspiratif', rating: 4.6, chapters: 24,
    cover: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=900',
    description: 'Setelah bertahun-tahun pergi, Alana pulang untuk berdamai dengan rumah yang pernah ia tinggalkan. Namun, rumah ternyata bukan hanya sebuah tempat.',
  ),
];

class NovelDramaApp extends StatelessWidget {
  const NovelDramaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ruang Cerita',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(seedColor: plum, surface: paper),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(backgroundColor: paper, foregroundColor: ink),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  final List<Novel> saved = [novels[1]];

  void openDetail(Novel novel) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => DetailPage(novel: novel, onSave: () {
        setState(() {
          if (saved.any((n) => n.title == novel.title)) {
            saved.removeWhere((n) => n.title == novel.title);
          } else {
            saved.add(novel);
          }
        });
      }, isSaved: saved.any((n) => n.title == novel.title)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onOpen: openDetail, onExplore: () => setState(() => selectedIndex = 1)),
      ExplorePage(onOpen: openDetail),
      LibraryPage(items: saved, onOpen: openDetail),
      const ProfilePage(),
    ];
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: plum.withValues(alpha: .13),
        onDestinationSelected: (i) => setState(() => selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Jelajah'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Disimpan'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final ValueChanged<Novel> onOpen;
  final VoidCallback onExplore;
  const HomePage({super.key, required this.onOpen, required this.onExplore});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController controller = PageController(viewportFraction: .84);
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: plum.withValues(alpha: .12), borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.auto_stories_rounded, color: plum, size: 25),
              ),
              const SizedBox(width: 10),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('RUANG CERITA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: ink)),
                Text('Temukan cerita, rasakan maknanya', style: TextStyle(fontSize: 11, color: Colors.grey)),
              ]),
              const Spacer(),
              IconButton(onPressed: widget.onExplore, icon: const Icon(Icons.search_rounded, color: ink)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Cerita yang membuatmu', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: ink)),
              const Text('jatuh hati.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: plum)),
              const SizedBox(height: 8),
              Text('Temukan kisah drama dan romansa pilihan hari ini.', style: TextStyle(color: Colors.grey.shade600)),
            ]),
          ),
          SizedBox(
            height: 310,
            child: PageView.builder(
              controller: controller,
              itemCount: novels.length,
              onPageChanged: (i) => setState(() => page = i),
              itemBuilder: (context, i) => GestureDetector(
                onTap: () => widget.onOpen(novels[i]),
                child: Padding(
                  padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
                  child: Stack(fit: StackFit.expand, children: [
                    ClipRRect(borderRadius: BorderRadius.circular(24), child: Image.network(novels[i].cover, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: plum, child: const Icon(Icons.menu_book, color: Colors.white, size: 70)))),
                    Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xDD160F22)], stops: [.25, 1],
                    ))),
                    Positioned(left: 18, right: 18, bottom: 20, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: rose, borderRadius: BorderRadius.circular(30)),
                        child: const Text('PILIHAN EDITOR', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1))),
                      const SizedBox(height: 9),
                      Text(novels[i].title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('${novels[i].author}  •  ★ ${novels[i].rating}', style: const TextStyle(color: Colors.white70)),
                    ])),
                  ]),
                ),
              ),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(novels.length, (i) =>
            AnimatedContainer(duration: const Duration(milliseconds: 200), margin: const EdgeInsets.all(4),
              height: 6, width: page == i ? 22 : 6,
              decoration: BoxDecoration(color: page == i ? plum : plum.withValues(alpha: .25), borderRadius: BorderRadius.circular(8))))),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 25, 22, 12),
            child: Row(children: [
              const Text('Rekomendasi untukmu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ink)),
              const Spacer(), TextButton(onPressed: widget.onExplore, child: const Text('Lihat semua')),
            ]),
          ),
          SizedBox(height: 215, child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 22), scrollDirection: Axis.horizontal,
            itemCount: novels.length, separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, i) => SizedBox(width: 122, child: NovelTile(novel: novels[i], onTap: () => widget.onOpen(novels[i]))),
          )),
        ],
      ),
    );
  }
}

class NovelTile extends StatelessWidget {
  final Novel novel;
  final VoidCallback onTap;
  const NovelTile({super.key, required this.novel, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.network(novel.cover, width: 122, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(width: 122, color: plum.withValues(alpha: .2), child: const Icon(Icons.book, color: plum, size: 40))))),
      const SizedBox(height: 8),
      Text(novel.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, color: ink)),
      Text('★ ${novel.rating}  •  ${novel.genre.split('•').first.trim()}', maxLines: 1, style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
    ]),
  );
}

class ExplorePage extends StatefulWidget {
  final ValueChanged<Novel> onOpen;
  const ExplorePage({super.key, required this.onOpen});
  @override
  State<ExplorePage> createState() => _ExplorePageState();
}
class _ExplorePageState extends State<ExplorePage> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final filtered = novels.where((n) => '${n.title} ${n.author} ${n.genre}'.toLowerCase().contains(query.toLowerCase())).toList();
    return SafeArea(child: Column(children: [
      const Padding(padding: EdgeInsets.fromLTRB(22, 24, 22, 14), child: Align(alignment: Alignment.centerLeft,
        child: Text('Jelajahi Novel', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: ink)))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 22), child: TextField(
        onChanged: (v) => setState(() => query = v),
        decoration: InputDecoration(hintText: 'Cari judul, penulis, atau genre...', prefixIcon: const Icon(Icons.search),
          filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
      )),
      const SizedBox(height: 14),
      Expanded(child: filtered.isEmpty ? const Center(child: Text('Novel tidak ditemukan.')) : ListView.separated(
        padding: const EdgeInsets.all(22), itemCount: filtered.length, separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, i) => NovelListCard(novel: filtered[i], onTap: () => widget.onOpen(filtered[i])),
      )),
    ]));
  }
}

class NovelListCard extends StatelessWidget {
  final Novel novel;
  final VoidCallback onTap;
  const NovelListCard({super.key, required this.novel, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16),
    child: Container(height: 125, padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(novel.cover, width: 82, height: 105, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(width: 82, color: plum.withValues(alpha: .2), child: const Icon(Icons.book)))),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(novel.genre, style: const TextStyle(color: plum, fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Text(novel.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: ink)),
          Text('oleh ${novel.author}', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          const SizedBox(height: 7),
          Text('★ ${novel.rating}     ${novel.chapters} Bab', style: const TextStyle(fontSize: 11, color: plum)),
        ])),
        const Icon(Icons.chevron_right, color: Colors.grey),
      ]),
    ));
}

class LibraryPage extends StatelessWidget {
  final List<Novel> items;
  final ValueChanged<Novel> onOpen;
  const LibraryPage({super.key, required this.items, required this.onOpen});
  @override
  Widget build(BuildContext context) => SafeArea(child: Column(children: [
    const Padding(padding: EdgeInsets.fromLTRB(22, 24, 22, 16), child: Align(alignment: Alignment.centerLeft,
      child: Text('Perpustakaanku', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: ink)))),
    Expanded(child: items.isEmpty ? const Center(child: Text('Belum ada novel yang disimpan.')) :
      ListView.separated(padding: const EdgeInsets.all(22), itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, i) => NovelListCard(novel: items[i], onTap: () => onOpen(items[i])))),
  ]));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    CircleAvatar(radius: 42, backgroundColor: plum.withValues(alpha: .15), child: const Icon(Icons.person, size: 45, color: plum)),
    const SizedBox(height: 14),
    const Text('Pembaca Cerita', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
    const SizedBox(height: 5),
    Text('Selamat datang di Ruang Cerita', style: TextStyle(color: Colors.grey.shade600)),
    const SizedBox(height: 24),
    const _ProfileOption(icon: Icons.book_outlined, label: 'Riwayat membaca'),
    const _ProfileOption(icon: Icons.settings_outlined, label: 'Pengaturan'),
    const _ProfileOption(icon: Icons.info_outline, label: 'Tentang aplikasi'),
  ])));
}
class _ProfileOption extends StatelessWidget {
  final IconData icon; final String label;
  const _ProfileOption({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(width: 270, margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)),
    child: Row(children: [Icon(icon, color: plum), const SizedBox(width: 12), Text(label, style: const TextStyle(color: ink))]));
}

class Review {
  final String name, comment;
  final int stars;
  const Review(this.name, this.stars, this.comment);
}

// Data contoh. Tersimpan selama aplikasi berjalan saja.
const int freeChapters = 3;
const int chapterPrice = 2000;
final Set<String> purchasedChapters = {};
final Map<String, int> viewCounts = {
  'Senja yang Tertinggal': 12480,
  'Sebelum Kita Asing': 9730,
  'Hujan di Bulan Juni': 15210,
  'Ruang untuk Pulang': 6540,
};
final Map<String, List<Review>> reviewData = {};

String formatViews(int n) => n < 1000 ? '$n' : '${(n / 1000).toStringAsFixed(1)} rb';

class DetailPage extends StatefulWidget {
  final Novel novel;
  final VoidCallback onSave;
  final bool isSaved;
  const DetailPage({super.key, required this.novel, required this.onSave, required this.isSaved});
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late bool saved = widget.isSaved;
  bool showAll = false;

  Novel get novel => widget.novel;

  List<Review> get reviews => reviewData.putIfAbsent(novel.title, () => [
    const Review('Rina', 5, 'Ceritanya menyentuh, susah berhenti baca.'),
    const Review('Dimas', 4, 'Alurnya rapi. Ditunggu lanjutannya.'),
  ]);

  @override
  void initState() {
    super.initState();
    viewCounts[novel.title] = (viewCounts[novel.title] ?? 0) + 1;
  }

  bool isOpen(int chapter) =>
      chapter <= freeChapters || purchasedChapters.contains('${novel.title}-$chapter');

  Future<void> openChapter(int chapter) async {
    if (!isOpen(chapter)) {
      final buy = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text('Buka Bab $chapter?'),
          content: const Text('Harga Rp$chapterPrice. Ini hanya simulasi, tidak ada uang yang dipotong.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Batal')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Beli')),
          ],
        ),
      );
      if (buy != true || !mounted) return;
      setState(() => purchasedChapters.add('${novel.title}-$chapter'));
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => ReadingPage(novel: novel, chapter: chapter)));
  }

  Future<void> addReview() async {
    final review = await showModalBottomSheet<Review>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const ReviewForm(),
    );
    if (review == null || !mounted) return;
    setState(() => reviews.insert(0, review));
  }

  Widget sectionTitle(String text) =>
      Text(text, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: ink));

  Widget stars(int value) => Row(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(5, (i) =>
        Icon(i < value ? Icons.star : Icons.star_border, size: 17, color: const Color(0xFFFFB547))),
  );

  @override
  Widget build(BuildContext context) {
    final shown = showAll || novel.chapters < 6 ? novel.chapters : 6;
    return Scaffold(
      backgroundColor: paper,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 360,
          pinned: true,
          backgroundColor: plum,
          foregroundColor: Colors.white,
          actions: [
            const Icon(Icons.visibility_outlined, size: 20),
            const SizedBox(width: 5),
            Center(child: Text(formatViews(viewCounts[novel.title] ?? 0))),
            IconButton(
              onPressed: () {
                widget.onSave();
                setState(() => saved = !saved);
              },
              icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(background: Stack(fit: StackFit.expand, children: [
            Image.network(novel.cover, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: plum)),
            Container(decoration: const BoxDecoration(gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Color(0xAA170F22)],
            ))),
            Positioned(left: 22, right: 22, bottom: 24, child: Text(novel.title,
                style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold))),
          ])),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(novel.genre, style: const TextStyle(color: plum, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Oleh ${novel.author}', style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 12),
            Text('★ ${novel.rating}  •  ${novel.chapters} bab', style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 22),
            sectionTitle('Sinopsis'),
            const SizedBox(height: 9),
            Text(novel.description, style: TextStyle(height: 1.6, color: Colors.grey.shade700)),
            const SizedBox(height: 25),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: plum, padding: const EdgeInsets.symmetric(vertical: 15)),
              onPressed: () => openChapter(1),
              icon: const Icon(Icons.menu_book),
              label: const Text('Mulai membaca'),
            )),
            const SizedBox(height: 28),

            // Bab gratis dan berbayar
            sectionTitle('Daftar Bab'),
            const SizedBox(height: 6),
            Text('Bab 1-$freeChapters gratis, selebihnya berbayar.', style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 10),
            for (var chapter = 1; chapter <= shown; chapter++)
              Card(
                color: Colors.white,
                child: ListTile(
                  onTap: () => openChapter(chapter),
                  leading: Icon(isOpen(chapter) ? Icons.lock_open : Icons.lock, color: plum),
                  title: Text('Bab $chapter'),
                  trailing: Text(
                    chapter <= freeChapters ? 'Gratis' : isOpen(chapter) ? 'Dibeli' : 'Rp$chapterPrice',
                    style: TextStyle(fontWeight: FontWeight.bold, color: isOpen(chapter) ? Colors.green : rose),
                  ),
                ),
              ),
            if (novel.chapters > 6)
              Center(child: TextButton(
                onPressed: () => setState(() => showAll = !showAll),
                child: Text(showAll ? 'Tampilkan sedikit' : 'Lihat semua bab'),
              )),
            const SizedBox(height: 24),

            // Rating dan ulasan
            sectionTitle('Rating & Ulasan'),
            const SizedBox(height: 8),
            Row(children: [
              Text('${novel.rating}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: ink)),
              const SizedBox(width: 10),
              stars(novel.rating.round()),
              const Spacer(),
              Text('${reviews.length} ulasan'),
            ]),
            TextButton.icon(onPressed: addReview, icon: const Icon(Icons.rate_review), label: const Text('Tulis ulasan')),
            for (final review in reviews)
              Card(
                color: Colors.white,
                child: ListTile(
                  title: Row(children: [Expanded(child: Text(review.name)), stars(review.stars)]),
                  subtitle: Text(review.comment),
                ),
              ),
          ]),
        )),
      ]),
    );
  }
}

class ReviewForm extends StatefulWidget {
  const ReviewForm({super.key});
  @override
  State<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends State<ReviewForm> {
  final TextEditingController input = TextEditingController();
  int rating = 5;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(22, 22, 22, 22 + MediaQuery.viewInsetsOf(context).bottom),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (i) => IconButton(
        onPressed: () => setState(() => rating = i + 1),
        icon: Icon(i < rating ? Icons.star : Icons.star_border, color: const Color(0xFFFFB547)),
      ))),
      TextField(controller: input, maxLines: 3, decoration: const InputDecoration(hintText: 'Tulis ulasanmu...')),
      const SizedBox(height: 14),
      FilledButton(
        onPressed: () {
          final text = input.text.trim();
          if (text.isNotEmpty) Navigator.pop(context, Review('Kamu', rating, text));
        },
        child: const Text('Kirim'),
      ),
    ]),
  );
}

class ReadingPage extends StatelessWidget {
  final Novel novel;
  final int chapter;
  const ReadingPage({super.key, required this.novel, this.chapter = 1});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(novel.title, style: const TextStyle(fontSize: 16))),
    body: ListView(padding: const EdgeInsets.all(24), children: [
      Center(child: Text('BAB $chapter',
          style: const TextStyle(color: plum, letterSpacing: 3, fontWeight: FontWeight.bold))),
      const SizedBox(height: 25),
      const Text(
        'Hujan turun perlahan sore itu. Di balik jendela, dunia tampak seperti lukisan yang warnanya mulai memudar. Ia menarik napas panjang, mencoba mengumpulkan keberanian untuk membuka kembali halaman hidup yang selama ini ia tutup rapat.\n\nAda banyak hal yang ingin disampaikan, tetapi tidak semua kata mudah untuk diucapkan. Terkadang, diam menjadi satu-satunya cara untuk menjaga hati agar tidak semakin terluka.\n\nDan hari itu, sebuah pertemuan sederhana mengubah segalanya.',
        textAlign: TextAlign.justify,
        style: TextStyle(fontSize: 16, height: 1.9, color: ink),
      ),
      const SizedBox(height: 30),
      const Center(child: Text('— Akhir cuplikan —', style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic))),
    ]),
  );
}