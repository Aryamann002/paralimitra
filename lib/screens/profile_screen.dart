import 'package:flutter/material.dart';
import '../models/deal_request.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../l10n/app_localizations.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;
  final String localeCode;
  final ValueChanged<String> onLocaleChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
    required this.localeCode,
    required this.onLocaleChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  bool _editingName = false;
  bool _saving = false;
  String _myRequestFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final user = await AuthService.instance.fetchCurrentUser();
    if (user?.displayName != null && mounted) {
      setState(() => _nameCtrl.text = user!.displayName!);
    }
  }

  Future<void> _saveName() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    await AuthService.instance.updateDisplayName(_nameCtrl.text.trim());
    setState(() {
      _saving = false;
      _editingName = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.nameUpdated)));
    }
  }

  Future<void> _signOut() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.signOutConfirmTitle),
        content: Text(l10n.signOutConfirmMessage),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.signOut)),
        ],
      ),
    );
    if (confirm == true) await AuthService.instance.signOut();
  }

  Future<void> _acceptRequest(DealRequest request) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirestoreService.instance.acceptDealRequest(request);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.requestAccepted)),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _rejectRequest(DealRequest request) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirestoreService.instance.rejectDealRequest(request);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.requestRejected)),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _cancelRequest(DealRequest request) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirestoreService.instance.cancelDealRequest(request);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.requestCancelled)),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = AuthService.instance.currentUser;
    final phone = user?.phoneNumber ?? '—';

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.myProfile),
        centerTitle: false,
        actions: [
          TextButton.icon(
            onPressed: _signOut,
            icon: Icon(Icons.logout, color: Colors.red.shade600, size: 18),
            label: Text(l10n.signOut,
                style: TextStyle(color: Colors.red.shade600)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Avatar
          Center(
            child: Column(children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: Colors.green.shade100,
                child: Text(
                  _nameCtrl.text.isNotEmpty
                      ? _nameCtrl.text[0].toUpperCase()
                      : phone.isNotEmpty
                          ? phone[phone.length > 3
                              ? phone.length - 3
                              : 0]
                          : 'K',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade800),
                ),
              ),
              const SizedBox(height: 10),
              Text(phone,
                  style: TextStyle(
                      color: Colors.grey.shade600, fontSize: 14)),
            ]),
          ),

          const SizedBox(height: 28),

          // Display name
          _SectionHeader(title: l10n.displayName),
          Card(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(children: [
                Expanded(
                  child: _editingName
                      ? TextField(
                          controller: _nameCtrl,
                          autofocus: true,
                          decoration: const InputDecoration(
                            hintText: 'e.g. Gurpreet Singh',
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        )
                      : Text(
                          _nameCtrl.text.isEmpty
                              ? l10n.addYourName
                              : _nameCtrl.text,
                          style: TextStyle(
                            fontSize: 15,
                            color: _nameCtrl.text.isEmpty
                                ? Colors.grey.shade400
                                : null,
                          ),
                        ),
                ),
                if (_editingName) ...[
                  TextButton(
                      onPressed: () =>
                          setState(() => _editingName = false),
                      child: const Text('Cancel')),
                  _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : TextButton(
                          onPressed: _saveName,
                          child: Text(l10n.save,
                              style: TextStyle(
                                  color: Colors.green.shade700))),
                ] else
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    onPressed: () =>
                        setState(() => _editingName = true),
                    color: Colors.grey.shade500,
                  ),
              ]),
            ),
          ),

          const SizedBox(height: 24),

          _SectionHeader(title: l10n.appearance),
          Card(
            child: SwitchListTile(
              value: widget.isDarkMode,
              onChanged: widget.onDarkModeChanged,
              title: Text(l10n.darkMode),
              subtitle: Text(l10n.darkModeSubtitle),
              secondary: Icon(
                widget.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(Icons.translate),
              title: Text(l10n.language),
              subtitle: Text(l10n.languageSubtitle),
              trailing: DropdownButton<String>(
                value: widget.localeCode,
                onChanged: (value) {
                  if (value != null) widget.onLocaleChanged(value);
                },
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'hi', child: Text('Hindi')),
                  DropdownMenuItem(value: 'pa', child: Text('Punjabi')),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // My straw listings summary
          _SectionHeader(title: l10n.myStrawListings),
          StreamBuilder(
            stream: FirestoreService.instance.myStrawListingsStream(),
            builder: (ctx, snap) {
              if (snap.hasError) {
                return _EmptyCard(
                  label: 'Database error: ${snap.error}',
                  isError: true,
                );
              }
              final listings = snap.data ?? [];
              if (listings.isEmpty) {
                return _EmptyCard(label: l10n.noStrawListingsYet);
              }
              return Column(
                children: listings
                    .map((l) => _SummaryTile(
                          title: l.farmerName,
                          subtitle:
                              '${l.district} · ${l.quantityTonnes.toInt()} t · ₹${l.pricePerTonne.toInt()}/t',
                          trailing: '₹${l.totalValue.toInt()}',
                        ))
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 24),

          _SectionHeader(title: l10n.incomingRequests),
          StreamBuilder<List<DealRequest>>(
            stream: FirestoreService.instance.incomingDealRequestsStream(),
            builder: (ctx, snap) {
              if (snap.hasError) {
                return _EmptyCard(
                  label: 'Database error: ${snap.error}',
                  isError: true,
                );
              }
              final requests = snap.data ?? [];
              if (requests.isEmpty) {
                return _EmptyCard(
                  label: l10n.noIncomingRequestsYet,
                );
              }

              return Column(
                children: requests
                    .map((r) => _DealRequestTile(
                          request: r,
                          onAccept: () {
                            _acceptRequest(r);
                          },
                          onReject: () {
                            _rejectRequest(r);
                          },
                        ))
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 24),

          _SectionHeader(title: l10n.myApplications),
          Wrap(
            spacing: 8,
            children: [
              _StatusFilterChip(
                label: l10n.filterAll,
                selected: _myRequestFilter == 'all',
                onTap: () => setState(() => _myRequestFilter = 'all'),
              ),
              _StatusFilterChip(
                label: l10n.statusPending,
                selected: _myRequestFilter == 'pending',
                onTap: () => setState(() => _myRequestFilter = 'pending'),
              ),
              _StatusFilterChip(
                label: l10n.statusAccepted,
                selected: _myRequestFilter == 'accepted',
                onTap: () => setState(() => _myRequestFilter = 'accepted'),
              ),
              _StatusFilterChip(
                label: l10n.statusRejected,
                selected: _myRequestFilter == 'rejected',
                onTap: () => setState(() => _myRequestFilter = 'rejected'),
              ),
              _StatusFilterChip(
                label: l10n.statusCancelled,
                selected: _myRequestFilter == 'cancelled',
                onTap: () => setState(() => _myRequestFilter = 'cancelled'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          StreamBuilder<List<DealRequest>>(
            stream: FirestoreService.instance.myDealRequestsStream(),
            builder: (ctx, snap) {
              if (snap.hasError) {
                return _EmptyCard(
                  label: 'Database error: ${snap.error}',
                  isError: true,
                );
              }
              final allRequests = snap.data ?? [];
              final requests = _myRequestFilter == 'all'
                  ? allRequests
                  : allRequests
                      .where((r) => r.status == _myRequestFilter)
                      .toList();
              if (requests.isEmpty) {
                return _EmptyCard(
                  label: _myRequestFilter == 'all'
                      ? l10n.noApplicationsYet
                      : l10n.noRequestsForStatus(_statusLabel(l10n, _myRequestFilter)),
                );
              }

              return Column(
                children: requests
                    .map(
                      (r) => _MyDealRequestTile(
                        request: r,
                        onCancel: r.status == 'pending'
                            ? () {
                                _cancelRequest(r);
                              }
                            : null,
                      ),
                    )
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 24),

          // My machine rentals summary
          _SectionHeader(title: l10n.myMachineListings),
          StreamBuilder(
            stream: FirestoreService.instance.myMachineRentalsStream(),
            builder: (ctx, snap) {
              if (snap.hasError) {
                return _EmptyCard(
                  label: 'Database error: ${snap.error}',
                  isError: true,
                );
              }
              final rentals = snap.data ?? [];
              if (rentals.isEmpty) {
                return _EmptyCard(label: l10n.noMachineListingsYet);
              }
              return Column(
                children: rentals
                    .map((r) => _SummaryTile(
                          title: r.machineType,
                          subtitle:
                              '${r.district} · ₹${r.pricePerAcre.toInt()}/acre',
                          trailing: r.isAvailable
                              ? l10n.available
                              : l10n.unavailable,
                          trailingColor: r.isAvailable
                              ? Colors.green.shade600
                              : Colors.grey.shade500,
                        ))
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  String _statusLabel(AppLocalizations l10n, String status) {
    switch (status) {
      case 'pending':
        return l10n.statusPending;
      case 'accepted':
        return l10n.statusAccepted;
      case 'rejected':
        return l10n.statusRejected;
      case 'cancelled':
        return l10n.statusCancelled;
      default:
        return status;
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title,
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              letterSpacing: 0.4)),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailing;
  final Color? trailingColor;

  const _SummaryTile({
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.trailingColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.w500, fontSize: 14)),
        subtitle: Text(subtitle,
            style: TextStyle(
                color: Colors.grey.shade600, fontSize: 12)),
        trailing: Text(trailing,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: trailingColor ?? Colors.green.shade700)),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final String label;
  final bool isError;

  const _EmptyCard({required this.label, this.isError = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 0.5),
      ),
      child: Text(label,
          style: TextStyle(
            color: isError ? Colors.red.shade700 : Colors.grey.shade500,
            fontSize: 13,
          )),
    );
  }
}

class _DealRequestTile extends StatelessWidget {
  final DealRequest request;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _DealRequestTile({
    required this.request,
    required this.onAccept,
    required this.onReject,
  });

  Color _statusColor() {
    switch (request.status) {
      case 'accepted':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String _subtitle(AppLocalizations l10n) {
    if (request.listingType == 'straw') {
      final qty = request.requestedTonnes?.toStringAsFixed(1) ?? '--';
      final price = request.pricePerTonne?.toStringAsFixed(0) ?? '--';
      return l10n.strawRequestSummary(qty, price);
    }
    final type = request.machineType ?? l10n.machineFallbackName;
    final rate = request.pricePerAcre?.toStringAsFixed(0) ?? '--';
    return l10n.machineRequestSummary(type, rate);
  }

  String _statusLabel(AppLocalizations l10n) {
    switch (request.status) {
      case 'accepted':
        return l10n.statusAccepted;
      case 'rejected':
        return l10n.statusRejected;
      case 'cancelled':
        return l10n.statusCancelled;
      default:
        return l10n.statusPending;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.buyerLabel(request.buyerPhone),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  _statusLabel(l10n),
                  style: TextStyle(
                    color: _statusColor(),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(_subtitle(l10n), style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 8),
            if (request.status == 'pending')
              Row(
                children: [
                  OutlinedButton(
                    onPressed: onReject,
                    child: Text(l10n.reject),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: onAccept,
                    child: Text(l10n.accept),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _StatusFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _MyDealRequestTile extends StatelessWidget {
  final DealRequest request;
  final VoidCallback? onCancel;

  const _MyDealRequestTile({required this.request, this.onCancel});

  Color _statusColor() {
    switch (request.status) {
      case 'accepted':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'cancelled':
        return Colors.grey;
      default:
        return Colors.orange;
    }
  }

  String _title(AppLocalizations l10n) {
    if (request.listingType == 'straw') {
      final qty = request.requestedTonnes?.toStringAsFixed(1) ?? '--';
      return l10n.strawRequestTitle(qty);
    }
    return l10n.machineRequestTitle(request.machineType ?? l10n.machineFallbackName);
  }

  String _statusLabel(AppLocalizations l10n) {
    switch (request.status) {
      case 'accepted':
        return l10n.statusAccepted;
      case 'rejected':
        return l10n.statusRejected;
      case 'cancelled':
        return l10n.statusCancelled;
      default:
        return l10n.statusPending;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(_title(l10n), style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(l10n.sellerLabel(request.sellerPhone)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _statusLabel(l10n),
              style: TextStyle(
                color: _statusColor(),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (onCancel != null) ...[
              const SizedBox(width: 8),
              TextButton(onPressed: onCancel, child: Text(l10n.cancel)),
            ],
          ],
        ),
      ),
    );
  }
}

