import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/services_model.dart';
import 'package:clean_mate/presentation/home/bloc/home_services_bloc.dart';
import 'package:clean_mate/presentation/home/bloc/home_event.dart';
import 'package:clean_mate/presentation/home/bloc/home_state.dart';
import 'package:clean_mate/presentation/services/widgets/service_grid_card.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_pagination/firebase_pagination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ServicesView extends StatefulWidget {
  static const String id = '/services_view';
  final String? categoryId;
  final String title;
  const ServicesView({super.key, this.categoryId, required this.title});

  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<HomeServicesBloc>().add(
        const FetchHomeServices(limit: 20),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Query<Map<String, dynamic>> _buildQuery() {
    final baseQuery = FirebaseFirestore.instance.collection('services');

    // If categoryId is provided, filter by category
    if (widget.categoryId != null) {
      return baseQuery.where('categoryId', isEqualTo: widget.categoryId);
    }

    // For "Popular Services", fetch services with rating >= 4.0
    return baseQuery;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: widget.title),
          _SearchBar(
            controller: _searchController,
            onChanged: (val) => setState(() => _query = val),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: FirestorePagination(
              limit: 6,
              viewType: ViewType.grid,
              bottomLoader: const Center(child: CircularProgressIndicator()),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              query: _buildQuery(),
              itemBuilder: (context, documentSnapshot, index) {
                final data =
                    documentSnapshot[index].data() as Map<String, dynamic>;
                return ServiceGridCard(service: ServicesModel.fromJson(data));
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search bar ───────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomTextField(
        controller: controller,
        hintText: 'Search services...',
        borderRadius: BorderRadius.circular(50),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 20, right: 5),
          child: SvgPicture.asset(
            Strings.searchOutlined,
            colorFilter: const ColorFilter.mode(
              AppColors.grey2,
              BlendMode.srcIn,
            ),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}

// ── Grid ─────────────────────────────────────────────────────────────────────

class _ServicesGrid extends StatelessWidget {
  final String query;
  const _ServicesGrid({required this.query});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeServicesBloc, HomeServicesState>(
      builder: (context, state) {
        if (state.status == HomeServicesStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == HomeServicesStatus.failure) {
          return _ErrorState(message: state.error);
        }

        final filtered = query.isEmpty
            ? state.services
            : state.services
                  .where(
                    (s) => (s.title ?? '').toLowerCase().contains(
                      query.toLowerCase(),
                    ),
                  )
                  .toList();

        if (filtered.isEmpty) {
          return const _EmptyState();
        }

        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemCount: filtered.length,
          itemBuilder: (_, index) => ServiceGridCard(service: filtered[index]),
        );
      },
    );
  }
}

// ── Empty / Error state widgets ───────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.cleaning_services_outlined,
            size: 60,
            color: AppColors.grey2,
          ),
          const SizedBox(height: 12),
          Text(
            'No services found',
            style: interMedium.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 60, color: AppColors.error),
          const SizedBox(height: 12),
          Text(
            'Something went wrong',
            style: interMedium.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
