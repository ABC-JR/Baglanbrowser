import 'package:browsing/data/model/knowledgeGraph.dart';
import 'package:browsing/presentation/widgets/KnowledgeWidget.dart';
import 'package:flutter/material.dart';

class MainKnowledgeWidget extends StatelessWidget {
  const MainKnowledgeWidget({
    super.key,
    required this.knowledgegraph,
  });

  final List<knowledgeGraph>? knowledgegraph;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: knowledgegraph!.length,
      itemBuilder: (context, index) {
        final element = knowledgegraph![index];
        final moreinfo = element.news![index];
        return KnowledgeWidget(
            element: element, moreinfo: moreinfo);
      },
    );
  }
}
