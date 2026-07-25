import 'models.dart';

/// The tab strip from the Category frame. Deliberately longer than fits on a
/// 375pt screen — that is what makes the strip/Wrap behaviour worth showing.
const List<String> bookCategories = [
  'All',
  'Novels',
  'Self Love',
  'Science',
  'Romantic',
  'Fantasy',
  'History',
  'Business',
];

/// Content from the Category frame.
///
/// NOTE: covers are deterministic placeholder photos (picsum) because the Figma
/// file is view-only for this account, so the real exports could not be pulled.
/// Swap `coverUrl` for the exported asset and nothing else has to change — every
/// cover box is sized by [AspectRatio], never by the image's intrinsic size.
const List<Book> catalog = [
  Book(
    title: 'The Da vinci Code',
    price: 19.99,
    coverUrl: 'https://picsum.photos/seed/davinci/400/400',
    category: 'Novels',
  ),
  Book(
    title: 'Carrie Fisher',
    price: 27.12,
    coverUrl: 'https://picsum.photos/seed/carriefisher/400/400',
    category: 'Novels',
  ),
  Book(
    title: 'The Good Sister',
    price: 27.12,
    coverUrl: 'https://picsum.photos/seed/goodsister/400/400',
    category: 'Romantic',
  ),
  Book(
    title: 'The Waiting',
    price: 27.12,
    coverUrl: 'https://picsum.photos/seed/thewaiting/400/400',
    category: 'Romantic',
  ),
  Book(
    title: 'Where Are You',
    price: 21.99,
    coverUrl: 'https://picsum.photos/seed/whereareyou/400/400',
    category: 'Self Love',
  ),
  Book(
    title: 'Bright Young Women',
    price: 23.50,
    coverUrl: 'https://picsum.photos/seed/brightyoung/400/400',
    category: 'Novels',
  ),
  // A title long enough to prove the ellipsis rule on the narrowest screen.
  Book(
    title: 'The Subtle Art of Not Giving a F*ck: A Counterintuitive Approach',
    price: 59.99,
    coverUrl: 'https://picsum.photos/seed/subtleart/400/400',
    category: 'Self Love',
  ),
  Book(
    title: 'A Brief History of Time',
    price: 18.75,
    coverUrl: 'https://picsum.photos/seed/briefhistory/400/400',
    category: 'Science',
  ),
  Book(
    title: 'Astrophysics for People in a Hurry',
    price: 16.40,
    coverUrl: 'https://picsum.photos/seed/astrophysics/400/400',
    category: 'Science',
  ),
  Book(
    title: 'The Kite Runner',
    price: 14.99,
    coverUrl: 'https://picsum.photos/seed/kiterunner/400/400',
    category: 'Novels',
  ),
  Book(
    title: 'Sapiens: A Brief History of Humankind',
    price: 24.00,
    coverUrl: 'https://picsum.photos/seed/sapiens/400/400',
    category: 'History',
  ),
  Book(
    title: 'Atomic Habits',
    price: 22.30,
    coverUrl: 'https://picsum.photos/seed/atomichabits/400/400',
    category: 'Business',
  ),
  Book(
    title: 'The Night Circus',
    price: 20.10,
    coverUrl: 'https://picsum.photos/seed/nightcircus/400/400',
    category: 'Fantasy',
  ),
  Book(
    title: 'Piranesi',
    price: 17.95,
    coverUrl: 'https://picsum.photos/seed/piranesi/400/400',
    category: 'Fantasy',
  ),
];

/// `All` returns everything; any other tab filters.
List<Book> booksIn(String category) => category == 'All'
    ? catalog
    : catalog.where((book) => book.category == category).toList();
