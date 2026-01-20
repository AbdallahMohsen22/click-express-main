import 'dart:async';
import 'dart:convert';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_map_animations/flutter_map_animations.dart';

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});

  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen>
    with TickerProviderStateMixin {
  late final AnimatedMapController mapController;

  LatLng? _pickedLocation;
  bool _loading = true;
  String? _error;

  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _suggestions = [];

  @override
  void initState() {
    super.initState();
    mapController = AnimatedMapController(vsync: this);
    _initLocation();
  }

  Future<void> _initLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        if (!mounted) return;
        setState(() {
          _error = 'من فضلك فعّل خدمة الموقع';
          _loading = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        if (!mounted) return;
        setState(() {
          _error = 'صلاحية الموقع مرفوضة';
          _loading = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 10));

      if (!mounted) return;

      setState(() {
        _pickedLocation = LatLng(position.latitude, position.longitude);
        _loading = false;
        _error = null;
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_pickedLocation != null) {
          mapController.animateTo(
            dest: _pickedLocation!,
            zoom: 17,
            curve: Curves.easeInOut,
            duration: const Duration(seconds: 1),
          );
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'حدث خطأ أثناء تحديد الموقع';
          _loading = false;
        });
      }
    }
  }

  Future<void> _fetchSuggestions(String query) async {
    if (query.isEmpty) {
      setState(() => _suggestions = []);
      return;
    }

    final url = Uri.parse("https://nominatim.openstreetmap.org/search?"
        "q=$query"
        "&format=json"
        "&addressdetails=1"
        "&limit=10"
        "&accept-language=ar"
        "&countrycodes=jo");

    try {
      final response = await http.get(url, headers: {
        "User-Agent": "ClickExpressApp/1.0 (contact: m7md3tef1@gmail.com)",
        "Accept-Language": "ar" // مهم جدًا
      });

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        setState(() {
          _suggestions = List<Map<String, dynamic>>.from(data);
        });
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching suggestions: $e");
    }
  }

  Timer? _debounce;
  Future<void> _searchAndMove(String query) async {
    if (query.isEmpty) return;

    final url = Uri.parse("https://nominatim.openstreetmap.org/search?"
        "q=$query"
        "&format=json"
        "&addressdetails=1"
        "&limit=1"
        "&accept-language=ar"
        "&countrycodes=jo");

    try {
      final response = await http.get(url, headers: {
        "User-Agent": "ClickExpressApp/1.0 (contact: m7md3tef1@gmail.com)",
        "Accept-Language": "ar"
      });

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        if (data.isNotEmpty) {
          double lat = double.parse(data[0]["lat"]);
          double lon = double.parse(data[0]["lon"]);
          _moveCamera(lat, lon);
        }
      }
    } catch (e) {
      print("Error searching location: $e");
    }
  }

  void _moveCamera(double lat, double lon) {
    mapController.animateTo(
      dest: LatLng(lat, lon),
      zoom: 17.0,
      rotation: 0.0,
      curve: Curves.easeInOut,
      duration: const Duration(milliseconds: 500),
    );
  }

  void _selectSuggestion(Map<String, dynamic> suggestion) async {
    final lat = double.parse(suggestion['lat']);
    final lon = double.parse(suggestion['lon']);
    final newLocation = LatLng(lat, lon);

    setState(() {
      _pickedLocation = newLocation;
      _suggestions = [];
      _searchController.text = suggestion['display_name'] ?? "الموقع المحدد";
    });

    await mapController.animateTo(
        dest: newLocation,
        zoom: 17,
        curve: Curves.easeInOut,
        duration: const Duration(seconds: 1));
  }

  @override
  void dispose() {
    mapController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.dark),
            toolbarHeight: 0),
        body: Stack(
          children: [
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_error != null)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                        text: _error!, fontSize: 16.sp, color: Colors.red),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _loading = true;
                            _error = null;
                          });
                          _initLocation();
                        },
                        icon: const Icon(Icons.refresh),
                        label: CustomText(text: 'إعادة المحاولة')),
                  ],
                ),
              )
            else
              FlutterMap(
                mapController: mapController.mapController,
                options: MapOptions(
                  initialCenter: _pickedLocation!,
                  initialZoom: 17,
                  onTap: (tapPosition, point) {
                    setState(() => _pickedLocation = point);
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: 'com.metafortech.clickexpress',
                    subdomains: const ['a', 'b', 'c'],
                    tileProvider: NetworkTileProvider(),
                    // attributionBuilder: (_) => const Text("© OpenStreetMap contributors"),
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                          point: _pickedLocation!,
                          width: 50,
                          height: 50,
                          child: const Icon(Icons.location_on,
                              color: Colors.red, size: 40)),
                    ],
                  ),
                ],
              ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            textInputAction: TextInputAction.search,
                            onChanged: (value) {
                              if (_debounce?.isActive ?? false) {
                                _debounce!.cancel();
                              }
                              _debounce =
                                  Timer(const Duration(milliseconds: 500), () {
                                _fetchSuggestions(value);
                              });
                            },
                            onSubmitted: (value) => _searchAndMove(value),
                            decoration: InputDecoration(
                              hintText: "ابحث عن موقع بالاسم...",
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                            onPressed: () =>
                                _searchAndMove(_searchController.text),
                            icon: Icon(Icons.search,
                                color: ColorManager.blueColor)),
                      ],
                    ),
                    if (_suggestions.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 5,
                                offset: Offset(0, 2))
                          ],
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: _suggestions.length,
                          itemBuilder: (context, index) {
                            final s = _suggestions[index];
                            return ListTile(
                                leading: const Icon(Icons.location_on,
                                    color: Colors.red),
                                title: Text(
                                  s['display_name'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                onTap: () => _selectSuggestion(s));
                          },
                        ),
                      )
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: _pickedLocation == null
            ? null
            : FloatingActionButton.extended(
                onPressed: () {
                  Navigator.pop(context, _pickedLocation);
                },
                label: CustomText(text: "تأكيد الموقع"),
                icon: const Icon(Icons.check)));
  }
}
