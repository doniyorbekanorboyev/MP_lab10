import 'package:flutter/material.dart';

class CustomAnimatedButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color color;
  final bool isLoading;
  final BorderRadiusGeometry borderRadius;
  final double scaleFactor;

  const CustomAnimatedButton({
    super.key,
    required this.child,
    this.onPressed,
    this.color = Colors.blue,
    this.isLoading = false, 
    this.borderRadius = const BorderRadius.all(Radius.circular(15)),
    this.scaleFactor = 0.95, 
  });

  @override
  State<CustomAnimatedButton> createState() => _CustomAnimatedButtonState();
}

class _CustomAnimatedButtonState extends State<CustomAnimatedButton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.scaleFactor,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      _controller.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      _controller.reverse();
    }
  }
  
  void _onTapCancel() {
    if (widget.onPressed != null && _controller.isAnimating || _controller.value == widget.scaleFactor) {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null || widget.isLoading;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: isDisabled ? null : widget.onPressed,
      
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isDisabled 
                ? widget.color.withOpacity(0.5) 
                : widget.color,
            borderRadius: widget.borderRadius,
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.4),
                blurRadius: 5,
                offset: const Offset(0, 4),
              ),
            ]
          ),
          child: widget.isLoading
              ? const CircularProgressIndicator(color: Colors.white) 
              : widget.child,
        ),
      ),
    );
  }
}