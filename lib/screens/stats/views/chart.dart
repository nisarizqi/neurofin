import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyChart extends StatefulWidget {
  const MyChart({super.key});

  @override
  State<MyChart> createState() => _MyChartState();
}

class _MyChartState extends State<MyChart> {
  @override
  Widget build(BuildContext context) {
    return BarChart(mainBarChartData());
  }

  BarChartData mainBarChartData() {
    final data = [1.5, 2.5, 1.8, 3, 2.2, 4, 3.5, 4.5];
    final maxYValue = data.reduce((a, b) => a > b ? a : b).ceilToDouble();
    return BarChartData(
      minY: 0,
      maxY: maxYValue,
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30.sp,
            getTitlesWidget: bottomTiles,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 45.sp,
            getTitlesWidget: leftTiles,
            interval: 1
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(),
    );
  }

  Widget bottomTiles(double value, TitleMeta meta) {
    final style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.w600,
      fontSize: 12.sp,
    );
    Widget text;

    switch (value.toInt()) {
      case 0:
        text = Text('01', style: style);
        break;
      case 1:
        text = Text('02', style: style);
        break;
      case 2:
        text = Text('03', style: style);
        break;
      case 3:
        text = Text('04', style: style);
        break;
      case 4:
        text = Text('05', style: style);
        break;
      case 5:
        text = Text('06', style: style);
        break;
      case 6:
        text = Text('07', style: style);
        break;
      case 7:
        text = Text('08', style: style);
        break;
      default:
        text = Text('', style: style);
        break;
    }

    return SideTitleWidget(meta: meta, space: 6.sp, child: text);
  }

  Widget leftTiles(double value, TitleMeta meta) {
    final style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.w600,
      fontSize: 12.sp,
    );
    // String text;

    // if (value == 0) {
    //   text = 'Rp 1M';
    // } else if (value == 2) {
    //   text = 'Rp 2M';
    // } else if (value == 3) {
    //   text = 'Rp 3M';
    // } else if (value == 4) {
    //   text = 'Rp 4M';
    // } else if (value == 5) {
    //   text = 'Rp 5M';
    // } else {
    //   return Container();
    // }

    return SideTitleWidget(
      meta: meta,
      space: 6.sp,
      child: Text("Rp ${value.toInt()}M", style: style),
    );
  }

  List<BarChartGroupData> showingGroups() {
    return List.generate(8, (i) {
      switch (i) {
        case 0:
          return makeGroupData(0, 1.5);
        case 1:
          return makeGroupData(1, 2.5);
        case 2:
          return makeGroupData(2, 1.8);
        case 3:
          return makeGroupData(3, 3);
        case 4:
          return makeGroupData(4, 2.2);
        case 5:
          return makeGroupData(5, 4);
        case 6:
          return makeGroupData(6, 3.5);
        case 7:
          return makeGroupData(7, 4.5);
        default:
          return throw Error();
      }
    });
  }

  BarChartGroupData makeGroupData(int x, double y) {
    return BarChartGroupData(
      barsSpace: 4.sp,
      x: x,
      barRods: [
        BarChartRodData(
          toY: y.toDouble(),
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.tertiary,
              Theme.of(context).colorScheme.secondary,
              Theme.of(context).colorScheme.primary,
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
          // color: Theme.of(context).colorScheme.primary,
          width: 10.sp,
          borderRadius: BorderRadius.circular(6.sp),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 5,
            color: Colors.grey[300],
          ),
        ),
      ],
    );
  }
}
