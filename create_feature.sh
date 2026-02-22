#!/bin/bash

# Usage: ./create_feature.sh feature_name
# Example: ./create_feature.sh cinema

if [ -z "$1" ]; then
  echo "❌ Please provide a feature name"
  echo "👉 Example: ./create_feature.sh auth"
  exit 1
fi

feature_name=$1
# Capitalize first letter of feature name (snake_case → PascalCase)
feature_name_cap=$(echo "$feature_name" | awk -F_ '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))} 1' OFS='')
base_path="lib/features/$feature_name"

# Create folder structure
mkdir -p $base_path/{data/{models,repositories,source},domain/{entities,repositories,usecases},presentation/{controller,pages,widgets,bindings}}

# ---------------------- #
#  📦 DATA LAYER FILES   #
# ---------------------- #

cat > $base_path/data/models/${feature_name}_model.dart <<EOL
import '../../domain/entities/${feature_name}_entity.dart';

class ${feature_name_cap}Model extends ${feature_name_cap}Entity {
  // TODO: define model properties & fromJson/toJson
}
EOL

cat > $base_path/data/repositories/${feature_name}_repository_impl.dart <<EOL
import 'package:injectable/injectable.dart';
import '../../domain/repositories/${feature_name}_repository.dart';
import '../source/${feature_name}_locale_source.dart';
import '../source/${feature_name}_remote_source.dart';
import '../../domain/entities/${feature_name}_entity.dart';

@LazySingleton(as: ${feature_name_cap}Repository)
class ${feature_name_cap}RepositoryImpl implements ${feature_name_cap}Repository {
  final ${feature_name_cap}RemoteSource _remoteSource;
  final ${feature_name_cap}LocaleSource _localeSource;

  ${feature_name_cap}RepositoryImpl(this._remoteSource, this._localeSource);

  // TODO: implement repository methods
  @override
  Future<${feature_name_cap}Entity> get${feature_name_cap}() {
    // TODO: implement get${feature_name_cap}
    throw UnimplementedError();
  }
}
EOL

cat > $base_path/data/source/${feature_name}_remote_source.dart <<EOL
import 'package:injectable/injectable.dart';

abstract class ${feature_name_cap}RemoteSource {
  // TODO: define remote methods (API calls)
}

@LazySingleton(as: ${feature_name_cap}RemoteSource)
class ${feature_name_cap}RemoteSourceImpl implements ${feature_name_cap}RemoteSource {
  // TODO: implement remote methods
}
EOL

cat > $base_path/data/source/${feature_name}_locale_source.dart <<EOL
import 'package:injectable/injectable.dart';

abstract class ${feature_name_cap}LocaleSource {
  // TODO: define local methods (database operations)
}

@LazySingleton(as: ${feature_name_cap}LocaleSource)
class ${feature_name_cap}LocaleSourceImpl implements ${feature_name_cap}LocaleSource {
  // TODO: implement local methods
}
EOL

# ---------------------- #
#  🧩 DOMAIN LAYER FILES #
# ---------------------- #

cat > $base_path/domain/entities/${feature_name}_entity.dart <<EOL
import 'package:equatable/equatable.dart';

class ${feature_name_cap}Entity extends Equatable {
  // TODO: define entity properties
  @override
  List<Object?> get props => [];
}
EOL

cat > $base_path/domain/repositories/${feature_name}_repository.dart <<EOL
import '../entities/${feature_name}_entity.dart';

abstract class ${feature_name_cap}Repository {
  // TODO: define repository contract
  Future<${feature_name_cap}Entity> get${feature_name_cap}();
}
EOL

cat > $base_path/domain/usecases/get_${feature_name}_usecase.dart <<EOL
import 'package:injectable/injectable.dart';
import '../entities/${feature_name}_entity.dart';
import '../repositories/${feature_name}_repository.dart';
import '../../../../core/usecases/usecase.dart';

@lazySingleton
class Get${feature_name_cap}Usecase extends Usecase<${feature_name_cap}Entity, ${feature_name_cap}Params> {
  final ${feature_name_cap}Repository repository;

  Get${feature_name_cap}Usecase(this.repository);

  @override
  Future<${feature_name_cap}Entity> call(${feature_name_cap}Params params) async {
    return repository.get${feature_name_cap}();
  }
}

class ${feature_name_cap}Params {
  // TODO: define parameters
}
EOL

# -------------------------- #
#  🎨 PRESENTATION LAYER     #
# -------------------------- #

# Controller (replaces Bloc) - annotated with @injectable so it can be registered via injectable/GetIt
cat > $base_path/presentation/controller/${feature_name}_controller.dart <<EOL
import 'package:get/get.dart';
import '../../domain/usecases/get_${feature_name}_usecase.dart';
import '../../domain/entities/${feature_name}_entity.dart';
import 'package:injectable/injectable.dart';

@injectable
class ${feature_name_cap}Controller extends GetxController {
  final Get${feature_name_cap}Usecase _get${feature_name_cap}Usecase;

  ${feature_name_cap}Controller(this._get${feature_name_cap}Usecase);

  final RxBool isLoading = false.obs;
  final Rx<${feature_name_cap}Entity?> data = Rx<${feature_name_cap}Entity?>(null);

  Future<void> fetchData() async {
    try {
      isLoading.value = true;
      final result = await _get${feature_name_cap}Usecase.call(${feature_name_cap}Params());
      data.value = result;
    } catch (e) {
      print('❌ Error fetching ${feature_name}: \$e');
    } finally {
      isLoading.value = false;
    }
  }
}
EOL

# Bindings (GetX binding boilerplate) - resolves dependencies from injectable's GetIt via relative import
# NOTE: binding will call getIt<T>() so ensure you register Repository/UseCase/Controller in your injectable setup.
cat > $base_path/presentation/bindings/${feature_name}_bindings.dart <<EOL
import 'package:get/get.dart';
import '../../../../core/di/injection.dart';
import '../controller/${feature_name}_controller.dart';

class ${feature_name_cap}Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<${feature_name_cap}Controller>(() => getIt<${feature_name_cap}Controller>());
  }
}
EOL

# Page UI
cat > $base_path/presentation/pages/${feature_name}_page.dart <<EOL
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/${feature_name}_controller.dart';

class ${feature_name_cap}Page extends GetView<${feature_name_cap}Controller> {
  const ${feature_name_cap}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('${feature_name_cap}')),
      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const CircularProgressIndicator();
          }
          if (controller.data.value == null) {
            return ElevatedButton(
              onPressed: controller.fetchData,
              child: const Text('Load Data'),
            );
          }
          return Text('Data loaded: \${controller.data.value}');
        }),
      ),
    );
  }
}
EOL

echo "✅ GetX Clean Architecture feature generated successfully at: $base_path"