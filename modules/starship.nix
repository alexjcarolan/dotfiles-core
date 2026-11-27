{
  flake.modules.homeManager.core = _: {
    programs.starship = {
      enable = true;
      settings = {
        c = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        character = {
          disabled = false;
          error_symbol = "[❯](bold fg:red)";
          format = " $symbol ";
          success_symbol = "[❯](bold fg:green)";
          vimcmd_replace_one_symbol = "[❮](bold fg:lavender)";
          vimcmd_replace_symbol = "[❮](bold fg:lavender)";
          vimcmd_symbol = "[❮](bold fg:green)";
          vimcmd_visual_symbol = "[❮](bold fg:yellow)";
        };
        cmd_duration = {
          disabled = false;
          format = "[ $duration ]($style)";
          min_time = 2000;
          style = "fg:base bg:lavender";
        };
        command_timeout = 1000;
        cpp = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        directory = {
          format = "[ $path ]($style)";
          style = "fg:base bg:peach";
          substitutions = {
            Documents = "󰲂";
            Downloads = "󰉍";
            Music = "󱍙";
            Pictures = "󰉏";
          };
          truncation_length = 1;
          truncation_symbol = "…/";
        };
        docker_context = {
          format = "[ $symbol ($context )]($style)";
          style = "fg:base bg:sapphire";
          symbol = "";
        };
        elixir = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        elm = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        format = "[](fg:red)$username$shell[](fg:red bg:peach)$directory[](fg:peach bg:yellow)$git_branch$git_state$git_status[](fg:yellow bg:green)$c$cpp$elixir$elm$golang$gradle$haskell$java$julia$nodejs$nim$python$rust$scala[](fg:green bg:sapphire)$docker_context$nix_shell[](fg:sapphire bg:lavender)$time$cmd_duration[](fg:lavender)$character";
        git_branch = {
          format = "[ $symbol ($branch )]($style)";
          style = "fg:base bg:yellow";
          symbol = "";
        };
        git_state = {
          bisect = "bisecting";
          cherry_pick = "cherry-picking";
          format = "[(\\($state( ~ $progress_current/$progress_total)\\) )]($style)";
          merge = "merging";
          rebase = "rebasing";
          revert = "reverting";
          style = "fg:base bg:yellow";
        };
        git_status = {
          deleted = "x";
          format = "[($all_status )($ahead_behind )]($style)";
          style = "fg:base bg:yellow";
        };
        golang = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "󰟓";
        };
        gradle = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        haskell = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        java = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        julia = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        nim = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        nix_shell = {
          format = "[ $symbol ]($style)";
          style = "fg:base bg:sapphire";
          symbol = "󱄅";
        };
        nodejs = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        python = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        rust = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        scala = {
          format = "[ $symbol ($version )]($style)";
          style = "fg:base bg:green";
          symbol = "";
        };
        shell = {
          disabled = false;
          format = "[ $indicator ]($style)";
          style = "fg:base bg:red";
        };
        time = {
          disabled = false;
          format = "[ $time ]($style)";
          style = "fg:base bg:lavender";
          time_format = "%R";
        };
        username = {
          format = "[ ]($style)";
          show_always = true;
          style_root = "fg:base bg:red";
          style_user = "fg:base bg:red";
        };
      };
    };
  };
}
