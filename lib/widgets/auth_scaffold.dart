import 'package:flutter/material.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.eyebrow,
    required this.cardTitle,
    required this.cardSubtitle,
    required this.child,
    this.onBack,
  });

  final String eyebrow;
  final String cardTitle;
  final String cardSubtitle;
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D17),
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF111C2D),
                      Color(0xFF080D17),
                      Color(0xFF090B12),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -90,
              right: -80,
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFD54F).withValues(alpha: 0.06),
                ),
              ),
            ),
            Positioned(
              bottom: 30,
              left: -100,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF8DA8C9).withValues(alpha: 0.08),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final isCompact =
                    constraints.maxWidth < 390 || constraints.maxHeight < 700;

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: isCompact ? 16 : 24,
                      vertical: isCompact ? 16 : 36,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            color: const Color(0xFFFFD54F),
                            size: isCompact ? 28 : 36,
                          ),
                          SizedBox(height: isCompact ? 8 : 12),
                          Text(
                            'STAR WARS',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFFFFD54F),
                              fontSize: isCompact ? 28 : 34,
                              fontWeight: FontWeight.w900,
                              letterSpacing: isCompact ? 3.5 : 5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            eyebrow,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.65),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.2,
                            ),
                          ),
                          SizedBox(height: isCompact ? 20 : 32),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(isCompact ? 18 : 24),
                            decoration: BoxDecoration(
                              color: const Color(0xE6101724),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.28),
                                  blurRadius: 28,
                                  offset: const Offset(0, 16),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  cardTitle,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isCompact ? 20 : 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  cardSubtitle,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.65),
                                    height: 1.4,
                                  ),
                                ),
                                SizedBox(height: isCompact ? 20 : 28),
                                child,
                              ],
                            ),
                          ),
                          SizedBox(height: isCompact ? 16 : 24),
                          Text(
                            'QUE A FORÇA ESTEJA COM VOCÊ',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.45),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            if (onBack != null)
              Positioned(
                top: 8,
                left: 8,
                child: IconButton(
                  tooltip: 'Voltar',
                  icon: const Icon(Icons.arrow_back, color: Color(0xFFFFD54F)),
                  onPressed: onBack,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

InputDecoration buildAuthInputDecoration({
  required String label,
  required IconData icon,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    labelText: label,
    labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.65)),
    prefixIcon: Icon(icon, color: const Color(0xFFFFD54F)),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: const Color(0xFF0B111C),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFFFFD54F), width: 1.5),
    ),
  );
}

class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    super.key,
    required this.isLoading,
    required this.label,
    required this.loadingLabel,
    required this.icon,
    required this.onPressed,
  });

  final bool isLoading;
  final String label;
  final String loadingLabel;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF11151D),
              ),
            )
          : Icon(icon),
      label: Text(
        isLoading ? loadingLabel : label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      style: FilledButton.styleFrom(
        foregroundColor: const Color(0xFF11151D),
        backgroundColor: const Color(0xFFFFD54F),
        disabledBackgroundColor: const Color(0xFFFFD54F),
        disabledForegroundColor: const Color(0xFF11151D),
        minimumSize: const Size.fromHeight(50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}