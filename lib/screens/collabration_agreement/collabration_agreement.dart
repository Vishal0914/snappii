import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CollaborationAgreementPage extends StatelessWidget {
  const CollaborationAgreementPage({super.key});

  void _showOtpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const OtpBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ── App bar mimicking the Gucci header ──
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black87),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black87, width: 1.5),
              ),
              child: const Center(
                child: Text(
                  'G',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Gucci',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // ── Scrollable agreement content ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Purple header card
                  _HeaderCard(),
                  const SizedBox(height: 14),

                  // Agreement ID + Date
                  _AgreementMetaRow(),
                  const SizedBox(height: 14),

                  // Parties
                  _SectionCard(
                    title: 'PARTIES TO THE AGREEMENT',
                    child: _PartiesSection(),
                  ),
                  const SizedBox(height: 10),

                  // Campaign Details
                  _SectionCard(
                    title: 'CAMPAIGN DETAILS',
                    child: _BulletRow(label: 'Campaign Name:', value: 'New Shoes Collection'),
                  ),
                  const SizedBox(height: 10),

                  // Scope of Work
                  _SectionCard(
                    title: 'SCOPE OF WORK & DELIVERABLES',
                    child: _ScopeSection(),
                  ),
                  const SizedBox(height: 10),

                  // Content Requirements
                  _SectionCard(
                    title: 'CONTENT REQUIREMENTS',
                    child: _ContentRequirements(),
                  ),
                  const SizedBox(height: 10),

                  // Compensation
                  _SectionCard(
                    title: 'COMPENSATION & PAYMENT TERMS',
                    child: _CompensationSection(),
                  ),
                  const SizedBox(height: 10),

                  // Content Ownership
                  _SectionCard(
                    title: 'CONTENT OWNERSHIP & USAGE',
                    child: _ContentOwnership(),
                  ),
                  const SizedBox(height: 10),

                  // Breach
                  _SectionCard(
                    title: 'BREACH & TERMINATION',
                    child: _BreachSection(),
                  ),
                  const SizedBox(height: 10),

                  // Dispute
                  _SectionCard(
                    title: 'DISPUTE RESOLUTION',
                    child: _DisputeSection(),
                  ),
                  const SizedBox(height: 10),

                  // Legal
                  _SectionCard(
                    title: 'LEGAL VALIDITY & CONSENT',
                    child: _LegalSection(),
                  ),
                  const SizedBox(height: 10),

                  // Acceptance
                  _SectionCard(
                    title: 'ACCEPTANCE & CONFIRMATION',
                    child: _AcceptanceSection(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // ── Fixed bottom action buttons ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            child: Row(
              children: [
                // Decline
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    child: const Text(
                      'Decline',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Accept Agreement
                Expanded(
                  flex: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFB07EF0), Color(0xFF7C3AED)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () => _showOtpSheet(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      icon: const Icon(Icons.verified_outlined, size: 18, color: Colors.white),
                      label: const Text(
                        'Accept Agreement',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PURPLE HEADER CARD
// ─────────────────────────────────────────────
class _HeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFAB7EF5), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Icon(Icons.description_outlined, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Collaboration Agreement',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Please review all terms and conditions carefully before accepting',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AGREEMENT META ROW
// ─────────────────────────────────────────────
class _AgreementMetaRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Agreement ID :', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    SizedBox(height: 4),
                    Text('AF556AF2',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
            const VerticalDivider(width: 1, color: Color(0xFFE5E7EB)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Effective Date :', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    SizedBox(height: 4),
                    Text('October 28, 2025',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SECTION CARD WRAPPER
// ─────────────────────────────────────────────
class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          Padding(padding: const EdgeInsets.all(14), child: child),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE BULLET ROW
// ─────────────────────────────────────────────
class _BulletRow extends StatelessWidget {
  final String label;
  final String value;
  const _BulletRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: Colors.black87),
              children: [
                TextSpan(
                    text: '$label  ',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SECTION CONTENTS
// ─────────────────────────────────────────────
class _PartiesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'This Collaboration Agreement ("Agreement") is entered into between the following parties:',
          style: TextStyle(fontSize: 12.5, color: Colors.black87),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(3),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Creator Details',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500)),
                        SizedBox(height: 8),
                        Text('Full Name:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        Text('Ritika', style: TextStyle(fontSize: 12.5)),
                        SizedBox(height: 6),
                        Text('Instagram Handle:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        Text('@Ritika33', style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ),
                const VerticalDivider(width: 1, color: Color(0xFFE5E7EB)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Brand / Agency Details',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500)),
                        SizedBox(height: 8),
                        Text('Brand Name:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        Text('Gucci', style: TextStyle(fontSize: 12.5)),
                        SizedBox(height: 6),
                        Text('Registered Address:',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        Text('Hill Road, Mumbai, Maharashtra – 400051',
                            style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScopeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'The Creator agrees to produce and publish content as per the following:',
          style: TextStyle(fontSize: 12.5, color: Colors.black87),
        ),
        const SizedBox(height: 10),
        const Text('Deliverables:',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        const SizedBox(height: 6),
        _b('1 Instagram Reel'),
        _b('1 Story'),
      ],
    );
  }

  Widget _b(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(children: [
      const Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      Text(t, style: const TextStyle(fontSize: 13)),
    ]),
  );
}

class _ContentRequirements extends StatelessWidget {
  static const _items = [
    'Content must be visually appealing with proper lighting and clear audio',
    'Brand must be tagged in both caption and post (collab post if mutually agreed)',
    'Creator should actively engage with audience comments for at least 24 hours',
    'Draft content must be shared with the brand prior to posting for approval',
    'Content once published should not be deleted, hidden, or archived',
    'Artificial engagement (fake likes, comments, followers, or views) is strictly prohibited',
    'Only licensed or original music, visuals, and assets should be used',
  ];
  static const _reviewItems = [
    'Brand will review submitted draft within 24–48 hours',
    'Posting time will be mutually decided in advance',
    'Feedback timeline post submission will follow agreed communication (chat/email)',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ..._items.map(_b),
        const SizedBox(height: 8),
        const Text('Review & Approval:',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        const SizedBox(height: 6),
        ..._reviewItems.map(_b),
      ],
    );
  }

  Widget _b(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
      Expanded(child: Text(t, style: const TextStyle(fontSize: 12.5))),
    ]),
  );
}

class _CompensationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Total Payment: ₹[15000]',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 10),
        _heading('Payment Terms:'),
        _b('Full payment will be secured at the time of agreement confirmation'),
        _b('Payment will be released after successful completion of all deliverables'),
        const SizedBox(height: 8),
        _heading('Payment Protection:'),
        _b('Payment may be withheld if deliverables are not completed as agreed'),
        _b('Partial payments may be considered for partial work (if applicable)'),
        _b('In case of major non-compliance, payment may be cancelled'),
        const SizedBox(height: 8),
        _heading('Refund Conditions:'),
        _b('Creator fails to deliver within agreed timeline'),
        _b('Creator becomes unresponsive for more than 72 hours despite follow-ups'),
        _b('Creator withdraws before executing deliverables'),
        _b('Creator violates platform or brand guidelines'),
      ],
    );
  }

  Widget _heading(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(t, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
  );

  Widget _b(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
      Expanded(child: Text(t, style: const TextStyle(fontSize: 12.5))),
    ]),
  );
}

class _ContentOwnership extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _b('Creator retains full ownership of the original content'),
        _b('Content will be published on the creator\'s own profile'),
        const SizedBox(height: 8),
        const Text('Usage Rights:',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        const SizedBox(height: 6),
        _ind('- Brand may request a collaboration post (subject to creator approval)'),
        _ind('- Brand does not have rights to reuse, edit, promote, or repurpose content without prior written consent'),
        _ind('- Any additional usage beyond the agreed scope will require separate approval'),
      ],
    );
  }

  Widget _b(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      Expanded(child: Text(t, style: const TextStyle(fontSize: 12.5))),
    ]),
  );

  Widget _ind(String t) => Padding(
    padding: const EdgeInsets.only(left: 8, bottom: 5),
    child: Text(t, style: const TextStyle(fontSize: 12.5)),
  );
}

class _BreachSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Expanded(
              child: Text('This Agreement shall be considered breached if:',
                  style: TextStyle(fontSize: 12.5))),
        ]),
        const SizedBox(height: 6),
        _ind('- Creator does not publish content within the agreed timeline'),
        _ind('- Brand fails to provide required inputs, approvals, or communication'),
        _ind('- Content significantly deviates from agreed guidelines'),
      ],
    );
  }

  Widget _ind(String t) => Padding(
    padding: const EdgeInsets.only(left: 16, bottom: 4),
    child: Text(t, style: const TextStyle(fontSize: 12.5)),
  );
}

