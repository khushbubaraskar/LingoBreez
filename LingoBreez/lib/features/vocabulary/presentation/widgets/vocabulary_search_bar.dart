import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/vocabulary_providers.dart';

/// Search field that filters the visible word list live via
/// [searchQueryProvider]. Kept as a `ConsumerStatefulWidget` so it can own
/// a `TextEditingController` without leaking it into the page widget.
class VocabularySearchBar extends ConsumerStatefulWidget {
  const VocabularySearchBar({super.key});

  @override
  ConsumerState<VocabularySearchBar> createState() =>
      _VocabularySearchBarState();
}

class _VocabularySearchBarState extends ConsumerState<VocabularySearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          ref.read(searchQueryProvider.notifier).state = value;
          setState(() {});
        },
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.inkMuted),
          suffixIcon: _controller.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close_rounded, color: AppColors.inkMuted),
                  onPressed: () {
                    _controller.clear();
                    ref.read(searchQueryProvider.notifier).state = '';
                    setState(() {});
                  },
                ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: AppDimens.space12),
        ),
      ),
    );
  }
}
