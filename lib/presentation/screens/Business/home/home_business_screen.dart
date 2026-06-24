import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/logic/cubit/insghts/insghts_cubit.dart';
import 'package:ezzalarab/logic/cubit/insghts/insghts_state.dart';
import 'package:ezzalarab/presentation/screens/Business/home/widget/avaliable_business_widget.dart';
import 'package:ezzalarab/presentation/screens/Business/home/widget/empty_business_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBusinessScreen extends StatefulWidget {
  const HomeBusinessScreen({super.key});

  @override
  State<HomeBusinessScreen> createState() => _HomeBusinessScreenState();
}

class _HomeBusinessScreenState extends State<HomeBusinessScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InsightsCubit>().getBusinessInsights();
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return BlocBuilder<InsightsCubit, InsightsState>(
      builder: (context, state) {
        if (state is InsightsLoading) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (state is InsightsError) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<InsightsCubit>().refreshInsights();
                    },
                    child: Text(translateLang(context, "retry")),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is InsightsLoaded) {
          final isEmpty = false;
          return isEmpty
              ? emptyBusinessWidget(height: height, width: width)
              : AvailableBusinessWidget(
                height: height,
                width: width,
                insights: state.insights,
              );
        }

        // Initial state
        return Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}