class _DisputeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _b('Parties will first attempt to resolve issues through mutual discussion'),
        _b('If unresolved, the matter may proceed to arbitration under Lucknow jurisdiction'),
      ],
    );
  }

  Widget _b(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      Expanded(child: Text(t, style: const TextStyle(fontSize: 12.5))),
    ]),
  );
}

class _LegalSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Expanded(
              child: Text(
                  'This Agreement is legally valid under the Information Technology Act, 2000',
                  style: TextStyle(fontSize: 12.5))),
        ]),
        const SizedBox(height: 6),
        _ind('- Digital acceptance via OTP, email, or platform confirmation is considered valid consent'),
        _ind('- A secure digital record of this Agreement will be maintained'),
      ],
    );
  }

  Widget _ind(String t) => Padding(
    padding: const EdgeInsets.only(left: 16, bottom: 4),
    child: Text(t, style: const TextStyle(fontSize: 12.5)),
  );
}

class _AcceptanceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _row('Brand Acceptance:', '______'),
        const SizedBox(height: 6),
        _row('Creator Acceptance:', '______'),
      ],
    );
  }

  Widget _row(String label, String value) => Row(children: [
    Text(label, style: const TextStyle(fontSize: 13)),
    const SizedBox(width: 8),
    Text(value, style: const TextStyle(fontSize: 13, color: Colors.grey)),
  ]);
}

