
import 'package:flutter/material.dart';

void main() {
  runApp(const JalibabeApp());
}

const Color primaryColor = Color(0xFF292929);
const Color backgroundColor = Color(0xFFF7F7F7);
const Color accentColor = Color(0xFFE9A23B);

class JalibabeApp extends StatelessWidget {
  const JalibabeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jalibabe',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: primaryColor,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// FOOD DATA

class FoodItem {
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final IconData icon;

  const FoodItem({
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.icon,
  });
}

const List<FoodItem> foodItems = [
  FoodItem(
    name: 'Chicken Inasal',
    description: 'Grilled chicken with rice',
    price: 120,
    category: 'Meals',
    imageUrl: 'https://images.unsplash.com/photo-1532550907401-a500c9a57435?w=600',
    icon: Icons.restaurant,
  ),
  FoodItem(
    name: 'Pancit Canton',
    description: 'Classic stir-fried noodles',
    price: 90,
    category: 'Meals',
    imageUrl: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=600',
    icon: Icons.ramen_dining,
  ),
  FoodItem(
    name: 'Lumpiang Shanghai',
    description: 'Crispy Filipino spring rolls',
    price: 80,
    category: 'Snacks',
    imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600',
    icon: Icons.fastfood,
  ),
  FoodItem(
    name: 'Silog Meal',
    description: 'Fried rice, egg, and ulam',
    price: 100,
    category: 'Meals',
    imageUrl: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=600',
    icon: Icons.dinner_dining,
  ),
  FoodItem(
    name: 'Halo-Halo',
    description: 'A refreshing Filipino dessert',
    price: 75,
    category: 'Snacks',
    imageUrl: 'https://images.unsplash.com/photo-1505394033641-40c6ad1178d7?w=600',
    icon: Icons.icecream,
  ),
  FoodItem(
    name: 'Iced Tea',
    description: 'Cold and refreshing drink',
    price: 35,
    category: 'Drinks',
    imageUrl: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=600',
    icon: Icons.local_cafe,
  ),
  FoodItem(
    name: 'Bottled Water',
    description: 'Refreshing drinking water',
    price: 20,
    category: 'Drinks',
    imageUrl: 'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=600',
    icon: Icons.water_drop,
  ),
];

// REUSABLE FOOD IMAGE

class FoodImage extends StatelessWidget {
  final FoodItem item;
  final double? height;

  const FoodImage({
    super.key,
    required this.item,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      item.imageUrl,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          color: const Color(0xFFECEAE6),
          child: Icon(item.icon, size: 50, color: primaryColor),
        );
      },
    );
  }
}

// LOGIN SCREEN

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password.')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 42,
                    backgroundColor: primaryColor,
                    child: Icon(Icons.restaurant, color: Colors.white, size: 42),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'JALIBABE',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    'Your favorite Filipino comfort food',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Welcome Back!',
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Log in to order your favorite meals.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() => hidePassword = !hidePassword);
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('LOGIN'),
                  ),
                ),
                const SizedBox(height: 18),
                const Center(
                  child: Text(
                    'New to Jalibabe? Create an account soon!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// MAIN NAVIGATION

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  final List<FoodItem> cart = [];

  void addToCart(FoodItem item) {
    setState(() => cart.add(item));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart!'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void removeFromCart(int index) {
    setState(() => cart.removeAt(index));
  }

  void checkout() {
    if (cart.isEmpty) return;

    final total = cart.fold<double>(0, (sum, item) => sum + item.price);

    setState(() => cart.clear());

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrderConfirmation(total: total),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onMenuTap: () => setState(() => selectedIndex = 1),
        onBookTap: () => setState(() => selectedIndex = 3),
      ),
      MenuScreen(onAddToCart: addToCart),
      CartScreen(
        cart: cart,
        onRemove: removeFromCart,
        onCheckout: checkout,
      ),
      const ReservationsScreen(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('${cart.length}'),
              isLabelVisible: cart.isNotEmpty,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            label: 'Cart',
          ),
          const NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Reserve',
          ),
        ],
      ),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatelessWidget {
  final VoidCallback onMenuTap;
  final VoidCallback onBookTap;

  const HomeScreen({
    super.key,
    required this.onMenuTap,
    required this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: primaryColor,
                child: Icon(Icons.restaurant, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text(
                'JALIBABE',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                onPressed: onMenuTap,
                icon: const Icon(Icons.restaurant_menu),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'MASARAP NA, SULIT PA!',
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'A taste of home\nin every meal.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: onMenuTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Explore Menu'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'About Jalibabe',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Jalibabe brings affordable and delicious Filipino comfort food closer to you. Enjoy your favorite meals and reserve a table with ease.',
            style: TextStyle(color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Picks',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: onMenuTap,
                child: const Text('View All'),
              ),
            ],
          ),
          ...foodItems.take(3).map(
            (item) => Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(8),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    width: 65,
                    height: 65,
                    child: FoodImage(item: item),
                  ),
                ),
                title: Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('₱${item.price.toStringAsFixed(0)}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                onTap: onMenuTap,
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: onBookTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('BOOK A TABLE'),
            ),
          ),
        ],
      ),
    );
  }
}

