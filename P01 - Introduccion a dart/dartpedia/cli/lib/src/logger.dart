import 'dart:io';
import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  // Permite que los loggers con nombre configuren su propio nivel y listeners.
  hierarchicalLoggingEnabled = true;

  // Crea un logger con el nombre indicado.
  final logger = Logger(name);
  final now = DateTime.now();

  // Obtiene la ruta del proyecto a partir del script actual.
  final scriptFile = File(Platform.script.toFilePath());
  final projectDir = scriptFile.parent.parent.path;

  // Crea la carpeta 'logs' si no existe.
  final dir = Directory('$projectDir/logs');
  if (!dir.existsSync()) dir.createSync();

  // Crea un archivo de log con nombre único según la fecha y el logger.
  final logFile = File(
    '${dir.path}/${now.year}_${now.month}_${now.day}_$name.txt',
  );

  // Level.ALL registra todo sin importar la gravedad. Sirve para desarrollar;
  // en producción conviene un nivel más restrictivo como INFO o WARNING.
  logger.level = Level.ALL;

  // Escucha los registros y escribe cada uno en el archivo.
  logger.onRecord.listen((record) {
    final msg =
        '[${record.time} - ${record.loggerName}] ${record.level.name}: ${record.message}';
    logFile.writeAsStringSync('$msg \n', mode: FileMode.append);
  });

  return logger;
}