// ─────────────────────────────────────────────
// OTP BOTTOM SHEET  (opens on Accept Agreement)
// ─────────────────────────────────────────────
class OtpBottomSheet extends StatefulWidget {
  const OtpBottomSheet({super.key});

  @override
  State<OtpBottomSheet> createState() => _OtpBottomSheetState();
}

class _OtpBottomSheetState extends State<OtpBottomSheet> {
  final List<TextEditingController> _ctrls =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());

  int _seconds = 59;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // auto-focus first box
    WidgetsBinding.instance.addPostFrameCallback((_) => _nodes[0].requestFocus());
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_seconds == 0) {
        t.cancel();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _ctrls) c.dispose();
    for (final n in _nodes) n.dispose();
    super.dispose();
  }

  void _onChange(String val, int i) {
    if (val.length == 1 && i < 5) _nodes[i + 1].requestFocus();
    if (val.isEmpty && i > 0) _nodes[i - 1].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // drag handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          const Text(
            'OTP Authentication',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter OTP sent +919876543211',
            style: TextStyle(fontSize: 13.5, color: Colors.grey),
          ),
          const SizedBox(height: 28),

          // OTP boxes
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (i) {
              return SizedBox(
                width: 46,
                height: 52,
                child: TextField(
                  controller: _ctrls[i],
                  focusNode: _nodes[i],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3),
                      borderSide: const BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3),
                      borderSide: const BorderSide(color: Color(0xFF7C3AED), width: 2),
                    ),
                  ),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  onChanged: (v) => _onChange(v, i),
                ),
              );
            }),
          ),
          const SizedBox(height: 22),

          // Resend timer
          Text(
            _seconds > 0 ? 'Resend OTP in ${_seconds}s' : 'Resend OTP',
            style: TextStyle(
              fontSize: 13,
              color: _seconds > 0 ? Colors.grey : const Color(0xFF7C3AED),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 26),

          // Verify button
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFB07EF0), Color(0xFF7C3AED)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Agreement accepted successfully!'),
                      backgroundColor: Color(0xFF7C3AED),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                child: const Text(
                  'Verify',
                  style: TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // T&C
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(fontSize: 12.5, color: Colors.grey),
              children: [
                TextSpan(text: "By clicking 'Verify', you agree to our\n"),
                TextSpan(
                  text: 'Terms & Conditions and Privacy Policy',
                  style: TextStyle(
                    color: Color(0xFF7C3AED),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}