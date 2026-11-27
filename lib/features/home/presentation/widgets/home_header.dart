import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:dr_plant/features/home/logic/home_header_cubit/home_header_states.dart';
import 'package:dr_plant/features/home/logic/home_header_cubit/home_headr_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeHeaderCubit()..loadName(),
      child: BlocBuilder<HomeHeaderCubit, HomeHeaderState>(
        builder: (context, state) {
          final name = state is HomeHeaderSuccess ? state.name : 'there';

          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, $name 👋', style: AppTextStyles.title),
                    const SizedBox(height: 4),
                    const Text(
                      "Let's take care of your plants.",
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: InkWell(
                  onTap: () => Navigator.pushNamed(context, "soil_monitoring"),
                  child: const Icon(
                    Icons.person_outline,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
