import 'package:carts_app/Utils/images.dart';

class MarketplaceStore {
  const MarketplaceStore({
    required this.name,
    required this.logo,
    required this.url,
  });

  final String name;
  final String logo;
  final String url;

  static const List<MarketplaceStore> available = [
    MarketplaceStore(
      name: 'Amazon',
      logo: Images.amazonLogo,
      url: 'https://www.amazon.in/',
    ),
    MarketplaceStore(
      name: 'Flipkart',
      logo: Images.flipkartLogo,
      url: 'https://www.flipkart.com/',
    ),
    MarketplaceStore(
      name: 'Myntra',
      logo: Images.myntraLogo,
      url: 'https://www.myntra.com/',
    ),
    MarketplaceStore(
      name: 'Ajio',
      logo: Images.ajioLogo,
      url: 'https://www.ajio.com/',
    ),
  ];
}
