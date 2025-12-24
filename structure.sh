#!/usr/bin/env bash
set -euo pipefail

# Root folder
ROOT="lib"

folders=(
  # app layer
  "$ROOT/app/theme"

  # features → auth
  "$ROOT/features/ar/data"

  "$ROOT/features/ar/ui/bloc"
  "$ROOT/features/ar/ui/pages"
  "$ROOT/features/ar/ui/widgets"
)

for f in "${folders[@]}"; do
  mkdir -p "$f"
  echo "Created $f"
done



# main.dart
cat > "$ROOT/main.dart" <<'EOF'
import 'package:flutter/material.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}
EOF


echo -e "\nFeature-first BLoC folder structure generated successfully!"
