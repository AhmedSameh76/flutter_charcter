import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_charcter/Data/model/characters.dart';
import 'package:flutter_charcter/constants/my_colors.dart';
import 'package:flutter_charcter/logic/cubit/characters_cubit.dart';
import 'package:flutter_charcter/presentation/widget/charcter_item.dart';
import 'package:flutter_offline/flutter_offline.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<Character> allCharcters;
  late List<Character> searchedForCharcter;
  bool isSearching = false;
  final searchTextController = TextEditingController();

  Widget buildSearchFelid() {
    return TextField(
      controller: searchTextController,
      cursorColor: MyColors.myGrey,
      decoration: InputDecoration(
        hintText: "Find character...",
        border: InputBorder.none,
        hintStyle: TextStyle(color: MyColors.myGrey, fontSize: 18),
      ),
      style: TextStyle(color: MyColors.myGrey, fontSize: 18),
      onChanged: (searchedCharacter) {
        addSearchForItemToSearchList(searchedCharacter);
      },
    );
  }

  void addSearchForItemToSearchList(String searchedCharacter) {
    searchedForCharcter =
        allCharcters
            .where(
              (character) =>
                  character.name.toLowerCase().startsWith(searchedCharacter),
            )
            .toList();
    setState(() {});
  }

  List<Widget> buildAppBarAction() {
    if (isSearching) {
      return [
        IconButton(
          onPressed: () {
            clearSearch();
            Navigator.pop(context);
          },
          icon: Icon(Icons.clear, color: MyColors.myGrey),
        ),
      ];
    } else {
      return [
        IconButton(onPressed: startSearch, icon: Icon(Icons.search, size: 35)),
      ];
    }
  }

  void startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: stopSearch));
    setState(() {
      isSearching = true;
    });
  }

  void stopSearch() {
    clearSearch();
    setState(() {
      isSearching = false;
    });
  }

  void clearSearch() {
    setState(() {
      searchTextController.clear();
    });
  }

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CharactersCubit>(context).getAllCharacter();
  }

  Widget buildBlocWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharacterLodded) {
          allCharcters = state.characters;
          return buildLoadedListWidget();
        } else {
          return showLoadingIndictor();
        }
      },
    );
  }

  Widget showLoadingIndictor() {
    return const Center(
      child: CircularProgressIndicator(color: MyColors.myYellow),
    );
  }

  Widget buildLoadedListWidget() {
    return SingleChildScrollView(
      child: Container(
        color: MyColors.myGrey,
        child: Column(children: [buildCharctersList()]),
      ),
    );
  }

  Widget buildCharctersList() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 1,
        childAspectRatio: 2 / 3,
        mainAxisSpacing: 1,
      ),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount:
          searchTextController.text.isEmpty
              ? allCharcters.length
              : searchedForCharcter.length,
      itemBuilder: (context, index) {
        return CharcterItem(
          character:
              searchTextController.text.isEmpty
                  ? allCharcters[index]
                  : searchedForCharcter[index],
        );
      },
    );
  }

  Widget buildAppBarTitle() {
    return Text(
      "Characters",
      style: TextStyle(
        color: MyColors.myGrey,
        fontWeight: FontWeight.bold,
        fontSize: 25,
      ),
    );
  }

  Widget noInternetWidget() {
    return Center(
      child: Container(
        color: MyColors.myGrey,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/animations/404.gif",
              height: 400,
              width: 400,
              fit: BoxFit.fill,
            ),
            Text(
              "Connection lost, try again",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(147, 225, 232, 235),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.myYellow,
        title: isSearching ? buildSearchFelid() : buildAppBarTitle(),
        actions: buildAppBarAction(),
        leading: isSearching ? BackButton(color: MyColors.myGrey) : Container(),
      ),
      body: OfflineBuilder(
        connectivityBuilder: (
          BuildContext context,
          List<ConnectivityResult> connectivity,
          Widget child,
        ) {
          final bool connected =
              !connectivity.contains(ConnectivityResult.none);
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: connected ? buildBlocWidget() : noInternetWidget(),
          );
        },
        child: showLoadingIndictor(),
      ),
    );
  }
}
