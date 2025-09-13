import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'product_model.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Products product;
  final bool isreverse;
  const ProductDetailsScreen({
    super.key,
    required this.product,
    this.isreverse = false,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Widget _buildImageSlider(List<String> images) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: images.isNotEmpty ? images.length : 1,
          itemBuilder: (context, index, realIndex) {
            final imageUrl = images.isNotEmpty
                ? images[index]
                : "https://via.placeholder.com/500";

            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Hero(
                tag: '${widget.product.title}${widget.isreverse}',
                child: CachedNetworkImage(
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  imageUrl: imageUrl,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, size: 40),
                ),
              ),
            );
          },
          options: CarouselOptions(
            height: 250,
            viewportFraction: 1,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            enlargeCenterPage: false,
            enableInfiniteScroll: true,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title ?? "Product Details"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSlider(widget.product.images!),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title ?? "Not Available",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "\$${widget.product.price?.toStringAsFixed(2) ?? "N/A"}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (widget.product.discountPercentage != null &&
                          widget.product.discountPercentage! > 0)
                        Text(
                          "-${widget.product.discountPercentage!.toStringAsFixed(0)}%",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, size: 18, color: Colors.amber.shade700),
                      const SizedBox(width: 4),
                      Text(
                        widget.product.rating?.toStringAsFixed(1) ?? "0.0",
                        style: const TextStyle(fontSize: 15),
                      ),
                      const Spacer(),
                      Text(
                        "${widget.product.stock ?? 0} in stock",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 32, thickness: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.product.description ?? "No description available.",
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
