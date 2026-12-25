# dotnix - mpv
_: {
  programs.mpv = {
    enable = true;

    config = {

      # Global settings

      # - Ui settings -
      keep-open = "yes";
      osd-on-seek = "msg-bar";

      # - Network and cache -
      # Performance: Higher cache for smooth 4K/high-bitrate streaming
      cache = "yes";
      demuxer-max-bytes = "512MiB";
      demuxer-max-back-bytes = "128MiB";
      demuxer-readahead-secs = 20;
      hr-seek = "yes";
      # Don't wait for audio to be ready for the first frame
      audio-wait-open = 0.2;

      # - Screenshots -
      # Save high-quality PNGs to your Pictures folder when you press 's'
      screenshot-format = "png";
      screenshot-high-bit-depth = "yes";
      screenshot-png-compression = 7;
      screenshot-directory = "~/Pictures/mpv_shots";

      # - OSD (On Screen Display) -
      # Make the UI text cleaner and the bar smaller
      osd-font = "Sans Serif";
      osd-font-size = 30;
      osd-bar-h = 2;
      osd-border-size = 1;

      # - Hardware decoding -
      # Auto-detect the best safe hardware decoder (VAAPI on AMD/Intel, NVDEC on
      # NVIDIA, VideoToolbox on macOS) and fall back cleanly to software if needed.
      hwdec = "auto-safe";
      vo = "gpu";

      # - Performance -
      # Auto-select graphics API (Vulkan/OpenGL) and windowing context (Wayland/X11/macOS).
      gpu-api = "auto";
      gpu-context = "auto";

      # - Audio output driver -
      # Omitting `ao` lets mpv auto-probe PipeWire -> PulseAudio -> ALSA (Linux)
      # or CoreAudio (macOS) without hardcoding a single sound server.

      # - Youtube strict rules -
      # Prefer VP9/H264 over AV1 for broad hardware-decode compatibility.
      ytdl-format = "bestvideo[vcodec!=?av01]+bestaudio/best";
    };
    # Music profile
    profiles = {
      music = {

        # - Core -
        # Force audio only, but grab the absolute best bitrate available (usually Opus ~160k+)
        ytdl-format = "bestaudio/best";
        video = "no";
        force-window = "no";

        # 1. Tell mpv not to load subs even if they exist
        sub = "no";

        # 2. Tell yt-dlp to NOT even look for subtitles
        ytdl-raw-options-append = [
          "no-write-sub="
          "no-write-auto-sub="
          "extractor-args=youtube:player_client=android_music" # TELL YOUTUBE: "I am the YouTube Music android App"

        ];
        # - Audio tweaks -

        # 1. Gapless Playback
        gapless-audio = "yes";

        # 2. High-Quality Resampling (Pro-Audio level)
        # If the audio hz doesn't match the DAC/Headphones, this uses the
        # high-quality 'soxr' library with higher precision.
        audio-samplerate = 48000;
        audio-channels = "stereo";
        audio-resample-filter-size = 32;
        audio-resample-phase-shift = 10;
        audio-pitch-correction = "yes";

        # 3. Volume & Normalization
        # Consistent volume across different tracks/albums
        replaygain = "album";
        # Dynamic Normalization (The "Radio" Experience)
        af = "lavfi=[dynaudnorm=f=75:g=25:p=0.55]";

        # 4. Buffer Tuning for Quality (Anti-Stutter)
        # Very small buffer for music to keep it responsive
        cache = "yes";
        demuxer-max-bytes = "16M";
        demuxer-max-back-bytes = "2M";
        demuxer-hysteresis-secs = 0;

        # - Meta -
        # Prevent album art from spawning a window (purely terminal/background use)
        audio-display = "no";

      };
    };
  };
}
