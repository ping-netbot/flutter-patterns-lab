import 'package:flutter/widgets.dart';

import 'di.dart';
import 'patterns_app.dart';

void main() => runApp(PatternsApp(di: configureDependencies()));
