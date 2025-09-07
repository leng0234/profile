import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyButton extends StatefulWidget {
  const MyButton({
    super.key,
    required this.onTap,
    required this.hintText,
    this.isLoading = false,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.large,
  });

  final Function()? onTap;
  final String hintText;
  final bool isLoading;
  final ButtonVariant variant;
  final ButtonSize size;

  @override
  State<MyButton> createState() => _MyButtonState();
}

enum ButtonVariant { primary, secondary, outline, ghost }
enum ButtonSize { small, medium, large }

class _MyButtonState extends State<MyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
    if (widget.onTap != null && !widget.isLoading) {
      widget.onTap!();
    }
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  Color _getBackgroundColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    switch (widget.variant) {
      case ButtonVariant.primary:
        return isDark ? Colors.white : Colors.grey.shade900;
      case ButtonVariant.secondary:
        return isDark ? Colors.grey.shade800 : Colors.grey.shade100;
      case ButtonVariant.outline:
        return Colors.transparent;
      case ButtonVariant.ghost:
        return _isPressed 
          ? (isDark ? Colors.grey.shade800 : Colors.grey.shade100)
          : Colors.transparent;
    }
  }

  Color _getTextColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    switch (widget.variant) {
      case ButtonVariant.primary:
        return isDark ? Colors.grey.shade900 : Colors.white;
      case ButtonVariant.secondary:
        return isDark ? Colors.white : Colors.grey.shade900;
      case ButtonVariant.outline:
      case ButtonVariant.ghost:
        return isDark ? Colors.white : Colors.grey.shade900;
    }
  }

  Border? _getBorder(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (widget.variant == ButtonVariant.outline) {
      return Border.all(
        color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
        width: 1.5,
      );
    }
    return null;
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal:20, vertical: 12);
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal:24, vertical: 16);
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: GestureDetector(
              onTapDown: _handleTapDown,
              onTapUp: _handleTapUp,
              onTapCancel: _handleTapCancel,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                padding: _getPadding(),
                decoration: BoxDecoration(
                  color: _getBackgroundColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: _getBorder(context),
                  boxShadow: widget.variant == ButtonVariant.primary
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: widget.isLoading
                      ? SizedBox(
                          height: _getFontSize() + 2,
                          width: _getFontSize() + 2,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _getTextColor(context),
                            ),
                          ),
                        )
                      : Text(
                          widget.hintText,
                          style: GoogleFonts.inter(
                            fontSize: _getFontSize(),
                            fontWeight: FontWeight.w600,
                            color: _getTextColor(context),
                            letterSpacing: 0.5,
                          ),
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}