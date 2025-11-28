// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Account/UI/account_page.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:flutter/material.dart';

// class DrivesPage extends StatelessWidget {
//   const DrivesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: const Account(),
//       appBar: AppBar(
//         title: Text(AppLocalizations.of(context)!.drives!,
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
//         child: const Drives(),
//       ),
//     );
//   }
// }

// class Drives extends StatelessWidget {
//   const Drives({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         ListView(
//           children: <Widget>[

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

//       ],
//     );
//   }
// }
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';

import '../../../../core/widgets/drawer.dart';

class DrivesPage extends StatefulWidget {
  const DrivesPage({super.key});

  @override
  State<DrivesPage> createState() => _DrivesPageState();
}

class _DrivesPageState extends State<DrivesPage> {
  String? token;

  @override
  void initState() {
    super.initState();
    _loadToken();
    print("Auth token ::: $token");
  }

  @override
  void dispose() {
    super.dispose();
    token = null;
  }

  Future<void> _loadToken() async {
    final savedToken = await SharedPrefHelper.getAuthToken();
    setState(() {
      token = savedToken;
    });
  }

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
              AppLocalizations.of(context)!.drives ?? 'My Drives',
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            titleSpacing: 0.0,
            actions: [
              IconButton(
                icon: Icon(Icons.filter_list, color: Colors.grey[800]),
                onPressed: () {
                  _showFilterBottomSheet(context);
                },
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: Colors.grey[800]),
                onPressed: () {
                  /*......*/
                },
              ),
            ],
          ),
          body: FadedSlideAnimation(
            beginOffset: const Offset(0, 0.3),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.easeOutQuint,
            child: const Drives(),
          ),
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Drives',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => context.pop(),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Date Range',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildFilterChip(context, 'Today', isSelected: false),
                const SizedBox(width: 10),
                _buildFilterChip(context, 'This Week', isSelected: true),
                const SizedBox(width: 10),
                _buildFilterChip(context, 'This Month', isSelected: false),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Payment Method',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildFilterChip(context, 'Online', isSelected: true),
                const SizedBox(width: 10),
                _buildFilterChip(context, 'Cash', isSelected: false),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Apply Filters',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label,
      {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? kMainColor.withOpacity(0.1)
            : kVeryLightPurple.withOpacity(0.5),
        border: Border.all(
          color: isSelected ? kMainColor : Colors.grey[300]!,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: isSelected ? kMainColor : Colors.grey[700],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class Drives extends StatelessWidget {
  const Drives({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Summary card
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color.fromARGB(255, 255, 255, 255),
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
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'This Week Summary',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  Text(
                    '8-14 May, 2025',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSummaryItem(
                      context, '24', 'Rides', Icons.directions_car_filled),
                  _buildVerticalDivider(),
                  _buildSummaryItem(
                      context, '124km', 'Distance', Icons.timeline),
                  _buildVerticalDivider(),
                  _buildSummaryItem(context, '₹1,250', 'Earnings',
                      Icons.account_balance_wallet),
                ],
              ),
            ],
          ),
        ),

        // Tab header for drives list
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Text(
                'Recent Drives',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  // View all drives
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: kMainColor,
                ),
                child: const Text(
                  'View All',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                ),
              ),
            ],
          ),
        ),

        // Drives list
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 6, // Number of drives
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _buildDriveItem(context, index),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryItem(
      BuildContext context, String value, String label, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kMainColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: kMainColor,
            size: 22,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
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
      height: 40,
      width: 1,
      color: Colors.grey[200],
    );
  }

  Widget _buildDriveItem(BuildContext context, int index) {
    // Alternate data for variety
    final deliveryNames = [
      'Vegetables',
      'Groceries',
      'Electronics',
      'Medicines',
      'Food Order',
      'Clothing'
    ];
    final amounts = ['₹450', '₹320', '₹650', '₹180', '₹550', '₹720'];
    final earnings = ['₹45', '₹32', '₹65', '₹20', '₹55', '₹70'];
    final itemCounts = [3, 5, 1, 2, 4, 2];
    final dates = [
      '14 May 2025, 10:30 am',
      '13 May 2025, 02:15 pm',
      '12 May 2025, 11:45 am',
      '11 May 2025, 09:20 am',
      '10 May 2025, 07:30 pm',
      '09 May 2025, 04:50 pm',
    ];

    // Use these arrays to create each item
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            kMainColor.withOpacity(0.01),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kMainColor.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(
          color: kMainColor.withOpacity(0.05),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery type and details
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deliveryNames[index % deliveryNames.length],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${itemCounts[index % itemCounts.length]} items | ${dates[index % dates.length]}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              // Order amount
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      amounts[index % amounts.length],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: kMainColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.online ?? 'Online',
                        style: TextStyle(
                          fontSize: 11,
                          color: kMainColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Earnings
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      earnings[index % earnings.length],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppLocalizations.of(context)!.earnings ?? 'Earnings',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Add a view details button or similar UI element
          if (index == 0) // Only for the first item
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      // Show ride details
                      context.go("/ride/details");
                      // Navigator.popAndPushNamed(context, PageRoutes.viewdetail);
                    },
                    icon: Icon(
                      Icons.visibility_outlined,
                      size: 16,
                      color: kMainColor,
                    ),
                    label: Text(
                      'View Details',
                      style: TextStyle(
                        fontSize: 12,
                        color: kMainColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
