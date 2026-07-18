import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
  final Function(String)? onSearchChanged;
  final Function(String)? onSubmitted;
  final VoidCallback? onVoiceSearch;
  final String? hintText;
  final bool enableRealTimeSearch;
  final double? width;
  final bool isMobile;
  final bool isEyeCatching;
  final bool isTransparent; // New parameter for transparent design

  const SearchBarWidget({
    super.key,
    this.onSearchChanged,
    this.onSubmitted,
    this.onVoiceSearch,
    this.hintText,
    this.enableRealTimeSearch = false,
    this.width,
    this.isMobile = false,
    this.isEyeCatching = false,
    this.isTransparent = false, // Default to false for backward compatibility
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final TextEditingController _controller = TextEditingController();
  final bool _isListening = false;

  @override
  void initState() {
    super.initState();
    // Set initial text if provided
    if (widget.onSubmitted != null && widget.onSearchChanged != null) {
      _controller.text = '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Improved dark design for search results page
    if (widget.isTransparent) {
      return Container(
        width: widget.width,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a2e), // Dark background matching app theme
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            const Icon(Icons.search, color: Colors.red, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _controller,
                onChanged: (value) {
                  // Call onSearchChanged for every character if real-time search is enabled
                  if (widget.enableRealTimeSearch &&
                      widget.onSearchChanged != null) {
                    widget.onSearchChanged!(value);
                  }
                },
                onSubmitted: (value) {
                  // Call onSubmitted when user submits the search
                  if (widget.onSubmitted != null) {
                    widget.onSubmitted!(value);
                  }
                },
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: const InputDecoration(
                  hintText: 'Search movies, TV shows...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                  border: InputBorder.none,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onVoiceSearch,
              child: Container(
                padding: const EdgeInsets.all(8),
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mic,
                  color: _isListening ? Colors.red : Colors.grey,
                  size: 24,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                _controller.clear();
                if (widget.onSearchChanged != null) {
                  widget.onSearchChanged!('');
                }
              },
              child: const Icon(Icons.clear, color: Colors.grey, size: 24),
            ),
            const SizedBox(width: 16),
          ],
        ),
      );
    }

    // Eye-catching design with light colors
    if (widget.isEyeCatching) {
      return Container(
        width: widget.width,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white, // Solid white background
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            const Icon(Icons.search, color: Colors.blue, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _controller,
                onChanged: (value) {
                  // Call onSearchChanged for every character if real-time search is enabled
                  if (widget.enableRealTimeSearch &&
                      widget.onSearchChanged != null) {
                    widget.onSearchChanged!(value);
                  }
                },
                onSubmitted: (value) {
                  // Call onSubmitted when user submits the search
                  if (widget.onSubmitted != null) {
                    widget.onSubmitted!(value);
                  }
                },
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                decoration: const InputDecoration(
                  hintText: 'Search movies, TV shows...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                  border: InputBorder.none,
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onVoiceSearch,
              child: Container(
                padding: const EdgeInsets.all(8),
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mic,
                  color: _isListening ? Colors.blue : Colors.grey,
                  size: 24,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                _controller.clear();
                if (widget.onSearchChanged != null) {
                  widget.onSearchChanged!('');
                }
              },
              child: const Icon(Icons.clear, color: Colors.grey, size: 24),
            ),
            const SizedBox(width: 16),
          ],
        ),
      );
    }

    // Mobile design
    if (widget.isMobile) {
      return Container(
        width: widget.width,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a2e),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.search, color: Colors.red, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _controller,
                onChanged: (value) {
                  // Call onSearchChanged for every character if real-time search is enabled
                  if (widget.enableRealTimeSearch &&
                      widget.onSearchChanged != null) {
                    widget.onSearchChanged!(value);
                  }
                },
                onSubmitted: (value) {
                  // Call onSubmitted when user submits the search
                  if (widget.onSubmitted != null) {
                    widget.onSubmitted!(value);
                  }
                },
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  hintText: widget.hintText ?? 'Search...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            GestureDetector(
              onTap: widget.onVoiceSearch,
              child: Container(
                padding: const EdgeInsets.all(6),
                margin: const EdgeInsets.only(right: 6),
                decoration: BoxDecoration(
                  color: _isListening ? Colors.red : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mic,
                  color: _isListening ? Colors.white : Colors.grey,
                  size: 20,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                _controller.clear();
                if (widget.onSearchChanged != null) {
                  widget.onSearchChanged!('');
                }
              },
              child: const Icon(Icons.clear, color: Colors.grey, size: 20),
            ),
            const SizedBox(width: 12),
          ],
        ),
      );
    }

    // Desktop/tablet version (existing design)
    return Container(
      width: widget.width,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, color: Colors.red, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: (value) {
                // Call onSearchChanged for every character if real-time search is enabled
                if (widget.enableRealTimeSearch &&
                    widget.onSearchChanged != null) {
                  widget.onSearchChanged!(value);
                }
              },
              onSubmitted: (value) {
                // Call onSubmitted when user submits the search
                if (widget.onSubmitted != null) {
                  widget.onSubmitted!(value);
                }
              },
              style: const TextStyle(color: Colors.white, fontSize: 16),
              decoration: InputDecoration(
                hintText: widget.hintText ?? 'Search movies, TV shows...',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
          GestureDetector(
            onTap: widget.onVoiceSearch,
            child: Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: _isListening ? Colors.red : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.mic,
                color: _isListening ? Colors.white : Colors.grey,
                size: 24,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              _controller.clear();
              if (widget.onSearchChanged != null) {
                widget.onSearchChanged!('');
              }
            },
            child: const Icon(Icons.clear, color: Colors.grey, size: 24),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}
