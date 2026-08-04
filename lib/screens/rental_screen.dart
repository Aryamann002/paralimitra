import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../models/deal.dart';
import '../models/machine_rental.dart';
import '../models/user_rating_summary.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/change_log_sheet.dart';

class RentalScreen extends StatefulWidget {
  const RentalScreen({super.key});

  @override
  State<RentalScreen> createState() => _RentalScreenState();
}

class _RentalScreenState extends State<RentalScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  String _filter = 'All';

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _callOwner(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _completeAndRate(MachineRental rental) async {
    try {
      final deal = await FirestoreService.instance.completeMachineDeal(rental);
      if (!mounted) return;
      await _openRatingSheet(
        deal: deal,
        counterpartLabel: rental.ownerName,
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _applyToMachine(MachineRental rental) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.applyForMachine),
        content: Text(
          l10n.sendApplicationToMachineOwner(
            rental.ownerName,
            rental.machineType,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.apply),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await FirestoreService.instance.applyToMachineRental(rental);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.applicationSubmittedToOwner)),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _openRatingSheet({
    required Deal deal,
    required String counterpartLabel,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    int stars = 5;
    final noteCtrl = TextEditingController();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.rateDealTitle, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(l10n.experienceWith(counterpartLabel)),
              const SizedBox(height: 14),
              Row(
                children: List.generate(5, (i) {
                  final filled = i < stars;
                  return IconButton(
                    onPressed: () => setSheetState(() => stars = i + 1),
                    icon: Icon(
                      filled ? Icons.star : Icons.star_border,
                      color: Colors.amber.shade700,
                    ),
                  );
                }),
              ),
              TextField(
                controller: noteCtrl,
                minLines: 2,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.reviewNoteOptional,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    try {
                      await FirestoreService.instance.submitDealRating(
                        deal: deal,
                        stars: stars,
                        comment: noteCtrl.text.trim(),
                      );
                      if (!mounted) return;
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.ratingSubmittedThanks)),
                      );
                    } on Exception catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            e.toString().replaceFirst('Exception: ', ''),
                          ),
                        ),
                      );
                    }
                  },
                  child: Text(l10n.submitRating),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    noteCtrl.dispose();
  }

  Future<void> _renew(MachineRental rental) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirestoreService.instance.renewMachineRental(rental);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.listingRenewed)),
        );
      }
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _delete(MachineRental rental) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.removeMachineListingTitle),
        content: Text(l10n.removeMachineListingMessage),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await FirestoreService.instance.deleteMachineRental(rental);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.listingRemoved)),
        );
      }
    }
  }

  Future<void> _toggleAvailability(MachineRental rental) async {
    final updated = rental.copyWith(isAvailable: !rental.isAvailable);
    await FirestoreService.instance.updateMachineRental(updated, rental);
  }

  void _showForm([MachineRental? existing]) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _RentalFormSheet(
        existing: existing,
        onSubmit: (rental) async {
          if (existing == null) {
            await FirestoreService.instance.createMachineRental(rental);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(l10n.machineListed),
                backgroundColor: Colors.green,
              ));
            }
          } else {
            await FirestoreService.instance
                .updateMachineRental(rental, existing);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(l10n.listingUpdated),
                backgroundColor: Colors.blue,
              ));
            }
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.rentMachineTitle),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabs,
          tabs: [Tab(text: l10n.findMachinesTab), Tab(text: l10n.myMachinesTab)],
          indicatorColor: Colors.green.shade700,
          labelColor: Colors.green.shade700,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(),
        icon: const Icon(Icons.add),
        label: Text(l10n.listMyMachine),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        // Filter chips
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: ['All', ...kMachineTypes].map((t) {
              final sel = _filter == t;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(t == 'All' ? l10n.filterAll : t,
                      style: TextStyle(
                          fontSize: 12,
                          color: sel ? Colors.white : null)),
                  selected: sel,
                  onSelected: (_) => setState(() => _filter = t),
                  selectedColor: Colors.green.shade700,
                  showCheckmark: false,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
              );
            }).toList(),
          ),
        ),

        // Tab views
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              // All machines
              StreamBuilder<List<MachineRental>>(
                stream: FirestoreService.instance
                    .machineRentalsStream(type: _filter),
                builder: (_, snap) {
                  if (snap.hasError) {
                    return _StreamError(message: snap.error.toString());
                  }
                  return _RentalList(
                    rentals: snap.data ?? [],
                    loading:
                        snap.connectionState == ConnectionState.waiting,
                    currentUid: AuthService.instance.uid,
                    onCall: _callOwner,
                    onApply: _applyToMachine,
                    onCompleteDeal: _completeAndRate,
                    onEdit: _showForm,
                    onDelete: _delete,
                    onRenew: _renew,
                    onToggleAvail: _toggleAvailability,
                    onEmptyAdd: () => _showForm(),
                  );
                },
              ),

              // My machines
              StreamBuilder<List<MachineRental>>(
                stream:
                    FirestoreService.instance.myMachineRentalsStream(),
                builder: (_, snap) {
                  if (snap.hasError) {
                    return _StreamError(message: snap.error.toString());
                  }
                  return _RentalList(
                    rentals: snap.data ?? [],
                    loading:
                        snap.connectionState == ConnectionState.waiting,
                    currentUid: AuthService.instance.uid,
                    onCall: _callOwner,
                    onApply: _applyToMachine,
                    onCompleteDeal: _completeAndRate,
                    onEdit: _showForm,
                    onDelete: _delete,
                    onRenew: _renew,
                    onToggleAvail: _toggleAvailability,
                    onEmptyAdd: () => _showForm(),
                    emptyMessage: l10n.myMachinesEmpty,
                  );
                },
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

// ── Rental list ───────────────────────────────
class _RentalList extends StatelessWidget {
  final List<MachineRental> rentals;
  final bool loading;
  final String? currentUid;
  final Future<void> Function(String) onCall;
  final Future<void> Function(MachineRental) onApply;
  final Future<void> Function(MachineRental) onCompleteDeal;
  final void Function(MachineRental) onEdit;
  final Future<void> Function(MachineRental) onDelete;
  final Future<void> Function(MachineRental) onRenew;
  final Future<void> Function(MachineRental) onToggleAvail;
  final VoidCallback onEmptyAdd;
  final String? emptyMessage;

  const _RentalList({
    required this.rentals,
    required this.loading,
    required this.currentUid,
    required this.onCall,
    required this.onApply,
    required this.onCompleteDeal,
    required this.onEdit,
    required this.onDelete,
    required this.onRenew,
    required this.onToggleAvail,
    required this.onEmptyAdd,
    this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (loading) return const Center(child: CircularProgressIndicator());

    if (rentals.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child:
              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.agriculture, size: 72, color: Colors.grey.shade200),
            const SizedBox(height: 16),
            Text(emptyMessage ?? l10n.noMachinesListedYet,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.ownHappySeederPrompt,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onEmptyAdd,
              icon: const Icon(Icons.add),
              label: Text(l10n.listMyMachine),
            ),
          ]),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
      itemCount: rentals.length,
      itemBuilder: (ctx, i) {
        final r = rentals[i];
        final isOwner = currentUid != null && r.userId == currentUid;
        return _MachineCard(
          rental: r,
          isOwner: isOwner,
          onApply: () => onApply(r),
          onCompleteDeal: () => onCompleteDeal(r),
          onCall: () => onCall(r.phone),
          onEdit: () => onEdit(r),
          onDelete: () => onDelete(r),
          onRenew: () => onRenew(r),
          onToggleAvail: () => onToggleAvail(r),
          onHistory: () => ChangeLogSheet.show(
            ctx,
            logsStream:
                FirestoreService.instance.machineLogsStream(r.id),
            title: '${r.machineType} — ${r.ownerName}',
          ),
        );
      },
    );
  }
}

