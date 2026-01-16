import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JijiController extends GetxController {
  final queryText = ''.obs;
  final isLoading = false.obs;
  final jijiResponse = Rxn<JijiResponse>();

  void updateQuery(String text) {
    queryText.value = text;
  }

  void sendQuery() {
    if (queryText.value.trim().isEmpty) return;

    isLoading.value = true;
    
    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      // Mock response based on query
      final response = _generateMockResponse(queryText.value);
      jijiResponse.value = response;
      isLoading.value = false;
    });
  }

  JijiResponse _generateMockResponse(String query) {
    // This is a mock response generator
    // In real app, this would be an API call
    if (query.toLowerCase().contains('rag')) {
      return JijiResponse(
        title: 'Jiji says',
        explanation:
            'Retrieval-Augmented Generation (RAG) combines search with large language models to improve the accuracy of generated answers by providing relevant information from external data sources.',
        features: [
          'Retrieves data from external sources',
          'Uses a language model to generate answers using this data',
          'Enhances the accuracy of responses',
        ],
        resources: [
          ResourceItem(
            icon: 'P',
            title: 'Presentation on RAG',
            subtitle: 'PowerPoint Presentation',
            buttonText: 'Open',
            buttonColor: const Color(0xFF17A2B8), // Teal color
          ),
          ResourceItem(
            icon: '▶',
            title: 'What is RAG? Retrieval-Augmentd...',
            subtitle: 'YouTube Video',
            buttonText: 'Watch',
            buttonColor: const Color(0xFF007BFF),
          ),
        ],
      );
    }

    // Default response
    return JijiResponse(
      title: 'Jiji says',
      explanation: 'I\'m here to help you learn! Ask me anything.',
      features: [],
      resources: [],
    );
  }
}

class JijiResponse {
  final String title;
  final String explanation;
  final List<String> features;
  final List<ResourceItem> resources;

  JijiResponse({
    required this.title,
    required this.explanation,
    required this.features,
    required this.resources,
  });
}

class ResourceItem {
  final String icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final Color buttonColor;

  ResourceItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.buttonColor,
  });
}

