import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/models/candi.dart';

class DetailScreen extends StatefulWidget {
  final Candi candi;

  const DetailScreen({super.key, required this.candi});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;
  bool isSignedIn = false;

  void initState(){
    super.initState();
    _checkSignInStatus();
    _loadFavoriteStatus();
  }
  // Memeriksa status sign in
  void _checkSignInStatus() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool signedIn = prefs.getBool('isSignedIn') ?? false;
    setState(() {
      isSignedIn = signedIn;
    });
  }

  // memeriksa status favorite
  void _loadFavoriteStatus() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool favorite = prefs.getBool('favorite_${widget.candi.name}') ?? false;
    setState(() {
      isFavorite = favorite;
    });
  }
  Future<void> _toggleFavorite() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Memeriksa apakah pengguna sudah sign in
    if(isSignedIn){
      // Jika belum sign in, arahkan ke sign in Screen
      WidgetsBinding.instance.addPostFrameCallback((_){
        Navigator.pushReplacementNamed(context, '/signin');
      });
      return;
    }
    
    bool favoriteStatus = !isFavorite;
    prefs.setBool('favorite_${widget.candi.name}', favoriteStatus);

    setState(() {
      isFavorite = favoriteStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body : SingleChildScrollView(
          child :Column(
            children: [
              // header
              Stack(
                children: [
                  Hero(
                    tag: widget.candi.imageAsset,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          widget.candi.imageAsset,
                          width: double.infinity,
                          height: 300,
                          fit : BoxFit.cover,
                        ),
                      )
                    ),
                  ),
                  
                  // untuk tombol back
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.deepPurple[100]?.withValues(alpha: 0.8),
                        shape: BoxShape.circle
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        }, 
                        icon: const Icon(
                          Icons.arrow_back
                        )
                      ),
                    ),
                  )
                ],        
              ),
            
            // detail info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,      
                children: [
                  SizedBox(height: 16,),
                  // info atas
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.candi.name,
                        style: TextStyle(
                          fontSize: 20 ,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      IconButton(
                        onPressed: (){
                          _toggleFavorite();
                        }, 
                        icon: Icon(isSignedIn && isFavorite? Icons.favorite : Icons.favorite_border,
                        color: isSignedIn && isFavorite? Colors.red : null,
                        )
                      )
                    ],
                  ),
                
                  // Info tengah (Lokasi, Dibangun, Tipe)
                  
                  // Pembatas Antara Candi Borobudur
                  SizedBox(height: 16,),
                  
                  // Lokasi
                  Row(children: [
                    Icon(Icons.place, color: Colors.red,),
                    SizedBox(width: 8,),
                    SizedBox(
                      width: 70,
                      child: Text('Lokasi', style: TextStyle(fontWeight: FontWeight.bold)),),
                    Text(': ${widget.candi.location}')
                  ],),
                  
                  // Dibangun
                  Row(children: [
                    Icon(Icons.calendar_month_outlined, color: Colors.blue,),
                    SizedBox(width: 8,),
                    SizedBox(
                      width: 70,
                      child: Text('Dibangun', style: TextStyle(fontWeight: FontWeight.bold)),),
                    Text(': ${widget.candi.built}')
                  ],),
                  
                  // Tipe
                  Row(children: [
                    Icon(Icons.house_rounded, color: Colors.green,),
                    SizedBox(width: 8,),
                    SizedBox(
                      width: 70,
                      child: Text('Tipe', style: TextStyle(fontWeight: FontWeight.bold)),),
                    Text(': ${widget.candi.type}')
                  ],),
                
                  SizedBox(height: 16,),
                  Divider(color: Colors.deepPurpleAccent.shade400,),
                  SizedBox(height: 16,),

                  Text("Deskripsi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),

                  SizedBox(height: 20,),

                  Text(widget.candi.description, textAlign: TextAlign.justify,),

                  SizedBox(height: 16,),
                  Divider(color: Colors.deepPurpleAccent.shade400,),
                  SizedBox(height: 16,),
                  //Image(image: image)
                ],
              ),  
            ),
            
            //Detail Gallery
            Padding(
              padding: const EdgeInsetsGeometry.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Galeri', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
            
                  SizedBox(height: 10,),
                  SizedBox(height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.candi.imageUrls.length,
                      itemBuilder: (context, index){
                        return Padding(
                          padding: EdgeInsetsGeometry.only(right: 8),
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.deepPurple.shade100,
                                  width: 2,
                                )
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: widget.candi.imageUrls[index],
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    width: 120,
                                    height: 120,
                                    color: Colors.deepPurple[50],
                                  ),
                                  errorWidget: (Context, url, Error) => Icon(Icons.error),
                                )
                              ),
                            ),
                          ),  
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 4,),
                  Text('Tap Untuk memperbesar', 
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 12, 
                      color: Colors.black54),),

                ],
              ),
            ),
          ],
        )
      ),
    );
  }
}

