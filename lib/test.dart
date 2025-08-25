import 'package:flutter/material.dart';

class ScrollingTextWidget extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final double width;
  final Duration scrollDuration;
  final Duration pauseDuration;

  const ScrollingTextWidget({
    Key? key,
    required this.text,
    this.textStyle,
    required this.width,
    this.scrollDuration = const Duration(seconds: 3),
    this.pauseDuration = const Duration(seconds: 1),
  }) : super(key: key);

  @override
  State<ScrollingTextWidget> createState() => _ScrollingTextWidgetState();
}

class _ScrollingTextWidgetState extends State<ScrollingTextWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double textWidth = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.scrollDuration,
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateTextWidth();
    });
  }

  void _calculateTextWidth() {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.textStyle),
      textDirection: TextDirection.ltr,
    )..layout();

    setState(() {
      textWidth = textPainter.width;
    });

    if (textWidth > widget.width) {
      _startAnimation();
    }
  }

  void _startAnimation() {
    _animation = Tween<double>(
      begin: 0,
      end: textWidth - widget.width + 40,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(widget.pauseDuration, () {
          if (mounted) {
            _controller.reset();
            _controller.forward();
          }
        });
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height:
          widget.textStyle?.fontSize != null
              ? widget.textStyle!.fontSize! + 8
              : 24,
      child: Stack(
        children: [
          ClipRect(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(-(_animation.value ?? 0), 0),
                  child: Text(
                    widget.text,
                    style: widget.textStyle,
                    overflow: TextOverflow.visible,
                    maxLines: 1,
                  ),
                );
              },
            ),
          ),

          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Colors.white, Colors.white.withOpacity(0)],
                ),
              ),
            ),
          ),

          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Colors.white.withOpacity(0), Colors.white],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            color: Colors.grey[200],
            child: Icon(Icons.local_hospital, size: 40, color: Colors.blue),
          ),
          SizedBox(height: 8),

          ScrollingTextWidget(
            text: "Antibacterial Hand Sanitizer 300ml",
            width: 168,
            textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            scrollDuration: Duration(seconds: 4),
            pauseDuration: Duration(seconds: 2),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.remove, size: 20),
                  Text(" 2 "),
                  Icon(Icons.add, size: 20, color: Colors.blue),
                ],
              ),
              Text(
                "\$8.99",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