// MENU SCREEN

class MenuScreen extends StatefulWidget {
  final Function(FoodItem) onAddToCart;

  const MenuScreen({super.key, required this.onAddToCart});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String selectedCategory = 'All';

  final categories = ['All', 'Meals', 'Snacks', 'Drinks'];

  @override
  Widget build(BuildContext context) {
    final filteredItems = foodItems.where((item) {
      return selectedCategory == 'All' ||
          item.category == selectedCategory;
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 5),
            child: Text(
              'Our Menu',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Discover your favorite Filipino meals.',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 45,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = categories[index];
                final selected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  selectedColor: primaryColor,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() => selectedCategory = category);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.70,
              ),
              itemBuilder: (context, index) {
                final item = filteredItems[index];

                return MenuFoodCard(
                  item: item,
                  onAdd: () => widget.onAddToCart(item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// MENU FOOD CARD

class MenuFoodCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onAdd;

  const MenuFoodCard({
    super.key,
    required this.item,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FoodImage(item: item),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            child: Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              item.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 7, 10, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '₱${item.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                IconButton.filled(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add, size: 19),
                  style: IconButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(35, 35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// CART SCREEN

class CartScreen extends StatelessWidget {
  final List<FoodItem> cart;
  final Function(int) onRemove;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.cart,
    required this.onRemove,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final total = cart.fold<double>(
      0,
      (sum, item) => sum + item.price,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Cart',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            if (cart.isEmpty)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 65,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your cart is empty',
                        style: TextStyle(color: Colors.grey, fontSize: 17),
                      ),
                      Text('Add some delicious food from our menu!'),
                    ],
                  ),
                ),
              )
            else ...[
              Expanded(
                child: ListView.builder(
                  itemCount: cart.length,
                  itemBuilder: (context, index) {
                    final item = cart[index];

                    return Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFECEAE6),
                          child: Icon(item.icon, color: primaryColor),
                        ),
                        title: Text(item.name),
                        subtitle: Text(
                          '₱${item.price.toStringAsFixed(0)}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => onRemove(index),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '₱${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onCheckout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('PLACE DEMO ORDER'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ORDER CONFIRMATION

class OrderConfirmation extends StatelessWidget {
  final double total;

  const OrderConfirmation({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Confirmation')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundColor: Color(0xFFE4F2E6),
                child: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 58,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Order Submitted!',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Your demo order total is ₱${total.toStringAsFixed(2)}.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'This is a demonstration only. No actual payment or food order was sent.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('BACK TO APP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// RESERVATIONS SCREEN

class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
  final nameController = TextEditingController();
  final guestsController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  void dispose() {
    nameController.dispose();
    guestsController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> chooseTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() => selectedTime = time);
    }
  }

  void confirmReservation() {
    final guests = int.tryParse(guestsController.text.trim());

    if (nameController.text.trim().isEmpty ||
        guests == null ||
        guests < 1 ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid details and complete the form.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReservationConfirmation(
          name: nameController.text.trim(),
          guests: guests,
          date: selectedDate!,
          time: selectedTime!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Text(
            'Book a Table',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Plan your visit and reserve your table at Jalibabe.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: guestsController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Number of Guests',
              prefixIcon: Icon(Icons.people_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: chooseDate,
            icon: const Icon(Icons.calendar_today),
            label: Text(
              selectedDate == null
                  ? 'Choose Reservation Date'
                  : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: chooseTime,
            icon: const Icon(Icons.access_time),
            label: Text(
              selectedTime == null
                  ? 'Choose Reservation Time'
                  : selectedTime!.format(context),
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: confirmReservation,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('CONFIRM RESERVATION'),
            ),
          ),
        ],
      ),
    );
  }
}

// RESERVATION CONFIRMATION

class ReservationConfirmation extends StatelessWidget {
  final String name;
  final int guests;
  final DateTime date;
  final TimeOfDay time;

  const ReservationConfirmation({
    super.key,
    required this.name,
    required this.guests,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservation')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE4F2E6),
                child: Icon(
                  Icons.check_circle,
                  size: 55,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Reservation Submitted!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Text('Thank you, $name!'),
              Text('Guests: $guests'),
              Text('Date: ${date.day}/${date.month}/${date.year}'),
              Text('Time: ${time.format(context)}'),
              const SizedBox(height: 25),
              const Text(
                'This is a demo confirmation. Your reservation has not been sent to a restaurant.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text('BACK TO APP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
