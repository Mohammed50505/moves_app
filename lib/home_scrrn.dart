import 'package:flutter/material.dart';
import 'package:moves_app/api_serves.dart';
import 'package:moves_app/crant.dart';
import 'package:moves_app/favirots_screen.dart';
import 'package:moves_app/view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

//Convert variable to notifier
//Wrap ui with valueListenableBuilder

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    
    ApiService.sendRequest(vm.currentPage);
    _scrollController.addListener(() {
      print(_scrollController.position.pixels);
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        ApiService.sendRequest(vm.currentPage);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Popular Movies"),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritesScreen()),
              );
            },
            icon: Icon(Icons.favorite_outline),
          ),

          ////////////////////////////////////////////////////
          IconButton(
            onPressed: () async {
              final SharedPreferences prefs =
                  await SharedPreferences.getInstance();
              await prefs.setBool('isDarkMode', !vm.isDarkMode.value);

              vm.isDarkMode.value = !vm.isDarkMode.value;
            },
            icon: vm.isDarkMode.value ? Icon(Icons.bedtime) : Icon(Icons.sunny),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: vm.movies,
        builder: (context, value, child) {
          return vm.movies.value.isEmpty
              ? Center(child: Text("No movies yet"))
              : ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.only(top: 30, right: 12, left: 12),
                  itemCount: vm.movies.value.length,
                  itemBuilder: (context, index) {
                    return crant(model: vm.movies.value[index]);
                  },
                );
        },
      ),
    );
  }
}
