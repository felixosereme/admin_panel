import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_maps/maps.dart';

class AnalyticsMap extends StatefulWidget {
  const AnalyticsMap({Key? key}) : super(key: key);

  @override
  State<AnalyticsMap> createState() => AnalyticsMapState();
}

class AnalyticsMapState extends State<AnalyticsMap> {
  AnalyticsMapState();

  late List<CountryStat> _data;
  late MapShapeSource _mapSource;
  late MapZoomPanBehavior _zoomPanBehavior;

  @override
  void initState() {
    _data = [
      CountryStat('Nigeria', 42),
      CountryStat('United States of America', 180),
      CountryStat('Germany', 63),
      CountryStat('India', 210),
    ];

    _mapSource = MapShapeSource.asset(
      'assets/maps/custom_geo.json',
      shapeDataField: 'name',
      dataCount: _data.length,
      primaryValueMapper: (int index) => _data[index].country,
      //dataLabelMapper: (int index) => _data[index].country,
      shapeColorValueMapper: (int index) => _data[index].value,
      shapeColorMappers: const [
        MapColorMapper(from: 0, to: 10, color: Colors.grey),
        MapColorMapper(from: 10, to: 50, color: Colors.blue),
        MapColorMapper(from: 50, to: 150, color: Colors.green),
        MapColorMapper(from: 150, to: 500, color: Colors.red),
      ],
    );

    _zoomPanBehavior = MapZoomPanBehavior(
      enableDoubleTapZooming: true,
      enablePinching: true,
      enablePanning: true,
      zoomLevel: 2, // Initial zoom level (1-15, default is 1)
      focalLatLng: const MapLatLng(20, 10), // Center point
      minZoomLevel: 1,
      maxZoomLevel: 8,
      showToolbar: true,
      /*toolbarSettings: MapToolbarSettings(
    position: MapToolbarPosition.topRight,
    iconColor: Colors.blue,
    itemBackgroundColor: Colors.white,
    itemHoverColor: Colors.blue.withOpacity(0.1),
  )*/
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.0,
      width: double.infinity,
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Global Usage", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          SfMaps(
            layers: <MapShapeLayer>[
              MapShapeLayer(
                source: _mapSource,
                zoomPanBehavior: _zoomPanBehavior,
                //showDataLabels: false,
                legend: /*MapLegend(
                  title: Text(
                    "Data",
                    style: TextStyle(
                      color: Colors.white, // White text for legend
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  MapElement.shape,
                  position: MapLegendPosition.top,
                  padding: EdgeInsets.all(10),
                  textStyle: TextStyle(
                    color: Colors.white, // White text for legend
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                )*/ null,
                tooltipSettings: MapTooltipSettings(
                  color: Colors.grey[700],
                  strokeColor: Colors.white,
                  strokeWidth: 1.5,
                ),
                strokeColor: Colors.white,
                strokeWidth: 0.5,
                shapeTooltipBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _data[index].country,
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                },
                dataLabelSettings: MapDataLabelSettings(
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: Theme.of(context).textTheme.bodySmall!.fontSize,
                  ),
                  overflowMode: MapLabelOverflow.hide,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CountryStat {
  final String country;
  final int value;

  const CountryStat(this.country, this.value);
}
