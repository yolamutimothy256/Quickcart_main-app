import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double? size;
  final bool showText;
  
  const AppLogo({
    super.key,
    this.size,
    this.showText = false,
  });

  @override
  Widget build(BuildContext context) {
    final logoSize = size ?? 80.0;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(logoSize * 0.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(logoSize * 0.2),
            child: Image.asset(
              'quickcart.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF6366F1).withOpacity(0.1),
                  child: const Icon(
                    Icons.shopping_cart,
                    size: 40,
                    color: Color(0xFF6366F1),
                  ),
                );
              },
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 12),
          const Text(
            'QuickCart',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
              letterSpacing: -0.5,
            ),
          ),
        ],
      ],
    );
  }
}

