{
  flake.modules.homeManager.core = _: {
    xdg.configFile."vim/vimrc".text = ''
      unlet! skip_defaults_vim
      source $VIMRUNTIME/defaults.vim

      " Options
      set clipboard=unnamed
      set viminfo=
    '';
  };
}
