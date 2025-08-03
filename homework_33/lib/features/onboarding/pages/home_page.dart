import 'package:flutter/material.dart';
import 'package:homework_33/features/onboarding/pages/continue.dart';
import 'package:homework_33/theme/app_theme.dart';
import 'package:provider/provider.dart';
import "package:homework_33/features/managers/cuisines_view_model.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, provider, child) => Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          leading: Icon(Icons.arrow_back, color: AppColors.icons),
          backgroundColor: AppColors.primary,
        ),
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : provider.products.isEmpty
            ? const Center(child: Text("Productlar yo'q"))
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 230,
                          height: 12,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 80),
                          child: Container(
                            width: 65,
                            height: 12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Select your cuisines preferences",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Please select your cuisines preferences for a better\nrecommendations or you can skip it.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 3.2 / 4,
                            ),
                        itemCount: provider.products.length,
                        itemBuilder: (context, index) {
                          final product = provider.products[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  provider.products[index]['image'],
                                  fit: BoxFit.cover,
                                  width: 98,
                                  height: 98,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                product["title"] ?? "No title",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                product["description"] ?? "",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 162,
                          height: 45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: AppColors.container,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 6, left: 55),
                            child: Text(
                              "Skip",
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Continue(),
                              ),
                            );
                          },
                          child: Container(
                            width: 162,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: AppColors.text,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.only(top: 6, left: 38),
                              child: Text(
                                "Continue",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
