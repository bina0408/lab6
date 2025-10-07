import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.light(), home: const HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lab 6 Tasks (No Provider)")),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          StaticProfileCard(),
          InteractiveProfileCard(),
          ProductCard(productName: "Phone", price: 999.99),
          LikeButton(),
          InteractiveLikeButton(),
          UsernameForm(),
          CounterPage(),
          CounterWithDecrement(),
          ToggleVisibility(),
          ItemListScreen(),
          ColorBox(),
          SwitchManager(),
          NameParent(),
          TemperatureConverter(),
          SurveyApp(),
          Grandparent(),
          CounterScreen(),
          UserScreen(),
          ExtendedCounterScreen(),
          ThemeSwitcher(),
          TodoListScreen(),
          FavoriteWidget(),
          ProductScreen(),
          AsyncScreen(),
          SettingsScreen(),
        ],
      ),
    );
  }
}

class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text("John Doe"),
        subtitle: Text("john.doe@email.com"),
      ),
    );
  }
}

class InteractiveProfileCard extends StatelessWidget {
  const InteractiveProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text("Jane Smith"),
        subtitle: Text("jane.smith@email.com"),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(productName),
        subtitle: Text("\$${price.toStringAsFixed(2)}"),
      ),
    );
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});
  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return Icon(_isLiked ? Icons.favorite : Icons.favorite_border);
  }
}

class InteractiveLikeButton extends StatefulWidget {
  const InteractiveLikeButton({super.key});
  @override
  State<InteractiveLikeButton> createState() => _InteractiveLikeButtonState();
}

class _InteractiveLikeButtonState extends State<InteractiveLikeButton> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border),
      onPressed: () => setState(() => _isLiked = !_isLiked),
    );
  }
}

class UsernameForm extends StatefulWidget {
  const UsernameForm({super.key});
  @override
  State<UsernameForm> createState() => _UsernameFormState();
}

class _UsernameFormState extends State<UsernameForm> {
  String _userName = "";
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(onChanged: (v) => setState(() => _userName = v)),
        Text("Current username: $_userName"),
      ],
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  void _incrementCounter() => setState(() => _counter++);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Count: $_counter"),
        FloatingActionButton(
          onPressed: _incrementCounter,
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class CounterWithDecrement extends StatefulWidget {
  const CounterWithDecrement({super.key});
  @override
  State<CounterWithDecrement> createState() => _CounterWithDecrementState();
}

class _CounterWithDecrementState extends State<CounterWithDecrement> {
  int _counter = 0;
  void _increment() => setState(() => _counter++);
  void _decrement() => setState(() => _counter--);
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FloatingActionButton(
          onPressed: _decrement,
          child: const Icon(Icons.remove),
        ),
        Text("Count: $_counter"),
        FloatingActionButton(
          onPressed: _increment,
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class ToggleVisibility extends StatefulWidget {
  const ToggleVisibility({super.key});
  @override
  State<ToggleVisibility> createState() => _ToggleVisibilityState();
}

class _ToggleVisibilityState extends State<ToggleVisibility> {
  bool _isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _isVisible = !_isVisible),
          child: const Text("Toggle"),
        ),
        if (_isVisible) const Text("Visible Text"),
      ],
    );
  }
}

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});
  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  final TextEditingController _controller = TextEditingController();
  List<String> _items = [];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: _controller),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _items.add(_controller.text);
              _controller.clear();
            });
          },
          child: const Text("Add"),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            itemCount: _items.length,
            itemBuilder: (_, i) => ListTile(title: Text(_items[i])),
          ),
        ),
      ],
    );
  }
}

class ColorBox extends StatefulWidget {
  const ColorBox({super.key});
  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {
  Color _color = Colors.red;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(width: 200, height: 200, color: _color),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => setState(() => _color = Colors.red),
              child: const Text("Red"),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _color = Colors.green),
              child: const Text("Green"),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _color = Colors.blue),
              child: const Text("Blue"),
            ),
          ],
        ),
      ],
    );
  }
}

class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});
  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;
  void _handleSwitchChanged(bool v) {
    setState(() => _isActive = v);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("The Switch is: ${_isActive ? "ON" : "OFF"}"),
        Switch(value: _isActive, onChanged: _handleSwitchChanged),
      ],
    );
  }
}

class NameParent extends StatefulWidget {
  const NameParent({super.key});
  @override
  State<NameParent> createState() => _NameParentState();
}

