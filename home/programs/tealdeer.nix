# dotnix — tealdeer (tldr client)
_:

{
  programs.tealdeer = {
    enable = true; # Installs the `tealdeer` package AND writes ~/.config/tealdeer/config.toml

    settings = {
      display = {
        compact = true;
        use_pager = false;
      };

      updates = {
        auto_update = true;
        auto_update_interval_hours = 168;
      };

      # Colors resolve to the terminal's ANSI palette
      style = {
        description = {
          foreground = "white";
        };
        command_name = {
          foreground = "blue";
          bold = true;
        };
        example_text = {
          foreground = "white";
        };
        example_code = {
          foreground = "cyan";
        };
        example_variable = {
          foreground = "yellow";
          italic = true;
        };
      };
    };
  };
}
