import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../models/deal.dart';
import '../models/straw_listing.dart';
import '../models/user_rating_summary.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/change_log_sheet.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  final _districtCtrl = TextEditingController();
  double _minPrice = 0;
  double _maxPrice = 5000;
  double _minQty = 0;
  double _maxQty = 100;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _districtCtrl.dispose();
    super.dispose();
  }

  Future<void> _callFarmer(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _shareOnWhatsApp(StrawListing listing) async {
    final l10n = AppLocalizations.of(context)!;
    final message =
        'Straw listing from ParaliMitra\n'
        'Farmer: ${listing.farmerName}\n'
        'District: ${listing.district}\n'
        'Quantity: ${listing.quantityTonnes.toStringAsFixed(1)} tonnes\n'
        'Price: Rs ${listing.pricePerTonne.toStringAsFixed(0)} per tonne\n'
        'Contact: ${listing.phone}';

    final encoded = Uri.encodeComponent(message);
    final waUri = Uri.parse('https://wa.me/?text=$encoded');

    final ok = await launchUrl(waUri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.couldNotOpenWhatsApp)),
      );
    }
  }

  Future<void> _completeAndRate(StrawListing listing) async {
    try {
      final deal = await FirestoreService.instance.completeStrawDeal(listing);
      if (!mounted) return;
      await _openRatingSheet(
        deal: deal,
        counterpartLabel: listing.farmerName,
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    }
  }

  Future<void> _applyToStraw(StrawListing listing) async {
    final l10n = AppLocalizations.of(context)!;
    final qtyCtrl = TextEditingController(
      text: listing.quantityTonnes.toStringAsFixed(1),
    );

    final requestedQty = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.applyForStrawStock),
        content: TextField(
          controller: qtyCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.requiredTonnes),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final qty = double.tryParse(qtyCtrl.text.trim());
              Navigator.pop(ctx, qty);
            },
            child: Text(l10n.apply),
          ),
        ],
      ),
    );
    qtyCtrl.dispose();

    if (requestedQty == null || requestedQty <= 0) return;

    try {
      await FirestoreService.instance.applyToStrawListing(
        listing,
        requestedTonnes: requestedQty,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.applicationSubmittedToSeller)),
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

  List<StrawListing> _applyFilters(List<StrawListing> listings) {
    final district = _districtCtrl.text.trim().toLowerCase();
    return listings.where((l) {
      final districtMatch =
          district.isEmpty || l.district.toLowerCase().contains(district);
      final priceMatch =
          l.pricePerTonne >= _minPrice && l.pricePerTonne <= _maxPrice;
      final qtyMatch = l.quantityTonnes >= _minQty && l.quantityTonnes <= _maxQty;
      return districtMatch && priceMatch && qtyMatch;
    }).toList();
  }

  void _openFilterSheet() {
    final l10n = AppLocalizations.of(context)!;
    double minPrice = _minPrice;
    double maxPrice = _maxPrice;
    double minQty = _minQty;
    double maxQty = _maxQty;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.filterListings, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 18),
              Text(
                l10n.pricePerTonneRange(
                  minPrice.toInt().toString(),
                  maxPrice.toInt().toString(),
                ),
              ),
              RangeSlider(
                values: RangeValues(minPrice, maxPrice),
                min: 0,
                max: 10000,
                divisions: 100,
                labels: RangeLabels('Rs ${minPrice.toInt()}', 'Rs ${maxPrice.toInt()}'),
                onChanged: (v) => setSheetState(() {
                  minPrice = v.start;
                  maxPrice = v.end;
                }),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.quantityTonnesRange(
                  minQty.toStringAsFixed(0),
                  maxQty.toStringAsFixed(0),
                ),
              ),
              RangeSlider(
                values: RangeValues(minQty, maxQty),
                min: 0,
                max: 150,
                divisions: 150,
                labels: RangeLabels(minQty.toStringAsFixed(0), maxQty.toStringAsFixed(0)),
                onChanged: (v) => setSheetState(() {
                  minQty = v.start;
                  maxQty = v.end;
                }),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _minPrice = 0;
                        _maxPrice = 5000;
                        _minQty = 0;
                        _maxQty = 100;
                      });
                      Navigator.pop(context);
                    },
                    child: Text(l10n.reset),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        _minPrice = minPrice;
                        _maxPrice = maxPrice;
                        _minQty = minQty;
                        _maxQty = maxQty;
                      });
                      Navigator.pop(context);
                    },
                    child: Text(l10n.apply),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _renew(StrawListing listing) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirestoreService.instance.renewStrawListing(listing);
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

  Future<void> _delete(StrawListing listing) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.deleteListingTitle),
        content: Text(l10n.deleteListingMessage),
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
      await FirestoreService.instance.deleteStrawListing(listing);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.listingDeleted)),
        );
      }
    }
  }

  void _showAddSheet([StrawListing? existing]) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _StrawFormSheet(
        existing: existing,
        onSubmit: (listing) async {
          if (existing == null) {
            await FirestoreService.instance.createStrawListing(listing);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(l10n.listingPosted),
                backgroundColor: Colors.green,
              ));
            }
          } else {
            await FirestoreService.instance
                .updateStrawListing(listing, existing);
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
        title: Text(l10n.strawMarketplaceTitle),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabs,
          tabs: [
            Tab(text: l10n.allListingsTab),
            Tab(text: l10n.myListingsTab),
          ],
          indicatorColor: Colors.green.shade700,
          labelColor: Colors.green.shade700,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSheet(),
        icon: const Icon(Icons.add),
        label: Text(l10n.sellStraw),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          // ── All listings ──
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _districtCtrl,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          isDense: true,
                          prefixIcon: const Icon(Icons.search),
                          hintText: l10n.searchDistrict,
                          suffixIcon: _districtCtrl.text.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    _districtCtrl.clear();
                                    setState(() {});
                                  },
                                  icon: const Icon(Icons.close),
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: _openFilterSheet,
                      icon: const Icon(Icons.tune),
                      label: Text(l10n.filter),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (_districtCtrl.text.trim().isNotEmpty)
                      Chip(
                        label: Text(
                          l10n.districtFilterChip(_districtCtrl.text.trim()),
                        ),
                        onDeleted: () {
                          _districtCtrl.clear();
                          setState(() {});
                        },
                      ),
                    Chip(
                      label: Text(
                        l10n.priceFilterChip(
                          _minPrice.toInt().toString(),
                          _maxPrice.toInt().toString(),
                        ),
                      ),
                    ),
                    Chip(
                      label: Text(
                        l10n.qtyFilterChip(
                          _minQty.toInt().toString(),
                          _maxQty.toInt().toString(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: StreamBuilder<List<StrawListing>>(
                  stream: FirestoreService.instance.strawListingsStream(),
                  builder: (_, snap) {
                    if (snap.hasError) {
                      return _StreamError(message: snap.error.toString());
                    }
                    final filtered = _applyFilters(snap.data ?? []);
                    return _ListingList(
                      listings: filtered,
                      loading: snap.connectionState == ConnectionState.waiting,
                      currentUid: AuthService.instance.uid,
                      onCall: _callFarmer,
                      onApply: _applyToStraw,
                      onCompleteDeal: _completeAndRate,
                      onShare: _shareOnWhatsApp,
                      onEdit: (l) => _showAddSheet(l),
                      onDelete: _delete,
                      onRenew: _renew,
                      onEmptyAdd: () => _showAddSheet(),
                      emptyMessage: l10n.noListingsMatchFilters,
                    );
                  },
                ),
              ),
            ],
          ),

          // ── My listings ──
          StreamBuilder<List<StrawListing>>(
            stream: FirestoreService.instance.myStrawListingsStream(),
            builder: (_, snap) {
              if (snap.hasError) {
                return _StreamError(message: snap.error.toString());
              }
              return _ListingList(
                listings: snap.data ?? [],
                loading: snap.connectionState == ConnectionState.waiting,
                currentUid: AuthService.instance.uid,
                onCall: _callFarmer,
                onApply: _applyToStraw,
                onCompleteDeal: _completeAndRate,
                onShare: _shareOnWhatsApp,
                onEdit: (l) => _showAddSheet(l),
                onDelete: _delete,
                onRenew: _renew,
                onEmptyAdd: () => _showAddSheet(),
                emptyMessage: l10n.myStrawEmpty,
              );
            },
          ),
        ],
      ),
    );
  }
}