class _NameParentState extends State<NameParent> {
  String _name = "Guest";
  @override
  Widget build(BuildContext context) {
    return Greeting(name: _name);
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});
  @override
  Widget build(BuildContext context) {
    return Text("Hello, $name");
  }
}

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});
  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          keyboardType: TextInputType.number,
          onChanged: (v) => setState(() => _celsius = double.tryParse(v) ?? 0),
        ),
        Text("Fahrenheit: ${_celsius * 9 / 5 + 32}"),
      ],
    );
  }
}

class SurveyApp extends StatefulWidget {
  const SurveyApp({super.key});
  @override
  State<SurveyApp> createState() => _SurveyAppState();
}

class _SurveyAppState extends State<SurveyApp> {
  double _satisfaction = 5;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: _satisfaction,
          min: 0,
          max: 10,
          onChanged: (v) => setState(() => _satisfaction = v),
        ),
        Text(
          _satisfaction < 3
              ? "Awful"
              : _satisfaction < 7
              ? "Okay"
              : "Great!",
        ),
      ],
    );
  }
}

class Grandparent extends StatefulWidget {
  const Grandparent({super.key});
  @override
  State<Grandparent> createState() => _GrandparentState();
}

class _GrandparentState extends State<Grandparent> {
  int _counter = 0;
  void _increment() => setState(() => _counter++);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Count: $_counter"),
        ElevatedButton(onPressed: _increment, child: const Text("Increment")),
      ],
    );
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _count = 0;

  void _increment() {
    setState(() {
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Count: $_count"),
        FloatingActionButton(
          onPressed: _increment,
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  String _username = "Guest";

  void _makeAdmin() {
    setState(() {
      _username = "Admin";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("User: $_username"),
        ElevatedButton(onPressed: _makeAdmin, child: const Text("Make Admin")),
      ],
    );
  }
}

class ExtendedCounterScreen extends StatefulWidget {
  const ExtendedCounterScreen({super.key});

  @override
  State<ExtendedCounterScreen> createState() => _ExtendedCounterScreenState();
}

class _ExtendedCounterScreenState extends State<ExtendedCounterScreen> {
  int _count = 0;

  void _increment() => setState(() => _count++);
  void _decrement() => setState(() => _count--);
  void _reset() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Count: $_count"),
        ElevatedButton(onPressed: _increment, child: const Text("Increment")),
        ElevatedButton(onPressed: _decrement, child: const Text("Decrement")),
        ElevatedButton(onPressed: _reset, child: const Text("Reset")),
      ],
    );
  }
}

class ThemeSwitcher extends StatefulWidget {
  const ThemeSwitcher({super.key});

  @override
  State<ThemeSwitcher> createState() => _ThemeSwitcherState();
}

class _ThemeSwitcherState extends State<ThemeSwitcher> {
  bool _isDarkMode = false;

  void _toggle() => setState(() => _isDarkMode = !_isDarkMode);

  @override
  Widget build(BuildContext context) {
    return Switch(value: _isDarkMode, onChanged: (_) => _toggle());
  }
}

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});
  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final controller = TextEditingController();
  List<String> tasks = [];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: controller),
        ElevatedButton(
          onPressed: () {
            setState(() {
              tasks.add(controller.text);
              controller.clear();
            });
          },
          child: const Text("Add"),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(tasks[i]),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => setState(() => tasks.removeAt(i)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});
  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFav = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isFav ? Icons.favorite : Icons.favorite_border),
      onPressed: () => setState(() => _isFav = !_isFav),
    );
  }
}

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<String> cart = [];
  final products = ["Shoes", "Hat", "Shirt"];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...products.map(
          (p) => ListTile(
            title: Text(p),
            trailing: ElevatedButton(
              onPressed: () => setState(() => cart.add(p)),
              child: const Text("Add to Cart"),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => CartScreen(cart: cart))),
          child: const Text("Go to Cart"),
        ),
      ],
    );
  }
}

class CartScreen extends StatelessWidget {
  final List<String> cart;
  const CartScreen({super.key, required this.cart});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: ListView(
        children: cart.map((i) => ListTile(title: Text(i))).toList(),
      ),
    );
  }
}

class AsyncScreen extends StatefulWidget {
  const AsyncScreen({super.key});
  @override
  State<AsyncScreen> createState() => _AsyncScreenState();
}

class _AsyncScreenState extends State<AsyncScreen> {
  bool isLoading = true;
  String data = "";

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        data = "User Data Loaded";
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading ? const CircularProgressIndicator() : Text(data);
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = false;
  double volumeLevel = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Switch(
          value: notificationsEnabled,
          onChanged: (_) =>
              setState(() => notificationsEnabled = !notificationsEnabled),
        ),
        Slider(
          value: volumeLevel,
          onChanged: (v) => setState(() => volumeLevel = v),
        ),
      ],
    );
  }
}
