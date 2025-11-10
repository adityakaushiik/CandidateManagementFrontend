import 'package:flutter/material.dart';
import 'package:pluto_grid_plus/pluto_grid_plus.dart';

class JobsPage extends StatefulWidget {
  const JobsPage({super.key});

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  late List<PlutoColumn> columns;
  late List<PlutoRow> rows;

  @override
  void initState() {
    super.initState();
    _initializeGrid();
  }

  void _initializeGrid() {
    final dummyData = {
      "status": "success",
      "data": {
        "result": [
          {
            "product_name": "Marine Refuse Sack Midi (52.5x50 cm) 50's",
            "order_detail": {
              "product": {
                "description":
                    "The Marine Refuse Sack Midi is a pack of 50 durable and reliable refuse sacks designed specifically for marine environments. With dimensions of 52.5x50 cm, these sacks are perfect for collecting and disposing of waste on boats, ships, or coastal areas. Made from high-quality materials, they are resistant to tearing and leakage, ensuring efficient waste management in marine settings.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 125.0,
                "last_price_tax": 0.0,
                "last_price_margin": 0.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": 25.92,
                "last_price_tax": 0.0,
                "last_price_margin": 0.0,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": null,
                "last_price_tax": null,
                "last_price_margin": null,
              },
            ],
          },
          {
            "product_name": "Heavy Duty Cleaning Gloves XL",
            "order_detail": {
              "product": {
                "description":
                    "Professional grade heavy duty cleaning gloves designed for industrial and marine use. Extra large size with reinforced fingertips and textured grip. Chemical resistant and waterproof construction ensures maximum hand protection during cleaning operations.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 45.50,
                "last_price_tax": 2.28,
                "last_price_margin": 5.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": 38.99,
                "last_price_tax": 1.95,
                "last_price_margin": 3.5,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": 42.00,
                "last_price_tax": 2.10,
                "last_price_margin": 4.0,
              },
            ],
          },
          {
            "product_name": "Industrial Deck Mop Head Replacement",
            "order_detail": {
              "product": {
                "description":
                    "High-absorbency deck mop head replacement suitable for marine and industrial cleaning. Made from premium cotton blend fibers with reinforced stitching. Compatible with standard commercial mop handles and designed for heavy-duty deck cleaning operations.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 18.75,
                "last_price_tax": 0.94,
                "last_price_margin": 2.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": 15.50,
                "last_price_tax": 0.78,
                "last_price_margin": 1.5,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": 17.25,
                "last_price_tax": 0.86,
                "last_price_margin": 1.8,
              },
            ],
          },
          {
            "product_name": "Marine Grade All-Purpose Cleaner 5L",
            "order_detail": {
              "product": {
                "description":
                    "Powerful all-purpose cleaner specially formulated for marine environments. 5-liter concentrated solution effective against grease, oil, salt deposits, and stubborn stains. Biodegradable formula safe for use on various surfaces including metal, plastic, and painted surfaces.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 89.99,
                "last_price_tax": 4.50,
                "last_price_margin": 8.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": null,
                "last_price_tax": null,
                "last_price_margin": null,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": 85.00,
                "last_price_tax": 4.25,
                "last_price_margin": 7.5,
              },
            ],
          },
          {
            "product_name": "Microfiber Cleaning Cloth Set (Pack of 20)",
            "order_detail": {
              "product": {
                "description":
                    "Premium microfiber cleaning cloths ideal for marine and industrial applications. Set includes 20 reusable, highly absorbent cloths. Lint-free material perfect for cleaning glass, stainless steel, and delicate surfaces without scratching. Machine washable for extended use.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 32.50,
                "last_price_tax": 1.63,
                "last_price_margin": 3.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": 28.75,
                "last_price_tax": 1.44,
                "last_price_margin": 2.5,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": 30.00,
                "last_price_tax": 1.50,
                "last_price_margin": 2.8,
              },
            ],
          },
          {
            "product_name": "Anti-Slip Deck Coating 10L",
            "order_detail": {
              "product": {
                "description":
                    "Professional anti-slip deck coating for marine applications. 10-liter container covers approximately 40-50 square meters. UV-resistant, waterproof formula with excellent grip properties. Suitable for metal and wooden deck surfaces. Available in gray color with quick-drying formula.",
              },
            },
            "vendors": [
              {
                "id": 2178,
                "currency": "USD",
                "last_price": 245.00,
                "last_price_tax": 12.25,
                "last_price_margin": 20.0,
              },
              {
                "id": 841,
                "currency": "USD",
                "last_price": 235.50,
                "last_price_tax": 11.78,
                "last_price_margin": 18.5,
              },
              {
                "id": 52,
                "currency": "USD",
                "last_price": null,
                "last_price_tax": null,
                "last_price_margin": null,
              },
            ],
          },
        ],
      },
    };

    final results =
        (dummyData['data'] as Map<String, dynamic>)['result'] as List<dynamic>;

    // Collect all unique vendor ids
    final Set<int> vendorIds = {};
    for (final product in results) {
      final vendors = product['vendors'] as List<dynamic>;
      for (final vendor in vendors) {
        vendorIds.add(vendor['id'] as int);
      }
    }

    // Create columns with improved styling
    columns = <PlutoColumn>[
      PlutoColumn(
        title: 'Product Information',
        field: 'product',
        type: PlutoColumnType.text(),
        width: 400,
        minWidth: 250,
        enableColumnDrag: false,
        enableSorting: true,
        enableContextMenu: true,
        enableDropToResize: true,
        frozen: PlutoColumnFrozen.start,
        backgroundColor: Colors.blue.shade50,
        renderer: (rendererContext) {
          final value = rendererContext.cell.value.toString();
          final lines = value.split('\n');
          return Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  lines.first,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (lines.length > 1) ...[
                  const SizedBox(height: 4),
                  Text(
                    lines.skip(1).join('\n'),
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          );
        },
      ),
      ...vendorIds.map(
        (id) => PlutoColumn(
          title: 'Vendor #$id',
          field: 'vendor_$id',
          type: PlutoColumnType.text(),
          width: 250,
          minWidth: 200,
          enableSorting: true,
          enableContextMenu: true,
          enableDropToResize: true,
          textAlign: PlutoColumnTextAlign.left,
          titleTextAlign: PlutoColumnTextAlign.center,
          backgroundColor: Colors.green.shade50,
          renderer: (rendererContext) {
            final value = rendererContext.cell.value.toString();
            if (value.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(12),
                child: Center(
                  child: Text(
                    'No Quote',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontStyle: FontStyle.italic,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }

            final lines = value.split('\n');
            return Container(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: lines.map((line) {
                  final isPrice = line.startsWith('Price:');
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      line,
                      style: TextStyle(
                        fontSize: isPrice ? 14 : 12,
                        fontWeight: isPrice
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isPrice
                            ? Colors.green.shade900
                            : Colors.grey.shade800,
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    ];

    // Create rows
    rows = <PlutoRow>[];
    for (final product in results) {
      final productName = product['product_name'] as String;
      final description =
          product['order_detail']['product']['description'] as String;
      final vendors = product['vendors'] as List<dynamic>;

      final cells = <String, PlutoCell>{
        'product': PlutoCell(value: '$productName\n$description'),
      };

      for (final vendorId in vendorIds) {
        Map<String, dynamic>? vendor;
        try {
          vendor =
              vendors.firstWhere((v) => v['id'] == vendorId)
                  as Map<String, dynamic>;
        } catch (e) {
          vendor = null;
        }

        if (vendor != null) {
          final price = vendor['last_price'];
          final tax = vendor['last_price_tax'];
          final margin = vendor['last_price_margin'];
          final currency = vendor['currency'];
          cells['vendor_$vendorId'] = PlutoCell(
            value:
                'Price: ${price ?? 'N/A'} $currency\nTax: ${tax ?? 0.0}\nMargin: ${margin ?? 0.0}',
          );
        } else {
          cells['vendor_$vendorId'] = PlutoCell(value: '');
        }
      }

      rows.add(PlutoRow(cells: cells));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Vendor Comparison'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _initializeGrid();
              });
            },
            tooltip: 'Refresh',
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Grid Information'),
                  content: const Text(
                    'This grid displays product information and vendor quotes.\n\n'
                    '• First column: Product details (name & description)\n'
                    '• Other columns: Vendor pricing (price, tax, margin)\n'
                    '• You can resize columns by dragging the edges\n'
                    '• Sort by clicking on column headers',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Info',
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: PlutoGrid(
          columns: columns,
          rows: rows,
          configuration: PlutoGridConfiguration(
            style: PlutoGridStyleConfig(
              gridBorderRadius: BorderRadius.circular(8),
              gridBorderColor: Colors.grey.shade300,
              activatedBorderColor: Colors.blue,
              activatedColor: Colors.blue.shade50,
              cellTextStyle: const TextStyle(fontSize: 13),
              columnTextStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              gridBackgroundColor: Colors.white,
              rowColor: Colors.white,
              oddRowColor: Colors.grey.shade50,
              evenRowColor: Colors.white,
              enableRowColorAnimation: true,
              enableColumnBorderVertical: true,
              enableColumnBorderHorizontal: true,
              borderColor: Colors.grey.shade200,
              // activatedBorderColor: Colors.blue.shade400,
              rowHeight: 120,
              columnHeight: 50,
            ),
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.none,
              resizeMode: PlutoResizeMode.normal,
            ),
            scrollbar: const PlutoGridScrollbarConfig(
              isAlwaysShown: true,
              scrollbarThickness: 8,
              scrollbarThicknessWhileDragging: 10,
            ),
          ),
        ),
      ),
    );
  }
}
