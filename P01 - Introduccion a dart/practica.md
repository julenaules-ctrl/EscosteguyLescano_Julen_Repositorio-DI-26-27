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

#### Lesson 04 ####
1. Veo el vídeo del ecosistema de Dart: lenguaje, plataforma, DevTools y pub.dev, y la compilación dual con JIT en desarrollo y AOT en producción
2. Me pongo en la raíz "dartpedia" y creo el paquete con "dart create -t package command_runner"
3. Abro "command_runner/lib/command_runner.dart", borro el contenido de ejemplo y dejo "library;" con "export 'src/command_runner_base.dart'" para que la clase sea pública
4. Abro "command_runner/lib/src/command_runner_base.dart", borro lo que venía y creo la clase "CommandRunner" con un método "run" (Future<void> con async) que solo imprime los argumentos recibidos
5. Actualizo "command_runner/example/command_runner_example.dart" para que use "CommandRunner" en vez de la clase "Awesome" que venía por defecto
6. Elimino "command_runner/test/command_runner_test.dart" con "rm" porque testeaba la clase "Awesome" que ya no existe
7. Abro el "pubspec.yaml" de la carpeta cli (no el de command_runner), añado "publish_to: none" debajo del name y añado "command_runner" con "path: ../command_runner" bajo "dependencies"
8. Ejecuto "dart pub get" desde la carpeta cli para que coja la dependencia local
9. Abro "cli/bin/cli.dart", sustituyo todo su contenido por el import de "package:command_runner/command_runner.dart" y un main async que crea un "CommandRunner" y hace "await runner.run(arguments)", con lo que desaparecen printUsage, searchWikipedia y getWikipediaArticle
10. Compruebo con "dart run bin/cli.dart wikipedia Computer_programming" y veo que imprime "CommandRunner received arguments: [wikipedia, Computer_programming]"

#### Lesson 05 ####
1. Creo "command_runner/lib/src/arguments.dart" y defino el enum "OptionType" con los valores "flag" y "option"
2. Añado la clase "Option" empezando solo con los campos "name" y "type" y un constructor con "this.name" y el parámetro con nombre "required this.type"
3. Amplío "Option" con los campos opcionales "help", "abbr", "defaultValue" y "valueHelp" (nullables) y añado el getter "usage" que formatea el texto según si hay abreviatura o no
4. Añado al final del archivo la clase "ArgResults" con "command", "commandArg" y el mapa "options" (Map<Option, Object?>), y los métodos "flag", "hasOption" y "getOption" (este devuelve un record)
5. Abro "command_runner/lib/command_runner.dart" y añado "export 'src/arguments.dart'" junto al export de "command_runner_base.dart"
6. Sustituyo "cli/bin/cli.dart" por un main de prueba que crea una "Option" llamada "verbose" de tipo flag con abreviatura "v" e imprime su "name" y su "usage"
7. Compruebo con "dart run bin/cli.dart" que imprime "Defined option: verbose" y "Usage: -v,--verbose: Display extra logging information."

