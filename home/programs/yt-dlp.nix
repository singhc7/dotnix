# dotnix — yt-dlp (video downloader)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  programs.yt-dlp = {
    enable = true; # Installs yt-dlp AND writes ~/.config/yt-dlp/config

    settings = {
      # --- Format selection ---
      # Exclude AV1 so hardware decoding (VAAPI) is always used; prefer VP9/H.264.
      format = ''"bestvideo[vcodec!*=av01]+bestaudio/best"'';
      format-sort = ''"vcodec:vp9,vcodec:h264,res,fps"'';

      # --- Performance ---
      concurrent-fragments = 5;

      # --- SponsorBlock ---
      # Mark sponsor segments as chapters (skip without cutting).
      sponsorblock-mark = "all";

      # --- Metadata & archiving ---
      embed-thumbnail = true;
      embed-metadata = true;
      embed-chapters = true;

      # --- Subtitles ---
      write-sub = true;
      write-auto-sub = true;
      sub-langs = ''"en.*,en-US"'';
      embed-subs = true;
      # If subtitles fail (e.g. HTTP 429), skip them and keep the video.
      ignore-errors = true;
      sleep-subtitles = 2;

      # --- Filenames & cleanup ---
      restrict-filenames = true;
      output = ''"%(title)s [%(height)s] [%(id)s].%(ext)s"'';
      # Keep native WebM container when available.
      prefer-free-formats = true;
      rm-cache-dir = true;
    };
  };
}
