import 'package:breacking_bad_app/business_logic/cubit/characters_cubit.dart';
import 'package:breacking_bad_app/constants/app_colors.dart';
import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:breacking_bad_app/presentation/widgets/character_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<Character> allCharacters;
  late List<Character> searchedForCharacters;
  bool _isSearching = false;
  final _searchTextController = TextEditingController();

  Widget searchTextField() {
    return TextField(
      controller: _searchTextController,
      cursorColor: AppColors.gray,
      decoration: InputDecoration(
        hintText: "Find a Character",
        hintStyle: TextStyle(color:  Colors.white, fontSize: 18.sp),
        border: InputBorder.none,
      ),
      style: TextStyle(color: AppColors.gray, fontSize: 18.sp),
      onChanged: (searchedCharacter) {
        addSearchedForItemsToSearchedList(searchedCharacter);
      },
    );
  }

  void addSearchedForItemsToSearchedList(String searchedCharacter) {
    searchedForCharacters =
        allCharacters
            .where(
              (character) => character.name!.toLowerCase().startsWith(
                searchedCharacter.toLowerCase(),
              ),
            )
            .toList();
    setState(() {});
  }

  List<Widget> searchBarActions() {
    if (_isSearching) {
      return [
        IconButton(
          onPressed: () {
            _clearSearch();
            Navigator.pop(context);
          },
          icon: Icon(Icons.clear, color: Colors.white),
        ),
      ];
    } else {
      return [
        IconButton(
          onPressed: _startSearch,
          icon: Icon(Icons.search, color:  Colors.white),
        ),
      ];
    }
  }

  void _startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopSearching));

    setState(() {
      _isSearching = true;
    });
  }

  void _stopSearching() {
    _clearSearch();

    setState(() {
      _isSearching = false;
    });
  }

  void _clearSearch() {
    _searchTextController.clear();
  }

  @override
  void initState() {
    super.initState();

    BlocProvider.of<CharactersCubit>(context).characters;
  }

  Widget buildNoInternetWidget(){
    return Center(
      child: Container(
        color: AppColors.gray,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Something Went Wrong", style: TextStyle(fontSize: 22.sp, color: AppColors.white),),
            SizedBox(height: 20.h,),
            Image.asset("assets/images/page_not_found.png")
          ],
        ),
      ),
    );
  }
  Widget buildBlocWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = (state).characters;
          return buildLoadedListWidget();
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget buildLoadedListWidget() {
    return SingleChildScrollView(
      child: Container(
        color: AppColors.gray,
        child: Column(children: [buildCharactersList()]),
      ),
    );
  }

  Widget showLoadingIndicator() {
    return Center(child: CircularProgressIndicator(color: AppColors.yellow));
  }

  Widget buildCharactersList() {
    return GridView.builder(
      itemCount:
          _searchTextController.text.isEmpty
              ? allCharacters.length
              : searchedForCharacters.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
        mainAxisSpacing: 1,
        crossAxisSpacing: 1,
      ),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return CharacterItemWidget(
          character:
              _searchTextController.text.isEmpty
                  ? allCharacters[index]
                  : searchedForCharacters[index],
        );
      },
    );
  }

  Widget appBarTitle() {
    return Text("Characters", style: TextStyle(color:  Colors.white));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: _isSearching ? searchTextField() : appBarTitle(),
        leading: _isSearching ? BackButton(color: Colors.white) : SizedBox(),
        actions: searchBarActions(),
      ),
      backgroundColor: AppColors.gray,
      body: OfflineBuilder(
        connectivityBuilder: (
          BuildContext context,
          List<ConnectivityResult> connectivity,
          Widget child,
        ){
          final bool connected = !connectivity.contains(ConnectivityResult.none);
          if(connected){
            return  buildBlocWidget();
          }else{
            return buildNoInternetWidget();
          }

        },
        child: showLoadingIndicator(),
        )
      
    );
  }
}