#### Lesson 06 ####
1. Abro "command_runner/lib/src/arguments.dart" y defino la clase abstracta "CliElement" debajo del enum "OptionType" con los getters "name", "help", "defaultValue", "valueHelp" y "usage"
2. Modifico la clase "Option" para que use "extends CliElement" y marco con "@override" los campos que implementan los getters abstractos y el getter "usage", dejando "abbr" y "type" como propios de Option
3. Añado arriba del archivo los imports "dart:async", "dart:collection" y "command_runner_base.dart"
4. Defino la clase abstracta "Command" que extiende "CliElement" con "name", "description", "requiresArgument", "late CommandRunner runner" y los campos "help", "defaultValue" y "valueHelp"
5. Añado a "Command" la lista privada "_options", el getter "options" como "UnmodifiableSetView" y los métodos "addFlag" y "addOption" para registrar opciones de forma controlada
6. Termino "Command" con el método abstracto "run" (FutureOr<Object?>) y el getter "usage" que devuelve nombre y descripción
7. Cambio en "ArgResults" el tipo de "command" de String? a "Command?" para guardar directamente el comando resuelto
8. Abro "command_runner/lib/src/command_runner_base.dart" y sustituyo el placeholder por el CommandRunner real, con el mapa privado "_commands", el getter "commands", "run", "addCommand" (que asigna "command.runner = this"), "parse" y el getter "usage"
9. Actualizo "command_runner/lib/command_runner.dart" para exportar también "help_command.dart"
10. Creo "command_runner/lib/src/help_command.dart" con la clase "HelpCommand" que extiende "Command", registra el flag "verbose" y la opción "command" en el constructor, y en "run" construye el mensaje de uso recorriendo "runner.commands"
11. Abro "cli/bin/cli.dart" y lo sustituyo por un main que crea el "CommandRunner" y le añade "HelpCommand()" con cascada ("..addCommand")
12. Compruebo con "dart run bin/cli.dart help" que imprime el usage y la línea del comando help

#### Lesson 07 ####
1. Creo "command_runner/lib/src/exceptions.dart" y defino la clase "ArgumentException" que extiende "FormatException", con los campos "command" y "argumentName" y un "toString" que devuelve "ArgumentException: $message"
2. Abro "command_runner/lib/src/command_runner_base.dart" y añado los imports "dart:async" y "exceptions.dart"
3. Añado al "CommandRunner" un constructor con el parámetro opcional "onError" y la propiedad "FutureOr<void> Function(Object)? onError"
4. Envuelvo el contenido del método "run" en un "try/catch" con "on Exception catch", que llama a "onError" si existe y si no hace "rethrow" para conservar el stack trace
5. Sustituyo el método "parse" entero por la versión con validaciones que lanzan "ArgumentException" (comando no reconocido, varios comandos, opción desconocida, opción sin valor y más de un argumento)
6. Añado el método privado "_removeDash" para quitar los guiones de "-v" y "--verbose"
7. Abro "cli/bin/cli.dart" y paso un "onError" al "CommandRunner" que relanza los "Error" e imprime las "Exception"
8. Abro "command_runner/lib/command_runner.dart" y añado "export 'src/exceptions.dart'" para que la excepción sea pública
9. Compruebo con "dart run bin/cli.dart invalid_command" que imprime "ArgumentException: The first word of input must be a command."
10. Compruebo con "dart run bin/cli.dart help" que el comando help sigue funcionando

#### Lesson 08 ####
1. Creo "command_runner/lib/src/console.dart" con el import de "dart:io", la constante "ansiEscapeLiteral" y las funciones "write" y "_delayedPrint" para imprimir línea a línea con retardo
2. Defino el enum mejorado "ConsoleColor" con los valores lightBlue, red, yellow, grey y white, que reciben sus valores RGB por un constructor "const" y los guardan en los campos "r", "g" y "b"
3. Añado a "ConsoleColor" los getters "enableForeground" y "enableBackground", el getter estático "reset" y los métodos "applyForeground" y "applyBackground" que usan códigos ANSI
4. Añado al final del archivo la extensión "TextRenderUtils on String" con los getters "errorText", "instructionText" y "titleText" y el método "splitLinesByLength"
5. Abro "command_runner/lib/command_runner.dart" y añado "export 'src/console.dart'"
6. Abro "command_runner/example/command_runner_example.dart" y lo sustituyo por la clase "PrettyEcho" que extiende "Command", con el flag "blue-only", y que colorea cada palabra con un "switch (i % 3)" usando los getters de la extensión
7. Dejo en el main del ejemplo un "CommandRunner" con "PrettyEcho" añadido por cascada
8. Me muevo a la carpeta "command_runner" y compruebo con "dart run example/command_runner_example.dart echo "hello world goodbye"" que cada palabra sale de un color

