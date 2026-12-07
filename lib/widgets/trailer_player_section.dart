import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../config/app_config.dart';
import '../data/game_content_th.dart';
import '../theme/market_theme.dart';
import 'section_header.dart';

/// ส่วนแสดงวิดีโอตัวอย่างเกมอย่างเป็นทางการ (16:9, Muted Autoplay เมื่อเลื่อนมาถึง และแถบควบคุมการเล่น)
class TrailerPlayerSection extends StatefulWidget {
  const TrailerPlayerSection({super.key});

  @override
  State<TrailerPlayerSection> createState() => _TrailerPlayerSectionState();
}

class _TrailerPlayerSectionState extends State<TrailerPlayerSection> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  bool _isMuted = true;
  bool _hasAutoPlayed = false;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  Future<void> _initController() async {
    final bool hasNetwork = AppConfig.isConfigured(
      AppConfig.trailerVideoUrl,
      kind: ConfigKind.url,
    );
    final bool hasLocalAsset = AppConfig.isConfigured(
      AppConfig.localTrailerAsset,
      kind: ConfigKind.asset,
    );

    if (!hasNetwork && !hasLocalAsset) {
      setState(() {
        _hasError = true;
      });
      return;
    }

    final VideoPlayerController controller = hasNetwork
        ? VideoPlayerController.networkUrl(
            Uri.parse(AppConfig.trailerVideoUrl.trim()),
          )
        : VideoPlayerController.asset(AppConfig.localTrailerAsset);

    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      controller.addListener(_onPlayerTick);
      if (!mounted) return;
      setState(() {
        _isInitialized = true;
        _isMuted = true;
        _hasError = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isInitialized = false;
        _hasError = true;
      });
    }
  }

  void _onPlayerTick() {
    if (!mounted || _controller == null) return;
    setState(() {});
  }

  @override
  void dispose() {
    _controller?.removeListener(_onPlayerTick);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _handleVisibilityChanged(VisibilityInfo info) async {
    if (!_isInitialized || _controller == null) return;
    if (info.visibleFraction >= 0.45 && !_hasAutoPlayed) {
      _hasAutoPlayed = true;
      await _controller!.setVolume(0);
      await _controller!.play();
      if (mounted) {
        setState(() {
          _isMuted = true;
        });
      }
    }
  }

  Future<void> _togglePlayPause() async {
    final VideoPlayerController? controller = _controller;
    if (controller == null || !_isInitialized) return;
    if (controller.value.isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }
    if (mounted) setState(() {});
  }

  Future<void> _toggleMute() async {
    final VideoPlayerController? controller = _controller;
    if (controller == null || !_isInitialized) return;
    final bool nextMuted = !_isMuted;
    await controller.setVolume(nextMuted ? 0.0 : 1.0);
    if (mounted) {
      setState(() {
        _isMuted = nextMuted;
      });
    }
  }

  Future<void> _openFullscreen() async {
    final VideoPlayerController? controller = _controller;
    if (controller == null || !_isInitialized) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (BuildContext routeContext) => _FullscreenVideoRoute(
          controller: controller,
          isMuted: _isMuted,
          onToggleMute: _toggleMute,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  String _formatDuration(Duration d) {
    final int totalSeconds = d.inSeconds.clamp(0, 3599);
    final String mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final String secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('trailer-visibility-detector'),
      onVisibilityChanged: _handleVisibilityChanged,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionHeader(
            eyebrow: 'OFFICIAL PROMO TRAILER',
            title: GameContentTh.trailerSectionTitle,
          ),
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: MarketColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: MarketColors.primaryAccent.withValues(alpha: 0.45),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: _isInitialized && _controller != null && !_hasError
                      ? _buildVideoViewport(_controller!)
                      : _buildFallbackPoster(context),
                ),
                _buildControlBar(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoViewport(VideoPlayerController controller) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          color: Colors.black,
          child: Center(
            child: AspectRatio(
              aspectRatio: controller.value.aspectRatio > 0
                  ? controller.value.aspectRatio
                  : 16 / 9,
              child: VideoPlayer(controller),
            ),
          ),
        ),
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _togglePlayPause,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 220),
                opacity: controller.value.isPlaying ? 0.0 : 1.0,
                child: Container(
                  color: Colors.black.withValues(alpha: 0.35),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color:
                            MarketColors.background.withValues(alpha: 0.85),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: MarketColors.primaryAccent,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 46,
                        color: MarketColors.secondaryHighlight,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_isMuted && controller.value.isPlaying)
          Positioned(
            top: 12,
            right: 12,
            child: FilledButton.icon(
              onPressed: _toggleMute,
              icon: const Icon(Icons.volume_off_rounded, size: 18),
              label: const Text('เปิดเสียงวิดีโอ'),
              style: FilledButton.styleFrom(
                backgroundColor:
                    MarketColors.background.withValues(alpha: 0.85),
                foregroundColor: MarketColors.secondaryHighlight,
                side: const BorderSide(color: MarketColors.primaryAccent),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFallbackPoster(BuildContext context) {
    final bool hasPoster = AppConfig.isConfigured(
      AppConfig.heroKeyArtAsset,
      kind: ConfigKind.asset,
    );
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        if (hasPoster)
          Image.asset(
            AppConfig.heroKeyArtAsset,
            fit: BoxFit.cover,
          )
        else
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[Color(0xFF103042), MarketColors.background],
              ),
            ),
          ),
        Container(
          color: Colors.black.withValues(alpha: 0.58),
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.movie_creation_outlined,
                  size: 48,
                  color: MarketColors.secondaryHighlight,
                ),
                const SizedBox(height: 12),
                Text(
                  GameContentTh.trailerSectionTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: MarketColors.primaryText,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  _hasError
                      ? 'กำลังรอตั้งค่าแหล่งวิดีโอใน AppConfig'
                      : 'กำลังเตรียมตัวเล่นวิดีโอตัวอย่าง...',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControlBar(BuildContext context) {
    final Duration position =
        _isInitialized && _controller != null
            ? _controller!.value.position
            : Duration.zero;
    final Duration totalDuration =
        _isInitialized &&
                _controller != null &&
                _controller!.value.duration > Duration.zero
            ? _controller!.value.duration
            : const Duration(seconds: 77);
    final double maxMs = totalDuration.inMilliseconds.toDouble().clamp(1, 1e9);
    final double currentMs =
        position.inMilliseconds.toDouble().clamp(0, maxMs);
    final bool isPlaying =
        _isInitialized && (_controller?.value.isPlaying ?? false);

    return Container(
      color: MarketColors.elevatedSurface,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        children: <Widget>[
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: currentMs,
              min: 0,
              max: maxMs,
              activeColor: MarketColors.primaryAccent,
              inactiveColor: MarketColors.secondaryText.withValues(alpha: 0.3),
              onChanged: _isInitialized
                  ? (double val) {
                      _controller?.seekTo(Duration(milliseconds: val.round()));
                    }
                  : null,
            ),
          ),
          Row(
            children: <Widget>[
              IconButton(
                tooltip: isPlaying ? 'หยุดชั่วคราว' : 'เล่นวิดีโอ',
                onPressed: _isInitialized ? _togglePlayPause : null,
                icon: Icon(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: MarketColors.secondaryHighlight,
                ),
              ),
              IconButton(
                tooltip: _isMuted ? 'เปิดเสียง' : 'ปิดเสียง',
                onPressed: _isInitialized ? _toggleMute : null,
                icon: Icon(
                  _isMuted
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: MarketColors.primaryText,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${_formatDuration(position)} / ${_formatDuration(totalDuration)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: MarketColors.primaryText,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'ขยายเต็มจอ',
                onPressed: _isInitialized ? _openFullscreen : null,
                icon: const Icon(
                  Icons.fullscreen_rounded,
                  color: MarketColors.primaryText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FullscreenVideoRoute extends StatefulWidget {
  const _FullscreenVideoRoute({
    required this.controller,
    required this.isMuted,
    required this.onToggleMute,
  });

  final VideoPlayerController controller;
  final bool isMuted;
  final Future<void> Function() onToggleMute;

  @override
  State<_FullscreenVideoRoute> createState() => _FullscreenVideoRouteState();
}

class _FullscreenVideoRouteState extends State<_FullscreenVideoRoute> {
  late bool _muted;

  @override
  void initState() {
    super.initState();
    _muted = widget.isMuted;
    widget.controller.addListener(_tick);
  }

  void _tick() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_tick);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isPlaying = widget.controller.value.isPlaying;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            Center(
              child: AspectRatio(
                aspectRatio: widget.controller.value.aspectRatio > 0
                    ? widget.controller.value.aspectRatio
                    : 16 / 9,
                child: VideoPlayer(widget.controller),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Row(
                children: <Widget>[
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.65),
                    ),
                    tooltip: _muted ? 'เปิดเสียง' : 'ปิดเสียง',
                    onPressed: () async {
                      await widget.onToggleMute();
                      if (mounted) {
                        setState(() {
                          _muted = !_muted;
                        });
                      }
                    },
                    icon: Icon(
                      _muted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: MarketColors.primaryText,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.65),
                    ),
                    tooltip: isPlaying ? 'หยุดชั่วคราว' : 'เล่นต่อ',
                    onPressed: () async {
                      if (isPlaying) {
                        await widget.controller.pause();
                      } else {
                        await widget.controller.play();
                      }
                    },
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: MarketColors.secondaryHighlight,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.65),
                    ),
                    tooltip: 'ออกจากเต็มจอ',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.fullscreen_exit_rounded,
                      color: MarketColors.primaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
