import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class TransferToBankScreen extends StatefulWidget {
  const TransferToBankScreen({super.key});
  @override
  State<TransferToBankScreen> createState() => _TransferToBankScreenState();
}

class _TransferToBankScreenState extends State<TransferToBankScreen> {
  // Steps: 0=form(bank+account+amount), 1=pin, 2=confirm, 3=receipt
  int _step = 0;
  String? _selectedBank;
  final _accountCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _remarkCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _loading = false;
  String? _error;
  double _senderBalance = 0;
  String _senderPhone = '';
  String _txNumber = '';
  String _txTime = '';

  static const _banks = [
    'Commercial Bank of Ethiopia',
    'Awash Bank',
    'Dashen Bank',
    'Bank of Abyssinia',
    'Wegagen Bank',
    'United Bank',
    'Nib International Bank',
    'Cooperative Bank of Oromia',
    'Berhan Bank',
    'Bunna Bank',
    'Zemen Bank',
    'Oromia Bank',
    'Amhara Bank',
    'Hijra Bank',
    'Tsedey Bank',
  ];

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await AuthService.getCurrentUser();
    if (user != null && mounted) {
      setState(() {
        _senderPhone = user['phone'] ?? '';
        _senderBalance = (user['balance'] as num?)?.toDouble() ?? 0;
      });
    }
  }

  @override
  void dispose() {
    _accountCtrl.dispose();
    _amountCtrl.dispose();
    _remarkCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _onBack() {
    if (_step == 0) {
      Navigator.pop(context);
    } else {
      setState(() { _step--; _error = null; });
    }
  }

  void _onNext() {
    setState(() => _error = null);
    if (_selectedBank == null) { setState(() => _error = 'Please select a bank'); return; }
    if (_accountCtrl.text.trim().isEmpty) { setState(() => _error = 'Enter account number'); return; }
    final amount = double.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount <= 0) { setState(() => _error = 'Enter a valid amount'); return; }
    if (amount > _senderBalance) { setState(() => _error = 'Insufficient balance. Available: ${_senderBalance.toStringAsFixed(2)} ETB'); return; }
    setState(() => _step = 1); // go to password
  }

  Future<void> _onConfirmPassword() async {
    if (_passwordCtrl.text.isEmpty) { setState(() => _error = 'Enter your password'); return; }
    setState(() { _loading = true; _error = null; });
    final user = await AuthService.getCurrentUser();
    setState(() => _loading = false);
    if (user == null || user['password'] != _passwordCtrl.text) {
      setState(() => _error = 'Incorrect password. Please try again.');
      return;
    }
    setState(() => _step = 2); // go to confirm summary
  }

  Future<void> _onFinalConfirm() async {
    setState(() { _loading = true; _error = null; });
    final amount = double.parse(_amountCtrl.text.trim());
    await AuthService.transfer(
      senderPhone: _senderPhone,
      receiverPhone: 'BANK_${_selectedBank!.replaceAll(' ', '_')}',
      amount: amount,
    );
    final now = DateTime.now();
    setState(() {
      _loading = false;
      _txTime = '${now.year}/${now.month.toString().padLeft(2, '0')}/${now.day.toString().padLeft(2, '0')} '
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
      _txNumber = 'TBK${now.millisecondsSinceEpoch.toString().substring(6)}';
      _senderBalance -= amount;
      _step = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        centerTitle: true,
        title: const Text('Transfer to Bank',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: _onBack,
        ),
      ),
      body: _buildStep(),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0: return _buildForm();
      case 1: return _buildPasswordEntry();
      case 2: return _buildConfirmSummary();
      case 3: return _buildReceipt();
      default: return _buildForm();
    }
  }

  // Step 1  Bank dropdown + Account + Amount + Remark
  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 8),

        // 1. Select Bank
        _stepLabel('1', 'Select Bank'),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedBank,
              isExpanded: true,
              hint: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Text('Select Bank Name', style: TextStyle(color: Colors.grey, fontSize: 14)),
              ),
              icon: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ),
              items: _banks.map((bank) => DropdownMenuItem(
                value: bank,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(bank, style: const TextStyle(fontSize: 14)),
                ),
              )).toList(),
              onChanged: (val) => setState(() { _selectedBank = val; _error = null; }),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // 2. Account Number
        _stepLabel('2', 'Account No'),
        const SizedBox(height: 8),
        _inputField(_accountCtrl, 'Enter account number', TextInputType.number),
        const SizedBox(height: 20),

        // Amount
        _stepLabel('3', 'Amount (ETB)'),
        const SizedBox(height: 8),
        _inputField(_amountCtrl, 'Enter amount', const TextInputType.numberWithOptions(decimal: true)),
        const SizedBox(height: 4),
        Text('Available: ${_senderBalance.toStringAsFixed(2)} ETB',
            style: const TextStyle(color: Color(0xFF4CAF50), fontSize: 12)),
        const SizedBox(height: 20),

        // Remark
        _stepLabel('4', 'Remark (Optional)'),
        const SizedBox(height: 8),
        _inputField(_remarkCtrl, 'Enter remark', TextInputType.text),

        if (_error != null) ...[
          const SizedBox(height: 10),
          Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 12)),
        ],
        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity, height: 50,
          child: ElevatedButton(
            onPressed: _onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50), foregroundColor: Colors.white,
              elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Next', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }

  // Step 2  Password validation
  Widget _buildPasswordEntry() {
    final amount = _amountCtrl.text.trim();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 8),
        // Summary card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
          child: Column(children: [
            _summaryRow('Bank', _selectedBank ?? ''),
            const Divider(height: 16),
            _summaryRow('Account No', _accountCtrl.text),
            const Divider(height: 16),
            _summaryRow('Amount', '$amount ETB'),
            if (_remarkCtrl.text.isNotEmpty) ...[
              const Divider(height: 16),
              _summaryRow('Remark', _remarkCtrl.text),
            ],
          ]),
        ),
        const SizedBox(height: 28),
        const Text('Enter Password to Confirm',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 16),
        TextField(
          controller: _passwordCtrl,
          obscureText: _obscurePass,
          onChanged: (_) => setState(() => _error = null),
          decoration: InputDecoration(
            hintText: 'Enter your password',
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF4CAF50), size: 20),
            suffixIcon: IconButton(
              icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility, color: Colors.grey, size: 20),
              onPressed: () => setState(() => _obscurePass = !_obscurePass),
            ),
            filled: true, fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 1.5)),
            errorText: _error,
          ),
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity, height: 50,
          child: ElevatedButton(
            onPressed: _loading ? null : _onConfirmPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50), foregroundColor: Colors.white,
              elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: _loading
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Confirm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }

  // Step 3  Final confirm summary before sending
  Widget _buildConfirmSummary() {
    final amount = double.tryParse(_amountCtrl.text.trim()) ?? 0;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 8),
        const Text('Review Transfer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
          child: Column(children: [
            _summaryRow('Bank', _selectedBank ?? ''),
            const Divider(height: 16),
            _summaryRow('Account No', _accountCtrl.text),
            const Divider(height: 16),
            _summaryRow('Amount', '${_fmtAmt(amount)} ETB'),
            const Divider(height: 16),
            _summaryRow('Balance After', '${_fmtAmt(_senderBalance - amount)} ETB'),
            if (_remarkCtrl.text.isNotEmpty) ...[
              const Divider(height: 16),
              _summaryRow('Remark', _remarkCtrl.text),
            ],
          ]),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity, height: 50,
          child: ElevatedButton(
            onPressed: _loading ? null : _onFinalConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50), foregroundColor: Colors.white,
              elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: _loading
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Confirm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity, height: 50,
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF4CAF50)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 16)),
          ),
        ),
      ]),
    );
  }

  // Step 4  Receipt
  Widget _buildReceipt() {
    final amount = double.tryParse(_amountCtrl.text.trim()) ?? 0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            const SizedBox(height: 40),
            Container(
              width: 68, height: 68,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF4CAF50)),
              child: const Icon(Icons.check, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 10),
            const Text('Successful',
                style: TextStyle(color: Color(0xFF4CAF50), fontSize: 15, fontWeight: FontWeight.w500)),
            const SizedBox(height: 28),
            Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Text('-${_fmtAmt(amount)}',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(width: 6),
              const Text('(ETB)', style: TextStyle(fontSize: 15, color: Colors.black54)),
            ]),
            const SizedBox(height: 24),
            const Divider(color: Color(0xFFEEEEEE)),
            const SizedBox(height: 16),
            _txRow('Transaction Time:', _txTime),
            const SizedBox(height: 14),
            _txRow('Transaction Type:', 'Transfer to Bank'),
            const SizedBox(height: 14),
            _txRow('Bank Name:', _selectedBank ?? ''),
            const SizedBox(height: 14),
            _txRow('Account Number:', _accountCtrl.text),
            const SizedBox(height: 14),
            _txRow('Transaction Number:', _txNumber),
            if (_remarkCtrl.text.isNotEmpty) ...[
              const SizedBox(height: 14),
              _txRow('Remark:', _remarkCtrl.text),
            ],
            const Spacer(),
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50), foregroundColor: Colors.white,
                  elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Finished', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 20),
          ]),
        ),
      ),
    );
  }

  Widget _stepLabel(String num, String label) {
    return Row(children: [
      Container(
        width: 24, height: 24,
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF4CAF50)),
        child: Center(child: Text(num, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
      ),
      const SizedBox(width: 8),
      Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87)),
    ]);
  }

  Widget _inputField(TextEditingController ctrl, String hint, TextInputType type) {
    return TextField(
      controller: ctrl,
      keyboardType: type,
      onChanged: (_) => setState(() => _error = null),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true, fillColor: const Color(0xFFF5F5F5),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
      Flexible(child: Text(value, textAlign: TextAlign.right,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
    ]);
  }

  Widget _txRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
      Flexible(child: Text(value, textAlign: TextAlign.right,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87))),
    ]);
  }

  String _fmtAmt(double amount) {
    final parts = amount.toStringAsFixed(2).split('.');
    final intPart = parts[0].replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
    return '$intPart.${parts[1]}';
  }
}