#### Lesson 09 ####
1. Abro "command_runner/lib/src/help_command.dart" y añado los imports "console.dart" y "exceptions.dart" #### Lesson 10 ####
1. Me pongo en la raíz "dartpedia", creo el paquete con "dart create wikipedia" y borro su carpeta "bin" con "rm -r wikipedia/bin" porque solo se usa como librería
2. Creo el "pubspec.yaml" de la raíz con "name: _", "publish_to: none", el "sdk" igual que el mío (^3.14.0) y la lista "workspace" con cli, command_runner y wikipedia
3. Añado "resolution: workspace" en el "pubspec.yaml" de cada uno de los tres paquetes, debajo de "version"
4. Ejecuto "dart pub get" desde la raíz para resolver las dependencias de todo el workspace
5. Creo la carpeta "wikipedia/lib/src/model" con "mkdir -p"
6. Creo "wikipedia/lib/src/model/title_set.dart" con la clase "TitlesSet" y su "fromJson" que valida los tres campos con "if case" y lanza "FormatException" si no coinciden
7. Creo "wikipedia/lib/src/model/summary.dart" con la clase "Summary" y su "fromJson" que usa un "switch" con patrones de mapa, con un caso con "description" y otro sin ella, y un caso final que lanza "FormatException"
8. Creo "wikipedia/lib/src/model/article.dart" con la clase "Article", el método estático "listFromJson" que devuelve una lista y el método "toJson"
9. Creo "wikipedia/lib/src/model/search_results.dart" con las clases "SearchResult" y "SearchResults", donde el "fromJson" recibe una lista y la descompone con un patrón de lista descartando las descripciones con "_"
10. Compruebo con "dart analyze wikipedia" que no hay errores, porque en esta lección todavía no se ejecuta nadajunto al de "arguments.dart"
2. Sustituyo el método "run" por una versión que usa un "StringBuffer", con tres ramas: si hay flag "verbose" imprime todos los comandos en detalle, si hay opción "command" imprime solo ese (lanzando "ArgumentException" si no existe) y si no hay nada imprime el uso básico
3. Para sacar el valor de la opción uso el destructuring del record con "var (:option, :input) = args.getOption('command')"
4. Añado a "HelpCommand" el método privado "_renderCommandVerbose" que formatea un comando con su uso, su ayuda, su argumento y sus opciones usando "instructionText" y una sangría
5. Abro "command_runner/lib/src/command_runner_base.dart" y añado al constructor del "CommandRunner" el parámetro "onOutput" junto con su propiedad "FutureOr<void> Function(String)?"
6. Actualizo el método "run" para que, si existe "onOutput", espere a que se ejecute con "await onOutput!(...)" y, si no, haga "print"
7. Abro "cli/bin/cli.dart" y paso al "CommandRunner" un "onOutput" que llama a la función "write" (ya disponible por el export de console.dart), manteniendo el "onError"
8. Me muevo a la carpeta "cli" y compruebo con "dart run bin/cli.dart help --verbose" que se ve el uso detallado línea a línea y con colores
9. Compruebo también con "dart run bin/cli.dart help --command help" y con "dart run bin/cli.dart help --command nada" que en el segundo caso sale el error de comando desconocido

