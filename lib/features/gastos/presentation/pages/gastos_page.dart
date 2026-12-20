import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/gasto_bloc.dart';
import '../bloc/gasto_event.dart';
import '../bloc/gasto_state.dart';
import '../widgets/gasto_card.dart';
import '../widgets/create_gasto_sheet.dart';
import '../widgets/export_gastos_sheet.dart';
import '../widgets/entry_type_sheet.dart';
import '../../../ingresos/presentation/bloc/ingreso_bloc.dart';
import '../../../ingresos/presentation/bloc/ingreso_event.dart';
import '../../../ingresos/presentation/bloc/ingreso_state.dart';
import '../../../ingresos/presentation/widgets/ingreso_card.dart';
import '../../../ingresos/presentation/widgets/create_ingreso_sheet.dart';
import '../../domain/entities/gasto.dart';
import '../../../ingresos/domain/entities/ingreso.dart';

import '../../../../app/di/dependency_injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_names.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/animated_list_item.dart';
import '../../../../core/utils/fade_in_header.dart';
import '../../../../core/widgets/module_switch.dart';
import '../../../../core/widgets/feedback_button.dart';
import '../../../../core/widgets/month_selector.dart';
import '../../../../core/widgets/background_blur.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../domain/usecases/calculate_balance_usecase.dart';

class GastosPage extends StatefulWidget {
  const GastosPage({super.key});

  @override
  State<GastosPage> createState() => _GastosPageState();
}

