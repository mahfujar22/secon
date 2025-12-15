import 'package:provider/provider.dart';

import '../provider/subscription_provider.dart';

var providers = [
  // ChangeNotifierProvider<EmailProvider>(create: ((context) => EmailProvider())),

  // ChangeNotifierProvider(create: (_) => InternetConnectionProvider()),

  // ChangeNotifierProvider<SubscriptionProvider>(
  //     create: ((context) => SubscriptionProvider())),
  ChangeNotifierProvider<SubscriptionProvider>(
    create: ((context) => SubscriptionProvider()),
  ),

  // ChangeNotifierProvider<DateTimeProvider>(
  //   create: ((context) => DateTimeProvider()),
  // ),
];
