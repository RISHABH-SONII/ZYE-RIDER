import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:zye_rides/core/themes/colors.dart';

// Status enum for order states
enum OrderStatus {
  pending,
  confirmed,
  preparing,
  onTheWay,
  delivered,
  cancelled
}

// Order item model
class OrderItem {
  final String name;
  final String image;
  final double price;
  final int quantity;
  final String unit;

  OrderItem({
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.unit,
  });
}

class ViewOrderDetailsPage extends StatefulWidget {
  const ViewOrderDetailsPage({Key? key}) : super(key: key);

  @override
  _ViewOrderDetailsPageState createState() => _ViewOrderDetailsPageState();
}

class _ViewOrderDetailsPageState extends State<ViewOrderDetailsPage> {
  // Sample order data
  final String orderId = "ZR-7845";
  final DateTime orderDate = DateTime(2025, 5, 10, 14, 30);
  final OrderStatus orderStatus = OrderStatus.onTheWay;
  final String paymentMethod = "Credit Card";
  final bool isPaid = true;

  // Sample address data
  final String storeAddress =
      "Fresh Vegetables Store, Kanakapura Main Rd, VISL Layout";
  final String deliveryAddress = "MG Road, Shivajinagar, Bengaluru";

  // Sample order items
  final List<OrderItem> orderItems = [
    OrderItem(
      name: "Fresh Red Onions",
      image: "assets/items/onions.png",
      price: 40.00,
      quantity: 1,
      unit: "kg",
    ),
    OrderItem(
      name: "Fresh Cauliflower",
      image: "assets/items/cauliflower.png",
      price: 35.00,
      quantity: 2,
      unit: "pcs",
    ),
    OrderItem(
      name: "Organic Carrots",
      image: "assets/items/carrots.png",
      price: 30.00,
      quantity: 500,
      unit: "g",
    ),
  ];

  // Sample pricing data
  final double subtotal = 110.00;
  final double deliveryFee = 30.00;
  final double tax = 9.50;
  final double total = 149.50;

  // Define colors for status display
  Color getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.amber;
      case OrderStatus.onTheWay:
        return Colors.purple;
      case OrderStatus.delivered:
        return kMainColor;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  // Convert status enum to display string
  String getStatusText(OrderStatus status, BuildContext context) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.onTheWay:
        return 'On The Way';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Main accent color from the app theme
    final Color accentColor = kMainColor;

