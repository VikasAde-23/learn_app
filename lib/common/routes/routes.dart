import 'package:flutter/material.dart';
import 'package:learn_app/common/features/login_form/ui/login_form_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/ui/buyers_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/ui/coolies_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/ui/sellers_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/ui/transporters_feature.dart';
import 'package:learn_app/common/features/partners/add_partners/ui/add_partners_feature.dart';
import 'package:learn_app/common/features/partners/ui/partners_feature.dart';
import 'package:learn_app/common/features/registration_form/ui/registration_form_feature.dart';
import 'package:learn_app/common/features/result_screen/ui/result_screen_feature.dart';

class LearnAppRoutes {
  static String initialRoute = "/";
  static String loginForm = 'login_form';
  static String registrationForm = 'registration_form';
  static String resultScreen = "result_screen";
  static String partners = "partners";
  static String addPartners = "add_partners";
  static String sellers = "sellers_Screen";
  static String buyers = "buyers";
  static String transporters = "transporters";
  static String coolies = "coolies";

  static setUpRoutes(BuildContext context) {
    return <String, WidgetBuilder>{
      initialRoute: (BuildContext context) => LoginFormFeature(),
      loginForm: (BuildContext context) => LoginFormFeature(),
      registrationForm: (BuildContext context) => RegistrationFormFeature(),
      resultScreen: (BuildContext context) => ResultScreenFeature(),
      partners: (BuildContext context) => PartnersFeature(),
      addPartners: (BuildContext context) => AddPartnersFeature(),
      sellers: (BuildContext context) => SellersFeature(),
      buyers: (BuildContext context) => BuyersFeature(),
      transporters: (BuildContext context) => TransportersFeature(),
      coolies: (BuildContext context) => CooliesFeature(),
    };
  }
}
