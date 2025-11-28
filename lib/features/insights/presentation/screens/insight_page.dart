// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Account/UI/account_page.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:flutter/material.dart';

// class InsightPage extends StatelessWidget {
//   const InsightPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: const Account(),
//       appBar: AppBar(
//         title: Text(AppLocalizations.of(context)!.insight!,
//             style:
//                 Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w500)),
//         titleSpacing: 0.0,
//         actions: <Widget>[
//           Row(
//             children: <Widget>[
//               Text(
//                 AppLocalizations.of(context)!.today!.toUpperCase(),
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineMedium!
//                     .copyWith(fontSize: 15.0, letterSpacing: 1.5, color: kMainColor),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.arrow_drop_down),
//                 color: kMainColor,
//                 onPressed: () {
//                   /*....*/
//                 },
//               )
//             ],
//           )
//         ],
//       ),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: const Insight(),
//       ),
//     );
//   }
// }

// class Insight extends StatelessWidget {
//   const Insight({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       children: <Widget>[
//         Divider(
//           color: Theme.of(context).cardColor,
//           thickness: 8.0,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10.0),
//           child: Row(
//             children: <Widget>[
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: Text(
//                       '64',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                     ),
//                   ),
//                   Text(
//                     AppLocalizations.of(context)!.orders!,
//                     style: Theme.of(context)
//                         .textTheme
//                         .titleLarge!
//                         .copyWith(fontWeight: FontWeight.w500, color: const Color(0xff6a6c74)),
//                   ),
//                 ],
//               ),
//               const Spacer(),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: Text(
//                       '68 km',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                     ),
//                   ),
//                   Text(
//                     AppLocalizations.of(context)!.ride!,
//                     style: Theme.of(context)
//                         .textTheme
//                         .titleLarge!
//                         .copyWith(fontWeight: FontWeight.w500, color: const Color(0xff6a6c74)),
//                   ),
//                 ],
//               ),
//               const Spacer(),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: Text(
//                       '\$302.50',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                     ),
//                   ),
//                   Text(
//                     AppLocalizations.of(context)!.earnings!,
//                     style: Theme.of(context)
//                         .textTheme
//                         .titleLarge!
//                         .copyWith(fontWeight: FontWeight.w500, color: const Color(0xff6a6c74)),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         Divider(
//           color: Theme.of(context).cardColor,
//           thickness: 6.7,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(AppLocalizations.of(context)!.earnings!.toUpperCase(),
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineMedium!
//                       .copyWith(fontSize: 15.0, letterSpacing: 1.5)),
//               Center(
//                 child: FadedScaleAnimation(
//                   fadeDuration: const Duration(milliseconds: 400),
//                   scaleDuration: const Duration(milliseconds: 400),
//                   child: Image(
//                     image: const AssetImage("images/graph.png"),
//                     color: kMainColor,
//                     colorBlendMode: BlendMode.color,
//                     height: 200.0,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               GestureDetector(
//                 onTap: () => Navigator.pushNamed(context, PageRoutes.walletPage),
//                 child: Center(
//                   child: Text(
//                     AppLocalizations.of(context)!.viewAll!.toUpperCase(),
//                     style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                         color: kMainColor, letterSpacing: 1.33, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Divider(
//           color: Theme.of(context).cardColor,
//           thickness: 6.7,
//         ),
//         Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(AppLocalizations.of(context)!.orders!.toUpperCase(),
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineMedium!
//                       .copyWith(fontSize: 15.0, letterSpacing: 1.5)),
//               Center(
//                 child: FadedScaleAnimation(
//                   fadeDuration: const Duration(milliseconds: 400),
//                   scaleDuration: const Duration(milliseconds: 400),
//                   child: Image(
//                     image: const AssetImage("images/graph1.png"),
//                     color: kMainColor,
//                     colorBlendMode: BlendMode.color,
//                     height: 200.0,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/core/widgets/drawer.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';

class InsightPage extends StatefulWidget {
  const InsightPage({super.key});

  @override
  State<InsightPage> createState() => _InsightPageState();
}

class _InsightPageState extends State<InsightPage> {
  String _selectedPeriod = 'TODAY';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.grey[50]!,
              Colors.white,
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          drawer: const DrawerProvider(),
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text(
              AppLocalizations.of(context)!.insight ?? 'Insight',
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            titleSpacing: 0.0,
            actions: <Widget>[
              InkWell(
                onTap: () {
                  _showPeriodSelectionSheet(context);
                },
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: kMainColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: <Widget>[
                      Text(
                        _selectedPeriod,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: kMainColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: kMainColor,
                        size: 18,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          body: FadedSlideAnimation(
            beginOffset: const Offset(0, 0.3),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.easeOutQuint,
            child: const InsightContent(),
          ),
        ),
      ),
    );
  }

  void _showPeriodSelectionSheet(BuildContext context) {
    final options = ['TODAY', 'THIS WEEK', 'THIS MONTH', 'LAST 3 MONTHS'];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'Select Period',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            const Divider(),
            ...options
                .map((option) => ListTile(
                      title: Text(
                        option,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: _selectedPeriod == option
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: _selectedPeriod == option
                              ? kMainColor
                              : Colors.black87,
                        ),
                      ),
                      leading: _selectedPeriod == option
                          ? Icon(Icons.radio_button_checked, color: kMainColor)
                          : Icon(Icons.radio_button_unchecked,
                              color: Colors.grey[400]),
                      onTap: () {
                        setState(() => _selectedPeriod = option);
                        context.pop();
                      },
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}

class InsightContent extends StatelessWidget {
  const InsightContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Summary Stats Cards
          _buildSummaryStatsCard(context),

          // Earnings Chart Section
          _buildSectionHeader(context, 'EARNINGS'),
          _buildEarningsChartCard(context),

          // Orders Chart Section
          _buildSectionHeader(context, 'ORDERS COMPLETED'),
          _buildOrdersChartCard(context),

          // Performance Section
          _buildSectionHeader(context, 'PERFORMANCE'),
          _buildPerformanceCard(context),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  Widget _buildSummaryStatsCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            kMainColor.withOpacity(0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kMainColor.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: kMainColor.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          _buildStatItem(
              context,
              '64',
              AppLocalizations.of(context)!.orders ?? 'Orders',
              Icons.delivery_dining),
          _buildVerticalDivider(),
          _buildStatItem(context, '68 km',
              AppLocalizations.of(context)!.ride ?? 'Distance', Icons.route),
          _buildVerticalDivider(),
          _buildStatItem(
              context,
              '₹302.50',
              AppLocalizations.of(context)!.earnings ?? 'Earnings',
              Icons.account_balance_wallet),
        ],
      ),
    );
  }

  Widget _buildStatItem(
      BuildContext context, String value, String label, IconData icon) {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kMainColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: kMainColor,
            size: 24,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 60,
      width: 1,
      color: Colors.grey[200],
    );
  }

  Widget _buildEarningsChartCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '₹302.50',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'Total Earnings',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kMainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_upward,
                      color: kMainColor,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '12%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: kMainColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: _buildSimpleLineChart(),
          ),
          const SizedBox(height: 16),
          InkWell(
            // onTap: () => Navigator.pushNamed(context, PageRoutes.walletPage),
            onTap: () {
              context.push("/wallet");
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'VIEW DETAILED REPORT',
                  style: TextStyle(
                    color: kMainColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward,
                  color: kMainColor,
                  size: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleLineChart() {
    // Sample data
    final List<double> data = [100, 120, 80, 150, 200, 180, 240];
    final double maxValue =
        data.reduce((curr, next) => curr > next ? curr : next);

    return Column(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(data.length, (index) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: (data[index] / maxValue) * 140,
                        decoration: BoxDecoration(
                          gradient: kMainGradient,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Mon', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Tue', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Wed', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Thu', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Fri', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Sat', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Sun', style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildOrdersChartCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header section with order stats
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '64',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                'Total Orders',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),
              // Moved the chips below to prevent overflow
              Row(
                children: [
                  _buildOrderTypeChip('Completed', 52, kMainColor),
                  const SizedBox(width: 8),
                  _buildOrderTypeChip('Cancelled', 12, Colors.red),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: _buildSimpleBarChart(),
          ),
        ],
      ),
    );
  }

// Optimized the chips to take less horizontal space
  Widget _buildOrderTypeChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Important to prevent expansion
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$count $label',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleBarChart() {
    // Sample data - completed and cancelled orders for each day
    final List<List<int>> data = [
      [8, 1], // [completed, cancelled]
      [10, 2],
      [7, 3],
      [12, 1],
      [15, 2],
      [9, 2],
      [6, 1],
    ];

    // Find the maximum total value to scale the bars
    final int maxTotal =
        data.map((day) => day[0] + day[1]).reduce((a, b) => a > b ? a : b);

    return Column(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(data.length, (index) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Cancelled orders (red)
                      Container(
                        height: (data[index][1] / maxTotal) * 140,
                        decoration: BoxDecoration(
                          color: Colors.red[400],
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ),
                      // Completed orders (green)
                      Container(
                        height: (data[index][0] / maxTotal) * 140,
                        decoration: BoxDecoration(
                          color: kMainColor,
                          borderRadius: BorderRadius.vertical(
                            top: data[index][1] == 0
                                ? const Radius.circular(4)
                                : Radius.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Mon', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Tue', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Wed', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Thu', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Fri', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Sat', style: TextStyle(fontSize: 10, color: Colors.grey)),
            Text('Sun', style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildPerformanceCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildPerformanceItem(
              context, 'On-time Delivery Rate', '96%', 0.96, kMainColor),
          const SizedBox(height: 16),
          _buildPerformanceItem(
              context, 'Customer Rating', '4.8/5', 0.92, kMainColor),
          const SizedBox(height: 16),
          _buildPerformanceItem(
              context, 'Order Completion Rate', '92%', 0.92, Colors.blue[700]!),
        ],
      ),
    );
  }

  Widget _buildPerformanceItem(BuildContext context, String label, String value,
      double progress, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            // Background
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            // Foreground (progress)
            Container(
              height: 6,
              width: MediaQuery.of(context).size.width *
                  progress *
                  0.8, // Accounting for padding
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