// ── List view ─────────────────────────────────
class _ListingList extends StatelessWidget {
  final List<StrawListing> listings;
  final bool loading;
  final String? currentUid;
  final Future<void> Function(String) onCall;
  final Future<void> Function(StrawListing) onApply;
  final Future<void> Function(StrawListing) onCompleteDeal;
  final Future<void> Function(StrawListing) onShare;
  final void Function(StrawListing) onEdit;
  final Future<void> Function(StrawListing) onDelete;
  final Future<void> Function(StrawListing) onRenew;
  final VoidCallback onEmptyAdd;
  final String? emptyMessage;

  const _ListingList({
    required this.listings,
    required this.loading,
    required this.currentUid,
    required this.onCall,
    required this.onApply,
    required this.onCompleteDeal,
    required this.onShare,
    required this.onEdit,
    required this.onDelete,
    required this.onRenew,
    required this.onEmptyAdd,
    this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (loading) return const Center(child: CircularProgressIndicator());

    if (listings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.grass, size: 72, color: Colors.green.shade100),
            const SizedBox(height: 16),
            Text(emptyMessage ?? l10n.noListingsYet,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.beFirstSellStraw,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onEmptyAdd,
              icon: const Icon(Icons.add),
              label: Text(l10n.listMyStraw),
            ),
          ]),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
      itemCount: listings.length,
      itemBuilder: (_, i) {
        final l = listings[i];
        final isOwner = currentUid != null && l.userId == currentUid;
        return _StrawCard(
          listing: l,
          isOwner: isOwner,
          onApply: () => onApply(l),
          onCompleteDeal: () => onCompleteDeal(l),
          onCall: () => onCall(l.phone),
          onShare: () => onShare(l),
          onEdit: () => onEdit(l),
          onDelete: () => onDelete(l),
          onRenew: () => onRenew(l),
          onHistory: () => ChangeLogSheet.show(
            context,
            logsStream: FirestoreService.instance.strawLogsStream(l.id),
            title: l.farmerName,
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

// ── Straw card ────────────────────────────────
class _StrawCard extends StatelessWidget {
  final StrawListing listing;
  final bool isOwner;
  final VoidCallback onApply;
  final VoidCallback onCompleteDeal;
  final VoidCallback onCall;
  final VoidCallback onShare;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRenew;
  final VoidCallback onHistory;

  const _StrawCard({
    required this.listing,
    required this.isOwner,
    required this.onApply,
    required this.onCompleteDeal,
    required this.onCall,
    required this.onShare,
    required this.onEdit,
    required this.onDelete,
    required this.onRenew,
    required this.onHistory,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          Row(children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.green.shade100,
              child: Text(
                listing.farmerName.isNotEmpty
                    ? listing.farmerName[0].toUpperCase()
                    : 'F',
                style: TextStyle(
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text(listing.farmerName,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(width: 6),
                      _RatingBadge(userId: listing.userId),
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
                    Text(listing.district,
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 13)),
                  ]),
            ),
            // Price
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('₹${listing.pricePerTonne.toInt()}/t',
                  style: TextStyle(
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 16)),
              Text(l10n.tonnesValue(listing.quantityTonnes.toInt().toString()),
                  style: TextStyle(
                      color: Colors.grey.shade600, fontSize: 12)),
            ]),
          ]),

          // Expiry status (owner only)
          if (isOwner) ...[
            const SizedBox(height: 8),
            if (listing.isExpired)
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
            else if (listing.daysUntilExpiry <= 7)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.amber.shade200, width: 0.5),
                ),
                child: Text(
                  AppLocalizations.of(context)!.expiresInDays(listing.daysUntilExpiry.toString()),
                  style: TextStyle(
                    color: Colors.amber.shade800,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],

          // Total value chip
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
              border:
                  Border.all(color: Colors.green.shade200, width: 0.5),
            ),
            child: Text(
              l10n.totalValueLabel(listing.totalValue.toInt().toString()),
              style: TextStyle(
                  color: Colors.green.shade800,
                  fontSize: 13,
                  fontWeight: FontWeight.w500),
            ),
          ),

