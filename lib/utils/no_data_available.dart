import 'package:flutter/material.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class GenericNoDataAvailable extends StatelessWidget {
  final String text;
  final bool isRefresh;
  final VoidCallback? onRefreshCallBack;

  const GenericNoDataAvailable({
    Key? key,
    this.text = '',
    this.isRefresh = false,
    this.onRefreshCallBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SymmetricWidgetPadding(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const NoDataAvailableSvgWidget(),
            const SpaceWidget(),
            GenericTextWithStyle(
              text: text.isNotEmpty ? text : 'No data available',
              textStyle: Theme.of(context).textTheme.displayLarge!,
            ),
            if (isRefresh) const ContentSpaceWidget(),
            if (isRefresh) _buildRefreshWidget(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRefreshWidget(BuildContext context) {
    return InkWell(
      onTap: onRefreshCallBack,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.refresh, color: skyBlue11Color),
          const SizedBox(width: 5),
          GenericTextWithStyle(
            text: 'Refresh',
            textStyle: Theme.of(
              context,
            ).textTheme.displayMedium!.copyWith(color: skyBlue11Color),
          ),
        ],
      ),
    );
  }
}
