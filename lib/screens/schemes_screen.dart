import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';

class _Scheme {
  final String Function(AppLocalizations) name;
  final String Function(AppLocalizations) desc;
  final String Function(AppLocalizations) benefit;
  final String Function(AppLocalizations) eligibility;
  final String? phone;
  final IconData icon;
  final MaterialColor color;

  const _Scheme({
    required this.name,
    required this.desc,
    required this.benefit,
    required this.eligibility,
    this.phone,
    required this.icon,
    required this.color,
  });
}

final _schemes = <_Scheme>[
  _Scheme(
    name: (l) => l.scheme1Name,
    desc: (l) => l.scheme1Desc,
    benefit: (l) => l.scheme1Benefit,
    eligibility: (l) => l.scheme1Eligibility,
    phone: '1800-180-1551',
    icon: Icons.agriculture,
    color: Colors.green,
  ),
  _Scheme(
    name: (l) => l.scheme2Name,
    desc: (l) => l.scheme2Desc,
    benefit: (l) => l.scheme2Benefit,
    eligibility: (l) => l.scheme2Eligibility,
    phone: '1800-180-1551',
    icon: Icons.account_balance,
    color: Colors.blue,
  ),
  _Scheme(
    name: (l) => l.scheme3Name,
    desc: (l) => l.scheme3Desc,
    benefit: (l) => l.scheme3Benefit,
    eligibility: (l) => l.scheme3Eligibility,
    phone: '0172-2970605',
    icon: Icons.groups,
    color: Colors.teal,
  ),
  _Scheme(
    name: (l) => l.scheme4Name,
    desc: (l) => l.scheme4Desc,
    benefit: (l) => l.scheme4Benefit,
    eligibility: (l) => l.scheme4Eligibility,
    phone: null,
    icon: Icons.eco,
    color: Colors.orange,
  ),
  _Scheme(
    name: (l) => l.scheme5Name,
    desc: (l) => l.scheme5Desc,
    benefit: (l) => l.scheme5Benefit,
    eligibility: (l) => l.scheme5Eligibility,
    phone: '1800-180-2117',
    icon: Icons.school,
    color: Colors.purple,
  ),
];

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({super.key});

  Future<void> _call(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.schemesTitle),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.shade200, width: 0.5),
            ),
            child: Row(children: [
              Icon(Icons.info_outline, color: Colors.green.shade700, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.schemesInfoBanner,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.green.shade800,
                    height: 1.4,
                  ),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // Scheme cards
          ..._schemes.map((s) => _SchemeCard(scheme: s, onCall: _call, l10n: l10n)),
        ],
      ),
    );
  }
}

class _SchemeCard extends StatefulWidget {
  final _Scheme scheme;
  final Future<void> Function(String) onCall;
  final AppLocalizations l10n;

  const _SchemeCard({
    required this.scheme,
    required this.onCall,
    required this.l10n,
  });

  @override
  State<_SchemeCard> createState() => _SchemeCardState();
}

class _SchemeCardState extends State<_SchemeCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.scheme;
    final l10n = widget.l10n;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: s.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(s.icon, color: s.color.shade700, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.name(l10n),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        s.benefit(l10n),
                        style: TextStyle(
                          fontSize: 12,
                          color: s.color.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.grey.shade500,
                ),
              ]),

              // Expanded content
              if (_expanded) ...[
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Text(
                  s.desc(l10n),
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  label: l10n.benefitLabel,
                  value: s.benefit(l10n),
                  color: s.color,
                ),
                const SizedBox(height: 6),
                _InfoRow(
                  label: l10n.eligibilityLabel,
                  value: s.eligibility(l10n),
                  color: s.color,
                ),
                if (s.phone != null) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => widget.onCall(s.phone!),
                      icon: const Icon(Icons.phone, size: 16),
                      label: Text(l10n.callHelpline),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: s.color.shade700,
                        side: BorderSide(color: s.color.shade300),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final MaterialColor color;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade600,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade800,
            ),
          ),
        ),
      ],
    );
  }
}
