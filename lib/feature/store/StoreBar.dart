import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/layout_constants.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/product/enums/dash_type.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';

class StoreBar extends StatelessWidget {
  const StoreBar({
    super.key,
    required this.image,
    required this.price,
    required this.name,
    this.dashType,
  });
  
  final String image;
  final int price;
  final String name;
  final DashType? dashType;

  static const double _itemHeight = 175.0;
  static const double _imageWidth = 150.0;
  static const double _borderWidth = 5.0;
  static const double _borderRadius = 15.0;

  @override
  Widget build(BuildContext context) {
    final isSelected = context.watch<GeneralProvider>().dashType == dashType;
    
    return Padding(
      padding: LayoutConstants.defaultAllPadding,
      child: TextButton(
        onPressed: () => _handleItemTap(context),
        child: Container(
          height: _itemHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_borderRadius),
            border: Border.all(
              color: isSelected ? Colors.red : Colors.black38,
              width: _borderWidth,
            ),
            color: Colors.amber[400],
          ),
          child: Row(
            children: [
              Padding(
                padding: LayoutConstants.defaultAllPadding,
                child: Image(
                  image: AssetImage('assets/png/store/$image'),
                  width: _imageWidth,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.storeItemName,
                  ),
                  Text(
                    price.toString(),
                    style: AppTextStyles.storeItemPrice,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleItemTap(BuildContext context) {
    context.read<GeneralProvider>().dashType = dashType;
  }
}
