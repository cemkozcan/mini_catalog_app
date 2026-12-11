# Mini Catalog App

## Description

Mini Catalog App is a Flutter mock online store. It retrieves products from a remote API and provides a searchable product catalog. Users can open a product to view its description and specifications, add or remove products in a cart, and see the cart's total price.

## Requirements and Modules

- **Flutter:** 3.50.1 (stable channel)
- **Dart:** 3.14.0
- **HTTP:** `http` 1.6.0 — fetches product data from the API
- **UI:** `material_ui` 1.1.0 — provides Material widgets
- **Async utilities:** `async` 2.13.1
- **Development:** `flutter_lints` 6.0.0

An internet connection is required to load products and network images.

## Getting Started

1. Install Flutter 3.50.1 or a compatible stable SDK and confirm it is available:

   ```sh
   flutter --version
   ```

2. Install a supported browser, emulator, or physical device and verify the setup:

   ```sh
   flutter doctor
   ```

3. Clone the repository:

   ```sh
   git clone https://github.com/cemkozcan/mini_catalog_app.git
   ```

4. Enter the project directory:

   ```sh
   cd mini_catalog_app
   ```

5. Download the Flutter dependencies:

   ```sh
   flutter pub get
   ```

6. Start an emulator or connect a device, then check that it is detected:

   ```sh
   flutter devices
   ```

7. Run the app:

   ```sh
   flutter run
   ```

   To run on a specific device, add its device ID: `flutter run -d <device_id>`.
