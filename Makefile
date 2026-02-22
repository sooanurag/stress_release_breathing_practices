# Project variables
APP_NAME=xpresseato
FLUTTER=flutter
# Default path to script
CREATE_FEATURE_SCRIPT=./create_feature.sh

# Default target
help:
	@echo "Common Flutter Makefile commands:"
	@echo "  make get          - Run flutter pub get"
	@echo "  make clean        - Clean build cache"
	@echo "  make build-apk    - Build release APK"
	@echo "  make build-appbundle - Build release AAB"
	@echo "  make build-ios    - Build release for iOS"
	@echo "  make run          - Run the app on a device/emulator"
	@echo "  make analyze      - Run flutter analyze"
	@echo "  make format       - Format code with dart format"
	@echo "  make test         - Run unit/widget tests"
	@echo "  make gen          - Run build_runner code generation"
	@echo "  make watch        - Watch build_runner"
	@echo "  make feature name=sample - Create a new feature"

# Dependencies get + make create feature script executable
get:
	$(FLUTTER) pub get
	chmod +x $(CREATE_FEATURE_SCRIPT)

# Cleaning and get + make create feature script executable
clean:
	$(FLUTTER) clean
	$(FLUTTER) pub get
	chmod +x $(CREATE_FEATURE_SCRIPT)

# Builds
build-apk:
	$(FLUTTER) build apk --release

build-appbundle:
	$(FLUTTER) build appbundle --release

build-ios:
	$(FLUTTER) build ios --release

# Running
run:
	$(FLUTTER) run

# Lint & Format
analyze:
	$(FLUTTER) analyze

format:
	dart format lib test

# Testing
test:
	$(FLUTTER) test --coverage

# Code generation (for build_runner e.g. json_serializable, injectable)
gen:
	$(FLUTTER) pub run build_runner build --delete-conflicting-outputs

watch:
	$(FLUTTER) pub run build_runner watch --delete-conflicting-outputs

# Run: make feature name=auth
feature:
	@if [ -z "$(name)" ]; then \
		echo "❌ Please provide a feature name: make feature name=auth"; \
		exit 1; \
	fi
	bash $(CREATE_FEATURE_SCRIPT) $(name)

# Git: create and upstream new branch
branch:
	@if [ -z "$(name)" ]; then \
		echo "❌ Please provide a branch name: make branch name=branch_name"; \
		exit 1; \
	fi
	git switch -c $(name) && git push -u origin $(name)

# Icons
gen-icons:
	dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
