import 'package:browsing/data/model/relatedSearches.dart';
import 'package:flutter/material.dart';

class RelatedSearchesWidget extends StatelessWidget {
  const RelatedSearchesWidget({
    super.key,
    required this.relatedsearches,
    required this.ontapMethod,
  });

  final List<relatedSearches>? relatedsearches;
  final Function(String) ontapMethod;

  @override
  Widget build(BuildContext context) {
    if (relatedsearches == null || relatedsearches!.isEmpty) {
      return const SizedBox();
    }

    return Container(
      color: Colors.white,
      margin: const EdgeInsets.all(5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'Related Searches',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: relatedsearches!.length,
            itemBuilder: (context, index) {
              final element = relatedsearches![index];
              return ListTile(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        element.query ?? '',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.search),
                  ],
                ),
                onTap: () => ontapMethod(element.query ?? ''),
              );
            },
          ),
        ],
      ),
    );
  }
}
