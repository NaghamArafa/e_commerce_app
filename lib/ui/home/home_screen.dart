
import 'package:ecommerce/ui/home/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}

  class _HomeScreenState extends State<HomeScreen>{

    HomeViewModel homeViewModel = GetIt.instance.get<HomeViewModel>();

    @override
    void initState(){
      super.initState();
    }
    @override
  Widget build(BuildContext context) {
   return const Placeholder();
   }

  }
