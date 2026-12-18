import 'dart:io' as io;

import 'package:io/io.dart' show copyPath;
import 'package:mason/mason.dart';
import 'package:path/path.dart' as path;

Future<void> createBundle({
  required HookContext context,
  required io.Directory projectDirectory,
  required io.Directory buildDirectory,
  required void Function(int exitCode) exit,
}) async {
  final dartFrogDirectoryPath = path.join(projectDirectory.path, '.dart_frog');
  final dartFrogDirectory = io.Directory(dartFrogDirectoryPath);
  final bundlingProgress = context.logger.progress('Bundling sources');

  if (buildDirectory.existsSync()) {
    await buildDirectory.delete(recursive: true);
  }

  if (dartFrogDirectory.existsSync()) {
    await dartFrogDirectory.delete(recursive: true);
  }

  try {
    // List the sources before creating build/ so we never copy it into itself.
    final sources = await projectDirectory.list().toList();
    await buildDirectory.create(recursive: true);
    for (final source in sources) {
      final name = path.basename(source.path);
      if (name == '.git' || name == '.gitignore') continue;

      final destination = path.join(buildDirectory.path, name);
      if (source is io.Directory) {
        await copyPath(source.path, destination);
      } else if (source is io.File) {
        await source.copy(destination);
      }
    }
    bundlingProgress.complete();
  } on Exception catch (error) {
    bundlingProgress.fail();
    context.logger.err('$error');
    return exit(1);
  }
}
