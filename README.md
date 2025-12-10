# Scott Mobile App - Flutter B2B Uniform Ordering Application

A comprehensive Flutter mobile application for B2B uniform/apparel ordering with GraphQL integration.

## Project Structure

```
lib/
├── config/               # Configuration files
│   ├── graphql_config.dart    # GraphQL client configuration
│   ├── routes.dart            # App navigation routes
│   └── bindings.dart          # GetX dependency injection
├── controllers/          # GetX state management controllers
│   ├── customer_controller.dart
│   ├── product_controller.dart
│   ├── order_controller.dart
│   └── catalogue_controller.dart
├── graphql/             # GraphQL queries and mutations
│   ├── queries.dart           # GraphQL query placeholders
│   ├── mutations.dart         # GraphQL mutation placeholders
│   └── graphql_service.dart   # GraphQL service layer
├── models/              # Data models
│   ├── customer.dart
│   ├── product.dart
│   ├── order.dart
│   └── catalogue.dart
├── ui/                  # User interface
│   ├── screens/              # App screens
│   │   ├── orders_screen.dart
│   │   ├── customer_details_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── create_order_screen.dart
│   │   ├── order_details_screen.dart
│   │   ├── product_catalog_screen.dart
│   │   ├── product_details_screen.dart
│   │   └── catalogue_screen.dart
│   └── widgets/              # Reusable widgets
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── product_card.dart
│       └── order_card.dart
├── utils/               # Utility classes
│   ├── constants.dart        # App constants and theme
│   └── helpers.dart          # Helper functions
└── main.dart            # App entry point
```

## Features

### Customer Management
- Customer profile creation and editing
- Multiple address management
- GST number validation
- Profile image upload placeholder

### Product Catalog
- Product browsing by category
- Product search functionality
- Product details with size-wise stock information
- Product image gallery
- Size-wise quantity selection

### Order Management
- Create new orders
- Order listing (Pending/Completed)
- Order details view
- Order status tracking
- Delivery scheduling
- GST calculations (CGST/SGST)

### Catalogue Generation
- Custom catalogue creation
- Margin configuration (Percentage/Value)
- Category selection
- Stock display toggle
- Bank details display option

## Key Technologies

- **Flutter**: Cross-platform mobile development
- **GetX**: State management and dependency injection
- **GraphQL Flutter**: GraphQL client integration
- **Cached Network Image**: Image caching
- **URL Launcher**: Phone and WhatsApp integration
- **Intl**: Date/currency formatting

## Setup Instructions

### Prerequisites
- Flutter SDK (^3.9.2)
- Dart SDK (^3.9.2)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Configure GraphQL Endpoint**

   Update the GraphQL endpoint in `lib/config/graphql_config.dart`:
   ```dart
   static const String _graphqlEndpoint = 'YOUR_GRAPHQL_ENDPOINT_URL_HERE';
   ```

3. **Update Authentication**

   Implement token retrieval in `lib/config/graphql_config.dart`:
   ```dart
   static AuthLink get authLink {
     _authLink ??= AuthLink(
       getToken: () async {
         // Implement token retrieval logic
         return 'Bearer YOUR_AUTH_TOKEN_HERE';
       },
     );
     return _authLink!;
   }
   ```

### Running the App

```bash
# Run in debug mode
flutter run

# Run in release mode
flutter run --release
```

## GraphQL Integration

### Implementing Queries

The app includes placeholder GraphQL queries in `lib/graphql/queries.dart`. To implement:

1. Replace commented query templates with actual GraphQL schema
2. Update the `GraphQLService` methods in `lib/graphql/graphql_service.dart`

Example:
```dart
Future<List<Product>> getProducts({String? category}) async {
  final result = await client.query(
    QueryOptions(
      document: gql(GraphQLQueries.getProducts),
      variables: {'category': category},
    ),
  );

  if (result.hasException) {
    throw result.exception!;
  }

  return (result.data!['products'] as List)
      .map((p) => Product.fromJson(p))
      .toList();
}
```

## State Management

The app uses GetX for state management. Controllers are automatically initialized via `lib/config/bindings.dart`.

### Using Controllers

```dart
// In a widget
final orderController = Get.find<OrderController>();

// Accessing reactive state
Obx(() => Text('Total: ${orderController.total.value}'))

// Calling methods
orderController.fetchOrders();
```

## Navigation

Navigation is handled through GetX named routes defined in `lib/config/routes.dart`.

```dart
// Navigate to a screen
Get.toNamed(AppRoutes.createOrder);

// Navigate with arguments
Get.toNamed(AppRoutes.orderDetails, arguments: order);

// Go back
Get.back();
```

## TODO Items for Implementation

### High Priority
1. **GraphQL Integration**
   - Update GraphQL endpoint URL
   - Implement authentication token management
   - Replace query/mutation placeholders with actual schema
   - Implement all GraphQL service methods

2. **API Integration**
   - Connect customer CRUD operations
   - Connect product fetching
   - Connect order creation and management
   - Connect catalogue management

3. **Authentication**
   - Implement login/logout functionality
   - Add token refresh mechanism
   - Handle session management

### Medium Priority
4. **Image Management**
   - Implement profile image upload
   - Add product image loading from API
   - Implement image caching strategy

5. **Search & Filtering**
   - Implement product search
   - Add order filtering
   - Category filtering

6. **Sharing Features**
   - Implement product sharing
   - Catalogue PDF generation and sharing
   - Order sharing via WhatsApp

## Building for Production

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## License

Proprietary - All rights reserved
