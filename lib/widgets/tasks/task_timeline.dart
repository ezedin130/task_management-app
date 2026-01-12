import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class TaskTimeline extends StatelessWidget {
  final Map<String, dynamic> detail;
  final VoidCallback? onToggleDone;
  const TaskTimeline(this.detail, {required this.onToggleDone, super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    final fontScale = screenWidth / 400;
    final horizontalPadding = screenWidth * 0.04;
    final cardWidth = screenWidth * 0.6;
    final cardPadding = screenWidth * 0.035;
    final timelineWidth = screenWidth * 0.06;
    final timelineHeight = screenHeight * 0.1;
    final indicatorSize = screenWidth * 0.035;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTimeline(
            detail['tlColor'],
            timelineWidth,
            timelineHeight,
            indicatorSize,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: horizontalPadding * 0.5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        detail['startTime'],
                        style: TextStyle(
                          fontSize: 16 * fontScale,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: timelineHeight - 32 * fontScale),
                      Text(
                        detail['endTime'],
                        style: TextStyle(
                          fontSize: 16 * fontScale,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    flex: 3,
                    child: detail['title'].isNotEmpty
                        ? GestureDetector(
                            onTap: onToggleDone,
                            child: _buildCard(
                              detail['bgColor'],
                              detail['title'],
                              detail['slot'],
                              cardWidth,
                              fontScale,
                              cardPadding,
                              detail['done'] ?? false,
                            ),
                          )
                        : _buildCard(
                            Colors.white,
                            '',
                            '',
                            cardWidth,
                            fontScale,
                            cardPadding,
                            false,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    Color bgColor,
    String title,
    String slot,
    double cardWidth,
    double fontScale,
    double padding,
    bool done,
  ) {
    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      padding: EdgeInsets.all(padding),
      margin: const EdgeInsets.all(5),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? Colors.green : Colors.grey,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16 * fontScale,
                  ),
                ),
                SizedBox(height: 8 * fontScale),
                Text(
                  slot,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 13 * fontScale,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(
    Color color,
    double width,
    double height,
    double indicatorSize,
  ) {
    return SizedBox(
      height: height,
      width: width,
      child: TimelineTile(
        alignment: TimelineAlign.manual,
        lineXY: 0,
        isFirst: true,
        indicatorStyle: IndicatorStyle(
          indicatorXY: 0,
          width: indicatorSize,
          indicator: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 4),
            ),
          ),
        ),
        afterLineStyle: LineStyle(color: color, thickness: 2),
      ),
    );
  }
}
