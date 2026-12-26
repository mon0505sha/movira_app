import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../theme/movira_theme.dart';

/// Real in-page YouTube video player powered by WebView.
/// Plays YouTube videos directly inside MOVIRA without leaving the screen.
class MoviraEmbeddedYoutubePlayer extends StatefulWidget {
  final String videoId;
  final String? fallbackImageUrl;
  final double aspectRatio;
  final BorderRadius borderRadius;
  final bool autoPlay;

  const MoviraEmbeddedYoutubePlayer({
    super.key,
    required this.videoId,
    this.fallbackImageUrl,
    this.aspectRatio = 16 / 9,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
    this.autoPlay = true,
  });

  @override
  State<MoviraEmbeddedYoutubePlayer> createState() =>
      _MoviraEmbeddedYoutubePlayerState();
}

class _MoviraEmbeddedYoutubePlayerState
    extends State<MoviraEmbeddedYoutubePlayer> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF140524))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (mounted) {
              setState(() {
                _isLoading = true;
                _hasError = false;
              });
            }
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() {
                _isLoading = false;
                _hasError = true;
              });
            }
          },
        ),
      );
    _loadVideo(widget.videoId);
  }

  @override
  void didUpdateWidget(covariant MoviraEmbeddedYoutubePlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoId != widget.videoId) {
      _loadVideo(widget.videoId);
    }
  }

  void _loadVideo(String rawId) {
    final cleanId = rawId.trim();
    if (cleanId.isEmpty) {
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
      return;
    }
    final autoplayFlag = widget.autoPlay ? 1 : 0;
    final html = '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html, body { width: 100%; height: 100%; background: #140524; overflow: hidden; }
    iframe { width: 100%; height: 100%; border: 0; display: block; }
  </style>
</head>
<body>
  <iframe
    src="https://www.youtube.com/embed/$cleanId?autoplay=$autoplayFlag&playsinline=1&rel=0&modestbranding=1&enablejsapi=1"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen"
    allowfullscreen>
  </iframe>
</body>
</html>
''';
    _controller.loadHtmlString(html, baseUrl: 'https://www.youtube.com');
  }

  @override
  Widget build(BuildContext context) {
    final thumbUrl = widget.fallbackImageUrl ??
        'https://img.youtube.com/vi/${widget.videoId}/hqdefault.jpg';

    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: AspectRatio(
        aspectRatio: widget.aspectRatio,
        child: Container(
          color: const Color(0xFF140524),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (!_hasError) WebViewWidget(controller: _controller),
              if (_isLoading || _hasError)
                Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      thumbUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: const BoxDecoration(
                          gradient: MoviraColors.primaryGradient,
                        ),
                      ),
                    ),
                    Container(
                      color: Colors.black.withValues(alpha: 0.45),
                    ),
                    Center(
                      child: _hasError
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.wifi_off_rounded,
                                  color: MoviraColors.heritageGold,
                                  size: 32,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Video stream unavailable offline',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextButton.icon(
                                  onPressed: () => _loadVideo(widget.videoId),
                                  icon: const Icon(Icons.refresh_rounded,
                                      size: 16, color: MoviraColors.deepPurple),
                                  label: const Text(
                                    'Retry Video',
                                    style: TextStyle(
                                      color: MoviraColors.deepPurple,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    backgroundColor: MoviraColors.heritageGold,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 6),
                                  ),
                                ),
                              ],
                            )
                          : const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 30,
                                  height: 30,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.8,
                                    color: MoviraColors.heritageGold,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Loading video stream...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
