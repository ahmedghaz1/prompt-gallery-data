import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_constants.dart';
import '../../features/products/data/datasources/products_local_datasource.dart';
import '../../features/products/data/repositories/products_repository_impl.dart';
import '../../features/products/domain/repositories/products_repository.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/domain/usecases/add_product.dart';
import '../../features/products/domain/usecases/update_product.dart';
import '../../features/products/domain/usecases/delete_product.dart';
import '../../features/products/domain/usecases/search_products.dart';
import '../../features/products/presentation/cubit/products_cubit.dart';

import '../../features/categories/data/datasources/categories_local_datasource.dart';
import '../../features/categories/data/repositories/categories_repository_impl.dart';
import '../../features/categories/domain/repositories/categories_repository.dart';
import '../../features/categories/domain/usecases/get_categories.dart';
import '../../features/categories/domain/usecases/add_category.dart';
import '../../features/categories/domain/usecases/update_category.dart';
import '../../features/categories/domain/usecases/delete_category.dart';
import '../../features/categories/presentation/cubit/categories_cubit.dart';

import '../../features/orders/data/datasources/orders_local_datasource.dart';
import '../../features/orders/data/repositories/orders_repository_impl.dart';
import '../../features/orders/domain/repositories/orders_repository.dart';
import '../../features/orders/domain/usecases/get_orders.dart';
import '../../features/orders/domain/usecases/add_order.dart';
import '../../features/orders/domain/usecases/update_order.dart';
import '../../features/orders/domain/usecases/delete_order.dart';
import '../../features/orders/presentation/cubit/orders_cubit.dart';

import '../../features/customers/data/datasources/customers_local_datasource.dart';
import '../../features/customers/data/repositories/customers_repository_impl.dart';
import '../../features/customers/domain/repositories/customers_repository.dart';
import '../../features/customers/domain/usecases/get_customers.dart';
import '../../features/customers/domain/usecases/add_customer.dart';
import '../../features/customers/domain/usecases/update_customer.dart';
import '../../features/customers/domain/usecases/delete_customer.dart';
import '../../features/customers/presentation/cubit/customers_cubit.dart';

import '../../features/dashboard/domain/usecases/get_dashboard_stats.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Products
  sl.registerLazySingleton<ProductsLocalDataSource>(
    () => ProductsLocalDataSourceImpl(sl()),
  );
  
  sl.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(sl()),
  );
  
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => AddProduct(sl()));
  sl.registerLazySingleton(() => UpdateProduct(sl()));
  sl.registerLazySingleton(() => DeleteProduct(sl()));
  sl.registerLazySingleton(() => SearchProducts(sl()));
  
  sl.registerFactory(() => ProductsCubit(
    getProducts: sl(),
    addProduct: sl(),
    updateProduct: sl(),
    deleteProduct: sl(),
    searchProducts: sl(),
  ));

  // Features - Categories
  sl.registerLazySingleton<CategoriesLocalDataSource>(
    () => CategoriesLocalDataSourceImpl(sl()),
  );
  
  sl.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepositoryImpl(sl()),
  );
  
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => AddCategory(sl()));
  sl.registerLazySingleton(() => UpdateCategory(sl()));
  sl.registerLazySingleton(() => DeleteCategory(sl()));
  
  sl.registerFactory(() => CategoriesCubit(
    getCategories: sl(),
    addCategory: sl(),
    updateCategory: sl(),
    deleteCategory: sl(),
  ));

  // Features - Orders
  sl.registerLazySingleton<OrdersLocalDataSource>(
    () => OrdersLocalDataSourceImpl(sl()),
  );
  
  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepositoryImpl(sl()),
  );
  
  sl.registerLazySingleton(() => GetOrders(sl()));
  sl.registerLazySingleton(() => AddOrder(sl()));
  sl.registerLazySingleton(() => UpdateOrder(sl()));
  sl.registerLazySingleton(() => DeleteOrder(sl()));
  
  sl.registerFactory(() => OrdersCubit(
    getOrders: sl(),
    addOrder: sl(),
    updateOrder: sl(),
    deleteOrder: sl(),
  ));

  // Features - Customers
  sl.registerLazySingleton<CustomersLocalDataSource>(
    () => CustomersLocalDataSourceImpl(sl()),
  );
  
  sl.registerLazySingleton<CustomersRepository>(
    () => CustomersRepositoryImpl(sl()),
  );
  
  sl.registerLazySingleton(() => GetCustomers(sl()));
  sl.registerLazySingleton(() => AddCustomer(sl()));
  sl.registerLazySingleton(() => UpdateCustomer(sl()));
  sl.registerLazySingleton(() => DeleteCustomer(sl()));
  
  sl.registerFactory(() => CustomersCubit(
    getCustomers: sl(),
    addCustomer: sl(),
    updateCustomer: sl(),
    deleteCustomer: sl(),
  ));

  // Features - Dashboard
  sl.registerLazySingleton(() => GetDashboardStats(sl(), sl(), sl(), sl()));
  
  sl.registerFactory(() => DashboardCubit(getDashboardStats: sl()));

  // Core
  sl.registerLazySingleton(() => Hive.box(AppConstants.productsBox));
  sl.registerLazySingleton(() => Hive.box(AppConstants.categoriesBox));
  sl.registerLazySingleton(() => Hive.box(AppConstants.ordersBox));
  sl.registerLazySingleton(() => Hive.box(AppConstants.customersBox));
  sl.registerLazySingleton(() => Hive.box(AppConstants.settingsBox));
}