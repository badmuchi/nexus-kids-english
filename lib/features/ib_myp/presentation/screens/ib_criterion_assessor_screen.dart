import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../core/content/seed_asset_loader.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../domain/services/cohesive_devices_analyzer.dart';

class IbCriterionAssessorScreen extends StatefulWidget {
  const IbCriterionAssessorScreen({super.key});

  @override
  State<IbCriterionAssessorScreen> createState() => _IbCriterionAssessorScreenState();
}

class _IbCriterionAssessorScreenState extends State<IbCriterionAssessorScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _essayController = TextEditingController();
  final _analyzer = const CohesiveDevicesAnalyzer();
  WritingAnalysisResult? _analysis;

  List<dynamic> _rubrics = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadRubrics();
  }

  Future<void> _loadRubrics() async {
    try {
      final raw = await SeedAssetLoader.instance.loadString('assets/seed/ib_rubrics_seed.json');
      final list = jsonDecode(raw) as List;
      if (mounted) {
        setState(() {
          _rubrics = list;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _analyzeWriting() {
    final res = _analyzer.analyze(_essayController.text);
    setState(() => _analysis = res);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _essayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('IB MYP • Критериальный асессор (1–8)', 'IB MYP • Criterion Assessor (1–8)')),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: ImmersionModeToggleButton(),
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.primaryColor,
            tabs: [
              Tab(text: tr('Дескрипторы Criteria A–D', 'Criteria A–D Rubrics')),
              Tab(text: tr('Анализатор связок (Criterion D)', 'Cohesion Analyzer (Crit. D)')),
            ],
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                controller: _tabController,
                children: [
                  _buildRubricsTab(tr),
                  _buildAnalyzerTab(tr),
                ],
              ),
      ),
    );
  }

  Widget _buildRubricsTab(String Function(String, String) tr) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _rubrics.length,
      itemBuilder: (context, index) {
        final item = _rubrics[index];
        final list = item['rubrics'] as List;

        return Card(
          margin: const EdgeInsets.only(bottom: 20),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['criterion'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primaryColor),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tr('Макс: 8 баллов', 'Max: 8 pts'),
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item['name'],
                  style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
                ),
                const Divider(height: 20),
                ...list.map((r) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            r['levels'],
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            r['descriptor'],
                            style: const TextStyle(fontSize: 13, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnalyzerTab(String Function(String, String) tr) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tr('Анализ письменной речи (Criterion D)', 'Written Discourse Analysis (Criterion D)'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            tr(
              'Введи свой текст или эссе, чтобы проверить связующие конструкции (Cohesive Devices) и получить прогнозируемый балл IB.',
              'Paste your essay to detect cohesive devices and estimate your IB Criterion D band.',
            ),
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _essayController,
            maxLines: 8,
            decoration: const InputDecoration(
              hintText: 'In our modern society, digital devices play a crucial role. Furthermore, they allow teenagers to connect globally. However, excessive screen time can cause fatigue. Consequently, we need mindful balance...',
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            icon: const Icon(Icons.analytics_outlined),
            label: Text(tr('Запустить лингвистический анализ', 'Run Linguistic Analysis')),
            onPressed: _analyzeWriting,
          ),
          if (_analysis != null) ...[
            const SizedBox(height: 24),
            Card(
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${_analysis!.cohesionScoreOutOf8.toInt()}/8',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr('Прогноз балла по Criterion D', 'Estimated Criterion D Band'),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            tr(
                              'Слов: ${_analysis!.wordCount} • Абзацев: ${_analysis!.paragraphCount} • Категорий связок: ${_analysis!.uniqueCategoriesCount}',
                              'Words: ${_analysis!.wordCount} • Paragraphs: ${_analysis!.paragraphCount} • Linker categories: ${_analysis!.uniqueCategoriesCount}',
                            ),
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              tr('Найденные связующие конструкции:', 'Detected Cohesive Devices:'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (_analysis!.foundDevices.isEmpty)
              Text(
                tr(
                  'Связки не обнаружены. Попробуй добавить however, furthermore, therefore.',
                  'No cohesive devices detected yet. Try adding however, furthermore, therefore.',
                ),
                style: const TextStyle(color: Colors.grey),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _analysis!.foundDevices.map((d) {
                  return Chip(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppTheme.primaryColor),
                    label: Text(d.phrase, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.w600)),
                  );
                }).toList(),
              ),
            if (_analysis!.suggestions.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                tr('Рекомендации для повышения до 7–8 баллов:', 'Tips to reach Band 7–8:'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ..._analysis!.suggestions.map((s) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.tips_and_updates_outlined, size: 16, color: AppTheme.accentColor),
                        const SizedBox(width: 8),
                        Expanded(child: Text(s, style: const TextStyle(fontSize: 13))),
                      ],
                    ),
                  )),
            ],
          ],
        ],
      ),
    );
  }
}
