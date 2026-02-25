import 'package:flutter/widgets.dart';
import 'package:plandar/common/provider/pagination_provider.dart';

class PaginationUtils {
  static void paginate({
    required ScrollController controller,
    required PaginationProvider provider,
  }) {
    if (controller.offset > controller.position.maxScrollExtent - 400) {
      provider.paginate(
        fetchMore: true,
      );
    }
  }
}
