import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_history/proposal_history_detail.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProposalHistoryBody extends StatelessWidget {
  const ProposalHistoryBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final _controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(
        () => RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _controller.refreshPage,
          child: _controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : _controller.orderList.isNotEmpty
              ? Stack(
                  children: [
                    ListView.builder(
                      physics: AlwaysScrollableScrollPhysics(),
                      controller: _controller.scrollController,
                      itemCount: _controller.orderList.length,
                      itemBuilder: (context, index) {
                        return ProposalHistoryDetail(
                          controller: _controller,
                          orderItem: _controller.orderList[index],
                        );
                      },
                    ),
                    if (_controller.loading.value)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: 80.0,
                          child: const Center(
                            child: const CircularProgressIndicator(),
                          ),
                        ),
                      ),
                  ],
                )
              : ListView(
                  physics: AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.4),
                    const Center(child: const Text('No Orders Found!')),
                  ],
                ),
        ),
      ),
    );
  }
}