    // Text styles
    final headingStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black.withOpacity(0.8),
    );

    final subheadingStyle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: Colors.black.withOpacity(0.7),
    );

    final textStyle = TextStyle(
      fontSize: 14,
      color: Colors.black.withOpacity(0.6),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Order Details",
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black.withOpacity(0.8),
              ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accentColor),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline, color: accentColor),
            onPressed: () {
              // Help action
            },
          ),
        ],
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.linearToEaseOut,
        child: Container(
          color: Colors.grey.shade50,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Order header with status
              _buildOrderHeader(accentColor, headingStyle, textStyle),

              const SizedBox(height: 20),

              // Timeline for order status
              _buildOrderTimeline(accentColor),

              const SizedBox(height: 20),

              // Delivery locations
              _buildDeliveryLocations(accentColor, headingStyle, textStyle),

              const SizedBox(height: 20),

              // Order items
              _buildOrderItems(
                  accentColor, headingStyle, subheadingStyle, textStyle),

              const SizedBox(height: 20),

              // Payment information
              _buildPaymentInfo(
                  accentColor, headingStyle, subheadingStyle, textStyle),

              const SizedBox(height: 24),

              // Action buttons based on status
              _buildActionButtons(accentColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderHeader(
      Color accentColor, TextStyle headingStyle, TextStyle textStyle) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Order #$orderId", style: headingStyle),
                    const SizedBox(height: 4),
                    Text(
                      "${orderDate.day}/${orderDate.month}/${orderDate.year} at ${orderDate.hour}:${orderDate.minute.toString().padLeft(2, '0')}",
                      style: textStyle,
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: getStatusColor(orderStatus).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: getStatusColor(orderStatus),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        orderStatus == OrderStatus.delivered
                            ? Icons.check_circle
                            : Icons.timelapse,
                        size: 16,
                        color: getStatusColor(orderStatus),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        getStatusText(orderStatus, context),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: getStatusColor(orderStatus),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTimeline(Color accentColor) {
    final List<Map<String, dynamic>> steps = [
      {
        'title': 'Order Placed',
        'subtitle': '10 May, 2:30 PM',
        'icon': Icons.shopping_cart,
        'done': true,
      },
      {
        'title': 'Order Confirmed',
        'subtitle': '10 May, 2:35 PM',
        'icon': Icons.check_circle,
        'done': true,
      },
      {
        'title': 'Preparing Order',
        'subtitle': '10 May, 2:45 PM',
        'icon': Icons.inventory,
        'done': orderStatus != OrderStatus.pending &&
            orderStatus != OrderStatus.confirmed,
      },
      {
        'title': 'On The Way',
        'subtitle': '10 May, 3:00 PM',
        'icon': Icons.delivery_dining,
        'done': orderStatus == OrderStatus.onTheWay ||
            orderStatus == OrderStatus.delivered,
      },
      {
        'title': 'Delivered',
        'subtitle': 'Estimated: 10 May, 3:30 PM',
        'icon': Icons.home,
        'done': orderStatus == OrderStatus.delivered,
      },
    ];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Order Status",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: steps.length,
              itemBuilder: (context, index) {
                final step = steps[index];
                final bool isLast = index == steps.length - 1;

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: step['done']
                                ? accentColor
                                : Colors.grey.shade300,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            step['icon'],
                            color: step['done']
                                ? Colors.white
                                : Colors.grey.shade500,
                            size: 16,
                          ),
                        ),
                        if (!isLast)
                          Container(
                            width: 2,
                            height: 30,
                            color: step['done']
                                ? accentColor
                                : Colors.grey.shade300,
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step['title'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: step['done']
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: step['done']
                                  ? Colors.black.withOpacity(0.8)
                                  : Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            step['subtitle'],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(height: isLast ? 0 : 16),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryLocations(
      Color accentColor, TextStyle headingStyle, TextStyle textStyle) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Delivery Information", style: headingStyle),
            const SizedBox(height: 16),

            // Pickup location
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.store,
                    size: 20,
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Pickup Location",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        storeAddress,
                        style: textStyle,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Container(
                width: 1,
                height: 30,
                color: Colors.grey.shade300,
              ),
            ),

            // Delivery location
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kMainColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.location_on,
                    size: 20,
                    color: kMainColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Delivery Location",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        deliveryAddress,
                        style: textStyle,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ETA and distance
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "Distance",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "16.5 km",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 1,
                    height: 30,
                    color: Colors.grey.shade300,
                  ),
                  Column(
                    children: [
                      Text(
                        "Delivery Time",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "20 min",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItems(Color accentColor, TextStyle headingStyle,
      TextStyle subheadingStyle, TextStyle textStyle) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order Items", style: headingStyle),
            const SizedBox(height: 16),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: orderItems.length,
              separatorBuilder: (context, index) => Divider(
                color: Colors.grey.shade200,
                height: 24,
              ),
              itemBuilder: (context, index) {
                final item = orderItems[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item image/icon placeholder
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Icon(
                          item.name.toLowerCase().contains("onion")
                              ? Icons.spa
                              : item.name.toLowerCase().contains("cauliflower")
                                  ? Icons.eco
                                  : Icons.agriculture,
                          color: accentColor,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Item details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: subheadingStyle,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${item.quantity} ${item.unit}",
                            style: textStyle,
                          ),
                        ],
                      ),
                    ),

                    // Item price
                    Text(
                      "₹${item.price.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black.withOpacity(0.7),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            // Order summary
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
              ),
              child: Column(
                children: [
                  _buildPricingRow(
                      "Subtotal", "₹${subtotal.toStringAsFixed(2)}"),
                  const SizedBox(height: 8),
                  _buildPricingRow(
                      "Delivery Fee", "₹${deliveryFee.toStringAsFixed(2)}"),
                  const SizedBox(height: 8),
                  _buildPricingRow("Tax", "₹${tax.toStringAsFixed(2)}"),
                  Divider(
                    color: Colors.grey.shade300,
                    height: 24,
                  ),
                  _buildPricingRow(
                    "Total",
                    "₹${total.toStringAsFixed(2)}",
                    isBold: true,
                    accentColor: accentColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPricingRow(String title, String amount,
      {bool isBold = false, Color? accentColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.black.withOpacity(isBold ? 0.8 : 0.6),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold && accentColor != null
                ? accentColor
                : Colors.black.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentInfo(Color accentColor, TextStyle headingStyle,
      TextStyle subheadingStyle, TextStyle textStyle) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Payment Information", style: headingStyle),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.credit_card,
                    size: 20,
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Payment Method",
                      style: subheadingStyle,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      paymentMethod,
                      style: textStyle,
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isPaid
                        ? kMainColor.withOpacity(0.1)
                        : Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isPaid ? "Paid" : "Pending",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isPaid ? kMainColor : Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(Color accentColor) {
    // Show different buttons based on order status
    if (orderStatus == OrderStatus.delivered) {
      return Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {
              // Action for reorder
            },
            icon: const Icon(Icons.refresh),
            label: const Text("Reorder"),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              // Action for support
            },
            icon: const Icon(Icons.headset_mic),
            label: const Text("Contact Support"),
            style: OutlinedButton.styleFrom(
              foregroundColor: accentColor,
              side: BorderSide(color: accentColor),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      );
    } else if (orderStatus == OrderStatus.cancelled) {
      return Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {
              // Action for reorder
            },
            icon: const Icon(Icons.refresh),
            label: const Text("Reorder"),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      );
    } else if (orderStatus == OrderStatus.onTheWay) {
      return Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {
              context.push("/ride/success");
              // Navigator.pushNamed(context, PageRoutes.deliverySuccessful);
            },
            icon: const Icon(Icons.check_circle),
            label: const Text("Mark as Delivered"),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.push("/chat");
                    // Navigator.pushNamed(context, PageRoutes.chatPage);
                  },
                  icon: const Icon(Icons.message),
                  label: const Text("Chat"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentColor,
                    side: BorderSide(color: accentColor),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Call action
                  },
                  icon: const Icon(Icons.phone),
                  label: const Text("Call"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentColor,
                    side: BorderSide(color: accentColor),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      // For pending, confirmed, or preparing statuses
      return Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {
              // Track order action
            },
            icon: const Icon(Icons.map),
            label: const Text("Track Order"),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              // Cancel order action
            },
            icon: const Icon(Icons.cancel),
            label: const Text("Cancel Order"),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      );
    }
  }
}
