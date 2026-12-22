import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/widgets/weather_error.dart';
import 'package:saweather/features/location_search/data/models/search_model.dart';
import 'package:saweather/features/weather/presentation/providers/weather_providers.dart';
import '../providers/search_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) ref.read(searchProvider.notifier).clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(SearchResultModel r) {
    FocusScope.of(context).unfocus();
    ref.read(selectedLocationProvider.notifier).select(r.lat, r.lon);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(searchProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _SearchBar(
              controller: _controller,
              showClear: s.query.isNotEmpty,
              onChanged: ref.read(searchProvider.notifier).onQueryChanged,
              onClear: () {
                _controller.clear();
                ref.read(searchProvider.notifier).clear();
              },
            ),
            SizedBox(
              height: 3,
              child: s.status == SearchStatus.loading && s.results.isNotEmpty
                  ? const LinearProgressIndicator()
                  : null,
            ),
            Expanded(child: _buildBody(s)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(SearchState s) {

    if (s.status == SearchStatus.loading && s.results.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

  
    if (s.status == SearchStatus.error) {
      return WeatherError(
        message: s.errorMessage ?? 'Something went wrong.',
        onRetry: ref.read(searchProvider.notifier).retry,
      );
    }

    if (s.status == SearchStatus.success && s.results.isEmpty) {
      return _EmptyResult(query: s.query.trim());
    }


    return _ResultList(
      items: s.results,
      query: s.query,
      onSelect: _select,
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.showClear,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool showClear;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: c.border),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: onChanged,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                hintText: 'Search city or place',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: showClear
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: onClear,
                      )
                    : null,
                filled: true,
                fillColor: c.surface,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                border: border,
                enabledBorder: border,
                focusedBorder: border.copyWith(
                  borderSide: BorderSide(color: c.primary, width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultList extends StatelessWidget {
  const _ResultList({
    required this.items,
    required this.query,
    required this.onSelect,
    this.title,
    this.icon = Icons.location_on_outlined,
  });

  final List<SearchResultModel> items;
  final String query;
  final ValueChanged<SearchResultModel> onSelect;
  final String? title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: items.length + (title == null ? 0 : 1),
      separatorBuilder: (_, __) => Divider(height: 1, color: c.border),
      itemBuilder: (context, i) {
        if (title != null && i == 0) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Text(
              title!,
              style: AppTextStyles.caption.copyWith(color: c.textSecondary),
            ),
          );
        }
        final r = items[title == null ? i : i - 1];
        return _ResultTile(
          result: r,
          query: query,
          icon: icon,
          onTap: () => onSelect(r),
        );
      },
    );
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({
    required this.result,
    required this.query,
    required this.icon,
    required this.onTap,
  });

  final SearchResultModel result;
  final String query;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: c.secondary.withValues(alpha: 0.25),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20.w, color: c.accent),
      ),
      title: _highlight(result.name, query, context),
      subtitle: Text(
        result.subtitle,
        style: AppTextStyles.caption.copyWith(color: c.textSecondary),
      ),
      trailing: Icon(Icons.north_west, size: 16.w, color: c.textSecondary),
    );
  }

  Widget _highlight(String name, String query, BuildContext context) {
    final base = AppTextStyles.body;
    final q = query.trim().toLowerCase();
    final i = q.isEmpty ? -1 : name.toLowerCase().indexOf(q);

    if (i < 0 || i + q.length > name.length) {
      return Text(name, style: base);
    }

    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: name.substring(0, i)),
          TextSpan(
            text: name.substring(i, i + q.length),
            style: base.copyWith(
              fontWeight: FontWeight.w700,
              color: context.colors.accent,
            ),
          ),
          TextSpan(text: name.substring(i + q.length)),
        ],
      ),
    );
  }
}

//empty state

class _EmptyResult extends StatelessWidget {
  const _EmptyResult({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64.w, color: c.textSecondary),
            SizedBox(height: 16.h),
            Text('No results for "$query"',
                textAlign: TextAlign.center, style: AppTextStyles.title),
            SizedBox(height: 8.h),
            Text('Check the spelling or try a nearby city.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(color: c.textSecondary)),
          ],
        ),
      ),
    );
  }
}