class _StreamError extends StatelessWidget {
  final String message;

  const _StreamError({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          'Database error: $message',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.red.shade700),
        ),
      ),
    );
  }
}

// ── Machine card ──────────────────────────────
class _MachineCard extends StatelessWidget {
  final MachineRental rental;
  final bool isOwner;
  final VoidCallback onApply;
  final VoidCallback onCompleteDeal;
  final VoidCallback onCall;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRenew;
  final VoidCallback onToggleAvail;
  final VoidCallback onHistory;

  const _MachineCard({
    required this.rental,
    required this.isOwner,
    required this.onApply,
    required this.onCompleteDeal,
    required this.onCall,
    required this.onEdit,
    required this.onDelete,
    required this.onRenew,
    required this.onToggleAvail,
    required this.onHistory,
  });

  IconData get _icon {
    if (rental.machineType.contains('Seeder') ||
        rental.machineType.contains('Drill')) return Icons.agriculture;
    if (rental.machineType.contains('Baler') ||
        rental.machineType.contains('Reaper')) return Icons.view_in_ar_outlined;
    if (rental.machineType.contains('Chopper') ||
        rental.machineType.contains('Mulcher')) return Icons.content_cut;
    return Icons.precision_manufacturing_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header row
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: rental.isAvailable
                    ? Colors.green.shade50
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_icon,
                  color: rental.isAvailable
                      ? Colors.green.shade800
                      : Colors.grey.shade500,
                  size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Flexible(
                        child: Text(rental.machineType,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15)),
                      ),
                      const SizedBox(width: 6),
                      _RatingBadge(userId: rental.userId),
                      if (isOwner) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.shade700,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(l10n.youTag,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 10)),
                        ),
                      ],
                    ]),
                    const SizedBox(height: 2),
                    Text('${rental.ownerName} · ${rental.district}',
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600)),
                  ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('₹${rental.pricePerAcre.toInt()}',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text(l10n.perAcre,
                  style: TextStyle(
                      fontSize: 11, color: Colors.grey.shade500)),
            ]),
          ]),

          if (rental.description != null &&
              rental.description!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(rental.description!,
                style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    height: 1.4)),
          ],

          // Expiry status (owner only)
          if (isOwner) ...[
            const SizedBox(height: 8),
            if (rental.isExpired)
              Row(children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.red.shade200, width: 0.5),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.listingExpired,
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: onRenew,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.green.shade700,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(AppLocalizations.of(context)!.renewListing,
                      style: const TextStyle(fontSize: 12)),
                ),
              ])
            else if (rental.daysUntilExpiry <= 7)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.amber.shade200, width: 0.5),
                ),
                child: Text(
                  AppLocalizations.of(context)!.expiresInDays(rental.daysUntilExpiry.toString()),
                  style: TextStyle(
                    color: Colors.amber.shade800,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],

          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 10),

          // Action area wraps onto a second line on small screens.
          Wrap(
            spacing: 4,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
            // Availability badge (tap to toggle if owner)
            GestureDetector(
              onTap: isOwner ? onToggleAvail : null,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: rental.isAvailable
                      ? Colors.green.shade50
                      : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: rental.isAvailable
                        ? Colors.green.shade200
                        : Colors.red.shade200,
                    width: 0.5,
                  ),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(
                    rental.isAvailable
                        ? Icons.check_circle
                        : Icons.cancel,
                    size: 12,
                    color: rental.isAvailable
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    rental.isAvailable ? l10n.available : l10n.unavailable,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: rental.isAvailable
                            ? Colors.green.shade700
                            : Colors.red.shade700),
                  ),
                  if (isOwner) ...[
                    const SizedBox(width: 4),
                    Icon(Icons.swap_horiz,
                        size: 12,
                        color: rental.isAvailable
                            ? Colors.green.shade400
                            : Colors.red.shade400),
                  ],
                ]),
              ),
            ),

            // Call
            OutlinedButton.icon(
              onPressed: onCall,
              icon: const Icon(Icons.phone, size: 15),
              label: Text(rental.phone,
                  style: const TextStyle(fontSize: 12)),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.green.shade700,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            ),

            IconButton(
                onPressed: onHistory,
                icon: const Icon(Icons.history, size: 20),
                color: Colors.grey.shade600),
            if (!isOwner)
              IconButton(
                onPressed: onApply,
                icon: const Icon(Icons.assignment_turned_in_outlined, size: 20),
                color: Colors.blueGrey.shade700,
                tooltip: l10n.applyForThisMachine,
              ),
            if (!isOwner)
              IconButton(
                onPressed: onCompleteDeal,
                icon: const Icon(Icons.verified_outlined, size: 20),
                color: Colors.amber.shade700,
                tooltip: l10n.markDealDoneAndRate,
              ),
            if (isOwner) ...[
              IconButton(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  color: Colors.blue.shade600),
              IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline, size: 20),
                  color: Colors.red.shade600),
            ],
          ]),
        ]),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final String userId;

  const _RatingBadge({required this.userId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<UserRatingSummary>(
      stream: FirestoreService.instance.userRatingSummaryStream(userId),
      builder: (_, snap) {
        final s = snap.data;
        if (s == null || s.count == 0) {
          return Text(
            l10n.newLabel,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          );
        }
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.amber.shade200, width: 0.5),
          ),
          child: Text(
            '${s.average.toStringAsFixed(1)} (${s.count})',
            style: TextStyle(
              color: Colors.amber.shade900,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}

// ── Rental form sheet ─────────────────────────
class _RentalFormSheet extends StatefulWidget {
  final MachineRental? existing;
  final Future<void> Function(MachineRental) onSubmit;
  const _RentalFormSheet({this.existing, required this.onSubmit});

  @override
  State<_RentalFormSheet> createState() => _RentalFormSheetState();
}

class _RentalFormSheetState extends State<_RentalFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _district;
  late final TextEditingController _price;
  late final TextEditingController _phone;
  late final TextEditingController _desc;
  late String _type;
  bool _available = true;
  bool _submitting = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.ownerName ?? '');
    _district = TextEditingController(text: e?.district ?? '');
    _price = TextEditingController(
        text: e?.pricePerAcre.toStringAsFixed(0) ?? '');
    _phone = TextEditingController(text: e?.phone ?? '');
    _desc = TextEditingController(text: e?.description ?? '');
    _type = e?.machineType ?? kMachineTypes[0];
    _available = e?.isAvailable ?? true;
  }

  @override
  void dispose() {
    for (final c in [_name, _district, _price, _phone, _desc]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final uid = AuthService.instance.uid ?? '';
    final phone = AuthService.instance.currentUser?.phoneNumber ?? '';

    final rental = MachineRental(
      id: widget.existing?.id ?? '',
      userId: uid,
      userPhone: phone,
      ownerName: _name.text.trim(),
      machineType: _type,
      district: _district.text.trim(),
      pricePerAcre: double.parse(_price.text),
      phone: _phone.text.trim(),
      isAvailable: _available,
      description:
          _desc.text.trim().isEmpty ? null : _desc.text.trim(),
      createdAt: widget.existing?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      expiresAt: widget.existing?.expiresAt ??
          DateTime.now().add(const Duration(days: 60)),
    );

    try {
      await widget.onSubmit(rental);
      if (mounted) Navigator.pop(context);
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_isEdit ? l10n.editMachine : l10n.listYourMachine,
                      style: Theme.of(context).textTheme.titleLarge),
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close)),
                ]),
            const SizedBox(height: 16),

            // Machine type
            DropdownButtonFormField<String>(
              value: _type,
              decoration: InputDecoration(labelText: l10n.machineType),
              items: kMachineTypes
                  .map((t) =>
                      DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => _type = v!),
            ),
            const SizedBox(height: 12),

            _field(_name, l10n.ownerName, required: true),
            _field(_district, l10n.district, required: true),
            _field(_price, l10n.ratePerAcre,
                number: true, required: true),
            _field(_phone, l10n.contactPhone,
                phone: true,
                required: true,
                validator: (v) =>
                    v!.length < 10 ? l10n.enterValidNumber : null),
            _field(_desc, l10n.descriptionOptional, maxLines: 2),

            // Availability toggle
            SwitchListTile(
              value: _available,
              onChanged: (v) => setState(() => _available = v),
              title: Text(l10n.availableNow),
              subtitle: Text(_available
                  ? l10n.visibleToAllFarmers
                  : l10n.hiddenFromSearch),
              contentPadding: EdgeInsets.zero,
              activeColor: Colors.green.shade700,
            ),

            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _submitting ? null : _submit,
                child: _submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : Text(_isEdit ? l10n.save : l10n.listMachine),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label,
      {bool required = false,
      bool number = false,
      bool phone = false,
      int maxLines = 1,
      String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(labelText: label),
        keyboardType: number
            ? TextInputType.number
            : phone
                ? TextInputType.phone
                : TextInputType.text,
        maxLines: maxLines,
        validator: validator ??
            (required
                ? (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null
                : null),
      ),
    );
  }
}
