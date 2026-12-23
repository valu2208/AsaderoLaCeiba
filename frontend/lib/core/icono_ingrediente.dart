// Emoji que representa a un ingrediente según su nombre (papa, zanahoria, etc.).
// Si el admin ya escribió un emoji en el nombre, se usa ese.

final _regexEmoji = RegExp(
  r'[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}\u{FE0F}]',
  unicode: true,
);

// Palabra clave (sin tildes, en minúscula) -> emoji
const _iconos = <String, String>{
  'papa': '🥔',
  'zanahoria': '🥕',
  'cebolla': '🧅',
  'ajo': '🧄',
  'tomate': '🍅',
  'arroz': '🍚',
  'pollo': '🍗',
  'gallina': '🍗',
  'huevo': '🥚',
  'carne': '🥩',
  'res': '🥩',
  'cerdo': '🥓',
  'costilla': '🍖',
  'chorizo': '🌭',
  'salchicha': '🌭',
  'pescado': '🐟',
  'bagre': '🐟',
  'mojarra': '🐟',
  'platano': '🍌',
  'banano': '🍌',
  'maduro': '🍌',
  'yuca': '🍠',
  'maiz': '🌽',
  'mazorca': '🌽',
  'lechuga': '🥬',
  'repollo': '🥬',
  'cilantro': '🌿',
  'perejil': '🌿',
  'pimenton': '🫑',
  'aji': '🌶️',
  'limon': '🍋',
  'naranja': '🍊',
  'mango': '🥭',
  'mora': '🍇',
  'fresa': '🍓',
  'piña': '🍍',
  'pina': '🍍',
  'aguacate': '🥑',
  'leche': '🥛',
  'queso': '🧀',
  'mantequilla': '🧈',
  'pan': '🥖',
  'arepa': '🥞',
  'harina': '🌾',
  'pasta': '🍝',
  'fideo': '🍝',
  'sal': '🧂',
  'azucar': '🍬',
  'panela': '🍬',
  'chocolate': '🍫',
  'cafe': '☕',
  'aceite': '🛢️',
  'gaseosa': '🥤',
  'cocacola': '🥤',
  'sprite': '🥤',
  'jugo': '🧃',
  'agua': '💧',
  'cerveza': '🍺',
  'frijol': '🍲',
  'lenteja': '🍲',
  'arveja': '🍲',
  'habichuela': '🍲',
  'servilleta': '🧻',
  'gas': '🔥',
  'carbon': '🔥',
  'leña': '🔥',
  'lena': '🔥',
  'sancocho': '🍲', 'sopa': '🍲', 'caldo': '🍲', 'garbanzo': '🍲',
  'pechuga': '🍗', 'pernil': '🍗', 'alita': '🍗', 'muslo': '🍗', 'asado': '🍗',
  'trucha': '🐟', 'tilapia': '🐟', 'atun': '🐟',
  'pepsi': '🥤', 'manzana': '🥤', 'colombiana': '🥤', 'postobon': '🥤', 'refresco': '🥤',
  'limonada': '🧃',
  'pepino': '🥒',
  'berenjena': '🍆',
  'brocoli': '🥦', 'coliflor': '🥦', 'apio': '🥦', 'acelga': '🥦', 'espinaca': '🥦',
  'salsa': '🥫', 'mayonesa': '🥫', 'mostaza': '🥫', 'vinagre': '🥫',
  'oregano': '🌿', 'laurel': '🌿', 'tomillo': '🌿', 'guasca': '🌿', 'condimento': '🌿', 'color': '🌿', 'comino': '🌿', 'adobo': '🌿', 'pimienta': '🌿',
  'guanabana': '🍈', 'guayaba': '🍈', 'lulo': '🍈', 'maracuya': '🍈', 'papaya': '🍈', 'melon': '🍈',
  'sandia': '🍉', 'patilla': '🍉',
  'coco': '🥥',
  'crema': '🥛', 'yogur': '🥛',
  'avena': '🍚', 'cuchuco': '🍚',
  'empaque': '🥡', 'icopor': '🥡', 'caja': '🥡', 'bolsa': '🥡', 'vaso': '🥡', 'plato': '🥡',
  'cubierto': '🍴', 'cuchara': '🍴', 'tenedor': '🍴',
};

const iconoPorDefecto = '🍽️';

String _sinTildes(String texto) {
  const de = 'áéíóúüÁÉÍÓÚÜ';
  const a = 'aeiouuaeiouu';
  var salida = texto.toLowerCase();
  for (var i = 0; i < de.length; i++) {
    salida = salida.replaceAll(de[i], a[i]);
  }
  return salida;
}

// Nombre sin emojis (para no mostrarlo dos veces junto al ícono)
String nombreSinEmoji(String nombre) =>
    nombre.replaceAll(_regexEmoji, '').replaceAll(RegExp(r'\s+'), ' ').trim();

// Emoji del ingrediente: el que ya trae el nombre, si no el de la palabra clave
String iconoIngrediente(String nombre) {
  final propio = _regexEmoji.allMatches(nombre).map((m) => m[0]).join();
  if (propio.trim().isNotEmpty) return propio;

  final palabras = _sinTildes(nombreSinEmoji(nombre))
      .split(RegExp(r'[^a-zñ]+'))
      .where((p) => p.isNotEmpty);

  // Coincidencia exacta de palabra; también acepta plurales
  // (papas, tomates, limones, zanahorias)
  for (final palabra in palabras) {
    final candidatos = <String>[
      palabra,
      if (palabra.endsWith('s') && palabra.length > 3)
        palabra.substring(0, palabra.length - 1),
      if (palabra.endsWith('es') && palabra.length > 4)
        palabra.substring(0, palabra.length - 2),
    ];
    for (final candidato in candidatos) {
      final icono = _iconos[candidato];
      if (icono != null) return icono;
    }
  }
  return iconoPorDefecto;
}