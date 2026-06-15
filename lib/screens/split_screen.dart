import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/mock_data.dart';

class SplitScreen extends StatefulWidget {
  const SplitScreen({super.key});

  @override
  State<SplitScreen> createState() => _SplitScreenState();
}

class _SplitScreenState extends State<SplitScreen> {
  List<Map<String, dynamic>> _trips = [];

  @override
  void initState() {
    super.initState();
    _trips = List<Map<String, dynamic>>.from(MockData.splitTrips);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Velocity Split',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Track shared expenses',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  ShaderMask(
                    shaderCallback: (b) => const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                    ).createShader(b),
                    child: const Icon(
                      Icons.receipt_long_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Trips list
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                children: [
                  ..._trips.map((trip) => GestureDetector(
                        onTap: () => _openTrip(trip),
                        child: _TripCard(trip: trip),
                      )),
                  const SizedBox(height: 12),

                  // Add new trip button
                  GestureDetector(
                    onTap: () => _showCreateTripDialog(),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFF1D4ED8).withOpacity(0.4),
                          width: 1.5,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color:
                                  const Color(0xFF1D4ED8).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.add,
                                color: AppColors.accentBlue, size: 18),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Start a New Trip',
                            style: TextStyle(
                              color: AppColors.accentBlueLight,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openTrip(Map<String, dynamic> trip) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TripDetailScreen(
          trip: trip,
          onUpdate: (updated) {
            setState(() {
              final idx = _trips.indexWhere((t) => t['id'] == updated['id']);
              if (idx >= 0) _trips[idx] = updated;
            });
          },
        ),
      ),
    );
  }

  void _showCreateTripDialog() {
    final nameController = TextEditingController();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: 24 + MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New Trip',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameController,
              style: const TextStyle(
                  color: AppColors.textPrimary, fontSize: 14),
              autofocus: true,
              decoration: _inputDecoration('Trip name',
                  'e.g. Manali Road Trip'),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: _actionButton('Cancel', AppColors.surface2,
                        AppColors.textSecondary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (nameController.text.isNotEmpty) {
                        setState(() {
                          _trips.add({
                            'id': DateTime.now().toString(),
                            'name': nameController.text,
                            'total': 0.0,
                            'members': <String>['Arjun'],
                            'expenses':
                                <Map<String, dynamic>>[],
                          });
                        });
                        Navigator.pop(ctx);
                      }
                    },
                    child: _actionButton('Create', AppColors.accentBlue,
                        Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Map<String, dynamic> trip;

  const _TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final expenses =
        (trip['expenses'] as List<Map<String, dynamic>>).length;
    final members = (trip['members'] as List<String>).length;
    final total = trip['total'] as double;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border1),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E3A5F), Color(0xFF1D4ED8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.receipt_long_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip['name'] as String,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.people_outline,
                        size: 12, color: AppColors.textMuted),
                    const SizedBox(width: 3),
                    Text(
                      '$members members',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.receipt_outlined,
                        size: 12, color: AppColors.textMuted),
                    const SizedBox(width: 3),
                    Text(
                      '$expenses expenses',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${total.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: AppColors.accentBlueLight,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'total',
                style: TextStyle(
                    color: AppColors.textMuted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded,
              color: AppColors.textMuted, size: 20),
        ],
      ),
    );
  }
}

// ─── Trip Detail ──────────────────────────────────────────────────────────────

class TripDetailScreen extends StatefulWidget {
  final Map<String, dynamic> trip;
  final void Function(Map<String, dynamic>) onUpdate;

  const TripDetailScreen(
      {super.key, required this.trip, required this.onUpdate});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Map<String, dynamic> _trip;

