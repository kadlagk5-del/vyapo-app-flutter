typedef GlobalWidgetTypeToRefer = GlobalWidget;

class GlobalWidgetDescription {
  final String usage;
  final String? figmaUrl;
  final GlobalWidgetTypeToRefer widgetType;

  /// A unique identifier for this widget (e.g., to track usage or debug).
  final String uniqueKey;

  const GlobalWidgetDescription({
    required this.usage,
    required this.uniqueKey,
    required this.widgetType,
    this.figmaUrl,
  });
}

enum GlobalWidget {
 supplierClientItem,
 customCard,
 transactionItem,
 accountStatusCardWidget,
 bottomQuestionSection,
 incomeExpenseCardWidget,
 taxInfoCard,
 timeFilterTabCardWidget,
 transactionCardWidget,
 transactionDetailsBottomSheet,
 customAppbarWidget,
 subCustomAppbarWidget,
 customDrawerWidget
}
