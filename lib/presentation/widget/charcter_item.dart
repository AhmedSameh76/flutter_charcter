import 'package:flutter/material.dart';
import 'package:flutter_charcter/Data/model/characters.dart';
import 'package:flutter_charcter/constants/my_colors.dart';
import 'package:flutter_charcter/constants/string.dart';

class CharcterItem extends StatelessWidget {
  final Character character;
  const CharcterItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: MyColors.myWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap:
            () => Navigator.pushNamed(
              context,
              characterDetails,
              arguments: character,
            ),
        child: GridTile(
          footer: Hero(
            tag: character.id,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              color: Colors.black54,
              alignment: Alignment.bottomCenter,
              child: Text(
                character.name,
                style: const TextStyle(
                  height: 1.3,
                  color: MyColors.myWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          child: Container(
            color: MyColors.myGrey,
            child:
                character.image.isNotEmpty
                    ? FadeInImage.assetNetwork(
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: "assets/images/loading.gif",
                      image: character.image,
                      fit: BoxFit.cover,
                    )
                    : Image.network(
                      "https://media.istockphoto.com/id/1147544807/vector/thumbnail-image-vector-graphic.jpg",
                    ),
          ),
        ),
      ),
    );
  }
}
