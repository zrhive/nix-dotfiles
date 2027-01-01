{ pkgs, ... }:
{
  home.sessionVariables.VISUAL = "nvim";

  programs.neovim = {
    # package = inputs.neovim-nightly.packages.${system}.default;
    defaultEditor = true;
    viAlias = true;
    # withNodeJs = true;
    withPython3 = false;
    withRuby = false;
    sideloadInitLua = true;

    extraPackages = builtins.attrValues {
      inherit (pkgs)
        ripgrep
        fzf
        fd
        xclip
        gitMinimal
        tree-sitter
        ;
    };

    plugins = [
      (pkgs.vimPlugins.nvim-treesitter.withPlugins (
        p:
        builtins.attrValues {
          inherit (p)
            nix
            lua
            asm
            bash
            c
            cpp
            ini
            kitty
            kdl
            markdown_inline
            nasm
            nu
            ;
        }
      ))
    ];
  };
}
