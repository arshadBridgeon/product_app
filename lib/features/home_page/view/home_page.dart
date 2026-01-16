import 'package:codetechno_task/features/home_page/widgets/baner.dart';
import 'package:codetechno_task/features/home_page/widgets/catogery_item.dart';
import 'package:codetechno_task/features/home_page/widgets/product_horizontal.dart';
import 'package:codetechno_task/features/login/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../login/service/login_service.dart';
import '../controller/product_controller.dart';

import '../widgets/section_title.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? userId;
  String? token;

  @override
  void initState() {
    super.initState();
    _loadCredentials();
  }

  Future<void> _loadCredentials() async {
    final id = await LocalStorage.getUserId();
    final tkn = await LocalStorage.getToken();

    if (!mounted) return;

    setState(() {
      userId = id;
      token = tkn;
    });

    if (userId != null && token != null) {
      context
          .read<ProductProvider>()
          .fetchProducts(id: userId!, token: token!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await LocalStorage.logout();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage(),));
            },
          )
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.products.isEmpty) {
            return const Center(child: Text('No Products Found'));
          }

          final featured = provider.products.take(5).toList();
          final daily = provider.products.skip(5).take(5).toList();

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BannerCarousel(height: size.height * 0.22),

                const SizedBox(height: 16),

                const SectionTitle(title: "Categories"),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(8),
                    itemCount: 6,
                    itemBuilder: (_, __) => const CategoryItem(),
                  ),
                ),

                const SizedBox(height: 16),
                const SectionTitle(title: "Featured Products"),
                ProductHorizontalList(products: featured),

                const SizedBox(height: 16),
                const SectionTitle(title: "Daily Best Selling"),
                ProductHorizontalList(products: daily),
              ],
            ),
          );
        },
      ),
    );
  }
}
