import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/widgets/drawer.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';

class TncPage extends StatefulWidget {

  const TncPage({super.key});

  @override
  State<TncPage> createState() => _TncPageState();
}

class _TncPageState extends State<TncPage> {

  @override
  void initState () {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerProvider(),
      appBar: AppBar(
        titleSpacing: 0.0,
        title:
            Text(AppLocalizations.of(context)!.tnc!, style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.linearToEaseOut,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(48.0),
                color: Theme.of(context).cardColor,
                child: FadedScaleAnimation(
                  fadeDuration: const Duration(milliseconds: 400),
                  scaleDuration: const Duration(milliseconds: 400),
                  child: const Image(
                    image: AssetImage("images/logos/logo_delivery.png"), //delivoo logo
                    height: 130.0,
                    width: 99.7,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      AppLocalizations.of(context)!.termsOfUse!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      AppLocalizations.of(context)!.aboutBody!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      AppLocalizations.of(context)!.companyPolicy!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      AppLocalizations.of(context)!.aboutBody!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