          if (listing.notes != null && listing.notes!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(listing.notes!,
                style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    height: 1.4)),
          ],

          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 10),

          // Action row
          Row(children: [
            // Call button
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onCall,
                icon: const Icon(Icons.phone, size: 16),
                label: Text(listing.phone),
                style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.green.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 8)),
              ),
            ),
            const SizedBox(width: 8),

            // History
            IconButton(
              onPressed: onHistory,
              icon: const Icon(Icons.history, size: 20),
              tooltip: l10n.changeHistory,
              color: Colors.grey.shade600,
            ),

            IconButton(
              onPressed: onShare,
              icon: const Icon(Icons.share, size: 20),
              tooltip: l10n.shareOnWhatsApp,
              color: Colors.green.shade700,
            ),

            if (!isOwner)
              IconButton(
                onPressed: onApply,
                icon: const Icon(Icons.assignment_turned_in_outlined, size: 20),
                tooltip: l10n.applyForThisStock,
                color: Colors.blueGrey.shade700,
              ),

            if (!isOwner)
              IconButton(
                onPressed: onCompleteDeal,
                icon: const Icon(Icons.verified_outlined, size: 20),
                tooltip: l10n.markDealDoneAndRate,
                color: Colors.amber.shade700,
              ),

            // Owner controls
            if (isOwner) ...[
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 20),
                tooltip: l10n.edit,
                color: Colors.blue.shade600,
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline, size: 20),
                tooltip: l10n.delete,
                color: Colors.red.shade600,
              ),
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
    return StreamBuilder<UserRatingSummary>(
      stream: FirestoreService.instance.userRatingSummaryStream(userId),
      builder: (_, snap) {
        final s = snap.data;
        if (s == null || s.count == 0) {
          final l10n = AppLocalizations.of(context)!;
          return Text(
            l10n.newLabel,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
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

// ── Straw form bottom sheet ───────────────────
class _StrawFormSheet extends StatefulWidget {
  final StrawListing? existing;
  final Future<void> Function(StrawListing) onSubmit;

  const _StrawFormSheet({this.existing, required this.onSubmit});

  @override
  State<_StrawFormSheet> createState() => _StrawFormSheetState();
}

class _StrawFormSheetState extends State<_StrawFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _district;
  late final TextEditingController _qty;
  late final TextEditingController _price;
  late final TextEditingController _phone;
  late final TextEditingController _notes;
  bool _submitting = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.farmerName ?? '');
    _district = TextEditingController(text: e?.district ?? '');
    _qty = TextEditingController(
        text: e?.quantityTonnes.toStringAsFixed(1) ?? '');
    _price = TextEditingController(
        text: e?.pricePerTonne.toStringAsFixed(0) ?? '');
    _phone = TextEditingController(text: e?.phone ?? '');
    _notes = TextEditingController(text: e?.notes ?? '');
  }

  @override
  void dispose() {
    for (final c in [_name, _district, _qty, _price, _phone, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final uid = AuthService.instance.uid ?? '';
    final phone = AuthService.instance.currentUser?.phoneNumber ?? '';

    final listing = StrawListing(
      id: widget.existing?.id ?? '',
      userId: uid,
      userPhone: phone,
      farmerName: _name.text.trim(),
      district: _district.text.trim(),
      quantityTonnes: double.parse(_qty.text),
      pricePerTonne: double.parse(_price.text),
      phone: _phone.text.trim(),
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      createdAt: widget.existing?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      expiresAt: widget.existing?.expiresAt ??
          DateTime.now().add(const Duration(days: 60)),
    );

    try {
      await widget.onSubmit(listing);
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
                  Text(
                    _isEdit ? l10n.editListing : l10n.listYourStraw,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close)),
                ]),
            const SizedBox(height: 16),
            _field(_name, l10n.yourName, required: true),
            _field(_district, l10n.districtExample, required: true),
            Row(children: [
              Expanded(
                  child: _field(_qty, l10n.qtyTonnesShort,
                      number: true, required: true)),
              const SizedBox(width: 12),
              Expanded(
                  child: _field(_price, l10n.pricePerTonneShort,
                      number: true, required: true)),
            ]),
            _field(_phone, l10n.contactPhone,
                phone: true,
                required: true,
                validator: (v) =>
                    v!.length < 10 ? l10n.enterValidPhoneNumber : null),
            _field(_notes, l10n.notesOptional, maxLines: 2),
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
                    : Text(_isEdit ? l10n.save : l10n.postListing),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label, {
    bool required = false,
    bool number = false,
    bool phone = false,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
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
