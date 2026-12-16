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

## Resultado

Al pulsar **Next** aparece un par de palabras nuevo.