class _GastosPageState extends State<GastosPage> {
  late DateTime _selectedMonth;

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now();
    _loadFilteredGastos();
  }

  void _loadFilteredGastos() {
    final (startDate, endDate) = monthRangeIso(_selectedMonth);
    context.read<GastoBloc>().add(LoadGastos(
          startDate: startDate,
          endDate: endDate,
        ));
    context.read<IngresoBloc>().add(LoadIngresos(
          startDate: startDate,
          endDate: endDate,
        ));
  }

  void _previousMonth() {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month - 1);
    });
    _loadFilteredGastos();
  }

  void _nextMonth() {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + 1);
    });
    _loadFilteredGastos();
  }

  void _openExportSheet(BuildContext context, List gastos) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ExportGastosSheet(
        selectedMonth: _selectedMonth,
        currentGastos: gastos.cast(),
        getGastosForRangeUseCase: getIt(),
      ),
    );
  }

  Future<void> _onAddPressed() async {
    final type = await showModalBottomSheet<EntryType>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const EntryTypeSheet(),
    );

    if (type == null || !mounted) return;

    if (type == EntryType.gasto) {
      final bloc = context.read<GastoBloc>();
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => BlocProvider<GastoBloc>.value(
          value: bloc,
          child: const CreateGastoSheet(),
        ),
      );
    } else {
      final bloc = context.read<IngresoBloc>();
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => BlocProvider<IngresoBloc>.value(
          value: bloc,
          child: const CreateIngresoSheet(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: BlocConsumer<GastoBloc, GastoState>(
          listener: (context, state) {
            if (state is GastoError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: palette.error,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return BlocBuilder<IngresoBloc, IngresoState>(
              builder: (context, ingresoState) {
                if (state is GastoInitial ||
                    state is GastoLoading ||
                    ingresoState is IngresoInitial ||
                    ingresoState is IngresoLoading) {
                  return Center(
                    child: CircularProgressIndicator(color: palette.gold),
                  );
                }

                if (state is GastoError) {
                  return ErrorState(
                    message: state.message,
                    onRetry: _loadFilteredGastos,
                  );
                }

                if (ingresoState is IngresoError) {
                  return ErrorState(
                    message: ingresoState.message,
                    onRetry: _loadFilteredGastos,
                  );
                }

                final gastos = state is GastoLoaded ? state.gastos : <Gasto>[];
                final ingresos = ingresoState is IngresoLoaded
                    ? ingresoState.ingresos
                    : <Ingreso>[];
                final gastosTotal = state is GastoLoaded ? state.total : 0.0;
                final ingresosTotal = ingresoState is IngresoLoaded
                    ? ingresoState.total
                    : 0.0;
                final entries = _mergedEntries(gastos, ingresos);

                return Stack(
                  children: [
                    const BackgroundBlur(),
                    Column(
                      children: [
                        const SizedBox(height: 16),
                        FadeInHeader(
                          child: _buildHeader(gastosTotal, ingresosTotal),
                        ),
                        Expanded(
                          child: entries.isEmpty
                              ? _buildEmpty()
                              : _buildList(context, entries, gastos),
                        ),
                      ],
                    ),
                    const Positioned(
                      bottom: 100,
                      right: 24,
                      child: FeedbackButton(),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 650),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(scale: value, child: child);
          },
          child: SizedBox(
            width: 72,
            height: 72,
            child: FloatingActionButton(
              onPressed: _onAddPressed,
              backgroundColor: palette.gold,
              elevation: 16,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: palette.background, width: 6),
              ),
              child: Icon(Icons.add, size: 36, color: palette.background),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double gastosTotal, double ingresosTotal) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    final monthName = '${getMonthAbbreviation(_selectedMonth.month, Localizations.localeOf(context).languageCode)} ${_selectedMonth.year}';

    final balance = getIt<CalculateBalanceUseCase>()(CalculateBalanceParams(
      gastosTotal: gastosTotal,
      ingresosTotal: ingresosTotal,
    )).balance;

    final sign = balance < 0 ? '-' : '+';
    final balanceText = '$sign${CurrencyFormatter.format(balance.abs())}';

    return Column(
      children: [
        ModuleSwitch(currentModule: 'gastos'),
        const SizedBox(height: 24),
        MonthSelector(
          monthName: monthName,
          onPrevious: _previousMonth,
          onNext: _nextMonth,
        ),
        const SizedBox(height: 20),
        Text(
          l10n.balanceTotalLabel,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: palette.gold.withValues(alpha: 0.6),
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.15),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Text(
            balanceText,
            key: ValueKey<String>(balanceText),
            style: GoogleFonts.dmSans(
              fontSize: 52,
              fontWeight: FontWeight.w800,
              color: balance < 0 ? palette.error : palette.textPrimary,
              height: 1,
              shadows: [
                Shadow(
                  color: palette.gold.withValues(alpha: 0.2),
                  blurRadius: 40,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
      ],
    );
  }

  List<_BalanceEntry> _mergedEntries(
    List<Gasto> gastos,
    List<Ingreso> ingresos,
  ) {
    final entries = <_BalanceEntry>[
      for (final g in gastos) _BalanceEntry.fromGasto(g),
      for (final i in ingresos) _BalanceEntry.fromIngreso(i),
    ];
    entries.sort((a, b) => b.fecha.compareTo(a.fecha));
    return entries;
  }

  Widget _buildList(
    BuildContext context,
    List<_BalanceEntry> entries,
    List<Gasto> gastos,
  ) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.balanceMovementsTitle,
                style: GoogleFonts.dmSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () => _openExportSheet(context, gastos),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: palette.surfaceLight.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.file_download_outlined,
                    color: palette.gold.withValues(alpha: 0.7),
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 120),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return AnimatedListItem(
                  index: index,
                  child: entry.isGasto
                      ? GastoCard(gasto: entry.gasto!)
                      : IngresoCard(ingreso: entry.ingreso!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    return Center(
      child: AnimatedOpacity(
        opacity: 1,
        duration: const Duration(milliseconds: 600),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: palette.gold.withValues(alpha: 0.2),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.balanceEmptyMessage,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: palette.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BalanceEntry {
  final String fecha;
  final Gasto? gasto;
  final Ingreso? ingreso;

  _BalanceEntry._(this.fecha, this.gasto, this.ingreso);

  factory _BalanceEntry.fromGasto(Gasto g) => _BalanceEntry._(g.fecha, g, null);

  factory _BalanceEntry.fromIngreso(Ingreso i) =>
      _BalanceEntry._(i.fecha, null, i);

  bool get isGasto => gasto != null;
}
