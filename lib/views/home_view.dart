import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/news_cubit.dart';
import '../viewmodels/settings_cubit.dart';
import 'article_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = context.watch<NewsCubit>().state;
    final news = context.read<NewsCubit>();
    final settings = context.read<SettingsCubit>();
    final dark = context.watch<SettingsCubit>().state.dark;

    Widget message(String text) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(text, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(onPressed: () => news.load(), child: Text(t.retry)),
            ]),
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appTitle,
            style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          TextButton(
              onPressed: settings.toggleLanguage, child: Text(t.language)),
          IconButton(
            tooltip: t.theme,
            onPressed: settings.toggleTheme,
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: switch (state) {
        NewsLoading() => const Center(child: CircularProgressIndicator()),
        NewsError() => message(t.error),
        NewsLoaded(articles: []) => message(t.empty),
        NewsLoaded(:final articles) => RefreshIndicator(
            onRefresh: () => news.load(refresh: true),
            child: ListView.builder(
              key: PageStorageKey(state.index),
              padding: const EdgeInsets.all(16),
              itemCount: articles.length,
              itemBuilder: (_, i) => ArticleCard(articles[i]),
            ),
          ),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: state.index,
        onDestinationSelected: (i) => news.load(index: i),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.public), label: t.general),
          NavigationDestination(
              icon: const Icon(Icons.trending_up), label: t.business),
          NavigationDestination(
              icon: const Icon(Icons.sports_soccer), label: t.sports),
          NavigationDestination(
              icon: const Icon(Icons.memory), label: t.technology),
          NavigationDestination(
              icon: const Icon(Icons.favorite_outline), label: t.health),
        ],
      ),
    );
  }
}
