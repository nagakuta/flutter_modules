part of '_widget.dart';

/// Layout Template Widget
abstract base class LayoutTemplateWidget extends SafeArea with AdaptiveWithLayoutType {
  // ignore: public_member_api_docs
  const LayoutTemplateWidget({
    super.key,
  }) : super(child: const SizedBox.shrink());

  @override
  bool get left => true;

  @override
  bool get top => true;

  @override
  bool get right => true;

  @override
  bool get bottom => true;

  @override
  EdgeInsets get minimum => EdgeInsets.zero;

  @override
  bool get maintainBottomViewPadding => false;

  @override
  Widget get child => LayoutBuilder(
        builder: (
          final BuildContext context,
          final BoxConstraints constraints,
        ) =>
            resolveLayout(context, constraints) ?? buildTemplate(context),
      );

  /// Build a template widget.
  @protected
  Widget buildTemplate(final BuildContext context);
}
