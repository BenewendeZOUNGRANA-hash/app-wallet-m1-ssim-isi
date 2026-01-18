import 'package:app_2_ssim_wallet/views/page_accueil.dart';
import 'package:app_2_ssim_wallet/views/page_compteur.dart';
import 'package:app_2_ssim_wallet/views/page_profil.dart';
import 'package:app_2_ssim_wallet/views/page_wallet.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/page-accueil";
  static final Map<String, WidgetBuilder> routes = {
    '/page-accueil': (context) =>PageAccueil(),
    '/page-profil': (context) => PageProfil(),
    '/page-wallet': (context)=> PageWallet(),
    '/page-compteur':(context)=> PageCompteur(),
  };
}