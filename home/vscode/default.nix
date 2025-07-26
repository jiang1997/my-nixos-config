{ config, pkgs, ... }:
{
    programs.vscode = {
      enable = true;
      # mutableExtensionsDir = false;

      profiles = {
        default = {
          extensions = with pkgs.vscode-extensions; [
            # Looks
            # jdinhlife.gruvbox
            # pkief.material-icon-theme

            # Languages
            rust-lang.rust-analyzer
            # tamasfe.even-better-toml
            # serayuzgur.crates

            # bbenoist.nix
            brettm12345.nixfmt-vscode

            # thenuprojectcontributors.vscode-nushell-lang

            yzhang.markdown-all-in-one
            # marp-team.marp-vscode

            # haskell.haskell

            # Copilot
            github.copilot

            # Misc
            mkhl.direnv
            # ms-vscode.live-server

            eamodio.gitlens
            asvetliakov.vscode-neovim

            ms-vscode-remote.remote-ssh

            # Cline
            saoudrizwan.claude-dev

            # llvm-vs-code-extensions.lldb-dap
          ];
          userSettings = {
            "workbench.colorTheme" = "Visual Studio Light";
            "extensions.experimental.affinity" = {
               "asvetliakov.vscode-neovim" = 1;
            };
            "vscode-neovim.compositeKeys" = {
               "jk" = {
                 # Use lua to execute any logic
                 "command" = "vscode-neovim.lua";
                 "args" = [
                     [
                         "local code = require('vscode')"
                         "code.action('vscode-neovim.escape')"
                         "code.action('workbench.action.files.save')"
                     ]
                 ];
               };
               "jj" = {
                 "command" = "vscode-neovim.escape";
               };
            };
          };
        };
      };
    };
}