#### Lesson 10 ####
1. Me pongo en la raíz "dartpedia", creo el paquete con "dart create wikipedia" y borro su carpeta "bin" con "rm -r wikipedia/bin" porque solo se usa como librería
2. Creo el "pubspec.yaml" de la raíz con "name: _", "publish_to: none", el "sdk" igual que el mío (^3.14.0) y la lista "workspace" con cli, command_runner y wikipedia
3. Añado "resolution: workspace" en el "pubspec.yaml" de cada uno de los tres paquetes, debajo de "version"
4. Ejecuto "dart pub get" desde la raíz para resolver las dependencias de todo el workspace
5. Creo la carpeta "wikipedia/lib/src/model" con "mkdir -p"
6. Creo "wikipedia/lib/src/model/title_set.dart" con la clase "TitlesSet" y su "fromJson" que valida los tres campos con "if case" y lanza "FormatException" si no coinciden
7. Creo "wikipedia/lib/src/model/summary.dart" con la clase "Summary" y su "fromJson" que usa un "switch" con patrones de mapa, con un caso con "description" y otro sin ella, y un caso final que lanza "FormatException"
8. Creo "wikipedia/lib/src/model/article.dart" con la clase "Article", el método estático "listFromJson" que devuelve una lista y el método "toJson"
9. Creo "wikipedia/lib/src/model/search_results.dart" con las clases "SearchResult" y "SearchResults", donde el "fromJson" recibe una lista y la descompone con un patrón de lista descartando las descripciones con "_"
10. Compruebo con "dart analyze wikipedia" que no hay errores, porque en esta lección todavía no se ejecuta nada

#### Lesson 11 ####
1. Abro "wikipedia/pubspec.yaml" y compruebo que "test" está en "dev_dependencies", ya que venía con el paquete y no hizo falta añadirlo
2. Creo "wikipedia/test/model_test.dart" y añado los imports de "dart:convert", "dart:io", "package:test/test.dart" y los tres modelos ("article", "search_results" y "summary")
3. Declaro tres constantes con las rutas de los JSON de prueba ("dartLangSummaryJson", "catExtractJson" y "openSearchResponse")
4. Creo la carpeta "wikipedia/test/test_data" y dentro los archivos "dart_lang_summary.json", "open_search_response.json" y "cat_extract.json" con ejemplos de respuestas de la API de Wikipedia
5. En "model_test.dart" creo el "main" con un "group" que agrupa los tests de deserialización de las respuestas de Wikipedia
6. Añado dentro del group el primer "test", que lee "dart_lang_summary.json", lo decodifica con "jsonDecode" y comprueba con "expect" que el título canónico de "Summary" es "Dart_(programming_language)"
7. Añado el segundo "test", que lee "cat_extract.json", usa "Article.listFromJson" y comprueba que el título del primer artículo en minúsculas es "cat"
8. Añado el tercer "test", que lee "open_search_response.json" como lista, crea un "SearchResults" y comprueba con "greaterThan(1)" que hay más de un resultado
9. Me muevo a la carpeta "wikipedia" y ejecuto "dart test" para comprobar que todos los tests pasan

#### Lesson 12 ####
1. Abro "wikipedia/pubspec.yaml", añado "http" bajo "dependencies" y ejecuto "dart pub get" desde la carpeta wikipedia
2. Creo la carpeta "wikipedia/lib/src/api" para meter la lógica de las llamadas a la API
3. Creo "wikipedia/lib/src/api/summary.dart" con las funciones "getRandomArticleSummary" y "getArticleSummaryByTitle", que hacen la petición, decodifican el JSON con "jsonDecode" y devuelven un "Summary" con "fromJson", lanzando una "HttpException" si el código no es 200
4. Creo "wikipedia/lib/src/api/search.dart" con la función "search", que pasa los parámetros de la consulta como mapa en el tercer argumento de "Uri.https" y convierte la respuesta, que es una lista, en un "SearchResults"
5. Creo "wikipedia/lib/src/api/get_article.dart" con la función "getArticleByTitle", que usa "title.trim()" y los parámetros de consulta de "extracts" y devuelve una lista de "Article" con "listFromJson"
6. Abro "wikipedia/lib/wikipedia.dart", borro el código de ejemplo y exporto los tres archivos de la api y los cuatro modelos para que otros paquetes puedan usarlos
7. Borro "wikipedia/test/wikipedia_test.dart" con "rm" porque testeaba el código de ejemplo que acabo de reemplazar
8. Me pongo en la carpeta "wikipedia" y ejecuto "dart test" para comprobar que los tres tests de los modelos siguen pasando

