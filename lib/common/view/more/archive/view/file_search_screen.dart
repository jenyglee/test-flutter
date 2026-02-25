import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/card_board_archive.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:plandar/common/view/more/archive/repository/archive_repository.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';

class FileSearchScreen extends StatefulWidget {
  const FileSearchScreen({super.key});

  @override
  State<FileSearchScreen> createState() => _FileSearchScreenState();
}

class _FileSearchScreenState extends State<FileSearchScreen> {
  // List to hold fetched archive items
  List<ArchiveModel> _archiveItems = [];
  String searchValue = "";
  final _streamController = StreamController<String>.broadcast();
  final _scrollController = ScrollController();
  int _currentPage = 0;
  bool _loadingMore = false;
  bool _hasMore = true; // To track if more data is available
  Timer? _debounce;
  final Dio _dio = Dio(); // Initialize Dio
  late ArchiveRepository _archiveRepository; // Repository for fetching archives

  @override
  void initState() {
    super.initState();
    // Initialize repository with Dio and base URL
    _dio.interceptors
        .add(CustomInterceptor(storage: storage)); // Assuming you have a custom interceptor
    _archiveRepository = ArchiveRepository(_dio, baseUrl: BaseUrlConstants.baseUrl);

    // Listen to search input stream with debounce
    _streamController.stream.listen((searchQuery) {
      _performSearch(searchQuery);
    });

    // Add scroll listener for infinite scrolling
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _streamController.close();
    _debounce?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  // Debounce the search input to delay API calls
  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      _streamController.add(value);
    });
  }

  // Perform search based on the query
  Future<void> _performSearch(String query) async {
    setState(() {
      searchValue = query;
      _currentPage = 0;
      _archiveItems.clear();
      _hasMore = true;
    });
    await _loadMore(); // Load the first page of results
  }

  // Fetch archives from API
  Future<List<ArchiveModel>?> _fetchArchives(String query, int page) async {
    try {
      // 현재 고정으로 페이지를 0으로 설정하고 검색어를 query로 설정하였으나, 실제로는 page와 query를 사용하여 API 호출
      final response = await _archiveRepository.getSearchArchiveFile(target: query, page: 0);
      if (response.data != null) {
        return response.data!.contents;
      } else {
        return [];
      }
    } on DioException catch (e) {
      loggerNoStack.e("Archive search error: ${e.response?.data["message"] ?? e.message}");
      return [];
    }
  }

  // Handle scroll to implement infinite scrolling
  void _onScroll() {
    if (_hasMore &&
        !_loadingMore &&
        _scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      loggerNoStack.i("Loading more data...");
      _loadMore();
    }
  }

  // Load more data for pagination
  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore) return;
    setState(() {
      _loadingMore = true;
    });
    try {
      final nextPage = _currentPage + 1;
      final newArchives = await _fetchArchives(searchValue, nextPage);
      if (newArchives!.isEmpty) {
        setState(() {
          _hasMore = false;
        });
      } else {
        setState(() {
          _currentPage = nextPage;
          _archiveItems.addAll(newArchives);
        });
      }
    } catch (e) {
      loggerNoStack.e("Error loading more archives: $e");
    } finally {
      setState(() {
        _loadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_input_with_search,
        value: searchValue,
        onChange: (String value) {
          _onSearchChanged(value);
        },
        onTap: () {
          // Optionally, you can trigger search immediately on tap
          _performSearch(searchValue);
        },
      ),
      body: Column(
        children: [
          Gap(30.0),
          Expanded(
            child: _buildContent(),
          ),
          if (_loadingMore)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }

  // Build the main content based on search results
  Widget _buildContent() {
    if (searchValue.isEmpty) {
      return Center(
        child: TextNotFound(value: "검색어를 입력해주세요."),
      );
    }

    if (_archiveItems.isEmpty) {
      return Center(
        child: TextNotFound(value: "검색 결과가 없습니다."),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      itemBuilder: (_, index) {
        final item = _archiveItems[index];
        return CardBoardArchive.fromModel(
          model: item,
          onPress: (int id, String categoryName) {
            context.pushNamed(
              fileDetailRouteName,
              pathParameters: {
                "id": id.toString(),
                "categoryName": categoryName,
              },
            );
          },
          showArrow: true, // Set as needed
        );
      },
      separatorBuilder: (_, index) => Gap(5.0),
      itemCount: _archiveItems.length,
    );
  }
}
