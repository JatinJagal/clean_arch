import 'package:flutter/material.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

class ProductCard extends StatelessWidget {
  final ProductDataModel productData;
  final VoidCallback onAddRemoveCart;
  final VoidCallback onAddRemoveFavourite;
  final bool isInCart;
  final bool isFavourite;
  const ProductCard(
      {required this.productData,
      required this.onAddRemoveCart,
      required this.onAddRemoveFavourite,
      required this.isInCart,
      required this.isFavourite,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with discount badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.network(
                  // product['image'],
                  productData.image!,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 120,
                    width: double.infinity,
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              if (productData.rating!.rate! > 0.0) //product['discount'] > 0
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      // '-${product['discount']}%',
                      '-${productData.rating!.rate}%',

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onAddRemoveFavourite,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      size: 16,
                      color: isFavourite ? Colors.red : Colors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Product Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    // product['name'],
                    productData.title!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    // product['title'],
                    productData.title!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Rating
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 14,
                        color: Colors.amber[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        // product['rating'].toString(),
                        productData.rating!.rate.toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        // ' (${product['reviews']})',
                        " (124)",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Price Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        // '\$${product['price']}',
                        '\$${productData.price}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF6C63FF),
                        ),
                      ),
                      const SizedBox(width: 8),
                      /* IconButton(
                          onPressed: onAddRemoveCart,
                          icon: Icon(
                            isInCart
                                ? Icons.check_box
                                : Icons.add_shopping_cart_outlined,
                            color: Colors.black,
                            size: 20,
                          ))*/

                      InkWell(
                        onTap: onAddRemoveCart,
                        child: Container(
                          padding: const EdgeInsets.all(6.0),
                          decoration: BoxDecoration(
                              color: isInCart ? Colors.black : Colors.white,
                              border: isInCart
                                  ? null
                                  : Border.all(color: Colors.black),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(12))),
                          child: Row(
                            children: [
                              Text(
                                isInCart ? "Remove" : "Add to cart",
                                style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        isInCart ? Colors.white : Colors.black),
                              ),
                            ],
                          ),
                        ),
                      )
                      // if (product['originalPrice'] !=
                      //     product['price'])
                      //   Text(
                      //     '\$${product['originalPrice']}',
                      //     style: TextStyle(
                      //       fontSize: 12,
                      //       color: Colors.grey[500],
                      //       decoration:
                      //           TextDecoration.lineThrough,
                      //     ),
                      //   ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
