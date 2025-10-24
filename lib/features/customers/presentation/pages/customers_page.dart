import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/customers_cubit.dart';
import '../widgets/customer_card.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  @override
  void initState() {
    super.initState();
    context.read<CustomersCubit>().getCustomers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('العملاء'),
        actions: [
          IconButton(
            onPressed: () => context.go('/customers/add'),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: BlocBuilder<CustomersCubit, CustomersState>(
        builder: (context, state) {
          if (state is CustomersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CustomersLoaded) {
            if (state.customers.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_outline, size: 64.sp, color: Colors.grey),
                    SizedBox(height: 16.h),
                    Text('لا يوجد عملاء', style: Theme.of(context).textTheme.titleLarge),
                    SizedBox(height: 8.h),
                    Text('ابدأ بإضافة عميل جديد', style: Theme.of(context).textTheme.bodyMedium),
                    SizedBox(height: 24.h),
                    ElevatedButton.icon(
                      onPressed: () => context.go('/customers/add'),
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة عميل'),
                    ),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.customers.length,
              itemBuilder: (context, index) {
                final customer = state.customers[index];
                return CustomerCard(
                  customer: customer,
                  onTap: () => context.go('/customers/details/${customer.id}'),
                  onEdit: () => context.go('/customers/edit/${customer.id}'),
                  onDelete: () => _showDeleteDialog(customer),
                );
              },
            );
          } else if (state is CustomersError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 64.sp, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text('خطأ: ${state.message}'),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () => context.read<CustomersCubit>().getCustomers(),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/customers/add'),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(customer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف العميل "${customer.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<CustomersCubit>().deleteCustomer(customer.id);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}