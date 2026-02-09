import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/layout_constants.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:stacked/stacked.dart';

import 'leaderboard_view_model.dart';

class LeaderboardView extends StatelessWidget {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LeaderboardViewModel>.reactive(
      viewModelBuilder: () => LeaderboardViewModel(),
      builder: _buildView,
      onViewModelReady: (viewModel) => viewModel.onViewModelReady(),
    );
  }

  Widget _buildView(BuildContext context, LeaderboardViewModel viewModel, Widget? child) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Leaderboard',
          style: AppTextStyles.bodyLarge,
        ),
      ),
      body: viewModel.isBusy
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: LayoutConstants.midAllPadding,
              child: viewModel.errorMessage != null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            viewModel.errorMessage!,
                            style: AppTextStyles.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          LayoutConstants.midEmptyHeight,
                          ElevatedButton(
                            onPressed: () => viewModel.fetchUsers(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : viewModel.userList.isEmpty
                      ? const Center(child: Text('No players yet'))
                      : Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: viewModel.userList
                          .map(
                            (user) => Card(
                              child: ListTile(
                                title: Text(
                                  user.username ?? 'Unknown',
                                  style: AppTextStyles.bodyExtraSmall,
                                ),
                                trailing: Text(
                                  user.highScore?.toString() ?? '0',
                                  style: AppTextStyles.bodyExtraSmall,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),
    );
  }
}
