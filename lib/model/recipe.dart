class Recipe {
  String imgUrl; 
  String imgTital;

  //constructor
  Recipe(this.imgUrl, this.imgTital);

static List<Recipe> samples =
[
  Recipe('assets/images/GreenThaiFishCurry.webp', 'GreenThaiFishCurry'),
  Recipe('assets/images/northernlarbpreview.webp', 'northernlarb'),
  Recipe('assets/images/Olive_PadThai.webp', 'Olive_PadThai'),
  Recipe('assets/images/tigersaladpreview.webp', 'tigersalad'),
];

}