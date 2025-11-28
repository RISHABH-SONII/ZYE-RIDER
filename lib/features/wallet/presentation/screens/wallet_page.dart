// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Account/UI/account_page.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:zye_rides/Themes/style.dart';
// import 'package:flutter/material.dart';

// class WalletPage extends StatelessWidget {
//   const WalletPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: const Account(),
//       appBar: AppBar(
//         title: Text(AppLocalizations.of(context)!.wallet!,
//             style:
//                 Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w500)),
//         titleSpacing: 0.0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.more_vert),
//             onPressed: () {
//               /*......*/
//             },
//           ),
//         ],
//       ),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: const Wallet(),
//       ),
//     );
//   }
// }

// class Wallet extends StatelessWidget {
//   const Wallet({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         ListView(
//           children: <Widget>[
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12.0),
//               child: ListTile(
//                 title: Text(
//                   AppLocalizations.of(context)!.availableBalance!.toUpperCase(),
//                   style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                       letterSpacing: 0.67, color: kHintColor, fontWeight: FontWeight.w500),
//                 ),
//                 subtitle: Text(
//                   '\$ 520.50',
//                   style: listTitleTextStyle.copyWith(
//                       fontSize: 35.0, color: kMainColor, letterSpacing: 0.18),
//                 ),
//               ),
//             ),
//             Container(
//               height: 40.0,
//               padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
//               color: Theme.of(context).cardColor,
//               child: Text(
//                 AppLocalizations.of(context)!.recent!,
//                 style: Theme.of(context)
//                     .textTheme
//                     .titleSmall!
//                     .copyWith(color: kTextColor, fontWeight: FontWeight.w500, letterSpacing: 0.08),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$80.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$5.20',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$110.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$9.50',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$80.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$6.50',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$80.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$5.20',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$110.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$9.50',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(AppLocalizations.of(context)!.vegetable!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 10.0),
//                       Text('3 items | 30 June 2018, 11.59 am',
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$80.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.online!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                   const Spacer(),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: <Widget>[
//                       Text(
//                         '\$6.50',
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(height: 10.0),
//                       Text(AppLocalizations.of(context)!.earnings!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .titleLarge!
//                               .copyWith(color: kTextColor, fontSize: 11.7)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//               color: Theme.of(context).cardColor,
//               thickness: 5.0,
//             ),
//           ],
//         ),
//         Positioned.directional(
//           textDirection: Directionality.of(context),
//           top: 70.0,
//           end: 20.0,
//           child: Container(
//             height: 46.0,
//             width: 134.0,
//             color: kMainColor,
//             child: TextButton(
//               style: TextButton.styleFrom(
//                 backgroundColor: kMainColor,
//               ),
//               onPressed: () => Navigator.pushNamed(context, PageRoutes.addToBank),
//               child: Text(
//                 AppLocalizations.of(context)!.sendToBank!,
//                 style: bottomBarTextStyle.copyWith(fontWeight: FontWeight.w500),
//               ),
//             ),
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

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const DrawerProvider(),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          AppLocalizations.of(context)!.wallet ?? 'Wallet',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        titleSpacing: 0.0,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list, color: Colors.grey[700]),
            onPressed: () {
              // Show filter options
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.grey[700]),
            onPressed: () {
              // Show more options
            },
          ),
        ],
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.easeOutQuint,
        child: const WalletContent(),
      ),
    );
  }
}

class WalletContent extends StatelessWidget {
  const WalletContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        ListView(
          padding: const EdgeInsets.only(bottom: 20),
          children: <Widget>[
            // Balance Card
            _buildBalanceCard(context),

            // Transactions Header
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.recent ??
                        'Recent Transactions',
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Filter transactions
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Row(
                      children: [
                        Text(
                          'All',
                          style: TextStyle(
                            color: kMainColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_down,
                            color: kMainColor, size: 16)
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Transactions List
            Container(
              margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 6, // Number of transactions
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: Colors.grey[200],
                  indent: 16,
                  endIndent: 16,
                ),
                itemBuilder: (context, index) =>
                    _buildTransactionItem(context, index),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: kMainGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kMainColor.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.availableBalance?.toUpperCase() ??
                'AVAILABLE BALANCE',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '₹520.50',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  context.push("/bank/add");
                },
                // onPressed: () =>
                //     Navigator.pushNamed(context, PageRoutes.addToBank),
                style: ElevatedButton.styleFrom(
                  foregroundColor: kMainColor,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.account_balance,
                      size: 16,
                      color: kMainColor,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      AppLocalizations.of(context)!.sendToBank ??
                          'Send to Bank',
                      style: TextStyle(
                        color: kMainColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBalanceInfoItem('This Week', '₹124.50', Colors.white),
              _buildBalanceInfoItem('This Month', '₹520.50', Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceInfoItem(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color.withOpacity(0.8),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionItem(BuildContext context, int index) {
    // Sample data
    final deliveryTypes = [
      'Vegetables',
      'Groceries',
      'Electronics',
      'Medicines',
      'Food Order',
      'Clothing'
    ];
    final amounts = [
      '₹80.00',
      '₹110.00',
      '₹80.00',
      '₹80.00',
      '₹110.00',
      '₹80.00'
    ];
    final earnings = ['₹5.20', '₹9.50', '₹6.50', '₹5.20', '₹9.50', '₹6.50'];
    final dates = [
      '14 May 2025, 10:30 am',
      '13 May 2025, 02:15 pm',
      '12 May 2025, 11:45 am',
      '11 May 2025, 09:20 am',
      '10 May 2025, 07:30 pm',
      '09 May 2025, 04:50 pm',
    ];

    return InkWell(
      onTap: () {
        // View transaction details
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: <Widget>[
            // Left: Order icon and type
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: kMainColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                color: kMainColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // Center: Order details
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    deliveryTypes[index % deliveryTypes.length],
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '3 items | ${dates[index % dates.length]}',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Right: Amount and earning
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Row(
                  children: [
                    Text(
                      amounts[index % amounts.length],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: kMainColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.online ?? 'Online',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: kMainColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.earnings ?? 'Earnings',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      earnings[index % earnings.length],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: kMainColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
