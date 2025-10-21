import 'package:flutter/material.dart';
import '../widgets/hotel_tile.dart';

class TravelPage extends StatefulWidget {
  const TravelPage({super.key});

  @override
  State<TravelPage> createState() => _TravelPageState();
}

class _TravelPageState extends State<TravelPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [_buildUI(context)]));
  }

  Widget _locationsList(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.58,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      child: ListView(
        children: [
          HotelTile(
            image: "assets/coran.jpg",
            name: "Hilton Thai",
            price: 2,
            rating: 50,
          ),
          HotelTile(
            image: "assets/coran.jpg",
            name: "Hilton Thai",
            price: 2,
            rating: 50,
          ),
          HotelTile(
            image: "assets/coran.jpg",
            name: "Hilton Thai",
            price: 2,
            rating: 50,
          ),
          HotelTile(
            image: "assets/coran.jpg",
            name: "Hilton Thai",
            price: 2,
            rating: 50,
          ),
          HotelTile(
            image: "assets/coran.jpg",
            name: "Hilton Thai",
            price: 400,
            rating: 50,
          ),
        ],
      ),
    );
  }

  Widget _buildUI(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,

      child: Stack(
        children: [
          Positioned.directional(
            textDirection: Directionality.of(context),
            bottom: MediaQuery.of(context).size.height * 0.5,
            child: _background(context),
          ),

          Positioned.directional(
            textDirection: Directionality.of(context),
            top: MediaQuery.of(context).size.height * 0.5,
            child: _locationsList(context),
          ),
        ],
      ),
    );
  }

  Widget _background(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/coran.jpg"),
          fit: BoxFit.fill,
        ),
        // color: Colors.red,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.1,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Thailands Island",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "15 June - 18 June",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
