import 'package:flutter/material.dart';
import '../domain/models/navigation_item.dart';

const List<NavItem> navItemsList = <NavItem>[
  NavItem(
    label: 'Men',
    group: 'men',
    color: Color(0xFFEE5F73),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Topwear',
          links: <NavLink>[
            NavLink(label: 'T-Shirts'),
            NavLink(label: 'Casual Shirts'),
            NavLink(label: 'Formal Shirts'),
            NavLink(label: 'Sweatshirts'),
            NavLink(label: 'Sweaters'),
            NavLink(label: 'Jackets'),
            NavLink(label: 'Blazers & Coats'),
            NavLink(label: 'Suits'),
            NavLink(label: 'Rain Jackets'),
          ],
        ),
        NavSection(
          title: 'Indian & Festive Wear',
          links: <NavLink>[
            NavLink(label: 'Kurtas & Kurta Sets'),
            NavLink(label: 'Sherwanis'),
            NavLink(label: 'Nehru Jackets'),
            NavLink(label: 'Dhotis'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Bottomwear',
          links: <NavLink>[
            NavLink(label: 'Jeans'),
            NavLink(label: 'Casual Trousers'),
            NavLink(label: 'Formal Trousers'),
            NavLink(label: 'Shorts'),
            NavLink(label: 'Track Pants & Joggers'),
          ],
        ),
        NavSection(
          title: 'Innerwear & Sleepwear',
          links: <NavLink>[
            NavLink(label: 'Briefs & Trunks'),
            NavLink(label: 'Boxers'),
            NavLink(label: 'Vests'),
            NavLink(label: 'Sleepwear & Loungewear'),
            NavLink(label: 'Thermals'),
          ],
        ),
        NavSection(
          title: 'Plus Size',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Footwear',
          links: <NavLink>[
            NavLink(label: 'Casual Shoes'),
            NavLink(label: 'Sports Shoes'),
            NavLink(label: 'Formal Shoes'),
            NavLink(label: 'Sneakers'),
            NavLink(label: 'Sandals & Floaters'),
            NavLink(label: 'Flip Flops'),
            NavLink(label: 'Socks'),
          ],
        ),
        NavSection(
          title: 'Personal Care & Grooming',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Sunglasses & Frames',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Watches',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Sports & Active Wear',
          links: <NavLink>[
            NavLink(label: 'Sports Shoes'),
            NavLink(label: 'Sports Sandals'),
            NavLink(label: 'Active T-Shirts'),
            NavLink(label: 'Track Pants & Shorts'),
            NavLink(label: 'Tracksuits'),
            NavLink(label: 'Jackets & Sweatshirts'),
            NavLink(label: 'Sports Accessories'),
            NavLink(label: 'Swimwear'),
          ],
        ),
        NavSection(
          title: 'Gadgets',
          links: <NavLink>[
            NavLink(label: 'Smart Wearables'),
            NavLink(label: 'Fitness Gadgets'),
            NavLink(label: 'Headphones'),
            NavLink(label: 'Speakers'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Fashion Accessories',
          links: <NavLink>[
            NavLink(label: 'Wallets'),
            NavLink(label: 'Belts'),
            NavLink(label: 'Perfumes & Body Mists'),
            NavLink(label: 'Trimmers'),
            NavLink(label: 'Deodorants'),
            NavLink(label: 'Ties, Cufflinks & Pocket Squares'),
            NavLink(label: 'Accessory Gift Sets'),
            NavLink(label: 'Caps & Hats'),
            NavLink(label: 'Mufflers, Scarves & Gloves'),
            NavLink(label: 'Phone Cases'),
            NavLink(label: 'Rings & Wristwear'),
            NavLink(label: 'Helmets'),
          ],
        ),
        NavSection(
          title: 'Bags & Backpacks',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Luggages & Trolleys',
          links: <NavLink>[
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Women',
    group: 'women',
    color: Color(0xFFFB56C1),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Indian & Fusion Wear',
          links: <NavLink>[
            NavLink(label: 'Kurtas & Suits'),
            NavLink(label: 'Kurtis, Tunics & Tops'),
            NavLink(label: 'Sarees'),
            NavLink(label: 'Ethnic Wear'),
            NavLink(label: 'Leggings, Salwars & Churidars'),
            NavLink(label: 'Skirts & Palazzos'),
            NavLink(label: 'Dress Materials'),
            NavLink(label: 'Lehenga Cholis'),
            NavLink(label: 'Dupattas & Shawls'),
            NavLink(label: 'Jackets'),
          ],
        ),
        NavSection(
          title: 'Belts, Scarves & More',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Watches & Wearables',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Western Wear',
          links: <NavLink>[
            NavLink(label: 'Dresses'),
            NavLink(label: 'Tops'),
            NavLink(label: 'Tshirts'),
            NavLink(label: 'Jeans'),
            NavLink(label: 'Trousers & Capris'),
            NavLink(label: 'Shorts & Skirts'),
            NavLink(label: 'Co-ords'),
            NavLink(label: 'Playsuits'),
            NavLink(label: 'Jumpsuits'),
            NavLink(label: 'Shrugs'),
            NavLink(label: 'Sweaters & Sweatshirts'),
            NavLink(label: 'Jackets & Coats'),
            NavLink(label: 'Blazers & Waistcoats'),
          ],
        ),
        NavSection(
          title: 'Plus Size',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Maternity',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Sunglasses & Frames',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Footwear',
          links: <NavLink>[
            NavLink(label: 'Flats'),
            NavLink(label: 'Casual Shoes'),
            NavLink(label: 'Heels'),
            NavLink(label: 'Boots'),
            NavLink(label: 'Sports Shoes & Floaters'),
          ],
        ),
        NavSection(
          title: 'Sports & Active Wear',
          links: <NavLink>[
            NavLink(label: 'Clothing'),
            NavLink(label: 'Footwear'),
            NavLink(label: 'Sports Accessories'),
            NavLink(label: 'Sports Equipment'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Lingerie & Sleepwear',
          links: <NavLink>[
            NavLink(label: 'Bra'),
            NavLink(label: 'Briefs'),
            NavLink(label: 'Shapewear'),
            NavLink(label: 'Sleepwear & Loungewear'),
            NavLink(label: 'Swimwear'),
            NavLink(label: 'Camisoles & Thermals'),
          ],
        ),
        NavSection(
          title: 'Beauty & Personal Care',
          links: <NavLink>[
            NavLink(label: 'Makeup'),
            NavLink(label: 'Skincare'),
            NavLink(label: 'Premium Beauty'),
            NavLink(label: 'Lipsticks'),
            NavLink(label: 'Fragrances'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Gadgets',
          links: <NavLink>[
            NavLink(label: 'Smart Wearables'),
            NavLink(label: 'Fitness Gadgets'),
            NavLink(label: 'Headphones'),
            NavLink(label: 'Speakers'),
          ],
        ),
        NavSection(
          title: 'Jewellery',
          links: <NavLink>[
            NavLink(label: 'Fashion Jewellery'),
            NavLink(label: 'Fine Jewellery'),
            NavLink(label: 'Earrings'),
          ],
        ),
        NavSection(
          title: 'Backpacks',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Handbags, Bags & Wallets',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Luggages & Trolleys',
          links: <NavLink>[
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Kids',
    group: 'kids',
    color: Color(0xFFF26A10),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Boys Clothing',
          links: <NavLink>[
            NavLink(label: 'T-Shirts'),
            NavLink(label: 'Shirts'),
            NavLink(label: 'Shorts'),
            NavLink(label: 'Jeans'),
            NavLink(label: 'Trousers'),
            NavLink(label: 'Clothing Sets'),
            NavLink(label: 'Ethnic Wear'),
            NavLink(label: 'Track Pants & Pyjamas'),
            NavLink(label: 'Jacket, Sweater & Sweatshirts'),
            NavLink(label: 'Party Wear'),
            NavLink(label: 'Innerwear & Thermals'),
            NavLink(label: 'Nightwear & Loungewear'),
            NavLink(label: 'Value Packs'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Girls Clothing',
          links: <NavLink>[
            NavLink(label: 'Dresses'),
            NavLink(label: 'Tops'),
            NavLink(label: 'Tshirts'),
            NavLink(label: 'Clothing Sets'),
            NavLink(label: 'Lehenga choli'),
            NavLink(label: 'Kurta Sets'),
            NavLink(label: 'Party wear'),
            NavLink(label: 'Dungarees & Jumpsuits'),
            NavLink(label: 'Skirts & shorts'),
            NavLink(label: 'Tights & Leggings'),
            NavLink(label: 'Jeans, Trousers & Capris'),
            NavLink(label: 'Jacket, Sweater & Sweatshirts'),
            NavLink(label: 'Innerwear & Thermals'),
            NavLink(label: 'Nightwear & Loungewear'),
            NavLink(label: 'Value Packs'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Footwear',
          links: <NavLink>[
            NavLink(label: 'Casual Shoes'),
            NavLink(label: 'Flipflops'),
            NavLink(label: 'Sports Shoes'),
            NavLink(label: 'Flats'),
            NavLink(label: 'Sandals'),
            NavLink(label: 'Heels'),
            NavLink(label: 'School Shoes'),
            NavLink(label: 'Socks'),
          ],
        ),
        NavSection(
          title: 'Toys & Games',
          links: <NavLink>[
            NavLink(label: 'Learning & Development'),
            NavLink(label: 'Activity Toys'),
            NavLink(label: 'Soft Toys'),
            NavLink(label: 'Action Figure / Play set'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Infants',
          links: <NavLink>[
            NavLink(label: 'Bodysuits'),
            NavLink(label: 'Rompers & Sleepsuits'),
            NavLink(label: 'Clothing Sets'),
            NavLink(label: 'Tshirts & Tops'),
            NavLink(label: 'Dresses'),
            NavLink(label: 'Bottom wear'),
            NavLink(label: 'Winter Wear'),
            NavLink(label: 'Innerwear & Sleepwear'),
            NavLink(label: 'Infant Care'),
          ],
        ),
        NavSection(
          title: 'Home & Bath',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Personal Care',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Kids Accessories',
          links: <NavLink>[
            NavLink(label: 'Bags & Backpacks'),
            NavLink(label: 'Watches'),
            NavLink(label: 'Jewellery & Hair accessory'),
            NavLink(label: 'Sunglasses'),
            NavLink(label: 'Masks & Protective Gears'),
            NavLink(label: 'Caps & Hats'),
          ],
        ),
        NavSection(
          title: 'Brands',
          links: <NavLink>[
            NavLink(label: 'H&M'),
            NavLink(label: 'Max Kids'),
            NavLink(label: 'Pantaloons'),
            NavLink(label: 'United Colors Of Benetton Kids'),
            NavLink(label: 'YK'),
            NavLink(label: 'U.S. Polo Assn. Kids'),
            NavLink(label: 'Mothercare'),
            NavLink(label: 'HRX'),
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Home',
    group: 'home',
    color: Color(0xFFF2C210),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Bed Linen & Furnishing',
          links: <NavLink>[
            NavLink(label: 'Bed Runners'),
            NavLink(label: 'Mattress Protectors'),
            NavLink(label: 'Bedsheets'),
            NavLink(label: 'Bedding Sets'),
            NavLink(label: 'Blankets, Quilts & Dohars'),
            NavLink(label: 'Pillows & Pillow Covers'),
            NavLink(label: 'Bed Covers'),
            NavLink(label: 'Diwan Sets'),
            NavLink(label: 'Chair Pads & Covers'),
            NavLink(label: 'Sofa Covers'),
          ],
        ),
        NavSection(
          title: 'Flooring',
          links: <NavLink>[
            NavLink(label: 'Floor Runners'),
            NavLink(label: 'Carpets'),
            NavLink(label: 'Floor Mats & Dhurries'),
            NavLink(label: 'Door Mats'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Bath',
          links: <NavLink>[
            NavLink(label: 'Bath Towels'),
            NavLink(label: 'Hand & Face Towels'),
            NavLink(label: 'Beach Towels'),
            NavLink(label: 'Towels Set'),
            NavLink(label: 'Bath Rugs'),
            NavLink(label: 'Bath Robes'),
            NavLink(label: 'Bathroom Accessories'),
            NavLink(label: 'Shower Curtains'),
          ],
        ),
        NavSection(
          title: 'Lamps & Lighting',
          links: <NavLink>[
            NavLink(label: 'Floor Lamps'),
            NavLink(label: 'Ceiling Lamps'),
            NavLink(label: 'Table Lamps'),
            NavLink(label: 'Wall Lamps'),
            NavLink(label: 'Outdoor Lamps'),
            NavLink(label: 'String Lights'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Home Décor',
          links: <NavLink>[
            NavLink(label: 'Plants & Planters'),
            NavLink(label: 'Aromas & Candles'),
            NavLink(label: 'Clocks'),
            NavLink(label: 'Mirrors'),
            NavLink(label: 'Wall Décor'),
            NavLink(label: 'Festive Decor'),
            NavLink(label: 'Pooja Essentials'),
            NavLink(label: 'Wall Shelves'),
            NavLink(label: 'Fountains'),
            NavLink(label: 'Showpieces & Vases'),
            NavLink(label: 'Ottoman'),
          ],
        ),
        NavSection(
          title: 'Cushions & Cushion Covers',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Curtains',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Furniture',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Home Gift Sets',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Kitchen & Table',
          links: <NavLink>[
            NavLink(label: 'Table Runners'),
            NavLink(label: 'Dinnerware & Serveware'),
            NavLink(label: 'Cups and Mugs'),
            NavLink(label: 'Bakeware & Cookware'),
            NavLink(label: 'Kitchen Storage & Tools'),
            NavLink(label: 'Bar & Drinkware'),
            NavLink(label: 'Table Covers & Furnishings'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Storage',
          links: <NavLink>[
            NavLink(label: 'Bins'),
            NavLink(label: 'Hangers'),
            NavLink(label: 'Organisers'),
            NavLink(label: 'Hooks & Holders'),
            NavLink(label: 'Laundry Bags'),
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Beauty',
    group: 'beauty',
    color: Color(0xFF0DB7AF),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Makeup',
          links: <NavLink>[
            NavLink(label: 'Lipstick'),
            NavLink(label: 'Lip Gloss'),
            NavLink(label: 'Lip Liner'),
            NavLink(label: 'Mascara'),
            NavLink(label: 'Eyeliner'),
            NavLink(label: 'Kajal'),
            NavLink(label: 'Eyeshadow'),
            NavLink(label: 'Foundation'),
            NavLink(label: 'Primer'),
            NavLink(label: 'Concealer'),
            NavLink(label: 'Compact'),
            NavLink(label: 'Nail Polish'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Skincare, Bath & Body',
          links: <NavLink>[
            NavLink(label: 'Face Moisturiser'),
            NavLink(label: 'Cleanser'),
            NavLink(label: 'Masks & Peel'),
            NavLink(label: 'Sunscreen'),
            NavLink(label: 'Serum'),
            NavLink(label: 'Face Wash'),
            NavLink(label: 'Eye Cream'),
            NavLink(label: 'Lip Balm'),
            NavLink(label: 'Body Lotion'),
            NavLink(label: 'Body Wash'),
            NavLink(label: 'Body Scrub'),
            NavLink(label: 'Hand Cream'),
          ],
        ),
        NavSection(
          title: 'Baby Care',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Masks',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Haircare',
          links: <NavLink>[
            NavLink(label: 'Shampoo'),
            NavLink(label: 'Conditioner'),
            NavLink(label: 'Hair Cream'),
            NavLink(label: 'Hair Oil'),
            NavLink(label: 'Hair Gel'),
            NavLink(label: 'Hair Color'),
            NavLink(label: 'Hair Serum'),
            NavLink(label: 'Hair Accessory'),
          ],
        ),
        NavSection(
          title: 'Fragrances',
          links: <NavLink>[
            NavLink(label: 'Perfume'),
            NavLink(label: 'Deodorant'),
            NavLink(label: 'Body Mist'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Appliances',
          links: <NavLink>[
            NavLink(label: 'Hair Straightener'),
            NavLink(label: 'Hair Dryer'),
            NavLink(label: 'Epilator'),
          ],
        ),
        NavSection(
          title: 'Men\'s Grooming',
          links: <NavLink>[
            NavLink(label: 'Trimmers'),
            NavLink(label: 'Beard Oil'),
            NavLink(label: 'Hair Wax'),
          ],
        ),
        NavSection(
          title: 'Beauty Gift & Makeup Set',
          links: <NavLink>[
            NavLink(label: 'Beauty Gift'),
            NavLink(label: 'Makeup Kit'),
          ],
        ),
        NavSection(
          title: 'Premium Beauty',
          links: <NavLink>[
          ],
        ),
        NavSection(
          title: 'Wellness & Hygiene',
          links: <NavLink>[
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Top Brands',
          links: <NavLink>[
            NavLink(label: 'Lakme'),
            NavLink(label: 'Maybelline'),
            NavLink(label: 'LOreal'),
            NavLink(label: 'Philips'),
            NavLink(label: 'Bath & Body Works'),
            NavLink(label: 'THE BODY SHOP'),
            NavLink(label: 'Biotique'),
            NavLink(label: 'Mamaearth'),
            NavLink(label: 'MCaffeine'),
            NavLink(label: 'Nivea'),
            NavLink(label: 'Lotus Herbals'),
            NavLink(label: 'LOreal Professionnel'),
            NavLink(label: 'KAMA AYURVEDA'),
            NavLink(label: 'M.A.C'),
            NavLink(label: 'Forest Essentials'),
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Genz',
    group: 'genz',
    color: Color(0xFF0DB7AF),
    isNew: false,
    columns: <List<NavSection>>[
      <NavSection>[
        NavSection(
          title: 'Women\'s Western Wear',
          links: <NavLink>[
            NavLink(label: 'Dresses Under ₹599'),
            NavLink(label: 'Tops Under ₹399'),
            NavLink(label: 'Jeans Under ₹599'),
            NavLink(label: 'Trousers Under ₹699'),
            NavLink(label: 'T-shirts Under ₹299'),
            NavLink(label: 'Shirts Under ₹499'),
            NavLink(label: 'Skirts Under ₹499'),
            NavLink(label: 'Shorts Under ₹699'),
            NavLink(label: 'Co-ords Under ₹799'),
            NavLink(label: 'Jumpsuits Under ₹899'),
            NavLink(label: 'Track pants Under ₹699'),
            NavLink(label: 'Jackets Under ₹899'),
            NavLink(label: 'Sweatshirts Under ₹699'),
            NavLink(label: 'Sweaters Under ₹899'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Women\'s Ethnic Wear',
          links: <NavLink>[
            NavLink(label: 'Kurtas Under ₹399'),
            NavLink(label: 'Kurtis Under ₹499'),
            NavLink(label: 'Kurta sets Under ₹499'),
            NavLink(label: 'Ethnic Dresses Under ₹999'),
            NavLink(label: 'Palazzos Under ₹799'),
          ],
        ),
        NavSection(
          title: 'Lingerie & Loungewear',
          links: <NavLink>[
            NavLink(label: 'Bras Under ₹399'),
            NavLink(label: 'Night suits Under ₹799'),
            NavLink(label: 'Nightdresses Under ₹999'),
            NavLink(label: 'Lounge pants Under ₹999'),
            NavLink(label: 'Briefs Under ₹599'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Men\'s Casual Wear',
          links: <NavLink>[
            NavLink(label: 'T-shirts Under ₹299'),
            NavLink(label: 'Shirts Under ₹499'),
            NavLink(label: 'Jeans Under ₹599'),
            NavLink(label: 'Trousers Under ₹699'),
            NavLink(label: 'Shorts Under ₹599'),
            NavLink(label: 'Track pants Under ₹699'),
            NavLink(label: 'Jackets Under ₹899'),
            NavLink(label: 'Sweatshirts Under ₹699'),
            NavLink(label: 'Sweaters Under ₹999'),
            NavLink(label: 'Co-ords Under ₹999'),
          ],
        ),
        NavSection(
          title: 'Men\'s Occassion Wear',
          links: <NavLink>[
            NavLink(label: 'Kurtas Under ₹799'),
            NavLink(label: 'Kurta Sets Under ₹999'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Women\'s Footwear',
          links: <NavLink>[
            NavLink(label: 'Heels Under ₹599'),
            NavLink(label: 'Flats Under ₹499'),
            NavLink(label: 'Casual shoes Under ₹699'),
            NavLink(label: 'Sports shoes Under ₹999'),
            NavLink(label: 'Flip flops Under ₹799'),
            NavLink(label: 'Boots Under ₹999'),
            NavLink(label: 'Ballerinas Under ₹799'),
          ],
        ),
        NavSection(
          title: 'Men\'s Footwear',
          links: <NavLink>[
            NavLink(label: 'Casual shoes Under ₹799'),
            NavLink(label: 'Sports shoes Under ₹999'),
            NavLink(label: 'Formal shoes Under ₹999'),
            NavLink(label: 'Sandals Under ₹799'),
            NavLink(label: 'Flip flops Under ₹499'),
            NavLink(label: 'Boots Under ₹999'),
          ],
        ),
      ],
      <NavSection>[
        NavSection(
          title: 'Beauty & Grooming',
          links: <NavLink>[
            NavLink(label: 'Skincare Under ₹299'),
            NavLink(label: 'Haircare Under ₹399'),
            NavLink(label: 'Bath & Body Under ₹399'),
            NavLink(label: 'MakeUp Under ₹299'),
            NavLink(label: 'Fragrances Under ₹399'),
            NavLink(label: 'Appliances Under ₹999'),
          ],
        ),
        NavSection(
          title: 'Accessories',
          links: <NavLink>[
            NavLink(label: 'Jewellery Under ₹299'),
            NavLink(label: 'Handbags Under ₹499'),
            NavLink(label: 'Clutches Under ₹999'),
            NavLink(label: 'Backpacks Under ₹699'),
            NavLink(label: 'Wallets Under ₹499'),
            NavLink(label: 'Sunglasses Under ₹699'),
            NavLink(label: 'Belts Under ₹799'),
            NavLink(label: 'Caps Under ₹899'),
          ],
        ),
      ],
    ],
  ),
  NavItem(
    label: 'Studio',
    group: 'studio',
    color: Color(0xFFFF3F6C),
    isNew: true,
    columns: <List<NavSection>>[
    ],
  ),
];