  @override
  void initState() {
    super.initState();
    _trip = Map<String, dynamic>.from(widget.trip);
    _trip['expenses'] =
        List<Map<String, dynamic>>.from(widget.trip['expenses'] as List);
    _trip['members'] =
        List<String>.from(widget.trip['members'] as List);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  double get _total => (_trip['expenses'] as List<Map<String, dynamic>>)
      .fold(0.0, (sum, e) => sum + (e['amount'] as double));

  List<_Settlement> get _settlements {
    final expenses =
        _trip['expenses'] as List<Map<String, dynamic>>;
    final members = _trip['members'] as List<String>;

    final balances = <String, double>{
      for (final m in members) m: 0.0
    };

    for (final e in expenses) {
      final payer = e['paidBy'] as String;
      final amount = e['amount'] as double;
      final participants =
          e['participants'] as List<String>;
      final share = amount / participants.length;

      if (balances.containsKey(payer)) {
        balances[payer] = balances[payer]! + amount;
      }
      for (final p in participants) {
        if (balances.containsKey(p)) {
          balances[p] = balances[p]! - share;
        }
      }
    }

    // Debt simplification
    final creditors = balances.entries
        .where((e) => e.value > 0.01)
        .map((e) => MapEntry(e.key, e.value))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final debtors = balances.entries
        .where((e) => e.value < -0.01)
        .map((e) => MapEntry(e.key, e.value.abs()))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final settlements = <_Settlement>[];
    int ci = 0, di = 0;
    final cred =
        creditors.map((e) => [e.key, e.value]).toList();
    final debt =
        debtors.map((e) => [e.key, e.value]).toList();

    while (ci < cred.length && di < debt.length) {
      final credName = cred[ci][0] as String;
      final debtName = debt[di][0] as String;
      final credAmt = cred[ci][1] as double;
      final debtAmt = debt[di][1] as double;
      final settled = credAmt < debtAmt ? credAmt : debtAmt;

      settlements.add(_Settlement(
          from: debtName, to: credName, amount: settled));

      cred[ci] = [credName, credAmt - settled];
      debt[di] = [debtName, debtAmt - settled];

      if ((cred[ci][1] as double) < 0.01) ci++;
      if ((debt[di][1] as double) < 0.01) di++;
    }

    return settlements;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      appBar: AppBar(
        backgroundColor: AppColors.bgBlack,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded,
              size: 20, color: AppColors.textPrimary),
          onPressed: () {
            widget.onUpdate(_trip);
            Navigator.pop(context);
          },
        ),
        title: Text(
          _trip['name'] as String,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_alt_1_outlined,
                color: AppColors.accentBlueLight, size: 22),
            onPressed: () => _showAddMemberSheet(),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(88),
          child: Column(
            children: [
              // Total
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    Text(
                      '₹${_total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: AppColors.accentBlueLight,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Text(
                      'Total Expenses',
                      style: TextStyle(
                          color: AppColors.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              TabBar(
                controller: _tabController,
                labelColor: AppColors.accentBlueLight,
                unselectedLabelColor: AppColors.textMuted,
                indicatorColor: AppColors.accentBlue,
                indicatorSize: TabBarIndicatorSize.label,
                tabs: const [
                  Tab(text: 'Expenses'),
                  Tab(text: 'Balances'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExpensesTab(),
          _buildBalancesTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExpenseSheet(),
        backgroundColor: AppColors.accentBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildExpensesTab() {
    final expenses = _trip['expenses'] as List<Map<String, dynamic>>;

    if (expenses.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.surface2,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.receipt_long_outlined,
                  color: AppColors.textMuted, size: 32),
            ),
            const SizedBox(height: 12),
            const Text(
              'No Expenses Yet',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Tap + to add the first expense',
              style: TextStyle(
                  color: AppColors.textMuted, fontSize: 13),
            ),
          ],
        ),
      );
    }

    // Group by date
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (final e in expenses) {
      final date = e['date'] as String;
      grouped.putIfAbsent(date, () => []).add(e);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      physics: const BouncingScrollPhysics(),
      children: grouped.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                _formatDate(entry.key),
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            ...entry.value.map((e) => _ExpenseCard(expense: e)),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildBalancesTab() {
    final settlements = _settlements;

    if (settlements.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.greenSubtle,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.check_circle_outline_rounded,
                  color: AppColors.primaryGreen, size: 32),
            ),
            const SizedBox(height: 12),
            const Text(
              'All Settled Up!',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'No pending payments',
              style: TextStyle(
                  color: AppColors.textMuted, fontSize: 13),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
      physics: const BouncingScrollPhysics(),
      children: [
        const Text(
          'Settlement Plan',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        ...settlements.map((s) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface1,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border1),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.accentRed.withOpacity(0.15),
                  child: Text(
                    s.from[0],
                    style: const TextStyle(
                      color: AppColors.accentRed,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            s.from,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: 6),
                            child: Icon(Icons.arrow_forward_rounded,
                                size: 14,
                                color: AppColors.textMuted),
                          ),
                          Text(
                            s.to,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${s.from} owes ${s.to}',
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '₹${s.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: AppColors.accentRed,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  void _showAddExpenseSheet() {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    final members = _trip['members'] as List<String>;
    String paidBy = members.first;
    String category = 'fuel';
    List<String> participants = List<String>.from(members);
    DateTime selectedDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: 20 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add Expense',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),

                // Title
                _buildLabel('Title'),
                TextField(
                  controller: titleController,
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  decoration: _inputDecoration('Expense title', 'e.g. Fuel stop'),
                ),
                const SizedBox(height: 12),

                // Amount
                _buildLabel('Amount (₹)'),
                TextField(
                  controller: amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  decoration: _inputDecoration('0.00', ''),
                ),
                const SizedBox(height: 12),

                // Paid by
                _buildLabel('Paid by'),
                DropdownButtonFormField<String>(
                  initialValue: paidBy,
                  dropdownColor: AppColors.surface2,
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.surface2,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.border1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.border1),
                    ),
                  ),
                  items: members
                      .map((m) => DropdownMenuItem(
                          value: m, child: Text(m)))
                      .toList(),
                  onChanged: (v) => setModalState(() => paidBy = v!),
                ),
                const SizedBox(height: 12),

                // Category
                _buildLabel('Category'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _CategoryButton(
                      emoji: '⛽',
                      label: 'Fuel',
                      value: 'fuel',
                      selected: category,
                      onTap: (v) =>
                          setModalState(() => category = v),
                    ),
                    _CategoryButton(
                      emoji: '🍽️',
                      label: 'Food',
                      value: 'food',
                      selected: category,
                      onTap: (v) =>
                          setModalState(() => category = v),
                    ),
                    _CategoryButton(
                      emoji: '🏨',
                      label: 'Stay',
                      value: 'stay',
                      selected: category,
                      onTap: (v) =>
                          setModalState(() => category = v),
                    ),
                    _CategoryButton(
                      emoji: '🛣️',
                      label: 'Toll',
                      value: 'toll',
                      selected: category,
                      onTap: (v) =>
                          setModalState(() => category = v),
                    ),
                    _CategoryButton(
                      emoji: '💰',
                      label: 'Other',
                      value: 'other',
                      selected: category,
                      onTap: (v) =>
                          setModalState(() => category = v),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Participants
                _buildLabel('Participants'),
                Wrap(
                  spacing: 8,
                  children: members.map((m) {
                    final selected = participants.contains(m);
                    return FilterChip(
                      label: Text(m),
                      selected: selected,
                      onSelected: (v) => setModalState(() {
                        if (v) {
                          participants.add(m);
                        } else if (participants.length > 1) {
                          participants.remove(m);
                        }
                      }),
                      backgroundColor: AppColors.surface2,
                      selectedColor:
                          AppColors.accentBlue.withOpacity(0.2),
                      checkmarkColor: AppColors.accentBlueLight,
                      labelStyle: TextStyle(
                        color: selected
                            ? AppColors.accentBlueLight
                            : AppColors.textSecondary,
                        fontSize: 12,
                      ),
                      side: BorderSide(
                        color: selected
                            ? AppColors.accentBlue
                            : AppColors.border1,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Actions
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(ctx),
                        child: _actionButton('Cancel',
                            AppColors.surface2,
                            AppColors.textSecondary),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          final amount =
                              double.tryParse(amountController.text);
                          if (titleController.text.isNotEmpty &&
                              amount != null) {
                            setState(() {
                              final newExpense = {
                                'id': DateTime.now().toString(),
                                'title': titleController.text,
                                'amount': amount,
                                'paidBy': paidBy,
                                'date': '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                                'category': category,
                                'participants':
                                    List<String>.from(participants),
                              };
                              (_trip['expenses']
                                      as List<Map<String, dynamic>>)
                                  .add(newExpense);
                              _trip['total'] = _total;
                            });
                            Navigator.pop(ctx);
                          }
                        },
                        child: _actionButton('Add Expense',
                            AppColors.accentBlue, Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddMemberSheet() {
    final nameController = TextEditingController();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: 24 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add Member',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),

              // Current members
              Wrap(
                spacing: 8,
                children: (_trip['members'] as List<String>)
                    .map((m) => Chip(
                          label: Text(m,
                              style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 12)),
                          backgroundColor: AppColors.surface2,
                          side: const BorderSide(
                              color: AppColors.border1),
                          avatar: CircleAvatar(
                            backgroundColor: AppColors.accentBlue
                                .withOpacity(0.2),
                            child: Text(m[0],
                                style: const TextStyle(
                                    color: AppColors.accentBlueLight,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: nameController,
                autofocus: true,
                style: const TextStyle(
                    color: AppColors.textPrimary, fontSize: 14),
                decoration: _inputDecoration('Member name', 'e.g. Rahul'),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(ctx),
                      child: _actionButton('Cancel',
                          AppColors.surface2,
                          AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (nameController.text.isNotEmpty) {
                          setState(() {
                            (_trip['members'] as List<String>)
                                .add(nameController.text);
                          });
                          Navigator.pop(ctx);
                        }
                      },
                      child: _actionButton(
                          'Add', AppColors.accentBlue, Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatDate(String dateStr) {
    final parts = dateStr.split('-');
    if (parts.length != 3) return dateStr;
    final months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[int.parse(parts[1])]} ${parts[2]}, ${parts[0]}';
  }
}

class _ExpenseCard extends StatelessWidget {
  final Map<String, dynamic> expense;

  const _ExpenseCard({required this.expense});

  String get _categoryEmoji {
    switch (expense['category']) {
      case 'fuel':
        return '⛽';
      case 'food':
        return '🍽️';
      case 'stay':
        return '🏨';
      case 'toll':
        return '🛣️';
      default:
        return '💰';
    }
  }

  @override
  Widget build(BuildContext context) {
    final amount = expense['amount'] as double;
    final participants =
        (expense['participants'] as List<String>).length;
    final perPerson = amount / participants;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border1),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                _categoryEmoji,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense['title'] as String,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      'Paid by ${expense['paidBy']}',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.people_outline,
                        size: 11, color: AppColors.textMuted),
                    const SizedBox(width: 2),
                    Text(
                      '$participants',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${amount.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '₹${perPerson.toStringAsFixed(0)}/pp',
                style: const TextStyle(
                    color: AppColors.textMuted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;
  final String selected;
  final void Function(String) onTap;

  const _CategoryButton({
    required this.emoji,
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == selected;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.accentBlue.withOpacity(0.2)
                  : AppColors.surface2,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.accentBlue
                    : AppColors.border1,
              ),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? AppColors.accentBlueLight
                  : AppColors.textMuted,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _Settlement {
  final String from;
  final String to;
  final double amount;

  _Settlement({required this.from, required this.to, required this.amount});
}

// Helpers
InputDecoration _inputDecoration(String label, String hint) {
  return InputDecoration(
    hintText: hint.isEmpty ? label : hint,
    hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
    filled: true,
    fillColor: AppColors.surface2,
    contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide:
          const BorderSide(color: AppColors.accentBlue, width: 1.5),
    ),
  );
}

Widget _actionButton(String label, Color bg, Color textColor) {
  return Container(
    height: 48,
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Center(
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
