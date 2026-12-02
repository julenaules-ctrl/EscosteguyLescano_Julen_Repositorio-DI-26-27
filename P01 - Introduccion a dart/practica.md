Diario de la práctica

#### Lesson 01 ####
1. Pruebo que el sdk/dart recien instalado está instalado de forma correcta con "dart --version"
2. Creo un proyecto de dart usando los comandos "mkdir dartpedia" y "dart create cli" y probamso que va bien ejecutandolo con "dart run"
3. Compruebo que esté bien cli.dart y lo modifico para cambiar el mensaje de salido y elimnar su import y lo comprobamos con un "dart run"

#### Lesson 02 ####
1. Añado la constante "const version = '0.0.1'" encima del main y modifico el main con un if para que al pasar "version" como primer argumento imprima la versión usando interpolación con "$version"
2. Creo la función "printUsage" fuera y debajo del main para mostrar los comandos válidos y añado el "help" al if, dejando también un else final que llama a printUsage para cualquier comando no reconocido, y compruebo con "dart bin/cli.dart version", "dart bin/cli.dart help" y "dart bin/cli.dart"
3. Añado al main el comando "search" con un else if y lo pruebo con "dart bin/cli.dart search"
4. Creo la función "searchWikipedia" con "List<String>? arguments" (el ? indica que puede ser null por la null safety) y desde el main le paso "arguments.sublist(1)" usando un operador ternario que da null si no hay nada después de "search", y compruebo con "dart bin/cli.dart search Dart Programming" y "dart bin/cli.dart search"
5. Añado "import 'dart:io'" arriba del todo y modifico searchWikipedia para que, si no hay argumentos, pida el título con "stdin.readLineSync() ?? ''" y, si los hay, los una con "arguments.join(' ')" en un "final String articleTitle"
6. Hago que searchWikipedia imprima mensajes por cosola con el título y compruebo todo con "dart bin/cli.dart search Dart Programming" y "dart bin/cli.dart search" escribiendo "Flutter Framework" cuando lo pide

#### Lesson 03 ####
1. Añado la dependencia "http: ^1.4.0" en el pubspec.yaml bajo "dependencies" y ejecuto "dart pub get" desde la carpeta cli
2. Añado "import 'package:http/http.dart' as http" arriba junto al import de "dart:io"
3. Creo la función "getWikipediaArticle" (Future<String> con async) que construye la URL con "Uri.https", hace la petición con "await http.get(url)" y devuelve el body si el "statusCode" es 200 o un mensaje de error si no
4. Marco "searchWikipedia" como "async", cambio el "?? ''" por un check que, si el input es null o vacío, imprime un mensaje y sale con "return", y sustituyo los prints simulados por "await getWikipediaArticle(articleTitle)" imprimiendo el resultado
5. Cambio en el main el comando "search" por "wikipedia" (sin async en el main porque no espera a searchWikipedia) y actualizo el "printUsage"
6. Compruebo con "dart run bin/cli.dart wikipedia "Dart_(programming_language)"" y "dart run bin/cli.dart wikipedia" escribiendo "Flutter_(software)" cuando lo pide