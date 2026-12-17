# namer_app

App de Flutter que genera pares de palabras aleatorias.

## Paso 1 · Crear el proyecto

- Proyecto `namer_app` creado con Antigravity.
- Paquetes: `english_words`, `provider`, `material_ui`.
- `lib/main.dart` tiene tres partes:
  - `MyApp`: configura la app (título y color `deepOrange`).
  - `MyAppState`: guarda el par de palabras actual.
  - `MyHomePage`: muestra el texto y el par de palabras.

## Paso 2 · Añadir el botón Next

- Texto cambiado a `A random AWESOME idea:`.
- Nuevo método en `MyAppState` que saca otro par de palabras y avisa a la pantalla:

```dart
void getNext() {
  current = WordPair.random();
  notifyListeners();
}
```

- Nuevo botón `Next` en `MyHomePage`:

```dart
ElevatedButton(
  onPressed: () {
    appState.getNext();
  },
  child: Text('Next'),
),
```
## Paso 3 · Estilo y centrado
 
- Quitado el texto `A random AWESOME idea:`.
- Nuevo widget `BigCard`: tarjeta de color principal con el par de palabras.
- `semanticsLabel` para que los lectores de pantalla lean dos palabras separadas.
- `Center` + `Column` centrada, y `SizedBox(height: 10)` entre tarjeta y botón.
 
```dart
Card(
  color: theme.colorScheme.primary,
  child: Padding(
    padding: const EdgeInsets.all(20),
    child: Text(
      pair.asLowerCase,
      style: style,
      semanticsLabel: "${pair.first} ${pair.second}",
    ),
  ),
)
```
 
 
## Paso 4 · Favoritos y botón Like
 
- Nueva lista `favorites` en `MyAppState` para guardar los pares que te gustan.
- Método `toggleFavorite()`: si el par ya está, lo quita; si no, lo añade.
- Botón **Like** con corazón (vacío o lleno) junto a **Next**, dentro de un `Row`.
 
```dart
var favorites = <WordPair>[];
 
void toggleFavorite() {
  if (favorites.contains(current)) {
    favorites.remove(current);
  } else {
    favorites.add(current);
  }
  notifyListeners();
}
```
 
## Paso 5 · Riel de navegación
 
- `MyHomePage` ahora es un `StatefulWidget`: guarda qué pestaña está elegida (`selectedIndex`).
- El generador pasa a su propia clase, `GeneratorPage`.
- Barra lateral `NavigationRail` con **Home** y **Favorites**.
- Se muestran las etiquetas solo si la ventana mide 600 px o más.
- **Favorites** todavía es un `Placeholder` (pantalla vacía).
 
```dart
NavigationRail(
  extended: constraints.maxWidth >= 600,
  selectedIndex: selectedIndex,
  onDestinationSelected: (value) {
    setState(() {
      selectedIndex = value;
    });
  },
  // destinations: Home y Favorites
)
```
 
## Resultado
 
Barra lateral para cambiar entre **Home** y **Favorites**. En Home: tarjeta centrada con el par de palabras y los botones **Like** y **Next**.
 